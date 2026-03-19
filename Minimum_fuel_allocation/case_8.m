function [xc_8, yc_8, beta_min8, swa1_1p_c8, swa1_2p_c8, swa1_1m_c8, swa1_2m_c8, swa2_1p_c8 ,swa2_2p_c8, swa2_1m_c8, swa2_2m_c8, swa3_1p_c8, swa3_2p_c8, swa3_1m_c8, swa3_2m_c8] = case_8(x110,x120, x210, x220, x310, x320,tf);

%% case8:s_3,s_1,s_2
a_8 = 1;
b_8 = - 1/2*x120 - 1/2*x220 + x320 - tf;
c_8 = + x110 + 1/4*x120^2 - 1/2*x120*x320 + 1/2*x120*tf - x210 + 1/4*x220^2 - 1/2*x220*x320 - 1/2*x220*tf + 1/2*x320^2;

%beta^2 + beta*(- 1/2*x120 - 1/2*x220 + x320 - tf) + x110 + 1/4*x120^2 - 1/2*x120*x320 + 1/2*x120*tf - x210 + 1/4*x220^2 - 1/2*x220*x320 - 1/2*x220*tf + 1/2*x320^2

% Compute discriminant and roots
beta_8 = sqrt(b_8^2 - 4*a_8*c_8);
beta_81 = (-b_8 + beta_8) / (2*a_8);
beta_82 = (-b_8 - beta_8) / (2*a_8);

beta_min8 = min(beta_81, beta_82);

if (beta_min8 < 0)
    if (beta_min8 == beta_81)
        beta_min8 = beta_82;
    else
        beta_min8 = beta_81;
    end
end

% roots = [t_81, t_82];
% 
% % Filter only real positive roots
% valid_roots = roots(imag(roots) == 0 & roots > 0);
% 
% if isempty(valid_roots)
%     beta_min8 = NaN;
%     xc_8 = NaN;
%     yc_8 = NaN;
% else
%     beta_min8 = min(valid_roots);
        
% Calculate yc_5 and xc_5 using beta_min5

yc_8 = -(-beta_min8 - x320);
xc_8 = -(+ 1/4*beta_min8*x120 - 1/4*beta_min8*x220 - 1/2*beta_min8*tf - 1/2*x110 - 1/8*x120^2 + 1/4*x120*x320 - 1/4*x120*tf - 1/2*x210 + 1/8*x220^2 - 1/4*x220*x320 - 1/4*x220*tf - 1/2*x320*tf);

% yc - beta - x320
% xc + 1/4*beta*x120 - 1/4*beta*x220 - 1/2*beta*tf - 1/2*x110 - 1/8*x120^2 + 1/4*x120*x320 - 1/4*x120*tf - 1/2*x210 + 1/8*x220^2 - 1/4*x220*x320 - 1/4*x220*tf - 1/2*x320*tf

%% switching times %%
%% Agent-1 %%
swa1_1p_c8 = (yc_8 + beta_min8 - x120)/2;
swa1_2p_c8 = (yc_8 - beta_min8 + 2*tf - x120)/2;

swa1_1m_c8 = (-yc_8 + beta_min8 + x120)/2;
swa1_2m_c8 = (-yc_8 - beta_min8 + 2*tf + x120)/2;

%% Agent-2 %%
swa2_1p_c8 = (yc_8 + beta_min8 - x220)/2;
swa2_2p_c8 = (yc_8 - beta_min8 + 2*tf - x220)/2;

swa2_1m_c8 = (-yc_8 + beta_min8 + x220)/2;
swa2_2m_c8 = (-yc_8 - beta_min8 + 2*tf + x220)/2;

%% Agent-3 %%
swa3_1p_c8 = (yc_8 + beta_min8 - x320)/2;
swa3_2p_c8 = (yc_8 - beta_min8 + 2*tf - x320)/2;

swa3_1m_c8 = (-yc_8 + beta_min8 + x320)/2;
swa3_2m_c8 = (-yc_8 - beta_min8 + 2*tf + x320)/2;
if ~(xc_8 >= x310 +x320*tf + beta_min8^2/2 && xc_8 <= x310 +x320*tf+beta_min8*tf-beta_min8^2/2)
   beta_min8 = NaN;
end
end
