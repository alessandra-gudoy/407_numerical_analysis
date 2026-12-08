function [y] = TruncatedModidifedExp(x, N)

% TruncatedModidifedExp(x, N) : evaluate e^x using a truncated Taylor
%                               series
%                               Notes: a modified version of given myexp.m
%                                      combined with code from part 2c

% INPUTS:
%   x (real number)         : x at which to evaluate
%   N (nonnegative integer) : number of terms

% OUTPUT:
%   y (real number)  : approximation from Taylor series

oldsum = 0;
newsum = 1;

term = 1;
n = 0;

oldx = x;

% check if x is negative
if oldx < 0
    x = abs(x);         % use e^|x|
end

while n <= N && newsum ~= oldsum
    n = n + 1;

    term = term * x / n;

    oldsum = newsum;
    newsum = newsum + term;
end

y = newsum;

% check if x was supposed to be negative
% if yes, y = 1 / e^x
if oldx < 0
    y = 1 / y;
end