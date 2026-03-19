clc; clear all; close all;

% Parameters
step_size = 0.01;    % Step size for iteration
beta = [60,40,20, 10];        % Given constant (replace with actual value if needed)
tf = 100;           % Final time (replace with actual value if needed)

% Final point coordinates
final_x1 = 2000;
final_x2 = 10;

% Initialize arrays to store reachable set points for two agents

figure;
% Compute reachable set points over time range [0, beta_1] with step_size increments
for i = 1:length(beta)
all_x_points = []
all_y_points = []
agent1_x = []; agent1_y = [];
agent2_x = []; agent2_y = [];
for t1 = 0:step_size:beta(i)
    t2 = t1 + tf - beta(i);
    
    % Agent 1 reachable point calculation (+1, 0, -1 control input pattern)
    x1_agent1 = final_x1 - tf * final_x2 + (t1^2)/2 + (t2^2)/2 - (tf^2)/2;
    x2_agent1 = final_x2 - t1 - t2 + tf;
    agent1_x = [agent1_x, x1_agent1];
    agent1_y = [agent1_y, x2_agent1];
    
    % Agent 2 reachable point calculation (-1, 0, +1 control input pattern)
    x1_agent2 = final_x1 - tf * final_x2 - (t1^2)/2 - (t2^2)/2 + (tf^2)/2;
    x2_agent2 = final_x2 + t1 + t2 - tf;
    agent2_x = [agent2_x, x1_agent2];
    agent2_y = [agent2_y, x2_agent2];
    
    % Uncomment below if adding agents 3 and 4 calculations
    % agent3_x = [...]; agent3_y = [...];
    % agent4_x = [...]; agent4_y = [...];
end

% Combine all points from agents into one set
all_x_points = [agent1_x, agent2_x]; % Add agent3_x, agent4_x as needed
all_y_points = [agent1_y, agent2_y]; % Add agent3_y, agent4_y as needed

% Compute and plot the convex hull of the reachable set
convex_indices = convhull(all_x_points, all_y_points);

hold on

% Plot the convex hull in black with thicker line
plot(all_x_points(convex_indices), all_y_points(convex_indices), 'k', 'LineWidth', 2);

