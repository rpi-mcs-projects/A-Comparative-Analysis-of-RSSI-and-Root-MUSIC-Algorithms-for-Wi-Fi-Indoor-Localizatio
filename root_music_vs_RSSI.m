clear; clc; close all;

simulation_cases = {
    {'A', false};  % Model A, NLOS
    {'B', false};  % Model B, NLOS
    {'C', false};  % Model C, NLOS
    {'D', true};   % Model D, LOS
    {'D', false};  % Model D, NLOS
    {'E', true};   % Model E, LOS
    {'E', false};  % Model E, NLOS
    {'F', true};   % Model F, LOS
    {'F', false}   % Model F, NLOS
};
num_cases = length(simulation_cases);

h_rssi_est_fig = figure('Name', ['RSSI-based Distance Estimates ' ...
    'vs True Distance']); 
h_music_est_fig = figure('Name', ['Root-MUSIC Distance Estimates ' ...
    'vs True Distance']);


for case_idx = 1:num_cases

    model_id = simulation_cases{case_idx}{1};
    IS_LOS   = simulation_cases{case_idx}{2};   % LOS / LOS status
    
    switch upper(model_id)
        case 'A'
            model_delays = 0;
            powers_dB = 0;
            p_total_lin = 10.^(powers_dB/10);
            model_powers_lin = p_total_lin / sum(p_total_lin);


        case 'B'
            model_delays = [0, 10, 20, 30, 40, 50, 60, 70, 80]*1e-9;
            cluster1_powers_dB = [0, -5.4, -10.8, -16.2, -21.7];
            cluster2_powers_dB = [-3.2, -6.3, -9.4, -12.5, -15.6, -18.47, -21.8];
            p1 = zeros(1,9); p1(1:5) = 10.^(cluster1_powers_dB/10);
            p2 = zeros(1,9); p2(3:9) = 10.^(cluster2_powers_dB/10);
            p_total_lin = p1 + p2; model_powers_lin = p_total_lin / sum(p_total_lin);

        case 'C'
            model_delays = [0,10,20,30,40,50,60,70,80,90,110,140,170,200]*1e-9; 
            cluster1_powers_dB = [0, -2.1, -4.3, -6.5, -8.6, -10.8, -13.0, -15.2, -17.3, -19.5];
            cluster2_powers_dB = [-5.0, -7.2, -9.3, -11.5, -13.7, -15.8, -18.0, -20.2];
            p1 = zeros(1,14); p1(1:10) = 10.^(cluster1_powers_dB/10);
            p2 = zeros(1,14); p2(7:14) = 10.^(cluster2_powers_dB/10);
            p_total_lin = p1 + p2; model_powers_lin = p_total_lin / sum(p_total_lin); 

        case 'D'
            model_delays = [0,10,20,30,40,50,60,70,80,90,110,140,170,200,240,290,340,390]*1e-9; 
            cluster1_powers_dB = [0, -0.9, -1.7, -2.6, -3.5, -4.3, -5.2, -6.1, -6.9, -7.8, -9.0, -11.1, -13.7, -16.3, -19.3, -23.2];
            cluster2_powers_dB = [-6.6, -9.5, -12.1, -14.7, -17.4, -21.9, -25.5];
            cluster3_powers_dB = [-18.8, -23.2, -25.2, -26.7];
            p1 = zeros(1,18); p1(1:16) = 10.^(cluster1_powers_dB/10);
            p2 = zeros(1,18); p2(11:17) = 10.^(cluster2_powers_dB/10);
            p3 = zeros(1,18); p3(15:18) = 10.^(cluster3_powers_dB/10);
            p_total_lin = p1 + p2 + p3; model_powers_lin = p_total_lin / sum(p_total_lin);

        case 'E'
            model_delays = [0,10,20,30,50,80,110,140,180,230,280,330,380,430,490,560,640,730]*1e-9; 
            cluster1_powers_dB = [-2.6,-3.0,-3.5,-3.9,-4.5,-5.6,-6.9,-8.2,-9.8,-11.7,-13.9,-16.1,-18.3,-20.5,-22.9];
            cluster2_powers_dB = [-1.8,-3.2,-4.5,-5.8,-7.1,-9.9,-10.3,-14.3,-14.7,-18.7,-19.9,-22.4];
            cluster3_powers_dB = [-7.9,-9.6,-14.2,-13.8,-18.6,-18.1,-22.8];
            cluster4_powers_dB = [-20.6,-20.5,-20.7,-24.6];
            p1 = zeros(1,18); p1(1:15) = 10.^(cluster1_powers_dB/10);
            p2 = zeros(1,18); p2(5:16) = 10.^(cluster2_powers_dB/10);
            p3 = zeros(1,18); p3(9:15) = 10.^(cluster3_powers_dB/10);
            p4 = zeros(1,18); p4(15:18) = 10.^(cluster4_powers_dB/10);
            p_total_lin = p1 + p2 + p3 + p4; model_powers_lin = p_total_lin / sum(p_total_lin); 

        case 'F'
            model_delays = [0,10,20,30,50,80,110,140,180,230,280,330,400,490,600,730,880,1050]*1e-9; 
            cluster1_powers_dB = [-3.3,-3.6,-3.9,-4.2,-4.6,-5.3,-6.2,-7.1,-8.2,-9.5,-11.0,-12.5,-14.3,-16.7,-19.9];
            cluster2_powers_dB = [-1.8,-2.8,-3.5,-4.4,-5.3,-7.4,-7.0,-10.3,-10.4,-13.8,-15.7,-19.9];
            cluster3_powers_dB = [-5.7,-6.7,-10.4,-9.6,-14.1,-12.7,-18.5];
            cluster4_powers_dB = [-8.8,-13.3,-18.7];
            cluster5_powers_dB = [-12.9,-14.2];
            cluster6_powers_dB = [-16.3,-21.2];
            p1 = zeros(1,18); p1(1:15) = 10.^(cluster1_powers_dB/10);
            p2 = zeros(1,18); p2(5:16) = 10.^(cluster2_powers_dB/10);
            p3 = zeros(1,18); p3(9:15) = 10.^(cluster3_powers_dB/10);
            p4 = zeros(1,18); p4(13:15) = 10.^(cluster4_powers_dB/10);
            p5 = zeros(1,18); p5(15:16) = 10.^(cluster5_powers_dB/10);
            p6 = zeros(1,18); p6(17:18) = 10.^(cluster6_powers_dB/10);
            p_total_lin = p1 + p2 + p3 + p4 + p5 + p6; model_powers_lin = p_total_lin / sum(p_total_lin);

    end

    num_taps = length(model_delays); 
    M = 25;     % Model order

    % K-Factor
    switch upper(model_id)
        case {'A', 'B', 'C'}
            K_factor_dB = 0;
        case 'D'
            K_factor_dB = 3;
        case {'E', 'F'}
            K_factor_dB = 6;
        otherwise
            error('Invalid model_id.\n');
    end

    %% WLAN Parameters
    cfg.CarrierFrequency = 2.4e9;   % Carrier frequency
    cfg.Bandwidth = 20e6;           % Bandwidth
    cfg.NumSubcarriers = 64;        % Number of subcarriers
    % Subcarrier spacing
    cfg.SubcarrierSpacing = cfg.Bandwidth / cfg.NumSubcarriers;
    % Subcarrier indices
    subcarrier_idx = (-32:31).';
    % Subcarrier frequency
    f_k = cfg.CarrierFrequency + subcarrier_idx * cfg.SubcarrierSpacing;
    
    %% Path Loss Parameters
    Pr_d0 = -40;        % Received power at the reference distance
    d0 = 1;             % Reference distance
    noise_std = 5;      % Standard deviation of RSSI noise
    n_mean = 2.5;       % Path loss exponent
    SNR = 15; 
    c = 3e8;
    
    if IS_LOS && K_factor_dB
        K_factor_lin = 10^(K_factor_dB/10);
        K_factor_gain_dB = 10 * log10(K_factor_lin + 1);
        
        % Total power of the first tap
        P_1_total = model_powers_lin(1); 
        % Power of the NLOS component
        P_1_NLOS_scaled = P_1_total / (K_factor_lin + 1);
        % Power of the LOS component
        P_1_LOS_scaled = P_1_total * K_factor_lin / (K_factor_lin + 1);
        
        Pr_d0 = Pr_d0 + K_factor_gain_dB;   % Pr_d0 with K-factor gain
        shadowing_std = 1.5; % Shadowing standard deviation for LOS condition
        NLOS_delay = 0; % NLOS extra delay
        
        LOS_status = 'LOS';
    else
        K_factor_lin = 0; 
        shadowing_std = 3.0; % Shadowing standard deviation for NLOS condition
        NLOS_delay = 1*1e-9;
        LOS_status = 'NLOS';
    end
    
    %% Monte Carlo Simulation Setup
    N = 1000;   % Number of Monte Carlo iterations
    position_start = 0; % Start distance
    position_end = 5;   % End distance
    num_steps = 100;    % Number of distance steps
    True_LOS = linspace(position_start, position_end, num_steps);

    % Ideal RSSI
    ideal_rssi_dBm = zeros(1, num_steps);
    % Simulated RSSI
    simulated_rssi_dBm = zeros(N, num_steps);
    % RSSI estimated distance
    estimated_rssi_distance = zeros(N, num_steps);
    % Root-MUSIC estimated distance (average)
    estimated_root_music_distance = zeros(1, num_steps); 
    
    for i = 1:num_steps
        d_los = True_LOS(i);    % True distance

        % Ideal path loss model
        ideal_rssi_dBm(i) = Pr_d0 - 10 * n_mean * log10(d_los / d0);
        
        % Buffer for noisy CSI matrix
        H_noise_buffer = zeros(N, cfg.NumSubcarriers);
        
        for k = 1:N
  
            % CSI Generation
            fading_complex_NLOS = (randn(1, num_taps) + 1j*randn(1, num_taps)) / sqrt(2); 
            h_taps = zeros(1, num_taps);

            
            if IS_LOS && K_factor_lin > 0
                % Rician distribution for the first path
                h_taps(1) = sqrt(P_1_LOS_scaled) + sqrt(P_1_NLOS_scaled) * fading_complex_NLOS(1);
                % Rayleigh distribution for rest paths
                h_taps(2:end) = sqrt(model_powers_lin(2:end)) .* fading_complex_NLOS(2:end); 
            else          
                h_taps = sqrt(model_powers_lin) .* fading_complex_NLOS; 
            end

            % Instantaneous channel gain
            instaneous_channel_gain_lin = sum(abs(h_taps).^2); 
            instaneous_channel_gain_dB = 10 * log10(instaneous_channel_gain_lin);
    
            % RSSI-based distance estimation
            PL= 10 * n_mean * log10(d_los / d0);    % Path Loss
            shadowing = shadowing_std * randn();    % Shadowing
            
            RSSI_dBm = Pr_d0 - PL + instaneous_channel_gain_dB + shadowing + noise_std * randn();
            simulated_rssi_dBm(k, i) = RSSI_dBm;

            % Estimate distance
            estimated_rssi_distance(k, i) = d0 * 10^((Pr_d0 - RSSI_dBm) / (10 * n_mean));
            
            % CSI Frequency Response
            t_los = d_los / c;
            abs_delays = t_los + model_delays + NLOS_delay;
            phase_matrix = exp(-1j * 2*pi * f_k * abs_delays); 
            H = sum(h_taps .* phase_matrix, 2).'; 
            
            % Noise
            noise_power = 10^(-SNR/10) * mean(abs(H).^2);
            noise = sqrt(noise_power/2) * (randn(size(H)) + 1j*randn(size(H)));
            H_noise = H + noise; 
            H_noise_buffer(k, :) = H_noise;
        end
        % Root-MUSIC estimation
        tau_los_est = root_music(H_noise_buffer, cfg.Bandwidth, M);
        estimated_root_music_distance(i) = tau_los_est * c; 
    end
    
    %% Performance
    true_distance = repmat(True_LOS, N, 1);
    error_rssi = estimated_rssi_distance - true_distance;
    error_rssi_abs = abs(error_rssi(:));
    error_root_music = estimated_root_music_distance - true_distance;
    error_root_music_abs = abs(error_root_music(:));
    
    median_rssi = median(error_rssi_abs);
    P90_rssi = prctile(error_rssi_abs, 90);
    
    median_root_music = median(error_root_music_abs);
    P90_music = prctile(error_root_music_abs, 90);
    
    sub_title = sprintf('Model %s, %s, M=%d', model_id, LOS_status, M);
    fprintf('\n%s \n', sub_title);
    fprintf('Metric         RSSI-based (m)      Root-MUSIC (m)\n\n');
    fprintf('P90 Error      %.3f                %.3f\n', P90_rssi, P90_music);
    fprintf('Median Error   %.3f                %.3f\n', median_rssi, median_root_music);
    fprintf('\n\n');

    median_rssi_est = median(estimated_rssi_distance, 1);
    %% Plots
    
    % RSSI estimation
    figure(h_rssi_est_fig);
    subplot(3, 3, case_idx);
    hold on;
    plot(True_LOS, True_LOS, 'k-', 'LineWidth', 1.5, 'DisplayName', 'True Distance'); 
    plot(True_LOS, median_rssi_est, 'b-', 'LineWidth', 1.5, 'DisplayName', 'RSSI Estimate Median');
    xlabel('True Distance (m)'); 
    ylabel('Estimated Distance (m)');
    title(sub_title, 'FontSize', 8);
    legend('Location', 'southeast', 'FontSize', 7);
    xlim([0, 5]); ylim([0, 7]);
    grid on; hold off;

    % Root-MUSIC estimation
    figure(h_music_est_fig);
    subplot(3, 3, case_idx);
    hold on;
    plot(True_LOS, True_LOS, 'k-', 'LineWidth', 1.5, 'DisplayName', 'True Distance'); 
    plot(True_LOS, estimated_root_music_distance, 'r-', 'LineWidth', 1.5, 'DisplayName', 'Root-MUSIC Estimate');
    xlabel('True Distance (m)'); 
    ylabel('Estimated Distance (m)');
    title(sub_title, 'FontSize', 8);
    legend('Location', 'southeast', 'FontSize', 7); 
    xlim([0, 5]); ylim([0, 7]);
    grid on; hold off;
    
end
