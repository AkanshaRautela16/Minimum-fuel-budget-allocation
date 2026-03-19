clc; clear all; close all;

%% Program for computing Attainable set for fixed final time and varying on time %%
tf = 100; %final time
bita_1 = 60;
bita_2 = 40;
bita_3 = 20;%fuel cost
h = 0.1;
x_consensus = 2000;
y_consensus = 10;

%%%%%%%%%%%% case-1(s4s2 boundaries)%%%%%%%%%%%%%%
x01 = -3198.4; dx01 = 70;
x02 = 5200; dx02 = -50;
x03 = 0; dx03 = 50;
x04 = 3000; dx04 = -30;
x05 = 0; dx05 = 30;
x06 = 1500; dx06 = 0;
%%%%%%%%%%% case-2 %%%%%%%%%%%%%
% x1 = 0; x2 = 0;
% x01 = 40; x02 = 64;
% x011 = -500; x022 = 8;
% x0111 = 2600; x0222 = 12;

%%%%%%%%%%%% case-1(s3s1s3 boundaries)%%%%%%%%%%%%%%
% x01 = -6375; dx01 = 40;
% x04 = -1240; dx04 = 10;
% x06 = -280; dx06 = -15;

%%%%%%%%%% case-2 (growing time to intersect at multiple points)

% x01 = -6375; dx01 = 40;
% x04 = -1240; dx04 = 10;
% x06 = -280; dx06 = -15;

%%%%%%%%%% Agent-1 %%%%%%%%
x11_1 = []; x12_1 = [];
x21_1 = []; x22_1 = [];
x31_1 = []; x32_1 = [];
x41_1 = []; x42_1 = [];

%%%%%%%%%%% Agent-2 %%%%%%%%
x11_2 = []; x12_2 = [];
x21_2 = []; x22_2 = [];
x31_2 = []; x32_2 = [];
x41_2 = []; x42_2 = [];

%%%%%%%%%%% Agent-3 %%%%%%%%
x11_3 = []; x12_3 = [];
x21_3 = []; x22_3 = [];
x31_3 = []; x32_3 = [];
x41_3 = []; x42_3 = [];

%%%%%%%%%%% Agent-4 %%%%%%%%
x11_4 = []; x12_4 = [];
x21_4 = []; x22_4 = [];
x31_4 = []; x32_4 = [];
x41_4 = []; x42_4 = [];

%%%%%%%%%%% Agent-5 %%%%%%%%
x11_5 = []; x12_5 = [];
x21_5 = []; x22_5 = [];
x31_5 = []; x32_5 = [];
x41_5 = []; x42_5 = [];

%%%%%%%%%%% Agent-6 %%%%%%%%
x11_6 = []; x12_6 = [];
x21_6 = []; x22_6 = [];
x31_6 = []; x32_6 = [];
x41_6 = []; x42_6 = [];


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% System %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
A = [0 1 ; 0 0];
B = [0 ; 1];

%%%%%%%%%%%%%%%%%%%%%%%%% Condition for consensus %%%%%%%%%%%%%%%%%%%%%%%%%

% P = [x2 x02 x022 x0222   ]
% y_max = max(P)
% y_min = min(P)
% 
% if y_max - bita_1 <= y_min + bita_1
%     disp('Consensus is possible')
% else 
%     disp('Consensus is not possible')
% end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% Agent-1 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
for t1 = 0: h: bita_1   
 t2 = t1 + tf - bita_1; 

               x011_1 = x01 + dx01*tf + t1*tf + t2*tf - ((t1)^2)/2 - ((t2)^2)/2 - ((tf)^2)/2;%%+1,0,-1%%
               x012_1 = dx01 + t1 + t2 - tf;
               x11_1 = [x11_1, x011_1];
               x12_1 = [x12_1, x012_1];    
               x021_1 = x01 + dx01*tf -t1*tf - t2*tf + ((t1)^2)/2 + ((t2)^2)/2 + ((tf)^2)/2;%%-1,0,+1%%
               x022_1 = dx01 - t1 - t2 + tf;
               x21_1 = [x21_1, x021_1];
               x22_1 = [x22_1, x022_1];  
               x031_1 = x01 + dx01*tf + t1*tf - t2*tf - ((t1)^2)/2 + ((t2)^2)/2 + ((tf)^2)/2;%%+1,0,+1%%
               x032_1 = dx01 + t1 - t2 + tf;
               x31_1 = [x31_1, x031_1];
               x32_1 = [x32_1, x032_1];  
               x041_1 = x01 + dx01*tf -t1*tf + t2*tf + ((t1)^2)/2 - ((t2)^2)/2 - ((tf)^2)/2; %%-1,0,-1%%
               x042_1 = dx01 - t1 + t2 - tf;
               x41_1 = [x41_1, x041_1];
               x42_1 = [x42_1, x042_1];  
