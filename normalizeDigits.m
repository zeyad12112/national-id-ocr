function out = normalizeDigits(txt)
%NORMALIZEDIGITS Convert Arabic/Indic digits to English digits and keep only 0-9.

s = char(txt);
arabicIndic = '٠١٢٣٤٥٦٧٨٩';
extArabicIndic = '۰۱۲۳۴۵۶۷۸۹';
out = '';
for i = 1:numel(s)
    c = s(i);
    idx = find(arabicIndic == c, 1);
    if ~isempty(idx)
        out(end+1) = char('0' + idx - 1); %#ok<AGROW>
        continue;
    end
    idx = find(extArabicIndic == c, 1);
    if ~isempty(idx)
        out(end+1) = char('0' + idx - 1); %#ok<AGROW>
        continue;
    end
    if c >= '0' && c <= '9'
        out(end+1) = c; %#ok<AGROW>
    end
end
end
