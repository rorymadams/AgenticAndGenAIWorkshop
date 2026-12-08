function str = formatNumbersAsStrings(num)
num = round(num);
str = string(num);
str = regexprep(str,"[0-9](?=(?:[0-9]{3})+(?![0-9]))","$&,");
end