end

% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%% Agent-2 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
for t1 = 0: h: bita_1
 t2 = t1 + tf - bita_1; 

          x011_2 = x02 + dx02*tf + t1*tf + t2*tf - ((t1)^2)/2 - ((t2)^2)/2 - ((tf)^2)/2;%%+1,0,-1%%
          x012_2 = dx02 + t1 + t2 - tf;
          x11_2 = [x11_2, x011_2];
          x12_2 = [x12_2, x012_2];
          x021_2 = x02 + dx02*tf -t1*tf - t2*tf + ((t1)^2)/2 + ((t2)^2)/2 + ((tf)^2)/2;%%-1,0,+1%%
          x022_2 = dx02 - t1 - t2 + tf;
          x21_2 = [x21_2, x021_2];
          x22_2 = [x22_2, x022_2]; 
          x031_2 = x02 + dx02*tf + t1*tf - t2*tf - ((t1)^2)/2 + ((t2)^2)/2 + ((tf)^2)/2;%%+1,0,+1%%
          x032_2 = dx02 + t1 - t2 + tf;
          x31_2 = [x31_2, x031_2];
          x32_2 = [x32_2, x032_2];
          x041_2 = x02 + dx02*tf -t1*tf + t2*tf + ((t1)^2)/2 - ((t2)^2)/2 - ((tf)^2)/2; %%-1,0,-1%%
          x042_2 = dx02 - t1 + t2 - tf;
          x41_2 = [x41_2, x041_2];
          x42_2 = [x42_2, x042_2];
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% Agent-3 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
for t1 = 0: h: bita_2
 t2 = t1 + tf - bita_2; 

          x011_3 = x03 + dx03*tf + t1*tf + t2*tf - ((t1)^2)/2 - ((t2)^2)/2 - ((tf)^2)/2;%%+1,0,-1%%
          x012_3 = dx03 + t1 + t2 - tf;
          x11_3 = [x11_3, x011_3];
          x12_3 = [x12_3, x012_3];
          x021_3 = x03 + dx03*tf -t1*tf - t2*tf + ((t1)^2)/2 + ((t2)^2)/2 + ((tf)^2)/2;%%-1,0,+1%%
          x022_3 = dx03 - t1 - t2 + tf;
          x21_3 = [x21_3, x021_3];
          x22_3 = [x22_3, x022_3]; 
          x031_3 = x03 + dx03*tf + t1*tf - t2*tf - ((t1)^2)/2 + ((t2)^2)/2 + ((tf)^2)/2;%%+1,0,+1%%
          x032_3 = dx03 + t1 - t2 + tf;
          x31_3 = [x31_3, x031_3];
          x32_3 = [x32_3, x032_3];
          x041_3 = x03 + dx03*tf -t1*tf + t2*tf + ((t1)^2)/2 - ((t2)^2)/2 - ((tf)^2)/2; %%-1,0,-1%%
          x042_3 = dx03 - t1 + t2 - tf;
          x41_3 = [x41_3, x041_3];
          x42_3 = [x42_3, x042_3];
