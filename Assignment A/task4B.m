% task4B.m
% calculates the values of relative error of y for algorithm A2 and displays them on a graph
f = @(x) ((log(x) ./ x.^(3/2)) - x.^5);
N = 500;
x = logspace(-2, 2, N); 

y = f(x);
eps_single = eps('single')./2;

% Algorithm K2
k2max_error_f = @(x) (abs((log(x)) ./ (log(x)-x.^(13/2))) + abs(-x.^(13/2) ./ (log(x)-x.^(13/2))) + 3);
k2v1 = single(double(log(x)));
k2v2 = single(double(x.^(13/2)));
k2v3 = single(double(k2v1-k2v2));
k2v4 = single(double(x.^(3/2)));
yk2 = single(double(k2v3./k2v4));
Tk2_x = k2max_error_f(x); 
k2relative_errors = abs((yk2-y) ./ y);

k2worst_case_error = Tk2_x * eps_single;

% Plotting the graph
figure(3);
loglog(x, k2relative_errors, 'blue', x,  k2worst_case_error, 'red');
xlabel('x');
ylabel('Relative error of y');
title('Comparison of computed rounding errors with worst-case estimate for algorithm A2');
legend('Computed Errors', 'Worst-case Estimate', 'Location', 'NorthEast');
grid on;

