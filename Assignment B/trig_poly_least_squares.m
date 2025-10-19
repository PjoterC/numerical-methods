function [y_approx] = trig_poly_least_squares(x, y, K, mode)
     N = length(x); 
    M = 2 * K + 1; % 
    
    % Construct the design matrix
    phi = zeros(N, M);

    phi(:, 1) = 1;
    
    for k = 1:K
        phi(:,k+1) = cos(k*x);
        phi(:,k+K+1) = sin(k*x);
    end
   
    % Solve the least squares problem
    if(mode == 1) % mode 1
    p = (phi' * phi) \ (phi' * y);
    
    else % mode 0
        p = phi \ y;
    end
        
    y_approx = phi * p;

   
end