end
%%%%%%%%%%%%%%%%%%%%%%%%%%%%% Agent-4 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
for t1 = 0: h: bita_2
 t2 = t1 + tf - bita_2; 

          x011_4 = x04 + dx04*tf + t1*tf + t2*tf - ((t1)^2)/2 - ((t2)^2)/2 - ((tf)^2)/2;%%+1,0,-1%%
          x012_4 = dx04 + t1 + t2 - tf;
          x11_4 = [x11_4, x011_4];
          x12_4 = [x12_4, x012_4];
          x021_4 = x04 + dx04*tf -t1*tf - t2*tf + ((t1)^2)/2 + ((t2)^2)/2 + ((tf)^2)/2;%%-1,0,+1%%
          x022_4 = dx04 - t1 - t2 + tf;
          x21_4 = [x21_4, x021_4];
          x22_4 = [x22_4, x022_4]; 
          x031_4 = x04 + dx04*tf + t1*tf - t2*tf - ((t1)^2)/2 + ((t2)^2)/2 + ((tf)^2)/2;%%+1,0,+1%%
          x032_4 = dx04 + t1 - t2 + tf;
          x31_4 = [x31_4, x031_4];
          x32_4 = [x32_4, x032_4];
          x041_4 = x04 + dx04*tf -t1*tf + t2*tf + ((t1)^2)/2 - ((t2)^2)/2 - ((tf)^2)/2; %%-1,0,-1%%
          x042_4 = dx04 - t1 + t2 - tf;
          x41_4 = [x41_4, x041_4];
          x42_4 = [x42_4, x042_4];
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%% Agent-5 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
for t1 = 0: h: bita_3
 t2 = t1 + tf - bita_3; 

          x011_5 = x05 + dx05*tf + t1*tf + t2*tf - ((t1)^2)/2 - ((t2)^2)/2 - ((tf)^2)/2;%%+1,0,-1%%
          x012_5 = dx05 + t1 + t2 - tf;
          x11_5 = [x11_5, x011_5];
          x12_5 = [x12_5, x012_5];
          x021_5 = x05 + dx05*tf -t1*tf - t2*tf + ((t1)^2)/2 + ((t2)^2)/2 + ((tf)^2)/2;%%-1,0,+1%%
          x022_5 = dx05 - t1 - t2 + tf;
          x21_5 = [x21_5, x021_5];
          x22_5 = [x22_5, x022_5]; 
          x031_5 = x05 + dx05*tf + t1*tf - t2*tf - ((t1)^2)/2 + ((t2)^2)/2 + ((tf)^2)/2;%%+1,0,+1%%
          x032_5 = dx05 + t1 - t2 + tf;
          x31_5 = [x31_5, x031_5];
          x32_5 = [x32_5, x032_5];
          x041_5 = x05 + dx05*tf -t1*tf + t2*tf + ((t1)^2)/2 - ((t2)^2)/2 - ((tf)^2)/2; %%-1,0,-1%%
          x042_5 = dx05 - t1 + t2 - tf;
          x41_5 = [x41_5, x041_5];
          x42_5 = [x42_5, x042_5];
end


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% Agent-6 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
for t1 = 0: h: bita_3
 t2 = t1 + tf - bita_3; 

          x011_6 = x06 + dx06*tf + t1*tf + t2*tf - ((t1)^2)/2 - ((t2)^2)/2 - ((tf)^2)/2;%%+1,0,-1%%
          x012_6 = dx06 + t1 + t2 - tf;
          x11_6 = [x11_6, x011_6];
          x12_6 = [x12_6, x012_6];
          x021_6 = x06 + dx06*tf -t1*tf - t2*tf + ((t1)^2)/2 + ((t2)^2)/2 + ((tf)^2)/2;%%-1,0,+1%%
          x022_6 = dx06 - t1 - t2 + tf;
          x21_6 = [x21_6, x021_6];
          x22_6 = [x22_6, x022_6]; 
          x031_6 = x06 + dx06*tf + t1*tf - t2*tf - ((t1)^2)/2 + ((t2)^2)/2 + ((tf)^2)/2;%%+1,0,+1%%
          x032_6 = dx06 + t1 - t2 + tf;
          x31_6 = [x31_6, x031_6];
          x32_6 = [x32_6, x032_6];
          x041_6 = x06 + dx06*tf -t1*tf + t2*tf + ((t1)^2)/2 - ((t2)^2)/2 - ((tf)^2)/2; %%-1,0,-1%%
          x042_6 = dx06 - t1 + t2 - tf;
          x41_6 = [x41_6, x041_6];
          x42_6 = [x42_6, x042_6];
end


%%%%%%%%%%%%%%%%%%%%%%%% PLOTS %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
A1 = [x11_1(1,:),x21_1(1,:),x41_1(1,:)]
B1 = [x12_1(1,:),x22_1(1,:),x42_1(1,:)]

A2 = [x11_2(1,:),x21_2(1,:),x41_2(1,:)]
B2 = [x12_2(1,:),x22_2(1,:),x42_2(1,:)]

A3 = [x11_3(1,:),x21_3(1,:),x41_3(1,:)]
B3 = [x12_3(1,:),x22_3(1,:),x42_3(1,:)]
 
A4 = [x11_4(1,:),x21_4(1,:),x41_4(1,:)]
B4 = [x12_4(1,:),x22_4(1,:),x42_4(1,:)]

A5 = [x11_5(1,:),x21_5(1,:),x41_5(1,:)]
B5 = [x12_5(1,:),x22_5(1,:),x42_5(1,:)]

A6 = [x11_6(1,:),x21_6(1,:),x41_6(1,:)]
B6 = [x12_6(1,:),x22_6(1,:),x42_6(1,:)]

