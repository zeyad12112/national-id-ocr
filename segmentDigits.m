function digitImgs = segmentDigits(BW)
%SEGMENTDIGITS Segment candidate digit components from a binary ID region.

props = regionprops(BW, 'BoundingBox','Area','Image');
if isempty(props)
    digitImgs = {};
    return;
end

H = size(BW,1); W = size(BW,2);
boxes = [];
for k = 1:numel(props)
    bb = props(k).BoundingBox;
    area = props(k).Area;
    if area < 20, continue; end
    if bb(4) < 0.12*H || bb(4) > 0.9*H, continue; end
    if bb(3) < 2 || bb(3) > 0.20*W, continue; end
    boxes = [boxes; bb area]; %#ok<AGROW>
end

if isempty(boxes)
    digitImgs = {};
    return;
end

% Sort left-to-right. Arabic digits on card are visually printed left-to-right in samples.
[~,idx] = sort(boxes(:,1), 'ascend');
boxes = boxes(idx,:);

% Keep the strongest 14 components if more are detected.
if size(boxes,1) > 14
    [~,idxA] = sort(boxes(:,5), 'descend');
    boxes = boxes(idxA(1:14),:);
    [~,idx] = sort(boxes(:,1), 'ascend');
    boxes = boxes(idx,:);
end

digitImgs = cell(1, size(boxes,1));
for i = 1:size(boxes,1)
    bb = boxes(i,1:4);
    pad = 4;
    x1 = max(1, floor(bb(1))-pad);
    y1 = max(1, floor(bb(2))-pad);
    x2 = min(W, ceil(bb(1)+bb(3))+pad);
    y2 = min(H, ceil(bb(2)+bb(4))+pad);
    d = BW(y1:y2, x1:x2);
    d = imresize(d, [32 32]);
    digitImgs{i} = d;
end
end
