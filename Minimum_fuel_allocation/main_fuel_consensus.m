clc; clear; close all;

%% === INPUT PARAMETERS ===

%IC = [-2609.81,54.676; 1768.64,30.106; 996.061,-22.228; 0,20; 2000,0; 4000,-30]%---CORRECT RESULT X =[2000,10]
%IC = [-3376.3,73.002; 299.312,60.102; -1201.54,20.212; 0,40; 2000,0; 3000,-20]%---CORRECT RESULT X=[3118,29]
IC = [0, 0; 40, 64; -500, 8; -100, 10; 600, 30; 2900, 10];%--correct result X=[3118,29]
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



%% Code for Remaining Agents %%
all_agent_idx = 1:size(IC,1);
best_triplet_agents = triplet_inds(idx_triplet, :);
remaining_idx = setdiff(all_agent_idx, best_triplet_agents);
remaining_agents = IC(remaining_idx, :);

% Initialize storage for new betas, switching times, and arcs
new_beta_vector = [];
arc_values = cell(length(remaining_idx), 3); % For each agent, 3 arc segments
switching_times_agents = nan(length(remaining_idx), 2);

syms beta_1 real;
for i = 1:length(remaining_idx)
    xi0 = remaining_agents(i, 1);
    xdot_i0 = remaining_agents(i, 2);
    
    % Define the two equations
    eqn_1 = states_for_max_min_beta(1) - xi0 - states_for_max_min_beta(2)*tf + ...
            (states_for_max_min_beta(2) + beta_1 - xdot_i0)^2/8 + ...
            (states_for_max_min_beta(2) - beta_1 - xdot_i0 + 2*tf)^2/8 - tf^2/2 == 0;
    eqn_2 = states_for_max_min_beta(1) - xi0 - states_for_max_min_beta(2)*tf - ...
            ((-states_for_max_min_beta(2) + beta_1 + xdot_i0)^2 + ...
            (-states_for_max_min_beta(2) - beta_1 + 2*tf + xdot_i0)^2)/8 + tf^2/2 == 0;
    
    % Solve equations
    S_1 = double(solve(eqn_1, beta_1, 'Real', true))
    S_2 = double(solve(eqn_2, beta_1, 'Real', true))
    
    new_beta_vector = [new_beta_vector; S_1(:) S_2(:)];
    
    % Find valid beta within consensus beta range
    valid_S_1 = find((S_1 < max_of_min_beta) & (S_1 > 0), 1);
    valid_S_2 = find((S_2 < max_of_min_beta) & (S_2 > 0), 1);
    
    if ~isempty(valid_S_1)
        bval = S_1(valid_S_1);
        sw_start = (states_for_max_min_beta(2) + bval - xdot_i0)/2;
        sw_end = (states_for_max_min_beta(2) - bval - xdot_i0 + 2*tf)/2;
        
        % Check switching time constraints
        if sw_start > 0 && sw_start <= sw_end && sw_end < tf
            switching_times_agents(i, :) = [sw_start, sw_end];
            
            arc_a = (0:0.01:sw_start)';
            arc2_a = (sw_start:0.01:sw_end)';
            arc3_a = (sw_end:0.01:tf)';
            
            arc_values{i, 1} = arc_a;
            arc_values{i, 2} = arc2_a;
            arc_values{i, 3} = arc3_a;
            
            fprintf('Remaining Agent %d - Valid S_1: %f\nsw_start: %f, sw_end: %f\n', ...
                    remaining_idx(i), bval, sw_start, sw_end);
        else
            switching_times_agents(i, :) = [NaN, NaN];
            arc_values{i, 1} = [];
            arc_values{i, 2} = [];
            arc_values{i, 3} = [];
            fprintf('Remaining Agent %d - Invalid switching times for S_1\n', remaining_idx(i));
        end
    elseif ~isempty(valid_S_2)
        bval = S_2(valid_S_2);
        sw_start = (-states_for_max_min_beta(2) + bval + xdot_i0)/2;
        sw_end = (-states_for_max_min_beta(2) - bval + 2*tf + xdot_i0)/2;
        
        % Check switching time constraints
        if sw_start > 0 && sw_start <= sw_end && sw_end < tf
            switching_times_agents(i, :) = [sw_start, sw_end];
            
            arc_a = (0:0.01:sw_start)';
            arc2_a = (sw_start:0.01:sw_end)';
            arc3_a = (sw_end:0.01:tf)';
            
            arc_values{i, 1} = arc_a;
            arc_values{i, 2} = arc2_a;
            arc_values{i, 3} = arc3_a;
            
            fprintf('Remaining Agent %d - Valid S_2: %f\nsw_start: %f, sw_end: %f\n', ...
                    remaining_idx(i), bval, sw_start, sw_end);
        else
            switching_times_agents(i, :) = [NaN, NaN];
            arc_values{i, 1} = [];
            arc_values{i, 2} = [];
            arc_values{i, 3} = [];
            fprintf('Remaining Agent %d - Invalid switching times for S_2\n', remaining_idx(i));
        end
    else
        switching_times_agents(i, :) = [NaN, NaN];
        arc_values{i, 1} = [];
        arc_values{i, 2} = [];
        arc_values{i, 3} = [];
        fprintf('Remaining Agent %d - No valid beta found\n', remaining_idx(i));
    end
