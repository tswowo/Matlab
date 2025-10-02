%%for 循环遍历=表达式1:表达式2:表达式3  初值:步长(默认为1):终值 左闭右闭区间
%	循环体语句
%end
for i=-1:2:1
    i;
end

%%while 条件 
%   循环体语句
%end

i=2;
while i<=10
    i;
    i=i+3;
end

%%if 条件1
%       语句组1
%elseif 条件2
%       语句组2
%else
%       语句组3
%end

if 0
    a=1;
elseif 1
    b=2;
end

%%switch 表达式
%   case 表达式1
%       语句1
%   case 表达式n
%       语句n
%   otherwise
%       语句n+1
%end

a=1;
switch a%注意这里的case只会触发最前面的那个
    case a==0
        a=1;
    case a<2
        a=2;
end

%%流程控制语句
%break 跳出这一层循环 continue 进行本层的下一次循环
%return 停止被调函数，返回到调用函数
%pause 暂停直至任意键
%pause(n)暂停n秒
%pause on/off 允许/禁止之后的程序暂停
a=1;
pause
pause off
a=2;
pause
a=3;
pause on
pause
a=4;
%%这样是先执行1，关闭pause，执行23而忽略pause，打开pause，进行pause，执行4