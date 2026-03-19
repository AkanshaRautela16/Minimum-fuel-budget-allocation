clc;clear all;
x_consensus=2000
y_consensus=10;
IC = [-3198.4 70; 5200 -50; 0, 50; 3000, -30; 0, 30; 1500, -10];
tf = 100;
agent1_sw=[0.0001, 40];
agent2_sw=[0.0001,40];
agent3_sw = [36.66,96.66];
switching_times_agent1 = [20,80];
switching_times_agent2 = [10, 90];
switching_times_agent3=[16.25,96.25];

%% Consensus States %%
G = ss([0 1;0 0],[0 1]',eye(2), zeros(2,1));
arc_a1 = [0:0.0001:agent1_sw(1,1)]'; arc2_a1 = [agent1_sw(1,1):0.0001:agent1_sw(1,2)]'; arc3_a1 = [agent1_sw(1,2):0.0001:tf]'; 
[Y1a1,~,~] = lsim(G,ones(length(arc_a1),1),arc_a1,[IC(1,1) IC(1,2)]'); 
[Y2a1,~,~] = lsim(G,0*ones(length(arc2_a1),1),arc2_a1,Y1a1(end,:)'); %
[Y3a1,~,~] = lsim(G,-ones(length(arc3_a1),1),arc3_a1,Y2a1(end,:)'); %

arc_a2 = [0:0.0001:agent2_sw(1,1)]'; arc2_a2 = [agent2_sw(1,1):0.0001:agent2_sw(1,2)]'; arc3_a2 = [agent2_sw(1,2):0.001:tf]'; 
[Y1a2,~,~] = lsim(G,-ones(length(arc_a2),1),arc_a2,[IC(2,1) IC(2,2)]'); 
[Y2a2,~,~] = lsim(G,0*ones(length(arc2_a2),1),arc2_a2,Y1a2(end,:)'); %
[Y3a2,~,~] = lsim(G,ones(length(arc3_a2),1),arc3_a2,Y2a2(end,:)'); %

arc_a3 = [0:0.0001:agent3_sw(1,1)]'; arc2_a3 = [agent3_sw(1,1):0.0001:agent3_sw(1,2)]'; arc3_a3 = [agent3_sw(1,2):0.0001:tf]'; 
[Y1a3,~,~] = lsim(G,-ones(length(arc_a3),1),arc_a3,[IC(3,1) IC(3,2)]'); 
[Y2a3,~,~] = lsim(G,0*ones(length(arc2_a3),1),arc2_a3,Y1a3(end,:)'); %
[Y3a3,~,~] = lsim(G,-ones(length(arc3_a3),1),arc3_a3,Y2a3(end,:)'); %

arc_a4 = [0:0.0001:switching_times_agent1(1)]'; arc2_a4 = [switching_times_agent1(1):0.0001:switching_times_agent1(2)]'; arc3_a4 = [switching_times_agent1(2):0.001:tf]'; 
[Y1a4,~,~] = lsim(G,ones(length(arc_a4),1),arc_a4,[IC(4,1) IC(4,2)]'); 
[Y2a4,~,~] = lsim(G,0*ones(length(arc2_a4),1),arc2_a4,Y1a4(end,:)'); %
[Y3a4,~,~] = lsim(G,ones(length(arc3_a4),1),arc3_a4,Y2a4(end,:)'); %

arc_a5 = [0:0.0001:switching_times_agent2(1)]'; arc2_a5 = [switching_times_agent2(1):0.0001:switching_times_agent2(2)]'; arc3_a5 = [switching_times_agent2(2):0.01:tf]'; 
[Y1a5,~,~] = lsim(G,-ones(length(arc_a5),1),arc_a5,[IC(5,1) IC(5,2)]'); 
[Y2a5,~,~] = lsim(G,0*ones(length(arc2_a5),1),arc2_a5,Y1a5(end,:)'); %
[Y3a5,~,~] = lsim(G,-ones(length(arc3_a5),1),arc3_a5,Y2a5(end,:)'); %

arc_a6 = [0:0.0001:switching_times_agent3(1)]'; arc2_a6 = [switching_times_agent3(1):0.0001:switching_times_agent3(2)]'; arc3_a6 = [switching_times_agent3(2):0.01:tf]'; 
[Y1a6,~,~] = lsim(G,ones(length(arc_a6),1),arc_a6,[IC(6,1) IC(6,2)]'); 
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
plot(x_consensus,y_consensus,'kx','Linewidth',2)
legend('$a_1$','$a_2$', '$a_3$', '$a_4$','$a_5$','$a_6$','$\mathbf{x}_{10}$','$\mathbf{x}_{20}$','$\mathbf{x}_{30}$','$\mathbf{x}_{40}$','$\mathbf{x}_{50}$','$\mathbf{x}_{60}$','$\bar{\mathbf{x}}$','Fontsize', 12, 'fontweight','bold','Interpreter','latex')

axis padded

%% control inputs %%
tt = [0:0.01:tf]
s = size(tt)

for i = 1:s(:,2)
    if tt(i) <= agent1_sw(1,1)
        u_1(i) = 1;
    elseif tt(i) <= agent1_sw(1,2)
        u_1(i) = 0;
    else 
        u_1(i) = -1;
    end
end


for j = 1:s(:,2)
    if tt(j) <= agent2_sw(1,1)
        u_2(j) = -1;
    elseif tt(j) <= agent2_sw(1,2)
        u_2(j) = 0;
    else 
        u_2(j) = 1;
    end
end


for k = 1:s(:,2)
    if tt(k) <= agent3_sw(1,1)
        u_3(k) = -1;
    elseif tt(k) <= agent3_sw(1,2)
        u_3(k) = 0;
    else 
        u_3(k) = -1;
    end
end

for k = 1:s(:,2)
    if tt(k) <= switching_times_agent1(1)
        u_4(k) = 1;
    elseif tt(k) <= switching_times_agent1(2)
        u_4(k) = 0;
    else 
        u_4(k) = 1;
    end
end

for k = 1:s(:,2)
    if tt(k) <= switching_times_agent2(1)
        u_5(k) = -1;
    elseif tt(k) <= switching_times_agent2(2)
        u_5(k) = 0;
    else 
        u_5(k) = -1;
    end
end

for k = 1:s(:,2)
    if tt(k) <= switching_times_agent3(1)
        u_6(k) = 1;
    elseif tt(k) <= switching_times_agent3(2)
        u_6(k) = 0;
    else 
        u_6(k) = 1;
    end
end

figure(2);
        plot (tt, u_1,'Color',[0.8500 0.3250 0.0980],'linewidth',2);
        hold on;
        plot (tt, u_2,'Color',[0 0.4470 0.7410],'linewidth',2);
        hold on;
        plot (tt, u_3,'Color',[0.9290 0.6940 0.1250],'linewidth',2);
        hold on;
        plot (tt, u_4,'Color',[0.4660 0.6740 0.1880],'linewidth',2);
        hold on;
        plot (tt, u_5,'Color',[0.3010 0.7450 0.9330],'linewidth',2);
        hold on;
        plot (tt, u_6,'Color',[0.6350 0.0780 0.1840],'linewidth',2);
        xlabel('Time(sec)','Fontsize',16, 'FontWeight','bold');
        ylabel('u(t)','Fontsize',16, 'FontWeight','bold');
        axis([0 102 -1.5 1.5])
 legend('$u_1(t)$','$u_2(t)$', '$u_3(t)$', '$u_4(t)$','$u_5(t)$', '$u_6(t)$','Fontsize', 12, 'fontweight','bold','Interpreter','latex')