% task4A.m
% calculates the values of relative error of y for algorithm A1 and displays them on a graph
f = @(x) ((log(x) ./ x.^(3/2)) - x.^5);
N = 500;
x = logspace(-2, 2, N); 

y = f(x);
eps_single = eps('single')./2;

% Algorithm K1
k1max_error_f = @(x) (abs( 3*log(x) ./ ( log(x)-x.^(13/2) ) ) + abs( -x.^(13/2) ./ (log(x)-x.^(13/2) )) + 1);
k1v1 = single(double(log(x)));
k1v2 = single(double(x.^(3/2)));
k1v3 = single(double(k1v1./k1v2));
k1v4 = single(double(x.^5));
yk1 = single(double(k1v3-k1v4));
Tk1_x = k1max_error_f(x); 
k1relative_errors = abs((yk1 - y) ./ y);

k1worst_case_error = Tk1_x * eps_single;

% Plotting the graph
figure(2);
loglog(x, k1relative_errors, 'blue', x,  k1worst_case_error, 'red');
xlabel('x');
ylabel('Relative error of y');
title('Comparison of computed rounding errors with worst-case estimate for algorithm A1');
legend('Computed Errors', 'Worst-case Estimate', 'Location', 'NorthEast');
grid on;

