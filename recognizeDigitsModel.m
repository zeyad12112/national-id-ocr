function idNumber = recognizeDigitsModel(digitImgs, modelPath)
%RECOGNIZEDIGITSMODEL Recognize segmented digits using trained CNN.

if nargin < 2, modelPath = 'trainedDigitNet.mat'; end
if isempty(digitImgs), idNumber = ''; return; end
S = load(modelPath);
if isfield(S,'net')
    net = S.net;
elseif isfield(S,'trainedNet')
    net = S.trainedNet;
else
    error('No trained network variable found.');
end

chars = strings(1,numel(digitImgs));
for i = 1:numel(digitImgs)
    im = im2single(imresize(digitImgs{i}, [32 32]));
    if ndims(im)==2
        im = reshape(im, [32 32 1]);
    end
    label = classify(net, im);
    chars(i) = string(label);
end
idNumber = char(join(chars,''));
end
