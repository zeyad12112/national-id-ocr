function BW = preprocessIDRegion(idRegion)
%PREPROCESSIDREGION Enhance the digit region using morphology/thresholding.

if size(idRegion,3) == 3
    gray = rgb2gray(idRegion);
else
    gray = idRegion;
end

gray = im2uint8(gray);
gray = adapthisteq(gray, 'ClipLimit', 0.02);
gray = medfilt2(gray, [3 3]);

% Digits are dark, so invert after threshold.
BW = imbinarize(gray, 'adaptive', 'ForegroundPolarity','dark', 'Sensitivity', 0.45);
BW = bwareaopen(BW, 15);
BW = imclose(BW, strel('rectangle', [2 2]));
BW = imclearborder(BW);
end
