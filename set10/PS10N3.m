clear;
clc;

% ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ start 3a ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ %

n1 = 12;
n2 = 50;


nump = 100;                      % number of points evenly spaced for [-100, 100]
x = linspace(-100, 100, nump);

% initialize values
myY_n12 = zeros(nump, 1);         % y-values using 12 terms
myY_n50 = zeros(nump, 1);         % y-values using 50 terms

mlY = exp(x)';                    % built-in Matlab function

absErr_n12 = zeros(nump, 1);
absErr_n50 = zeros(nump, 1);

relErr_n12 = zeros(nump, 1);
relErr_n50 = zeros(nump, 1);


% get y-values for n = 12
for i = 1:nump
    myY_n12(i) = TruncatedModidifedExp(x(i), n1);
end

% get y-values for n = 50
for i = 1:nump
    myY_n50(i) = TruncatedModidifedExp(x(i), n2);
end

% calculate absolute and relative errors
absErr_n12 = abs(myY_n12 - mlY);
absErr_n50 = abs(myY_n50 - mlY);

relErr_n12 = absErr_n12 ./ abs(mlY);
relErr_n50 = absErr_n50 ./ abs(mlY);

figure(1);

relative12 = semilogy(x, relErr_n12, "m-");

xlabel("x");
ylabel("Relative Errors");
title("Relative error vs x (n = 12)");

figure(2);

relative50 = semilogy(x, relErr_n50, "b-");

xlabel("x");
ylabel("Relative Errors");
title("Relative error vs x (n = 50)");