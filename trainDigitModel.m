clc; clear; close all;
% Data-driven approach: train a small CNN from scratch.
% Required dataset structure:
% dataset/0/*.png ... dataset/9/*.png

root = 'dataset';
if ~isfolder(root)
    error('Dataset folder not found.');
end

imds = imageDatastore(root, ...
    'IncludeSubfolders', true, ...
    'LabelSource', 'foldernames');

if numel(imds.Files) < 20
    error('Dataset is too small. Add segmented digit images into dataset/0 ... dataset/9.');
end

imds.ReadFcn = @(filename) readDigitImage(filename);
[trainDS, testDS] = splitEachLabel(imds, 0.8, 'randomized');

layers = [
    imageInputLayer([32 32 1], 'Name','input')
    convolution2dLayer(3, 16, 'Padding','same')
    batchNormalizationLayer
    reluLayer
    maxPooling2dLayer(2, 'Stride',2)
    convolution2dLayer(3, 32, 'Padding','same')
    batchNormalizationLayer
    reluLayer
    maxPooling2dLayer(2, 'Stride',2)
    convolution2dLayer(3, 64, 'Padding','same')
    batchNormalizationLayer
    reluLayer
    fullyConnectedLayer(10)
    softmaxLayer
    classificationLayer];

options = trainingOptions('adam', ...
    'MaxEpochs', 12, ...
    'MiniBatchSize', 32, ...
    'Shuffle','every-epoch', ...
    'ValidationData', testDS, ...
    'Verbose', true, ...
    'Plots','training-progress');

net = trainNetwork(trainDS, layers, options);
YPred = classify(net, testDS);
YTrue = testDS.Labels;
accuracy = mean(YPred == YTrue);
fprintf('Test accuracy = %.2f%%\n', accuracy*100);

save('trainedDigitNet.mat', 'net', 'accuracy');

function I = readDigitImage(filename)
    I = imread(filename);
    if size(I,3)==3, I = rgb2gray(I); end
    I = im2uint8(I);
    I = imbinarize(I);
    I = imresize(I, [32 32]);
    I = im2single(I);
    I = reshape(I, [32 32 1]);
end
