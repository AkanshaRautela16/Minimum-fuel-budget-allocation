function [xc_10, yc_10, beta_min10, swa1_1p_c10, swa1_2p_c10, swa1_1m_c10, swa1_2m_c10, swa2_1p_c10 ,swa2_2p_c10, swa2_1m_c10, swa2_2m_c10, swa3_1p_c10, swa3_2p_c10, swa3_1m_c10, swa3_2m_c10] = case_10(x110,x120, x210, x220, x310, x320,tf)

%% case10: s_3,s_4,s_1
a_10 = 1;
b_10 = 1/2*x120 - x220 + 1/2*x320 - tf;
c_10 = + x110 + 1/4*x120^2 - 1/2*x120*x220 + 1/2*x120*tf + 1/2*x220^2 - 1/2*x220*x320 - x310 + 1/4*x320^2 - 1/2*x320*tf;

%beta^2 + beta*( 1/2*x120 - x220 + 1/2*x320 - tf) + x110 + 1/4*x120^2 - 1/2*x120*x220 + 1/2*x120*tf + 1/2*x220^2 - 1/2*x220*x320 - x310 + 1/4*x320^2 - 1/2*x320*tf

% Compute discriminant and roots
beta_10 = sqrt(b_10^2 - 4*a_10*c_10);
beta_101 = (-b_10 + beta_10) / (2*a_10);
beta_102 = (-b_10 - beta_10) / (2*a_10);

beta_min10 = min(beta_101, beta_102);

if (beta_min10 < 0)
    if (beta_min10 == beta_101)
        beta_min10 = beta_102;
    else
        beta_min10 = beta_101;
    end
end

% roots = [t_101, t_102];
% 
% % Filter only real positive roots
% valid_roots = roots(imag(roots) == 0 & roots > 0);
% 
% if isempty(valid_roots)
%     beta_min10 = NaN;
%     xc_10 = NaN;
%     yc_10 = NaN;
% else
%     beta_min10 = min(valid_roots);
        
% Calculate yc_5 and xc_5 using beta_min5
yc_10 = -( +beta_min10 - x220);
xc_10 = -(- 1/4*beta_min10*x120 + 1/4*beta_min10*x320 + 1/2*beta_min10*tf - 1/2*x110 - 1/8*x120^2 + 1/4*x120*x220 - 1/4*x120*tf - 1/4*x220*x320 - 1/2*x220*tf - 1/2*x310 + 1/8*x320^2 - 1/4*x320*tf);

% yc + beta - x220
% xc - 1/4*beta*x120 + 1/4*beta*x320 + 1/2*beta*tf - 1/2*x110 - 1/8*x120^2 + 1/4*x120*x220 - 1/4*x120*tf - 1/4*x220*x320 - 1/2*x220*tf - 1/2*x310 + 1/8*x320^2 - 1/4*x320*tf

%% switching times %%
%% Agent-1 %%
swa1_1p_c10 = (yc_10 + beta_min10 - x120)/2;
swa1_2p_c10 = (yc_10 - beta_min10 + 2*tf - x120)/2;

swa1_1m_c10 = (-yc_10 + beta_min10 + x120)/2;
swa1_2m_c10 = (-yc_10 - beta_min10 + 2*tf + x120)/2;

%% Agent-2 %%
swa2_1p_c10 = (yc_10 + beta_min10 - x220)/2;
swa2_2p_c10 = (yc_10 - beta_min10 + 2*tf - x220)/2;

swa2_1m_c10 = (-yc_10 + beta_min10 + x220)/2;
swa2_2m_c10 = (-yc_10 - beta_min10 + 2*tf + x220)/2;

%% Agent-3 %%
swa3_1p_c10 = (yc_10 + beta_min10 - x320)/2;
swa3_2p_c10 = (yc_10 - beta_min10 + 2*tf - x320)/2;

swa3_1m_c10 = (-yc_10 + beta_min10 + x320)/2;
swa3_2m_c10 = (-yc_10 - beta_min10 + 2*tf + x320)/2;

if ~(xc_10 <= x210 +x220*tf - beta_min10^2/2 && xc_10 >= x210 +x220*tf-beta_min10*tf+beta_min10^2/2)
   beta_min10 = NaN;
end
end
