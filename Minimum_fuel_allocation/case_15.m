function [xc_15, yc_15, beta_min15, swa1_1p_c15, swa1_2p_c15, swa1_1m_c15, swa1_2m_c15, swa2_1p_c15 ,swa2_2p_c15, swa2_1m_c15, swa2_2m_c15, swa3_1p_c15, swa3_2p_c15, swa3_1m_c15, swa3_2m_c15] = case_15(x110,x120, x210, x220, x310, x320,tf)

%% case15: s_1,s_2,s_3
a_15 = 1;
b_15 = - 1/2*x120 + x220 - 1/2*x320 - tf;
c_15 =  - x110 + 1/4*x120^2 - 1/2*x120*x220 - 1/2*x120*tf + 1/2*x220^2 - 1/2*x220*x320 + x310 + 1/4*x320^2 + 1/2*x320*tf;

%beta^2+beta*(- 1/2*x120 + x220 - 1/2*x320 - tf) - x110 + 1/4*x120^2 - 1/2*x120*x220 - 1/2*x120*tf + 1/2*x220^2 - 1/2*x220*x320 + x310 + 1/4*x320^2 + 1/2*x320*tf

% Compute discriminant and roots
beta_15 = sqrt(b_15^2 - 4*a_15*c_15);
beta_151 = (-b_15 + beta_15) / (2*a_15);
beta_152 = (-b_15 - beta_15) / (2*a_15);

beta_min15 = min(beta_151, beta_152);

if (beta_min15 < 0)
    if (beta_min15 == beta_151)
        beta_min15 = beta_152;
    else
        beta_min15 = beta_151;
    end
end

% roots = [t_151, t_152];
% 
% % Filter only real positive roots
% valid_roots = roots(imag(roots) == 0 & roots > 0);
% 
% if isempty(valid_roots)
%     beta_min15 = NaN;
%     xc_15 = NaN;
%     yc_15 = NaN;
% else
%     beta_min15 = min(valid_roots);
        
% Calculate yc_5 and xc_5 using beta_min5

yc_15 = -(-beta_min15 - x220);
xc_15 = -(- 1/4*beta_min15*x120 + 1/4*beta_min15*x320 - 1/2*beta_min15*tf - 1/2*x110 + 1/8*x120^2 - 1/4*x120*x220 - 1/4*x120*tf + 1/4*x220*x320 - 1/2*x220*tf - 1/2*x310 - 1/8*x320^2 - 1/4*x320*tf);

% yc - beta - x220
% xc - 1/4*beta*x120 + 1/4*beta*x320 - 1/2*beta*tf - 1/2*x110 + 1/8*x120^2 - 1/4*x120*x220 - 1/4*x120*tf + 1/4*x220*x320 - 1/2*x220*tf - 1/2*x310 - 1/8*x320^2 - 1/4*x320*tf
%% switching times %%
%% Agent-1 %%
swa1_1p_c15 = (yc_15 + beta_min15 - x120)/2;
swa1_2p_c15 = (yc_15 - beta_min15 + 2*tf - x120)/2;

swa1_1m_c15 = (-yc_15 + beta_min15 + x120)/2;
swa1_2m_c15 = (-yc_15 - beta_min15 + 2*tf + x120)/2;

%% Agent-2 %%
swa2_1p_c15 = (yc_15 + beta_min15 - x220)/2;
swa2_2p_c15 = (yc_15 - beta_min15 + 2*tf - x220)/2;

swa2_1m_c15 = (-yc_15 + beta_min15 + x220)/2;
swa2_2m_c15 = (-yc_15 - beta_min15 + 2*tf + x220)/2;

%% Agent-3 %%
swa3_1p_c15 = (yc_15 + beta_min15 - x320)/2;
swa3_2p_c15 = (yc_15 - beta_min15 + 2*tf - x320)/2;

swa3_1m_c15 = (-yc_15 + beta_min15 + x320)/2;
swa3_2m_c15 = (-yc_15 - beta_min15 + 2*tf + x320)/2;

if ~(xc_15 >= x210 +x220*tf + beta_min15^2/2 && xc_15 <= x210 +x220*tf+beta_min15*tf-beta_min15^2/2)
   beta_min15 = NaN;
end
end
