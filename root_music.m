function tau_los = root_music(H_noise_matrix, bandwidth, model_order)

    [N_obs, N_sc] = size(H_noise_matrix); 
    % N_obs x N_sc matrix (Monte-Carlo observations × subcarriers)

    % Averaged Covariance Matrix
    R_avg = zeros(N_sc, N_sc);
    for obs_idx = 1:N_obs
        H = H_noise_matrix(obs_idx, :).';       % Current CSI vector
        R_obs = H * H';
        R_avg = R_avg + R_obs;
    end
    R = R_avg / N_obs;

    % EVD
    [U, D] = eig(R);
    eigenvalues = diag(D);
    
    % Sort eigenvalues in descending order
    [~, sort_idx] = sort(eigenvalues, 'descend');
    U = U(:, sort_idx);
    
    M = model_order;                            % Number of signal paths
    N_noise = N_sc - M;                         % Number of noise subspace
    
    % Fallback if model order invalid
    if N_noise <= 0 || M == 0
        H_mean = mean(H_noise_matrix, 1).';     % Mean CSI across observations
        cir = ifft(H_mean);                     % IFFT to get CIR
        [~, peak_index] = max(abs(cir));        % Index of maximum amplitude
        delta_tau = 1 / bandwidth;              % Delay resolution
        tau_los = (peak_index - 1) * delta_tau; % LOS delay estimate
        fprintf('Error: Invalid model order, IFFT fallback \n');
        return;
    end
    
    % Noise Subspace
    Un = U(:, M+1:end);                         % Noise subspace
    B = Un * Un';                               % Projection matrix
    
    % Polynomial coefficients
    N_poly = 2 * N_sc - 1;                      % Polynomial order
    c = zeros(N_poly, 1);       

    for m = -(N_sc - 1):(N_sc - 1)
        sum_val = 0;
        for i = 1:N_sc
            j = i + m;
            if j >= 1 && j <= N_sc
                sum_val = sum_val + B(i, j);
            end
        end
        c(m + N_sc) = sum_val;                  % Coefficients
    end
    
    % 'roots' function expects coefficients for powers from high to low.
    poly_coeffs = zeros(N_poly, 1);
    for m = 1:N_poly
        poly_coeffs(m) = c(N_poly - m + 1);
    end
    
    roots_z = roots(poly_coeffs);               % Find roots

    % Select roots close to the unit circle
    epsilon = 0.1;                              % Tolerance for unit circle
    % Roots near unit circle
    valid_roots = roots_z(abs(abs(roots_z) - 1) < epsilon);
    % Sort by closeness to unit circle
    [~, sorted_indices] = sort(abs(abs(valid_roots) - 1));    

    num_valid_roots = length(valid_roots);
    if M > num_valid_roots
        warning(['Error: Model order M (%d) is greater than the number ' ...
            'of valid roots found (%d). Reducing M to the number of ' ...
            'valid roots.'], M, num_valid_roots);
        M_actual = num_valid_roots;
    else
        M_actual = M;
    end
    
    % Final roots
    final_roots = valid_roots(sorted_indices(1:M_actual));
    
    % Delay estimates
    delta_f = bandwidth / N_sc;                 % Subcarrier spacing
    tau_estimates = -angle(final_roots) / (2 * pi * delta_f);
    positive_taus = tau_estimates(tau_estimates >= 0);

    if isempty(positive_taus)
         H_mean = mean(H_noise_matrix, 1).';
         cir = ifft(H_mean);
         [~, peak_index] = max(abs(cir));
         delta_tau = 1 / bandwidth;
         tau_los = (peak_index - 1) * delta_tau;
         fprintf('Error: No positive taus from Root-MUSIC, IFFT fallback\n');
    else
        tau_los = min(positive_taus);           % Minimum positive delay
    end
end