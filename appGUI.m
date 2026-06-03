function appGUI
%APPGUI Scenario evaluation GUI.

fig = uifigure('Name','Egyptian National ID OCR', 'Position',[100 100 1000 620]);
ax = uiaxes(fig, 'Position',[30 130 600 450]);
title(ax,'Input Image');
resultLabel = uilabel(fig, 'Position',[670 500 300 60], 'Text','Result: ', 'FontSize',20, 'FontWeight','bold');
methodLabel = uilabel(fig, 'Position',[670 460 300 40], 'Text','Method: ');
statusLabel = uilabel(fig, 'Position',[670 430 300 40], 'Text','Status: ');
logBox = uitextarea(fig, 'Position',[670 130 300 280], 'Editable','off');

uibutton(fig, 'Text','BROWSE single image', 'Position',[50 50 200 45], 'ButtonPushedFcn',@browseOne);
uibutton(fig, 'Text','BROWSE ALL SEEN cases', 'Position',[280 50 200 45], 'ButtonPushedFcn',@browseAll);
uibutton(fig, 'Text','ACQUIRE image from camera', 'Position',[510 50 220 45], 'ButtonPushedFcn',@cameraCapture);

    function showResult(img, r)
        imshow(img, 'Parent', ax);
        resultLabel.Text = ['Result: ', r.idNumber];
        methodLabel.Text = ['Method: ', r.method];
        statusLabel.Text = ['Status: ', r.status];
    end

    function browseOne(~,~)
        [file,path] = uigetfile({'*.jpg;*.jpeg;*.png;*.bmp','Images'});
        if isequal(file,0), return; end
        full = fullfile(path,file);
        [r,debug] = processNationalID(full, 'auto');
        showResult(debug.original, r);
        logBox.Value = {sprintf('%s -> %s', file, r.idNumber)};
    end

    function browseAll(~,~)
        folder = uigetdir(pwd, 'Select seen_cases folder');
        if isequal(folder,0), return; end
        files = [dir(fullfile(folder,'*.jpg')); dir(fullfile(folder,'*.png')); dir(fullfile(folder,'*.jpeg'))];
        lines = strings(numel(files),1);
        for k = 1:numel(files)
            full = fullfile(files(k).folder, files(k).name);
            [r,debug] = processNationalID(full, 'auto');
            lines(k) = sprintf('%s -> %s [%s]', files(k).name, r.idNumber, r.status);
            if k == 1
                showResult(debug.original, r);
            end
        end
        logBox.Value = cellstr(lines);
    end

    function cameraCapture(~,~)
        try
            cam = webcam;
            preview(cam);
            pause(2);
            img = snapshot(cam);
            closePreview(cam);
            clear cam;
        catch
            uialert(fig, 'Camera could not be opened. Install MATLAB webcam support package or use Browse.', 'Camera Error');
            return;
        end
        [r,debug] = processNationalID(img, 'auto');
        showResult(debug.original, r);
        logBox.Value = {sprintf('Camera image -> %s', r.idNumber)};
    end
end
