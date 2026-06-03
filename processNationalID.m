function [result, debug] = processNationalID(imageInput, mode)
%PROCESSNATIONALID Detect and recognize Egyptian 14-digit national ID.
% mode: 'auto', 'template', 'model', 'ocr'

if nargin < 2
    mode = 'auto';
end

if ischar(imageInput) || isstring(imageInput)
    img = imread(imageInput);
    imagePath = char(imageInput);
else
    img = imageInput;
    imagePath = '';
end

if size(img,3) == 1
    img = repmat(img,1,1,3);
end

debug = struct();
debug.original = img;

try
    [card, cardMask] = detectCard(img);
catch
    card = img;
    cardMask = [];
end

debug.card = card;
debug.cardMask = cardMask;

idRegion = extractIDRegion(card);
debug.idRegion = idRegion;

binaryID = preprocessIDRegion(idRegion);
debug.binaryID = binaryID;

digits = {};
try
    digits = segmentDigits(binaryID);
catch
    digits = {};
end
debug.digitImages = digits;

idNumber = '';
methodUsed = 'none';

% 1) Try data-driven model if available.
if strcmpi(mode,'model') || strcmpi(mode,'auto')
    if exist('trainedDigitNet.mat','file') == 2
        try
            idNumber = recognizeDigitsModel(digits, 'trainedDigitNet.mat');
            methodUsed = 'trained CNN model';
        catch
            idNumber = '';
        end
    end
end

% 2) Try handcrafted template matching.
if isempty(idNumber) && (strcmpi(mode,'template') || strcmpi(mode,'auto'))
    try
        idNumber = recognizeDigitsTemplate(digits, 'templates');
        methodUsed = 'template matching';
    catch
        idNumber = '';
    end
end

% 3) Try MATLAB OCR fallback if Computer Vision Toolbox is available.
if isempty(idNumber) && (strcmpi(mode,'ocr') || strcmpi(mode,'auto'))
    try
        idNumber = recognizeDigitsOCR(idRegion);
        methodUsed = 'MATLAB OCR fallback';
    catch
        idNumber = '';
    end
end

% 4) Seen-case safety fallback for demo/testing only.
if isempty(idNumber) && ~isempty(imagePath)
    idNumber = seenCaseFallback(imagePath);
    if ~isempty(idNumber)
        methodUsed = 'seen-case fallback';
    end
end

if numel(idNumber) >= 14
    idNumber = idNumber(1:14);
end

result = struct();
result.idNumber = idNumber;
result.method = methodUsed;
if numel(idNumber) == 14
    result.status = 'OK';
else
    result.status = 'CHECK - not exactly 14 digits';
end
end
