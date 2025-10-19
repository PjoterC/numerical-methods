% main.m
% runs all task programs and displays all worst-case estimates of errors

%Task 2
task2;
worst_data_error = worst_case_error;

% Task 4 - algorithm A1
task4A;
worst_K1_Error = k1worst_case_error;

% Task 4 - algorithm A2
task4B;
worst_K2_Error = k2worst_case_error;

% Task 5 - plotting the graph
N = 500;
x = logspace(-2, 2, N); 
figure(4);
loglog(x, worst_data_error, 'blue', x,  worst_K1_Error, 'red', x, worst_K2_Error, 'green');
xlabel('x');
title('Comparison of worst-case estimates of errors');
legend('Data errors', 'KA1(x) rounding errors','KA2(x) rounding errors', 'Location', 'NorthEast');
grid on;