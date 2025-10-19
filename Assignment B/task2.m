N = 100;
x_max = [0.5, 1, 1.5, 2, 2.5];

K = [4, 6, 8, 10, 12, 14, 16];
e = zeros(length(x_max), length(K));
for h = 1:length(x_max)
    x = linspace(-x_max(h), x_max(h), N)';
    y = f6(x);
for g = 1:length(K)
    y_approx = trig_poly_least_squares(x, y, K(g), 1);

    e(h, g) = max(abs(y_approx - y));
end
end

figure;
hold on;
for z = 1:length(x_max)
plot(K, e(z, :), 'DisplayName', ['x_{max} = ' num2str(x_max(z))]);
end

yscale("log");
legend("show");
set(gca, 'FontName', 'Cambria Math');
xlabel("{\itK}", 'FontName','Cambria Math', 'FontWeight', 'bold');
ylabel("{\itMaximum approximated error}", 'FontName','Aptos', 'FontWeight', 'bold');
