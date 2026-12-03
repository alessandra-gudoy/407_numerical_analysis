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
tiledlayout(1,2);

% matrix of all log values
nexttile;
mloglog = [ log(Nvals)' (log(approximations_b)) (log(approximations_c))];

% plot loglog
plot(mloglog(:, 1), mloglog(:, 2), "-", mloglog(:, 1), mloglog(:, 3), "-");

xlabel("log of number of terms in truncated sum");
ylabel("log of \pi approximations");
title("Approximations vs. Number of terms (loglog)");

leg = legend("part (b) approximations", "part (c) approximations");
leg.FontSize = 14;


% plot semilog (only log )

%% fix this: log the nvalues
nexttile;
plot(mloglog(:, 1), approximations_b', "-", mloglog(:, 1), approximations_c', "-");

xlabel("Number of terms in truncated sum");
ylabel("log of \pi approximations");
title("Approximations vs. Number of terms (semilog)");

leg = legend("part (b) approximations", "part (c) approximations");
leg.FontSize = 14;
