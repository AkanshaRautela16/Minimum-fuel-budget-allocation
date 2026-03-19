function [xc_14, yc_14, beta_min14, swa1_1p_c14, swa1_2p_c14, swa1_1m_c14, swa1_2m_c14, swa2_1p_c14 ,swa2_2p_c14, swa2_1m_c14, swa2_2m_c14, swa3_1p_c14, swa3_2p_c14, swa3_1m_c14, swa3_2m_c14] = case_14(x110,x120, x210, x220, x310, x320,tf)

%% case14: s_1,s_3,s_4
a_14 = 1;
b_14 =  1/2*x120 + 1/2*x220 - x320 - tf;
c_14 = - x110 + 1/4*x120^2 - 1/2*x120*x320 - 1/2*x120*tf + x210 + 1/4*x220^2 - 1/2*x220*x320 + 1/2*x220*tf + 1/2*x320^2;

%beta^2 +beta*( 1/2*x120 + 1/2*x220 - x320 - tf) - x110 + 1/4*x120^2 - 1/2*x120*x320 - 1/2*x120*tf + x210 + 1/4*x220^2 - 1/2*x220*x320 + 1/2*x220*tf + 1/2*x320^2

% Compute discriminant and roots
beta_14 = sqrt(b_14^2 - 4*a_14*c_14);
beta_141 = (-b_14 + beta_14) / (2*a_14);
beta_142 = (-b_14 - beta_14) / (2*a_14);

beta_min14 = min(beta_141, beta_142);

if (beta_min14 < 0)
    if (beta_min14 == beta_141)
        beta_min14 = beta_142;
    else
        beta_min14 = beta_141;
    end
end

% roots = [t_141, t_142];
% 
% % Filter only real positive roots
% valid_roots = roots(imag(roots) == 0 & roots > 0);
% 
% if isempty(valid_roots)
%     beta_min14 = NaN;
%     xc_14 = NaN;
%     yc_14 = NaN;
% else
%     beta_min14 = min(valid_roots);
        
% Calculate yc_5 and xc_5 using beta_min5


yc_14 = -(+beta_min14 - x320);
xc_14 = -( + 1/4*beta_min14*x120 - 1/4*beta_min14*x220 + 1/2*beta_min14*tf - 1/2*x110 + 1/8*x120^2 - 1/4*x120*x320 - 1/4*x120*tf - 1/2*x210 - 1/8*x220^2 + 1/4*x220*x320 - 1/4*x220*tf - 1/2*x320*tf);

% yc + beta - x320
% xc + 1/4*beta*x120 - 1/4*beta*x220 + 1/2*beta*tf - 1/2*x110 + 1/8*x120^2 - 1/4*x120*x320 - 1/4*x120*tf - 1/2*x210 - 1/8*x220^2 + 1/4*x220*x320 - 1/4*x220*tf - 1/2*x320*tf

%% switching times %%
%% Agent-1 %%
swa1_1p_c14 = (yc_14 + beta_min14 - x120)/2;
swa1_2p_c14 = (yc_14 - beta_min14 + 2*tf - x120)/2;

swa1_1m_c14 = (-yc_14 + beta_min14 + x120)/2;
swa1_2m_c14 = (-yc_14 - beta_min14 + 2*tf + x120)/2;

%% Agent-2 %%
swa2_1p_c14 = (yc_14 + beta_min14 - x220)/2;
swa2_2p_c14 = (yc_14 - beta_min14 + 2*tf - x220)/2;

swa2_1m_c14 = (-yc_14 + beta_min14 + x220)/2;
swa2_2m_c14 = (-yc_14 - beta_min14 + 2*tf + x220)/2;

%% Agent-3 %%
swa3_1p_c14 = (yc_14 + beta_min14 - x320)/2;
swa3_2p_c14 = (yc_14 - beta_min14 + 2*tf - x320)/2;

swa3_1m_c14 = (-yc_14 + beta_min14 + x320)/2;
swa3_2m_c14 = (-yc_14 - beta_min14 + 2*tf + x320)/2;

if ~(xc_14 <= x310 +x320*tf - beta_min14^2/2 && xc_14 >= x310 +x320*tf-beta_min14*tf+beta_min14^2/2)
   beta_min14 = NaN;
end
end
