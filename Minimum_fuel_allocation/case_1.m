function [xc_1, yc_1, beta_min1, swa1_1p_c1, swa1_2p_c1, swa1_1m_c1, swa1_2m_c1, swa2_1p_c1 ,swa2_2p_c1, swa2_1m_c1, swa2_2m_c1, swa3_1p_c1, swa3_2p_c1, swa3_1m_c1, swa3_2m_c1] = case_1(x110, x120, x210, x220, x310, x320, tf)

%%  Case 1: s_1,s_3,s_1 %% verified
a_1 = x120^2 - 2*x120*x320 + x320^2;
b_1 = - 2*x120^2*tf + 4*x120*x320*tf - 2*x320^2*tf;
c_1 = + 4*x110^2 - 2*x110*x120^2 + 2*x110*x120*x220 + 2*x110*x120*x320 + 4*x110*x120*tf - 2*x110*x220*x320 - 8*x110*x310 - 4*x110*x320*tf + 1/4*x120^4 - 1/2*x120^3*x220 - 1/2*x120^3*x320 - x120^3*tf + 2*x120^2*x210 + 1/2*x120^2*x220^2 + 1/2*x120^2*x220*x320 + 2*x120^2*x220*tf + 1/2*x120^2*x320^2 + x120^2*x320*tf + x120^2*tf^2 - 4*x120*x210*x320 - x120*x220^2*x320 - 2*x120*x220*x310 + 1/2*x120*x220*x320^2 - 4*x120*x220*x320*tf + 2*x120*x310*x320 - 4*x120*x310*tf - 1/2*x120*x320^3 + x120*x320^2*tf - 2*x120*x320*tf^2 + 2*x210*x320^2 + 1/2*x220^2*x320^2 + 2*x220*x310*x320 - 1/2*x220*x320^3 + 2*x220*x320^2*tf + 4*x310^2 - 2*x310*x320^2 + 4*x310*x320*tf + 1/4*x320^4 - x320^3*tf + x320^2*tf^2;

%beta^2*(x120^2 - 2*x120*x320 + x320^2)+ beta*(- 2*x120^2*tf + 4*x120*x320*tf - 2*x320^2*tf) + 4*x110^2 + 2*x110*x120^2 - 2*x110*x120*x220 - 2*x110*x120*x320 + 4*x110*x120*tf + 2*x110*x220*x320 - 8*x110*x310 - 4*x110*x320*tf + 1/4*x120^4 - 1/2*x120^3*x220 - 1/2*x120^3*x320 + x120^3*tf - 2*x120^2*x210 + 1/2*x120^2*x220^2 + 1/2*x120^2*x220*x320 - 2*x120^2*x220*tf + 1/2*x120^2*x320^2 - x120^2*x320*tf + x120^2*tf^2 + 4*x120*x210*x320 - x120*x220^2*x320 + 2*x120*x220*x310 + 1/2*x120*x220*x320^2 + 4*x120*x220*x320*tf - 2*x120*x310*x320 - 4*x120*x310*tf - 1/2*x120*x320^3 - x120*x320^2*tf - 2*x120*x320*tf^2 - 2*x210*x320^2 + 1/2*x220^2*x320^2 - 2*x220*x310*x320 - 1/2*x220*x320^3 - 2*x220*x320^2*tf + 4*x310^2 + 2*x310*x320^2 + 4*x310*x320*tf + 1/4*x320^4 + x320^3*tf + x320^2*tf^2

% Compute discriminant and roots
beta_1 = sqrt(b_1^2 - 4*a_1*c_1);
beta_11 = (-b_1 + beta_1) / (2*a_1);
beta_12 = (-b_1 - beta_1) / (2*a_1);

beta_min1 = min(beta_11, beta_12);

if (beta_min1 < 0)
    if (beta_min1 == beta_11)
        beta_min1 = beta_12;
    else
        beta_min1 = beta_11;
    end
end
        
% Calculate yc_5 and xc_5 using beta_min5

yc_1 = -(+ 2*x110 - 1/2*x120^2 + x120*tf - 2*x310 + 1/2*x320^2 - x320*tf)/(x120 - x320);
xc_1 = - (+ 1/4*yc_1*x220 - 1/4*yc_1*x320 - 1/2*yc_1*tf - 1/2*x210 - 1/8*x220^2 - 1/4*x220*tf - 1/2*x310 + 1/8*x320^2 - 1/4*x320*tf);


% yc*x120 - yc*x320 - 2*x110 - 1/2*x120^2 - x120*tf + 2*x310 + 1/2*x320^2 + x320*tf
% xc - 1/4*yc*x220 + 1/4*yc*x320 - 1/2*yc*tf - 1/2*x210 + 1/8*x220^2 - 1/4*x220*tf - 1/2*x310 - 1/8*x320^2 - 1/4*x320*tf

%% switching times %%
%% Agent-1 %%
swa1_1p_c1 = (yc_1 + beta_min1 - x120)/2;
swa1_2p_c1 = (yc_1 - beta_min1 + 2*tf - x120)/2;

swa1_1m_c1 = (-yc_1 + beta_min1 + x120)/2;
swa1_2m_c1 = (-yc_1 - beta_min1 + 2*tf + x120)/2;

%% Agent-2 %%
swa2_1p_c1  = (yc_1 + beta_min1 - x220)/2;
swa2_2p_c1 = (yc_1 - beta_min1 + 2*tf - x220)/2;

swa2_1m_c1 = (-yc_1 + beta_min1 + x220)/2;
swa2_2m_c1 = (-yc_1 - beta_min1 + 2*tf + x220)/2;

%% Agent-3 %%
swa3_1p_c1 = (yc_1 + beta_min1 - x320)/2;
swa3_2p_c1 = (yc_1 - beta_min1 + 2*tf - x320)/2;

swa3_1m_c1 = (-yc_1 + beta_min1 + x320)/2;
swa3_2m_c1 = (-yc_1 - beta_min1 + 2*tf + x320)/2;

end
