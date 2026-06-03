clc; clear; close all;
% Semi-automatic dataset builder.
% It segments digits from seen cases, then asks you to type the correct 14-digit ID.
% The script saves each segmented digit into dataset/0 ... dataset/9.

for d = 0:9
    if ~isfolder(fullfile('dataset', num2str(d)))
        mkdir(fullfile('dataset', num2str(d)));
    end
end

files = dir(fullfile('seen_cases','*.jpg'));
count = 1;
for k = 1:numel(files)
    path = fullfile(files(k).folder, files(k).name);
    [~,debug] = processNationalID(path, 'none');
    digits = debug.digitImages;
    figure(1); clf; imshow(debug.idRegion); title(files(k).name);
    if isempty(digits)
        fprintf('No digits segmented for %s\n', files(k).name);
        continue;
    end
    prompt = sprintf('Enter the correct 14-digit ID for %s, or press Enter to skip: ', files(k).name);
    gt = input(prompt, 's');
    gt = normalizeDigits(gt);
    if numel(gt) ~= numel(digits)
        fprintf('Skipped: typed %d digits, segmented %d digits.\n', numel(gt), numel(digits));
        continue;
    end
    for i = 1:numel(digits)
        label = gt(i);
        outName = fullfile('dataset', label, sprintf('%s_%03d_%02d.png', erase(files(k).name,'.jpg'), count, i));
        imwrite(digits{i}, outName);
    end
    count = count + 1;
end
fprintf('Dataset creation finished.\n');
