% modifiedmyexp.m -- function for computing y=exp(x) using a Taylor series
%                    modified given myexp() so that e^-x is calculated
%                    using e^x

function [y, Nterms] = modifiedmyexp(x)
oldsum = 0;
newsum = 1;
term = 1;
n = 0;

oldx = x;

% check if x is negative
if oldx < 0
    x = abs(x);         % use e^|x|
end

while newsum~=oldsum
    n = n+1;

    term = term*x/n;

    oldsum = newsum;
    newsum = newsum + term;
end

Nterms = n + 1;
y = newsum;

% check if x was supposed to be negative
% if yes, y = 1 / e^x
if oldx < 0
    y = 1 / y;
end