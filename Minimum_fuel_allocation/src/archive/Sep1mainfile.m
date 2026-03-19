clc; clear; close all;

%% === INPUT PARAMETERS ===

%IC = [-2609.81,54.676; 1768.64,30.106; 996.061,-22.228; 0,20; 2000,0; 4000,-30]%---CORRECT RESULT X =[2000,10]
IC = [-3376.3,73.002; 299.312,60.102; -1201.54,20.212; 0,40; 2000,0; 3000,-20]%---CORRECT RESULT X=[3118,29]
%IC = [0, 0; 40, 64; -500, 8; -100, 10; 600, 30; 2900, 10];%--correct result X=[3118,29]
tf = 100;
tolerance = 1e-7;
numAgents = size(IC, 1);
numCases = 18;

% === GENERATE ALL TRIPLETS ===
triplet_inds = nchoosek(1:numAgents, 3);
numTriplets = size(triplet_inds, 1);

% === INITIALIZE STORAGE ===
beta_matrix = nan(numCases, numTriplets);        % 18 x 20
sw_matrix = nan(numTriplets * numCases, 12);
xc_yc_matrix = nan(numTriplets * numCases, 2);

% === MAIN PROCESS LOOP ===
for tripIdx = 1:numTriplets
    idxs = triplet_inds(tripIdx, :);
    IC_trip = IC(idxs, :);
    for c = 1:numCases
        fname = sprintf('case_%d', c);
        x110 = IC_trip(1, 1); x120 = IC_trip(1, 2);
        x210 = IC_trip(2, 1); x220 = IC_trip(2, 2);
        x310 = IC_trip(3, 1); x320 = IC_trip(3, 2);
        try
            [xc, yc, beta_min, ...
                swa1_1p, swa1_2p, swa1_1m, swa1_2m, ...
                swa2_1p, swa2_2p, swa2_1m, swa2_2m, ...
                swa3_1p, swa3_2p, swa3_1m, swa3_2m] = ...
                feval(fname, x110, x120, x210, x220, x310, x320, tf);

            idx = (tripIdx - 1) * numCases + c;  % keep for sw/xc_yc
            beta_matrix(c, tripIdx) = beta_min;  % write by (row=case, col=triplet)

            sw_matrix(idx, :) = [swa1_1p, swa1_2p, swa1_1m, swa1_2m, ...
                swa2_1p, swa2_2p, swa2_1m, swa2_2m, ...
                swa3_1p, swa3_2p, swa3_1m, swa3_2m];
            xc_yc_matrix(idx, :) = [xc, yc];
        catch ME
            warning('Error in %s, triplet %d, case %d: %s', fname, tripIdx, c, ME.message);
        end
    end
end

%% === RESHAPE MATRICES INTO (cases x triplets) ===
beta_matrix_reshaped = reshape(beta_matrix, numCases, numTriplets);
sw_matrix_reshaped = reshape(sw_matrix, numCases, numTriplets, 12);

%% === VALIDITY CHECKS ===
valid_mask = false(numCases, numTriplets);
for tripIdx = 1:numTriplets
    for c = 1:numCases
        beta_val = beta_matrix_reshaped(c, tripIdx);
        
        if ~isreal(beta_val) || beta_val <= 0 || isnan(beta_val)
            continue;  % invalid beta, skip
        end
        
        sw = squeeze(sw_matrix_reshaped(c, tripIdx, :));
        
        cond_fun = @(s_start, s_end, beta) ...
            abs(tf - s_end + s_start - beta) < tolerance && ...
            s_start > 0 && s_start <= s_end && s_end < tf;
        
        conds = zeros(6, 1);
        conds(1) = cond_fun(sw(1), sw(2), beta_val);
        conds(2) = cond_fun(sw(3), sw(4), beta_val);
        conds(3) = cond_fun(sw(5), sw(6), beta_val);
        conds(4) = cond_fun(sw(7), sw(8), beta_val);
        conds(5) = cond_fun(sw(9), sw(10), beta_val);
        conds(6) = cond_fun(sw(11), sw(12), beta_val);
        
        valid_agent1 = conds(1) || conds(2);
        valid_agent2 = conds(3) || conds(4);
        valid_agent3 = conds(5) || conds(6);
        
        if valid_agent1 && valid_agent2 && valid_agent3
            valid_mask(c, tripIdx) = true;
        end
    end
end

