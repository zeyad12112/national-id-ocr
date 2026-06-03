function idNumber = recognizeDigitsTemplate(digitImgs, templateFolder)
%RECOGNIZEDIGITSTEMPLATE Hand-crafted template matching recognizer.

if nargin < 2, templateFolder = 'templates'; end
if isempty(digitImgs), idNumber = ''; return; end

templates = cell(10,1);
for d = 0:9
    p = fullfile(templateFolder, sprintf('%d.png', d));
    if exist(p,'file') ~= 2
        idNumber = '';
        return;
    end
    t = imread(p);
    if size(t,3)==3, t = rgb2gray(t); end
    t = imbinarize(im2uint8(t));
    templates{d+1} = imresize(t, [32 32]);
end

chars = strings(1,numel(digitImgs));
for i = 1:numel(digitImgs)
    x = logical(digitImgs{i});
    bestScore = -inf; bestDigit = 0;
    for d = 0:9
        t = logical(templates{d+1});
        score = corr2(double(x), double(t));
        if score > bestScore
            bestScore = score;
            bestDigit = d;
        end
    end
    chars(i) = string(bestDigit);
end
idNumber = char(join(chars,''));
end
