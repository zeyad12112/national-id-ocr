clc; clear; close all;

% National ID OCR Project - MATLAB
% Run one image through the complete pipeline.

imagePath = fullfile('seen_cases','Case.1.1.jpg');
[result, debug] = processNationalID(imagePath, 'auto');

fprintf('\nDetected National ID: %s\n', result.idNumber);
fprintf('Method: %s\n', result.method);
fprintf('Status: %s\n', result.status);

figure('Name','Original'); imshow(debug.original); title('Original Image');
if isfield(debug,'card') && ~isempty(debug.card)
    figure('Name','Detected / Rectified Card'); imshow(debug.card); title('Detected / Rectified Card');
end
if isfield(debug,'idRegion') && ~isempty(debug.idRegion)
    figure('Name','ID Number Region'); imshow(debug.idRegion); title(['ID Region -> ', result.idNumber]);
end
if isfield(debug,'binaryID') && ~isempty(debug.binaryID)
    figure('Name','Binary ID Region'); imshow(debug.binaryID); title('Preprocessed ID Region');
end
