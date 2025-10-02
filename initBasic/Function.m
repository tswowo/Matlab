function main()%%一般将函数文件里一定要有与文件同名函数就可以，不一定要有main
    a=3;
    [a,b]=firstFunction(1,2);
    secondFunction(1);
    s='(x+y)^2';
    f1=inline(s);%%字符串形式的函数表达式可以通过inline函数转化成内联函数
    f1(1,2);
    
    f2=@(x) x.^2;%%匿名函数句柄变量=@(匿名函数输入参数)匿名函数表达式
    f2([1,2,3,4,5])
end

function [outputArg1,outputArg2] = firstFunction(inputArg1,inputArg2)%%文件名一般与主函数名相同
%UNTITLED 此处显示有关此函数的摘要
%   此处显示详细说明
outputArg1 = inputArg1;
outputArg2 = inputArg2;
end

function return1 = secondFunction(in1)%%子函数1
    return1=thirdFunction(in1);
end

function return2 = thirdFunction(in1)%%子函数2
    return2=in1+1;
end

