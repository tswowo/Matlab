% 读取 Excel 文件，假设数据在第一个工作表中
[~, ~, rawData] = xlsread('1_1.xlsx', 1);

% 提取性别列数据，从第二行开始（第一行一般为表头）到最后一行，第一列
genderData = rawData(2:end, 1);
% 提取年龄列数据，从第二行开始到最后一行，第二列
ageData = rawData(2:end, 2);

% 对性别进行频数统计
uniqueGenders = unique(genderData);
genderCounts = zeros(size(uniqueGenders));
for i = 1:length(uniqueGenders)
    genderCounts(i) = sum(strcmp(genderData, uniqueGenders(i)));
end

% 对年龄进行频数统计
uniqueAges = unique(ageData);
ageCounts = zeros(size(uniqueAges));
for i = 1:length(uniqueAges)
    ageCounts(i) = sum(strcmp(ageData, uniqueAges(i)));
end

% 显示性别频数统计结果
fprintf('性别频数统计：\n');
for i = 1:length(uniqueGenders)
    fprintf('%s\t%d\n', char(uniqueGenders(i)), genderCounts(i));
end

% 显示年龄频数统计结果
fprintf('年龄频数统计：\n');
for i = 1:length(uniqueAges)
    fprintf('%s\t%d\n', char(uniqueAges(i)), ageCounts(i));
end