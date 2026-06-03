function [card, mask] = detectCard(img)
%DETECTCARD Find the ID card and rectify it when possible.
% Traditional CV: segmentation, morphology, contours/region properties.

I = im2uint8(img);
[h,w,~] = size(I);

% Resize very large images for stable processing, then map back.
maxDim = 1000;
scale = 1;
if max(h,w) > maxDim
    scale = maxDim / max(h,w);
    small = imresize(I, scale);
else
    small = I;
end

% Card is usually bright/low saturation compared with background.
hsvImg = rgb2hsv(small);
S = hsvImg(:,:,2);
V = hsvImg(:,:,3);
mask = (V > 0.45 & S < 0.55);
mask = imclose(mask, strel('disk', 10));
mask = imopen(mask, strel('disk', 4));
mask = imfill(mask, 'holes');
mask = bwareaopen(mask, round(numel(mask) * 0.003));

props = regionprops(mask, 'Area','BoundingBox','ConvexHull','Extent','Solidity');
if isempty(props)
    card = I;
    return;
end

% Pick region with rectangle-like card ratio.
bestScore = -inf; bestIdx = 1;
for k = 1:numel(props)
    bb = props(k).BoundingBox;
    ratio = bb(3) / max(bb(4),1);
    ratioScore = -abs(ratio - 1.58); % ID-card aspect approximately 1.58
    areaScore = props(k).Area / numel(mask);
    score = 3*ratioScore + 2*areaScore + props(k).Solidity + props(k).Extent;
    if score > bestScore
        bestScore = score;
        bestIdx = k;
    end
end

bb = props(bestIdx).BoundingBox / scale;

% Add small margin.
margin = 0.04;
x = max(1, floor(bb(1) - margin*bb(3)));
y = max(1, floor(bb(2) - margin*bb(4)));
bw = min(w-x, ceil(bb(3)*(1+2*margin)));
bh = min(h-y, ceil(bb(4)*(1+2*margin)));
cardCrop = imcrop(I, [x y bw bh]);

% Correct small in-plane rotation using dominant edge angle.
try
    gray = rgb2gray(cardCrop);
    edges = edge(gray, 'canny');
    [H,T,R] = hough(edges);
    P = houghpeaks(H, 10, 'Threshold', 0.3*max(H(:)));
    lines = houghlines(edges, T, R, P, 'FillGap', 20, 'MinLength', 40);
    angles = [];
    for i = 1:numel(lines)
        pt1 = lines(i).point1; pt2 = lines(i).point2;
        ang = atan2d(pt2(2)-pt1(2), pt2(1)-pt1(1));
        if abs(ang) < 35
            angles(end+1) = ang; %#ok<AGROW>
        end
    end
    if ~isempty(angles)
        rotAngle = median(angles);
        cardCrop = imrotate(cardCrop, rotAngle, 'bicubic', 'crop');
    end
catch
end

card = cardCrop;
end