xlabel('x1');
ylabel('x2');
grid on;
hold on;
end
% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% 
% clc; clear all; close all;
% % Initialize variables
% h = 0.1; % step size
% bita_1 = 50; % replace with the appropriate value
% tf = 100; % replace with the appropriate value
% 
% % Initialize arrays to store the reachable set points
% x11_1 = []; x12_1 = []; 
% x21_1 = []; x22_1 = [];
% x31_1 = []; x32_1 = [];
% x41_1 = []; x42_1 = [];
% 
% % Define final points
% x11 = 3118 ; x12 = 29; 
% 
% 
% 
% 
% 
% 
% 
% % Calculate reachable set points
% for t1 = 0:h:bita_1   
%     t2 = t1 + tf - bita_1; 
% 
%     x011_1 = -tf*x12 + (t1^2)/2 + (t2^2)/2 - (tf^2)/2; % +1,0,-1
%     x012_1 = -t1 - t2 + tf;
%     x11_1 = [x11_1, x011_1];
%     x12_1 = [x12_1, x012_1];    
% 
%     x021_1 = -tf*x12 - (t1^2)/2 - (t2^2)/2 + (tf^2)/2; % -1,0,+1
%     x022_1 = t1 + t2 - tf;
%     x21_1 = [x21_1, x021_1];
%     x22_1 = [x22_1, x022_1];  
% 
%     x031_1 = -tf*x12 - (t2^2)/2 + (tf^2)/2; % 0,+1
%     x032_1 = t2 - tf;
%     x31_1 = [x31_1, x031_1];
%     x32_1 = [x32_1, x032_1];  
% 
%     x041_1 = -tf*x12 + (t2^2)/2 - (tf^2)/2; % 0,-1
%     x042_1 = -t2 + tf;
%     x41_1 = [x41_1, x041_1];
%     x42_1 = [x42_1, x042_1];  
% end
% 
% 
% % Concatenate all reachable points
% all_x = [x11_1, x21_1, x31_1, x41_1];
% all_y = [x12_1, x22_1, x32_1, x42_1];
% 
% % Compute the convex hull
% K = convhull(all_x, all_y);
% 
% % Plot the convex hull
% figure;
% hold on;
% % plot(x11_1, x12_1, 'r', 'DisplayName', 'Agent 1 (+1,0,-1)');
% % plot(x21_1, x22_1, 'g', 'DisplayName', 'Agent 2 (-1,0,+1)');
% % plot(x31_1, x32_1, 'b', 'DisplayName', 'Agent 3 (0,+1)');
% % plot(x41_1, x42_1, 'm', 'DisplayName', 'Agent 4 (0,-1)');
% plot(all_x(K), all_y(K), 'k','linewidth',2);
% xlabel('x1');
% ylabel('x2');
% legend show;
% grid on;
% 
% h = 0.1; % step size
% bita_1 = 40; % replace with the appropriate value
% tf = 100; % replace with the appropriate value
% 
% % Initialize arrays to store the reachable set points
% x11_1 = []; x12_1 = []; 
% x21_1 = []; x22_1 = [];
% x31_1 = []; x32_1 = [];
% x41_1 = []; x42_1 = [];
% 
% % Define final points
% x11 = 3118 ; x12 = 29; 
% 
% 
% % Calculate reachable set points
% for t1 = 0:h:bita_1   
%     t2 = t1 + tf - bita_1; 
% 
%     x011_1 = -tf*x12 + (t1^2)/2 + (t2^2)/2 - (tf^2)/2; % +1,0,-1
%     x012_1 = -t1 - t2 + tf;
%     x11_1 = [x11_1, x011_1];
%     x12_1 = [x12_1, x012_1];    
% 
%     x021_1 = -tf*x12 - (t1^2)/2 - (t2^2)/2 + (tf^2)/2; % -1,0,+1
%     x022_1 = t1 + t2 - tf;
%     x21_1 = [x21_1, x021_1];
%     x22_1 = [x22_1, x022_1];  
% 
%     x031_1 = -tf*x12 - (t2^2)/2 + (tf^2)/2; % 0,+1
%     x032_1 = t2 - tf;
%     x31_1 = [x31_1, x031_1];
%     x32_1 = [x32_1, x032_1];  
% 
%     x041_1 = -tf*x12 + (t2^2)/2 - (tf^2)/2; % 0,-1
%     x042_1 = -t2 + tf;
%     x41_1 = [x41_1, x041_1];
%     x42_1 = [x42_1, x042_1];  
% end
% 
% 
% % Concatenate all reachable points
% all_x = [x11_1, x21_1, x31_1, x41_1];
% all_y = [x12_1, x22_1, x32_1, x42_1];
% 
% % Compute the convex hull
% K = convhull(all_x, all_y);
% 
% % Plot the convex hull
% hold on;
% % plot(x11_1, x12_1, 'r', 'DisplayName', 'Agent 1 (+1,0,-1)');
% % plot(x21_1, x22_1, 'g', 'DisplayName', 'Agent 2 (-1,0,+1)');
% % plot(x31_1, x32_1, 'b', 'DisplayName', 'Agent 3 (0,+1)');
% % plot(x41_1, x42_1, 'm', 'DisplayName', 'Agent 4 (0,-1)');
% plot(all_x(K), all_y(K), 'Color',[0 0.4470 0.7410],'linewidth',2);
% xlabel('x1');
% ylabel('x2');
% legend show;
% grid on;
% hold on;
% 
% h = 0.1; % step size
% bita_1 = 30; % replace with the appropriate value
% tf = 100; % replace with the appropriate value
% 
% % Initialize arrays to store the reachable set points
% x11_1 = []; x12_1 = []; 
% x21_1 = []; x22_1 = [];
% x31_1 = []; x32_1 = [];
% x41_1 = []; x42_1 = [];
% 
% % Define final points
% x11 = 3118 ; x12 = 29; 
% 
% 
% % Calculate reachable set points
% for t1 = 0:h:bita_1   
%     t2 = t1 + tf - bita_1; 
% 
%     x011_1 = -tf*x12 + (t1^2)/2 + (t2^2)/2 - (tf^2)/2; % +1,0,-1
%     x012_1 = -t1 - t2 + tf;
%     x11_1 = [x11_1, x011_1];
%     x12_1 = [x12_1, x012_1];    
% 
%     x021_1 = -tf*x12 - (t1^2)/2 - (t2^2)/2 + (tf^2)/2; % -1,0,+1
%     x022_1 = t1 + t2 - tf;
%     x21_1 = [x21_1, x021_1];
%     x22_1 = [x22_1, x022_1];  
% 
%     x031_1 = -tf*x12 - (t2^2)/2 + (tf^2)/2; % 0,+1
%     x032_1 = t2 - tf;
%     x31_1 = [x31_1, x031_1];
%     x32_1 = [x32_1, x032_1];  
% 
%     x041_1 = -tf*x12 + (t2^2)/2 - (tf^2)/2; % 0,-1
%     x042_1 = -t2 + tf;
%     x41_1 = [x41_1, x041_1];
%     x42_1 = [x42_1, x042_1];  
% end
% 
% 
% % Concatenate all reachable points
% all_x = [x11_1, x21_1, x31_1, x41_1];
% all_y = [x12_1, x22_1, x32_1, x42_1];
% 
% % Compute the convex hull
% K = convhull(all_x, all_y);
% 
% % Plot the convex hull
% hold on;
% % plot(x11_1, x12_1, 'r', 'DisplayName', 'Agent 1 (+1,0,-1)');
% % plot(x21_1, x22_1, 'g', 'DisplayName', 'Agent 2 (-1,0,+1)');
% % plot(x31_1, x32_1, 'b', 'DisplayName', 'Agent 3 (0,+1)');
% % plot(x41_1, x42_1, 'm', 'DisplayName', 'Agent 4 (0,-1)');
% plot(all_x(K), all_y(K), 'Color',[0.9290 0.6940 0.1250],'linewidth',2);
% xlabel('x1');
% ylabel('x2');
% legend show;
% grid on;
% 
% h = 0.1; % step size
% bita_1 = 20; % replace with the appropriate value
% tf = 100; % replace with the appropriate value
% 
% % Initialize arrays to store the reachable set points
% x11_1 = []; x12_1 = []; 
% x21_1 = []; x22_1 = [];
% x31_1 = []; x32_1 = [];
% x41_1 = []; x42_1 = [];
% 
% % Define final points
% x11 = 3118 ; x12 = 29; 
% 
% 
% % Calculate reachable set points
% for t1 = 0:h:bita_1   
%     t2 = t1 + tf - bita_1; 
% 
%     x011_1 = -tf*x12 + (t1^2)/2 + (t2^2)/2 - (tf^2)/2; % +1,0,-1
%     x012_1 = -t1 - t2 + tf;
%     x11_1 = [x11_1, x011_1];
%     x12_1 = [x12_1, x012_1];    
% 
%     x021_1 = -tf*x12 - (t1^2)/2 - (t2^2)/2 + (tf^2)/2; % -1,0,+1
%     x022_1 = t1 + t2 - tf;
%     x21_1 = [x21_1, x021_1];
%     x22_1 = [x22_1, x022_1];  
% 
%     x031_1 = -tf*x12 - (t2^2)/2 + (tf^2)/2; % 0,+1
%     x032_1 = t2 - tf;
%     x31_1 = [x31_1, x031_1];
%     x32_1 = [x32_1, x032_1];  
% 
%     x041_1 = -tf*x12 + (t2^2)/2 - (tf^2)/2; % 0,-1
%     x042_1 = -t2 + tf;
%     x41_1 = [x41_1, x041_1];
%     x42_1 = [x42_1, x042_1];  
% end
% 
% 
% % Concatenate all reachable points
% all_x = [x11_1, x21_1, x31_1, x41_1];
% all_y = [x12_1, x22_1, x32_1, x42_1];
% 
% % Compute the convex hull
% K = convhull(all_x, all_y);
% 
% % Plot the convex hull
% hold on;
% % plot(x11_1, x12_1, 'r', 'DisplayName', 'Agent 1 (+1,0,-1)');
% % plot(x21_1, x22_1, 'g', 'DisplayName', 'Agent 2 (-1,0,+1)');
% % plot(x31_1, x32_1, 'b', 'DisplayName', 'Agent 3 (0,+1)');
% % plot(x41_1, x42_1, 'm', 'DisplayName', 'Agent 4 (0,-1)');
% plot(all_x(K), all_y(K), 'Color',[0.4660 0.6740 0.1880],'linewidth',2);
% xlabel('x1');
% ylabel('x2');
% legend show;
% grid on;
% h = 0.1; % step size
% bita_1 = 10; % replace with the appropriate value
% tf = 100; % replace with the appropriate value
% 
% % Initialize arrays to store the reachable set points
% x11_1 = []; x12_1 = []; 
% x21_1 = []; x22_1 = [];
% x31_1 = []; x32_1 = [];
% x41_1 = []; x42_1 = [];
% 
% % Define final points
% x11 = 3118 ; x12 = 29; 
% 
% 
% % Calculate reachable set points
% for t1 = 0:h:bita_1   
%     t2 = t1 + tf - bita_1; 
% 
%     x011_1 = -tf*x12 + (t1^2)/2 + (t2^2)/2 - (tf^2)/2; % +1,0,-1
%     x012_1 = -t1 - t2 + tf;
%     x11_1 = [x11_1, x011_1];
%     x12_1 = [x12_1, x012_1];    
% 
%     x021_1 = -tf*x12 - (t1^2)/2 - (t2^2)/2 + (tf^2)/2; % -1,0,+1
%     x022_1 = t1 + t2 - tf;
%     x21_1 = [x21_1, x021_1];
%     x22_1 = [x22_1, x022_1];  
% 
%     x031_1 = -tf*x12 - (t2^2)/2 + (tf^2)/2; % 0,+1
%     x032_1 = t2 - tf;
%     x31_1 = [x31_1, x031_1];
%     x32_1 = [x32_1, x032_1];  
% 
%     x041_1 = -tf*x12 + (t2^2)/2 - (tf^2)/2; % 0,-1
%     x042_1 = -t2 + tf;
%     x41_1 = [x41_1, x041_1];
%     x42_1 = [x42_1, x042_1];  
% end
% 
% 
% % Concatenate all reachable points
% all_x = [x11_1, x21_1, x31_1, x41_1];
% all_y = [x12_1, x22_1, x32_1, x42_1];
% 
% % Compute the convex hull
% K = convhull(all_x, all_y);
% 
% % Plot the convex hull
% 
% hold on;
% % %plot(x11_1, x12_1, 'r', 'DisplayName', 'Agent 1 (+1,0,-1)');
% % plot(x21_1, x22_1, 'g', 'DisplayName', 'Agent 2 (-1,0,+1)');
% % plot(x31_1, x32_1, 'b', 'DisplayName', 'Agent 3 (0,+1)');
% % plot(x41_1, x42_1, 'm', 'DisplayName', 'Agent 4 (0,-1)');
% plot(all_x(K), all_y(K), 'Color',[0.3010 0.7450 0.9330],'linewidth',2);
% xlabel('x_1');
% ylabel('x_2');
% legend show;
% grid on;
% hold off;
% 
% hold off;
% 
% 
% hold off;
% 
