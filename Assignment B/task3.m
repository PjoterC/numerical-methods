R = 100;
N = 100;


x_max = [0.1, 0.5, 0.8, 0.9, 1];
variance_values = logspace(-30, -2, 20);
K = 4;

max_errors = zeros(length(variance_values), length(x_max));

for i = 1:length(x_max)
    x = linspace(-x_max(i), x_max(i), N)';
    for j = 1:length(variance_values)

        errors = zeros(1, R);
        
        for r = 1:R

           delta_y = sqrt(variance_values(j)) .* randn(1, N);
           
            y = f6(x);
            
            y_approx = trig_poly_least_squares(x, y, K, 1);

            errors(r) = max(abs(y_approx - (y + delta_y')));
        end        
        e = sqrt((1/R) * sum(errors.^2, 'all'));          
        max_errors(j, i) = e;      
    end
end

figure;
loglog(variance_values, max_errors);
legend(cellstr(num2str(x_max(:), 'x_{max} = %0.2f')));
xlabel("{\itVariance}", 'FontName','Aptos', 'FontWeight', 'bold');
ylabel("{\itMaximum approximated error}", 'FontName','Aptos', 'FontWeight', 'bold');
