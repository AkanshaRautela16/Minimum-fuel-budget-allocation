function [xc_12, yc_12, beta_min12, swa1_1p_c12, swa1_2p_c12, swa1_1m_c12, swa1_2m_c12, swa2_1p_c12 ,swa2_2p_c12, swa2_1m_c12, swa2_2m_c12, swa3_1p_c12, swa3_2p_c12, swa3_1m_c12, swa3_2m_c12] = case_12(x110,x120, x210, x220, x310, x320,tf)

%% case 12:s_2,s_1,s_3
a_12 = 1;
b_12 = x120 - 1/2*x220 - 1/2*x320 - tf;
c_12 = + 1/2*x120^2 - 1/2*x120*x220 - 1/2*x120*x320 - x210 + 1/4*x220^2 - 1/2*x220*tf + x310 + 1/4*x320^2 + 1/2*x320*tf;

%beta^2 + beta*( 1/2*x220 - 1/2*x320 - tf) - x210 + 1/4*x220^2 - 1/2*x220*x320 - 1/2*x220*tf + x310 + 1/4*x320^2 + 1/2*x320*tf

% Compute discriminant and roots
beta_12 = sqrt(b_12^2 - 4*a_12*c_12);
beta_121 = (-b_12 + beta_12) / (2*a_12);
beta_122 = (-b_12 - beta_12) / (2*a_12);

beta_min12 = min(beta_121, beta_122);

if (beta_min12 < 0)
    if (beta_min12 == beta_121)
        beta_min12 = beta_122;
    else
        beta_min12 = beta_121;
    end
end

% roots = [t_121, t_122];
% 
% % Filter only real positive roots
% valid_roots = roots(imag(roots) == 0 & roots > 0);
% 
% if isempty(valid_roots)
%     beta_min12 = NaN;
%     xc_12 = NaN;
%     yc_12 = NaN;
% else
%     beta_min12 = min(valid_roots);
        
% Calculate yc_5 and xc_5 using beta_min5

yc_12 = -(- beta_min12 - x120);
xc_12 = -(- 1/4*beta_min12*x220 + 1/4*beta_min12*x320 - 1/2*beta_min12*tf - 1/4*x120*x220 + 1/4*x120*x320 - 1/2*x120*tf - 1/2*x210 + 1/8*x220^2 - 1/4*x220*tf - 1/2*x310 - 1/8*x320^2 - 1/4*x320*tf);

% yc - beta - x220
% xc - 1/4*beta*x220 + 1/4*beta*x320 - 1/2*beta*tf - 1/2*x210 - 1/8*x220^2 + 1/4*x220*x320 - 3/4*x220*tf - 1/2*x310 - 1/8*x320^2 - 1/4*x320*tf

%% switching times %%
%% Agent-1 %%
swa1_1p_c12 = (yc_12 + beta_min12 - x120)/2;
swa1_2p_c12 = (yc_12 - beta_min12 + 2*tf - x120)/2;

swa1_1m_c12 = (-yc_12 + beta_min12 + x120)/2;
swa1_2m_c12 = (-yc_12 - beta_min12 + 2*tf + x120)/2;

%% Agent-2 %%
swa2_1p_c12 = (yc_12 + beta_min12 - x220)/2;
swa2_2p_c12 = (yc_12 - beta_min12 + 2*tf - x220)/2;

swa2_1m_c12 = (-yc_12 + beta_min12 + x220)/2;
swa2_2m_c12 = (-yc_12 - beta_min12 + 2*tf + x220)/2;

%% Agent-3 %%
swa3_1p_c12 = (yc_12 + beta_min12 - x320)/2;
swa3_2p_c12 = (yc_12 - beta_min12 + 2*tf - x320)/2;

swa3_1m_c12 = (-yc_12 + beta_min12 + x320)/2;
swa3_2m_c12 = (-yc_12 - beta_min12 + 2*tf + x320)/2;

if ~(xc_12 >= x110 +x120*tf + beta_min12^2/2 && xc_12 <= x110 +x120*tf+beta_min12*tf-beta_min12^2/2)
   beta_min12 = NaN;
end
end
