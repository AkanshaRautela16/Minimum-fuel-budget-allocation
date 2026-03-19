function [xc_13, yc_13, beta_min13, swa1_1p_c13, swa1_2p_c13, swa1_1m_c13, swa1_2m_c13, swa2_1p_c13 ,swa2_2p_c13, swa2_1m_c13, swa2_2m_c13, swa3_1p_c13, swa3_2p_c13, swa3_1m_c13, swa3_2m_c13] = case_13(x110,x120, x210, x220, x310, x320,tf)

%% case13: s_1,s_3,s_2
a_13 = 1;
b_13 = - 1/2*x120 - 1/2*x220 + x320 - tf;
c_13 = - x110 + 1/4*x120^2 - 1/2*x120*x320 - 1/2*x120*tf + x210 + 1/4*x220^2 - 1/2*x220*x320 + 1/2*x220*tf + 1/2*x320^2;

%beta^2 + beta*(- 1/2*x120 - 1/2*x220 + x320 - tf) - x110 + 1/4*x120^2 - 1/2*x120*x320 - 1/2*x120*tf + x210 + 1/4*x220^2 - 1/2*x220*x320 + 1/2*x220*tf + 1/2*x320^2

% Compute discriminant and roots
beta_13 = sqrt(b_13^2 - 4*a_13*c_13);
beta_131 = (-b_13 + beta_13) / (2*a_13);
beta_132 = (-b_13 - beta_13) / (2*a_13);

beta_min13 = min(beta_131, beta_132);

if (beta_min13 < 0)
    if (beta_min13 == beta_131)
        beta_min13 = beta_132;
    else
        beta_min13 = beta_131;
    end
end

% roots = [t_131, t_132];
% 
% % Filter only real positive roots
% valid_roots = roots(imag(roots) == 0 & roots > 0);
% 
% if isempty(valid_roots)
%     beta_min13 = NaN;
%     xc_13 = NaN;
%     yc_13 = NaN;
% else
%     beta_min13 = min(valid_roots);
        
% Calculate yc_5 and xc_5 using beta_min5

yc_13 =-(- beta_min13 - x320);
xc_13 =-(- 1/4*beta_min13*x120 + 1/4*beta_min13*x220 - 1/2*beta_min13*tf - 1/2*x110 + 1/8*x120^2 - 1/4*x120*x320 - 1/4*x120*tf - 1/2*x210 - 1/8*x220^2 + 1/4*x220*x320 - 1/4*x220*tf - 1/2*x320*tf);

% yc - beta - x320
% xc - 1/4*beta*x120 + 1/4*beta*x220 - 1/2*beta*tf - 1/2*x110 + 1/8*x120^2 - 1/4*x120*x320 - 1/4*x120*tf - 1/2*x210 - 1/8*x220^2 + 1/4*x220*x320 - 1/4*x220*tf - 1/2*x320*tf
%% switching times %%
%% Agent-1 %%
swa1_1p_c13 = (yc_13 + beta_min13 - x120)/2;
swa1_2p_c13 = (yc_13 - beta_min13 + 2*tf - x120)/2;

swa1_1m_c13 = (-yc_13 + beta_min13 + x120)/2;
swa1_2m_c13 = (-yc_13 - beta_min13 + 2*tf + x120)/2;

%% Agent-2 %%
swa2_1p_c13 = (yc_13 + beta_min13 - x220)/2;
swa2_2p_c13 = (yc_13 - beta_min13 + 2*tf - x220)/2;

swa2_1m_c13 = (-yc_13 + beta_min13 + x220)/2;
swa2_2m_c13 = (-yc_13 - beta_min13 + 2*tf + x220)/2;

%% Agent-3 %%
swa3_1p_c13 = (yc_13 + beta_min13 - x320)/2;
swa3_2p_c13 = (yc_13 - beta_min13 + 2*tf - x320)/2;

swa3_1m_c13 = (-yc_13 + beta_min13 + x320)/2;
swa3_2m_c13 = (-yc_13 - beta_min13 + 2*tf + x320)/2;

if ~(xc_13 >= x310 +x320*tf + beta_min13^2/2 && xc_13 <= x310 +x320*tf+beta_min13*tf-beta_min13^2/2)
   beta_min13 = NaN;
end
end
