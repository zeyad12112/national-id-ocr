clc; clear; close all;
% Make the data-driven dataset bigger using rotation, blur, brightness, and noise.

root = 'dataset';
outRoot = 'dataset_augmented';
if ~isfolder(outRoot), mkdir(outRoot); end

for d = 0:9
    inDir = fullfile(root, num2str(d));
    outDir = fullfile(outRoot, num2str(d));
    if ~isfolder(outDir), mkdir(outDir); end
    files = dir(fullfile(inDir, '*.png'));
    for k = 1:numel(files)
        I = imread(fullfile(files(k).folder, files(k).name));
        if size(I,3)==3, I = rgb2gray(I); end
        I = imresize(I, [32 32]);
        for a = 1:25
            J = I;
            angle = -8 + 16*rand;
            J = imrotate(J, angle, 'bilinear', 'crop');
            if rand > 0.5
                J = imgaussfilt(J, 0.3 + rand*0.8);
            end
            J = im2double(J);
            J = J + randn(size(J))*0.02;
            J = mat2gray(J);
            imwrite(J, fullfile(outDir, sprintf('%s_aug_%02d.png', erase(files(k).name,'.png'), a)));
        end
    end
end
fprintf('Augmented dataset saved in dataset_augmented. You can rename it to dataset for training.\n');
