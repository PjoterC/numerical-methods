N = 100;


x_max = [0.5, 1, 1.5];

K = [2, 4, 6];


for h = 1:length(x_max)
    x = linspace(-x_max(h), x_max(h), N)';
    y = f6(x);
    figure;
    
    plot(x, y, 'blue', 'DisplayName', 'Actual values of f(x)');
    
    
for g = 1:length(K)
    
    
    hold on;
    y_approx = trig_poly_least_squares(x, y, K(g), 1);
    plot(x, y_approx, '--', 'DisplayName', ['Approximated for K =' num2str(K(g))]);
    set(gca, 'FontName', 'Cambria Math');
    xlabel("{\itx}", 'FontName','Cambria Math', 'FontWeight', 'bold');
    ylabel("{\ity}", 'FontName','Cambria Math', 'FontWeight', 'bold');
    
    legend('show');
end
end


