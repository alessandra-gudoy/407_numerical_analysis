clear;
clc;

% ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ start 2a ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ %


nump = 100;                % number of points evenly spaced for [-20, 20]

x = linspace(-20, 20, nump);

myY = zeros(nump, 1);       % initialize y-values
nTerms = zeros(nump, 1);

absError = zeros(nump, 1);
relError = zeros(nump, 1);

% get approximations for each x-value
for i=1:nump
    [myY(i), nTerms(i)] = myexp(x(i));
end

mlY = exp(x)';               % built-in Matlab function

absError = abs(myY - mlY);
relError = absError ./ abs(mlY);


figure(1);
absoluteErr_semi = semilogy(x, absError, "m-");     % plot absolute errors

xlabel("x \in [-20, 20]");
ylabel("Absolute error");
title("Absolute error vs x");


figure(2);
relativeErr_semi = semilogy(x, relError, "b-");     % plot relative errors

xlabel("x \in [-20, 20]");
ylabel("Relative error");
title("Relative error vs x");


% ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ start 2c ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ %

modifiedY = zeros(nump, 1);       % initialize y-values

absError_c = zeros(nump, 1);
relError_c = zeros(nump, 1);

% get approximations for each x-value
for i=1:nump
    [modifiedY(i), tmp] = modifiedmyexp(x(i));
end

absError_c = abs(modifiedY - mlY);
relError_c = absError_c ./ abs(mlY);

figure(3);
absError_csemi = semilogy(x, relError_c);

xlabel("x \in [-20, 20]");
ylabel("Relative error");
title("Relative error vs x");