% 读取 Excel 文件
T = readtable('2_2.xlsx');

% 查看数据基本信息
disp('数据基本信息：');
summary(T);

% 假设数据集中有两列 'col1' 和 'col2' 需要进行交叉分析
% 请将 'col1' 和 'col2' 替换为实际参与分析的列名
col1Data = T.area;
col2Data = T.situation;

uniqueCol1 = unique(col1Data);
uniqueCol2 = unique(col2Data);

numCol1 = length(uniqueCol1);
numCol2 = length(uniqueCol2);

% 初始化列联表
contingencyTable = zeros(numCol1, numCol2);

for i = 1:numCol1
    for j = 1:numCol2
        % 统计同时满足条件的数量
        contingencyTable(i, j) = sum(strcmp(col1Data, uniqueCol1(i)) & strcmp(col2Data, uniqueCol2(j)));
    end
end

disp('交叉分析列联表：');
disp(contingencyTable);