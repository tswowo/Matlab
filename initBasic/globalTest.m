function f=globalTest(x,y)
global a b
f=x*a+y*b;
%%cmd:
%global a b
%a=1;
%b=2;
%globalText(2,3)