%% === REPLACE INVALID BETAS WITH NaN ===
beta_matrix_reshaped(~valid_mask) = NaN;

%% === COMPUTE MINIMUM BETAS PER TRIPLET ===
min_beta_per_triplet = min(beta_matrix_reshaped, [], 1, 'omitnan'); % 1 x numTriplets vector

fprintf('Minimum beta per triplet:\n');
disp(min_beta_per_triplet);

%% === CREATE MATRIX FOR MEAN SW1 (start) AND SW2 (end) ===
sw1_sw2_matrix = nan(numCases, numTriplets, 2);
valid_mask = ~isnan(beta_matrix_reshaped);

for tripIdx = 1:numTriplets
    for c = 1:numCases
        if valid_mask(c, tripIdx)
            sw = squeeze(sw_matrix_reshaped(c, tripIdx, :));
            sw1_vals = sw(1:2:end);  % start times (odd indices)
            sw2_vals = sw(2:2:end);  % end times (even indices)
            sw1_sw2_matrix(c, tripIdx, 1) = mean(sw1_vals);
            sw1_sw2_matrix(c, tripIdx, 2) = mean(sw2_vals);
        end
    end
end

%% === FIND MAXIMUM OF THE MINIMUM BETAS AND CORRESPONDING SWITCHING TIMES AND STATES ===
[max_of_min_beta, idx_max] = max(min_beta_per_triplet);

[~, min_case_idx] = min(beta_matrix_reshaped(:, idx_max), [], 'omitnan');
sw_for_max_min_beta = squeeze(sw_matrix_reshaped(min_case_idx, idx_max, :));

xc_yc_matrix_reshaped = reshape(xc_yc_matrix, numCases, numTriplets, 2);
states_for_max_min_beta = squeeze(xc_yc_matrix_reshaped(min_case_idx, idx_max, :));

fprintf('Maximum of minimum beta: %.6f found in triplet %d, case %d\n', max_of_min_beta, idx_max, min_case_idx);
fprintf('Corresponding switching times (12 values):\n');
disp(sw_for_max_min_beta');
fprintf('Corresponding [xc, yc] states:\n');
disp(states_for_max_min_beta');


% Find the triplet and case with max_of_min_beta
[max_of_min_beta, idx_triplet] = max(min_beta_per_triplet);
beta_column = beta_matrix_reshaped(:,idx_triplet);

% Find the case index for the min beta in that triplet
[min_beta_val, idx_case] = min(beta_column, [], 'omitnan')

% If case 7~18, check equations for all agents
if idx_case >= 7 && idx_case <= 18
    is_valid = true;
    % Get consensus point
    xc = xc_yc_matrix_reshaped(idx_case, idx_triplet, 1);
    tf = 100; % tf
    IC_trip = IC(triplet_inds(idx_triplet,:), :);
    sw_case = squeeze(sw_matrix_reshaped(idx_case, idx_triplet, :));
    tolerance = 1e-10;

    for j = 1:3
        xi0 = IC_trip(j,1);
        x_dot_i0 = IC_trip(j,2);
        t2s2 = sw_case(4*j-2); % End time of pair 1
        t2s4 = sw_case(4*j);   % End time of pair 2
        eq1 = abs(xc - xi0 - x_dot_i0*tf + t2s2*tf - (t2s2^2)/2 - (tf^2)/2) < tolerance;
        eq2 = abs(xc - xi0 - x_dot_i0*tf - t2s4*tf + (t2s4^2)/2 + (tf^2)/2) < tolerance;
        if ~(eq1 || eq2)
            is_valid = false;
            break;
        end
    end

    if ~is_valid
        % Reselect: Pick maximum beta from cases 1:6 for this triplet
        [max_beta_1_6, idx_case_1_6] = max(beta_column(1:6));
        idx_case = idx_case_1_6;
        max_of_min_beta = max_beta_1_6; % This is now NOT a min(beta), but max among 1~6
    end
end

% Now, use idx_triplet and idx_case for switching times and state output
sw_for_max_min_beta = squeeze(sw_matrix_reshaped(idx_case, idx_triplet, :));
states_for_max_min_beta = squeeze(xc_yc_matrix_reshaped(idx_case, idx_triplet, :));

fprintf('Best beta is %.6f for triplet %d, case %d\n', max_of_min_beta, idx_triplet, idx_case);
fprintf('Switching times:\n'); disp(sw_for_max_min_beta');
fprintf('Consensus state:\n'); disp(states_for_max_min_beta');