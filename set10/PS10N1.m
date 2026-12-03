clear;
clc;

% use Arctan() to approximate pi

PI = 3.141592653589793;

Nvals = 2 .^ [1:10];                         % N = 2, 4, 8, ..., 1024
N = length(Nvals);

% ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ start 1b ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ %

approximations_b = zeros(N, 1);    % results using x = 1
b_errors = zeros(N, 1);

for i = 1 : N
    approximations_b(i) = Arctan(1, Nvals(i));
end


approximations_b = 4 * approximations_b;        % get pi
b_errors = abs(PI - approximations_b);


n1pb = table(Nvals', approximations_b, b_errors, 'VariableNames', {'N', 'Approximation of pi: y_N', 'Absolute Error: |pi - y_N|'})

% ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ start 1c ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ %

approximations_c = zeros(N, 1);
c_errors = zeros(N, 1);

for j = 1: N
    approximations_c(j) = Arctan(1 / sqrt(3), Nvals(j));
end

approximations_c = 6 * approximations_c;
c_errors = abs(PI - approximations_c);

n1pc = table(Nvals', approximations_c, c_errors, 'VariableNames', {'N', 'Approximation of pi: y_N', 'Absolute Error: |pi - y_N|'})

% ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ start 1d ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ %

% matrix of all log values
figure(1);
hold on;
mloglog = [ log(Nvals)' (log(approximations_b)) (log(approximations_c))];

% plot loglog
b = plot(mloglog(:, 1), mloglog(:, 2), "m-");       % b approximations
c = plot(mloglog(:, 1), mloglog(:, 3), "b-");       % c approximations
p = yline(log(PI), "r--");                          % log(PI)

xlabel("log of number of terms in truncated sum");
ylabel("log of \pi approximations");
title("Approximations vs. Number of terms (loglog)");

leg = legend([b, c, p] ,"part (b) approximations", "part (c) approximations", "log(\pi)");
leg.FontSize = 14;
hold off;

% plot semilog (only log approximations)
figure(2);
hold on;
bsem = plot(Nvals', mloglog(:, 2), "m-");           % b approximations
csem = plot(Nvals', mloglog(:, 3), "b-");           % c approximations
p = yline(log(PI), "r--");                          % log(PI)

xlabel("Number of terms in truncated sum");
ylabel("log of \pi approximations");
title("Approximations vs. Number of terms (semilog)");

leg = legend([bsem, csem, p] ,"part (b) approximations", "part (c) approximations", "log(\pi)");
leg.FontSize = 14;
hold off;