end

%% === PLOT STATE TRAJECTORIES FOR ALL SIX AGENTS (Position and Velocity) ===

%% Consensus States %%
G = ss([0 1;0 0],[0 1]',eye(2), zeros(2,1));
arc_a1 = [0:0.01:sw_for_max_min_beta(1,1)]'; arc2_a1 = [sw_for_max_min_beta(1,1):0.01:sw_for_max_min_beta(2,1)]'; arc3_a1 = [sw_for_max_min_beta(2,1):0.01:tf]'; 
[Y1a1,~,~] = lsim(G,ones(length(arc_a1),1),arc_a1,[IC(1,1) IC(1,2)]'); 
[Y2a1,~,~] = lsim(G,0*ones(length(arc2_a1),1),arc2_a1,Y1a1(end,:)'); %
[Y3a1,~,~] = lsim(G,-ones(length(arc3_a1),1),arc3_a1,Y2a1(end,:)'); %

arc_a2 = [0:0.01:sw_for_max_min_beta(7,1)]'; arc2_a2 = [sw_for_max_min_beta(7,1):0.01:sw_for_max_min_beta(8,1)]'; arc3_a2 = [sw_for_max_min_beta(8,1):0.01:tf]'; 
[Y1a2,~,~] = lsim(G,-ones(length(arc_a2),1),arc_a2,[IC(2,1) IC(2,2)]'); 
[Y2a2,~,~] = lsim(G,0*ones(length(arc2_a2),1),arc2_a2,Y1a2(end,:)'); %
[Y3a2,~,~] = lsim(G,ones(length(arc3_a2),1),arc3_a2,Y2a2(end,:)'); %

arc_a3 = [0:0.01:sw_for_max_min_beta(9,1)]'; arc2_a3 = [sw_for_max_min_beta(9,1):0.01:sw_for_max_min_beta(10,1)]'; arc3_a3 = [sw_for_max_min_beta(10,1):0.01:tf]'; 
[Y1a3,~,~] = lsim(G,ones(length(arc_a3),1),arc_a3,[IC(3,1) IC(3,2)]'); 
[Y2a3,~,~] = lsim(G,0*ones(length(arc2_a3),1),arc2_a3,Y1a3(end,:)'); %
[Y3a3,~,~] = lsim(G,-ones(length(arc3_a3),1),arc3_a3,Y2a3(end,:)'); %

arc_a4 = [0:0.01:switching_times_agents(1,1)]'; arc2_a4 = [switching_times_agents(1,1):0.01:switching_times_agents(1,2)]'; arc3_a4 = [switching_times_agents(1,2):0.01:tf]'; 
[Y1a4,~,~] = lsim(G,ones(length(arc_a4),1),arc_a4,[IC(4,1) IC(4,2)]'); 
[Y2a4,~,~] = lsim(G,0*ones(length(arc2_a4),1),arc2_a4,Y1a4(end,:)'); %
[Y3a4,~,~] = lsim(G,-ones(length(arc3_a4),1),arc3_a4,Y2a4(end,:)'); %

arc_a5 = [0:0.01:switching_times_agents(2,1)]'; arc2_a5 = [switching_times_agents(2,1):0.01:switching_times_agents(2,2)]'; arc3_a5 = [switching_times_agents(2,2):0.01:tf]'; 
[Y1a5,~,~] = lsim(G,-ones(length(arc_a5),1),arc_a5,[IC(5,1) IC(5,2)]'); 
[Y2a5,~,~] = lsim(G,0*ones(length(arc2_a5),1),arc2_a5,Y1a5(end,:)'); %
[Y3a5,~,~] = lsim(G,ones(length(arc3_a5),1),arc3_a5,Y2a5(end,:)'); %

arc_a6 = [0:0.01:switching_times_agents(3,1)]'; arc2_a6 = [switching_times_agents(3,1):0.01:switching_times_agents(3,2)]'; arc3_a6 = [switching_times_agents(3,2):0.01:tf]'; 
[Y1a6,~,~] = lsim(G,-ones(length(arc_a6),1),arc_a6,[IC(6,1) IC(6,2)]'); 
[Y2a6,~,~] = lsim(G,0*ones(length(arc2_a6),1),arc2_a6,Y1a6(end,:)'); %
[Y3a6,~,~] = lsim(G,ones(length(arc3_a6),1),arc3_a6,Y2a6(end,:)'); %

Ay1=[Y1a1(:,1);Y2a1(:,1);Y3a1(:,1)];
By1=[Y1a1(:,2);Y2a1(:,2);Y3a1(:,2)];

Ay2=[Y1a2(:,1);Y2a2(:,1);Y3a2(:,1)];
By2=[Y1a2(:,2);Y2a2(:,2);Y3a2(:,2)];

Ay3=[Y1a3(:,1);Y2a3(:,1);Y3a3(:,1)];
By3=[Y1a3(:,2);Y2a3(:,2);Y3a3(:,2)];

Ay4=[Y1a4(:,1);Y2a4(:,1);Y3a4(:,1)];
By4=[Y1a4(:,2);Y2a4(:,2);Y3a4(:,2)];

Ay5=[Y1a5(:,1);Y2a5(:,1);Y3a5(:,1)];
By5=[Y1a5(:,2);Y2a5(:,2);Y3a5(:,2)];

Ay6=[Y1a6(:,1);Y2a6(:,1);Y3a6(:,1)];
By6=[Y1a6(:,2);Y2a6(:,2);Y3a6(:,2)];

plot(Ay1,By1,'Color',[0.8500 0.3250 0.0980],'Linewidth',2); hold on %
plot(Ay2,By2,'Color',[0 0.4470 0.7410],'Linewidth',2); hold on %
plot(Ay3,By3,'Color',[0.9290 0.6940 0.1250],'Linewidth',2); hold on %
plot(Ay4,By4,'Color',[0.4660 0.6740 0.1880],'Linewidth',2); hold on %
plot(Ay5,By5,'Color',[0.3010 0.7450 0.9330],'Linewidth',2); hold on %
plot(Ay6,By6,'Color',[0.6350 0.0780 0.1840],'Linewidth',2); hold on %
legend('$a_1$','$a_2$', '$a_3$', '$a_4$','$a_5$','$a_6$','Fontsize', 12, 'fontweight','bold','Interpreter','latex')
plot(IC(1,1),IC(1,2),'*','Color',[0.8500 0.3250 0.0980],'Linewidth',1)
hold on
plot(IC(2,1),IC(2,2),'*','Color',[0 0.4470 0.7410],'Linewidth',1)
hold on
plot(IC(3,1),IC(3,2),'*','Color',[0.9290 0.6940 0.1250],'Linewidth',1)
hold on
plot(IC(4,1),IC(4,2),'*','Color',[0.4660 0.6740 0.1880],'Linewidth',1)
hold on
plot(IC(5,1),IC(5,2),'*','Color',[0.3010 0.7450 0.9330],'Linewidth',1)
hold on
plot(IC(6,1),IC(6,2),'*','Color',[0.6350 0.0780 0.1840],'Linewidth',1)
hold on
plot(states_for_max_min_beta(1,1), states_for_max_min_beta(2,1),'k*','Linewidth',2)
axis padded


%% Plot control input for all six agents 

% --- Build switching times for all 6 agents without agent*_sw variables ---
tt = 0:0.01:tf;

% Containers
s1_all = nan(1,6); s2_all = nan(1,6); last_sign = nan(1,6);

% Selected triplet agents from sw_for_max_min_beta (12 values: two pairs per agent)
% Pair A (indices 4*j-3 : 4*j-2) -> final accel -1; Pair B (4*j-1 : 4*j) -> final accel +1
tol_u = 1e-9;
cond_ok = @(s1,s2,beta) abs(tf - s2 + s1 - beta) < tol_u & s1>0 & s1<=s2 & s2<tf;

for j = 1:3
    aidx = triplet_inds(idx_triplet, j);
    s1A = sw_for_max_min_beta(4*j-3); s2A = sw_for_max_min_beta(4*j-2);
    s1B = sw_for_max_min_beta(4*j-1); s2B = sw_for_max_min_beta(4*j-0);
    if cond_ok(s1A,s2A,max_of_min_beta)
        s1_all(aidx)=s1A; s2_all(aidx)=s2A; last_sign(aidx) = -1;
    elseif cond_ok(s1B,s2B,max_of_min_beta)
        s1_all(aidx)=s1B; s2_all(aidx)=s2B; last_sign(aidx) = +1;
    else
        % Fallback to any ordered finite pair
        if isfinite(s1A)&&isfinite(s2A)&&s1A>0&&s1A<=s2A&&s2A<tf
            s1_all(aidx)=s1A; s2_all(aidx)=s2A; last_sign(aidx) = -1;
        elseif isfinite(s1B)&&isfinite(s2B)&&s1B>0&&s1B<=s2B&&s2B<tf
            s1_all(aidx)=s1B; s2_all(aidx)=s2B; last_sign(aidx) = +1;
        end
    end
end

% Remaining agents from switching_times_agents; infer final sign from (s1,s2)
rem = setdiff(1:6, triplet_inds(idx_triplet,:));
for k = 1:numel(rem)
    a = rem(k);
    if any(~isfinite(switching_times_agents(k,:))), continue; end
    s1c = switching_times_agents(k,1); s2c = switching_times_agents(k,2);
    s1_all(a)=s1c; s2_all(a)=s2c;
    % Infer sign using b1 = s1 - (tf - s2) (final -1) vs b2 = (tf - s2) - s1 (final +1)
    b1 = s1c - (tf - s2c); b2 = (tf - s2c) - s1c;
    ok1 = b1>0 && b1<max_of_min_beta; ok2 = b2>0 && b2<max_of_min_beta;
    if ok1 && ~ok2, last_sign(a)=-1; elseif ok2 && ~ok1, last_sign(a)=+1;
    else, last_sign(a)=sign((tf - s2c) - s1c); if last_sign(a)==0, last_sign(a)=-1; end
    end
end

% Vectorized bang–off–bang control for all agents: + on [0,s1], 0 on (s1,s2], - on (s2,tf]
first_sign = -last_sign;
U = (tt.' <= s1_all).*first_sign + (tt.' > s2_all).*(-first_sign);

% Plot
figure; plot(tt, U, 'LineWidth', 2); grid on; yline(0,'--k');
xlabel('Time (sec)'); ylabel('u(t)'); xlim([0 tf]); ylim([-1.5 1.5]);
legend({'u_1(t)','u_2(t)','u_3(t)','u_4(t)','u_5(t)','u_6(t)'}, 'Location','best');
title('Control inputs of 6 agents');




