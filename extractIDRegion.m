function idRegion = extractIDRegion(card)
%EXTRACTIDREGION Crop the bottom-right national ID number region.
% Uses relative card coordinates so it works at different distances.

[h,w,~] = size(card);

% Egyptian ID number is printed along lower-right area.
x = round(w * 0.43);
y = round(h * 0.68);
cropW = round(w * 0.55);
cropH = round(h * 0.22);

x = max(1,x); y = max(1,y);
cropW = min(cropW, w-x); cropH = min(cropH, h-y);
idRegion = imcrop(card, [x y cropW cropH]);

% Enlarge for easier segmentation/OCR.
idRegion = imresize(idRegion, 3);
end
