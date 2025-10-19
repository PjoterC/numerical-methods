% task2.m
% calculates the values of data error of y and displays them on a graph
f = @(x) ((log(x) ./ x.^(3/2)) - x.^5); 
error_f = @(x) ((-3*log(x)-10*x.^(13/2)+2) ./ (2*log(x) - 2*x.^(13/2)));

N = 500;
x = logspace(-2, 2, N); 

% Computing y values using double-precision representation
y = f(x);


% Computing y~ values using single-precision representation for x values
x_single = double(single(x)); 
y_error = f(x_single);

% Computing relative errors
relative_errors = abs((y_error - y) ./ y);

% Worst-case relative error
eps_single = eps('single')./2;
T_x = abs(error_f(x)); 
worst_case_error = T_x * eps_single;

% Plotting the graph
figure(1);
loglog(x, relative_errors, 'blue', x,  worst_case_error, 'red');
xlabel('x');
ylabel('Relative error of y');
title('Comparison of computed data errors with worst-case estimate');
legend('Computed Errors', 'Worst-case Estimate', 'Location', 'NorthEast');
grid on;
