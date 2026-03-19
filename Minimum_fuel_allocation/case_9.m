function [xc_9, yc_9, beta_min9, swa1_1p_c9, swa1_2p_c9, swa1_1m_c9, swa1_2m_c9, swa2_1p_c9 ,swa2_2p_c9, swa2_1m_c9, swa2_2m_c9, swa3_1p_c9, swa3_2p_c9, swa3_1m_c9, swa3_2m_c9] = case_9(x110,x120, x210, x220, x310, x320,tf)

%% case9: s_3,s_1,s_4
a_9 = 1;
b_9 =  1/2*x120 + 1/2*x220 - x320 - tf;
c_9 = + x110 + 1/4*x120^2 - 1/2*x120*x320 + 1/2*x120*tf - x210 + 1/4*x220^2 - 1/2*x220*x320 - 1/2*x220*tf + 1/2*x320^2;

%beta^2 + beta*( 1/2*x120 + 1/2*x220 - x320 - tf) + x110 + 1/4*x120^2 - 1/2*x120*x320 + 1/2*x120*tf - x210 + 1/4*x220^2 - 1/2*x220*x320 - 1/2*x220*tf + 1/2*x320^2

%beta^2*x120^2 - 2*beta^2*x120*x320 + beta^2*x320^2 - 2*beta*x120^2*tf + 4*beta*x120*x320*tf - 2*beta*x320^2*tf + 4*x110^2 + 2*x110*x120^2 - 2*x110*x120*x220 - 2*x110*x120*x320 + 4*x110*x120*tf + 2*x110*x220*x320 - 8*x110*x310 - 4*x110*x320*tf + 1/4*x120^4 - 1/2*x120^3*x220 - 1/2*x120^3*x320 + x120^3*tf - 2*x120^2*x210 + 1/2*x120^2*x220^2 + 1/2*x120^2*x220*x320 - 2*x120^2*x220*tf + 1/2*x120^2*x320^2 - x120^2*x320*tf + x120^2*tf^2 + 4*x120*x210*x320 - x120*x220^2*x320 + 2*x120*x220*x310 + 1/2*x120*x220*x320^2 + 4*x120*x220*x320*tf - 2*x120*x310*x320 - 4*x120*x310*tf - 1/2*x120*x320^3 - x120*x320^2*tf - 2*x120*x320*tf^2 - 2*x210*x320^2 + 1/2*x220^2*x320^2 - 2*x220*x310*x320 - 1/2*x220*x320^3 - 2*x220*x320^2*tf + 4*x310^2 + 2*x310*x320^2 + 4*x310*x320*tf + 1/4*x320^4 + x320^3*tf + x320^2*tf^2

% Compute discriminant and roots
beta_9 = sqrt(b_9^2 - 4*a_9*c_9);
beta_91 = (-b_9 + beta_9) / (2*a_9);
beta_92 = (-b_9 - beta_9) / (2*a_9);

beta_min9 = min(beta_91, beta_92);

if (beta_min9 < 0)
    if (beta_min9 == beta_91)
        beta_min9 = beta_92;
    else
        beta_min9 = beta_91;
    end
end

% roots = [t_91, t_92];
% 
% % Filter only real positive roots
% valid_roots = roots(imag(roots) == 0 & roots > 0);
% 
% if isempty(valid_roots)
%     beta_min9 = NaN;
%     xc_9 = NaN;
%     yc_9 = NaN;
% else
%     beta_min9 = min(valid_roots);
        
% Calculate yc_5 and xc_5 using beta_min5

yc_9 = -(+ beta_min9 - x320);
xc_9 = -( - 1/4*beta_min9*x120 + 1/4*beta_min9*x220 + 1/2*beta_min9*tf - 1/2*x110 - 1/8*x120^2 + 1/4*x120*x320 - 1/4*x120*tf - 1/2*x210 + 1/8*x220^2 - 1/4*x220*x320 - 1/4*x220*tf - 1/2*x320*tf);

% yc + beta - x320
% xc - 1/4*beta*x120 + 1/4*beta*x220 + 1/2*beta*tf - 1/2*x110 - 1/8*x120^2 + 1/4*x120*x320 - 1/4*x120*tf - 1/2*x210 + 1/8*x220^2 - 1/4*x220*x320 - 1/4*x220*tf - 1/2*x320*tf


%% switching times %%
%% Agent-1 %%
swa1_1p_c9 = (yc_9 + beta_min9 - x120)/2;
swa1_2p_c9 = (yc_9 - beta_min9 + 2*tf - x120)/2;

swa1_1m_c9 = (-yc_9 + beta_min9 + x120)/2;
swa1_2m_c9 = (-yc_9 - beta_min9 + 2*tf + x120)/2;

%% Agent-2 %%
swa2_1p_c9 = (yc_9 + beta_min9 - x220)/2;
swa2_2p_c9 = (yc_9 - beta_min9 + 2*tf - x220)/2;

swa2_1m_c9 = (-yc_9 + beta_min9 + x220)/2;
swa2_2m_c9 = (-yc_9 - beta_min9 + 2*tf + x220)/2;

%% Agent-3 %%
swa3_1p_c9 = (yc_9 + beta_min9 - x320)/2;
swa3_2p_c9 = (yc_9 - beta_min9 + 2*tf - x320)/2;

swa3_1m_c9 = (-yc_9 + beta_min9 + x320)/2;
swa3_2m_c9 = (-yc_9 - beta_min9 + 2*tf + x320)/2;

if ~(xc_9 <= x310 +x320*tf - beta_min9^2/2 && xc_9 >= x310 +x320*tf-beta_min9*tf+beta_min9^2/2)
   beta_min9 = NaN;
end
end