% figure(1)
% plot(A1,B1,'Color',[0.8500 0.3250 0.0980],'linewidth',2);  hold on %
% plot(A4,B4,'Color',[0.4660 0.6740 0.1880],'linewidth',2);  hold on %
% plot(A6,B6,'Color',[0.6350 0.0780 0.1840],'linewidth',2);  hold on %
%plot(x_consensus,y_consensus,'k*','Linewidth',2)
% plot(x01,dx01,'*','Color',[0.8500 0.3250 0.0980],'linewidth',1);
% plot(x04,dx04,'*','Color',[0.4660 0.6740 0.1880],'linewidth',1);
% plot(x06,dx06,'*','Color',[0.6350 0.0780 0.1840],'linewidth',1);
% legend('$\partial{\mathcal{A}}_1^{\beta}$','$\partial{\mathcal{A}}_2^{\beta}$','$\partial{\mathcal{A}}_3^{\beta}$', 'Fontsize', 12, 'fontweight','bold','Interpreter','latex')
% xlabel('$x(t)$', 'FontSize', 18, 'fontweight','bold','Interpreter','latex');
% ylabel('$\dot{x}(t)$', 'Fontsize', 18, 'fontweight','bold','Interpreter','latex');
% axis padded
% Define polygons from given sets
poly1 = polyshape(A1, B1);
poly2 = polyshape(A2, B2);
poly3 = polyshape(A3, B3);
poly4 = polyshape(A4, B4);
poly5 = polyshape(A5, B5);
poly6 = polyshape(A6, B6);

% Find pairwise intersections
intersect_poly_1_4 = intersect(poly1, poly4);
intersect_poly_1_6 = intersect(poly1, poly6);
intersect_poly_4_6 = intersect(poly4, poly6);

% Find common intersection of all three polygons
final_intersection = intersect(intersect_poly_1_4, intersect_poly_1_6);
final_intersection = intersect(final_intersection, intersect_poly_4_6);

% Plot the original attainable sets
figure; hold on;
plot(poly1, 'FaceColor', [0.8500 0.3250 0.0980], 'FaceAlpha', 0.5, 'EdgeColor', 'k','linewidth',1); % Custom Red for A1, B1
plot(poly2, 'FaceColor', [0.9500 0.3250 0.0980], 'FaceAlpha', 0.5, 'EdgeColor', 'k','linewidth',1); % Custom Red for A1, B1
plot(poly3, 'FaceColor', [0.8500 0.5250 0.0980], 'FaceAlpha', 0.5, 'EdgeColor', 'k','linewidth',1); % Custom Red for A1, B1
plot(poly4, 'FaceColor', [0.4660 0.6740 0.1880], 'FaceAlpha', 0.5, 'EdgeColor', 'k','linewidth',1); % Custom Green for A4, B4
plot(poly5, 'FaceColor', [0.8500 0.3250 0.7980], 'FaceAlpha', 0.5, 'EdgeColor', 'k','linewidth',1); % Custom Red for A1, B1
plot(poly6, 'FaceColor', [0.6350 0.0780 0.1840], 'FaceAlpha', 0.5, 'EdgeColor', 'k','linewidth',1); % Custom Blue for A6, B6

% Plot the intersection with MAGENTA color
plot(final_intersection, 'FaceColor', [0.3010 0.7450 0.9330], 'FaceAlpha', 0.6, 'EdgeColor', 'k'); % Intersection in Magenta

% Labels and legend
plot(x01,dx01,'*','Color',[0.8500 0.3250 0.0980],'linewidth',1);
plot(x02,dx02,'*','Color',[0.9500 0.3250 0.0980],'linewidth',1);
plot(x03,dx03,'*','Color',[0.8500 0.5250 0.0980],'linewidth',1);
plot(x04,dx04,'*','Color',[0.4660 0.6740 0.1880],'linewidth',1);
plot(x05,dx05,'*','Color',[0.8500 0.3250 0.7980],'linewidth',1);
plot(x06,dx06,'*','Color',[0.6350 0.0780 0.1840],'linewidth',1);
plot(x_consensus,y_consensus,'k*','linewidth',1);
legend('$\partial{\mathcal{A}}_1^{\beta}$','$\partial{\mathcal{A}}_2^{\beta}$','$\partial{\mathcal{A}}_3^{\beta}$', '$\partial{\mathcal{A}}_1^{\beta} \cap \partial{\mathcal{A}}_2^{\beta} \cap \partial{\mathcal{A}}_3^{\beta}$', 'Fontsize', 12, 'fontweight','bold','Interpreter','latex')
%legend('$\partial{\mathcal{A}}_1^{\beta}$','$\partial{\mathcal{A}}_2^{\beta}$','$\partial{\mathcal{A}}_3^{\beta}$', 'Fontsize', 12, 'fontweight','bold','Interpreter','latex')
xlabel('$x(t)$', 'FontSize', 18, 'fontweight','bold','Interpreter','latex');
ylabel('$\dot{x}(t)$', 'Fontsize', 18, 'fontweight','bold','Interpreter','latex');
grid on;
hold off;
