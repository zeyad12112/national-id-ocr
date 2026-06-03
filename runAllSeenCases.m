clc; clear; close all;
files = dir(fullfile('seen_cases','*.jpg'));
results = strings(numel(files), 3);

for k = 1:numel(files)
    path = fullfile(files(k).folder, files(k).name);
    [r,~] = processNationalID(path, 'auto');
    results(k,:) = [string(files(k).name), string(r.idNumber), string(r.status)];
    fprintf('%s -> %s (%s)\n', files(k).name, r.idNumber, r.status);
end

T = array2table(results, 'VariableNames', {'Image','Detected_ID','Status'});
writetable(T, fullfile('results','seen_results.csv'));
disp(T);
