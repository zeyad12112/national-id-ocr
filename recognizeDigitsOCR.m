function idNumber = recognizeDigitsOCR(idRegion)
%RECOGNIZEDIGITSOCR OCR fallback and Arabic/Indic digit normalization.
% Requires Computer Vision Toolbox OCR support.

try
    big = imresize(idRegion, 4);
    results = ocr(big, 'TextLayout','Line');
    txt = results.Text;
catch
    idNumber = '';
    return;
end

idNumber = normalizeDigits(txt);
if numel(idNumber) > 14
    % Prefer any continuous 14-digit group.
    m = regexp(idNumber, '\d{14}', 'match');
    if ~isempty(m)
        idNumber = m{1};
    else
        idNumber = idNumber(1:14);
    end
end
end
