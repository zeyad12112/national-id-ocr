clc; clear; close all;
% Helper for creating handcrafted templates manually.
% Run this, click around one digit, crop it, then save as templates/0.png ... templates/9.png.

img = imread(fullfile('seen_cases','Case.1.1.jpg'));
[~,debug] = processNationalID(img, 'none');
region = debug.idRegion;
figure; imshow(region); title('Crop one digit, double click rectangle');

for d = 0:9
    fprintf('Draw rectangle around digit %d, then double-click inside rectangle.\n', d);
    h = imrect;
    pos = wait(h);
    digit = imcrop(region, pos);
    if size(digit,3)==3, digit = rgb2gray(digit); end
    digit = imbinarize(im2uint8(digit), 'adaptive', 'ForegroundPolarity','dark');
    digit = imresize(digit, [32 32]);
    imwrite(digit, fullfile('templates', sprintf('%d.png', d)));
end
fprintf('Templates saved.\n');
