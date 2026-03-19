function [xc_6, yc_6, beta_min6, swa1_1p_c6, swa1_2p_c6, swa1_1m_c6, swa1_2m_c6, swa2_1p_c6 ,swa2_2p_c6, swa2_1m_c6, swa2_2m_c6, swa3_1p_c6, swa3_2p_c6, swa3_1m_c6, swa3_2m_c6] = case_6(x110, x120,x210, x220, x310, x320, tf)

%% case6: s_3,s_1,s_3
a_6 = x120^2 - 2*x120*x320 + x320^2;
b_6 = - 2*x120^2*tf + 4*x120*x320*tf - 2*x320^2*tf;
c_6 = + 4*x110^2 + 2*x110*x120^2 - 2*x110*x120*x220 - 2*x110*x120*x320 + 4*x110*x120*tf + 2*x110*x220*x320 - 8*x110*x310 - 4*x110*x320*tf + 1/4*x120^4 - 1/2*x120^3*x220 - 1/2*x120^3*x320 + x120^3*tf - 2*x120^2*x210 + 1/2*x120^2*x220^2 + 1/2*x120^2*x220*x320 - 2*x120^2*x220*tf + 1/2*x120^2*x320^2 - x120^2*x320*tf + x120^2*tf^2 + 4*x120*x210*x320 - x120*x220^2*x320 + 2*x120*x220*x310 + 1/2*x120*x220*x320^2 + 4*x120*x220*x320*tf - 2*x120*x310*x320 - 4*x120*x310*tf - 1/2*x120*x320^3 - x120*x320^2*tf - 2*x120*x320*tf^2 - 2*x210*x320^2 + 1/2*x220^2*x320^2 - 2*x220*x310*x320 - 1/2*x220*x320^3 - 2*x220*x320^2*tf + 4*x310^2 + 2*x310*x320^2 + 4*x310*x320*tf + 1/4*x320^4 + x320^3*tf + x320^2*tf^2;

%beta^2*x120^2 - 2*beta^2*x120*x320 + beta^2*x320^2 - 2*beta*x120^2*tf + 4*beta*x120*x320*tf - 2*beta*x320^2*tf + 4*x110^2 + 2*x110*x120^2 - 2*x110*x120*x220 - 2*x110*x120*x320 + 4*x110*x120*tf + 2*x110*x220*x320 - 8*x110*x310 - 4*x110*x320*tf + 1/4*x120^4 - 1/2*x120^3*x220 - 1/2*x120^3*x320 + x120^3*tf - 2*x120^2*x210 + 1/2*x120^2*x220^2 + 1/2*x120^2*x220*x320 - 2*x120^2*x220*tf + 1/2*x120^2*x320^2 - x120^2*x320*tf + x120^2*tf^2 + 4*x120*x210*x320 - x120*x220^2*x320 + 2*x120*x220*x310 + 1/2*x120*x220*x320^2 + 4*x120*x220*x320*tf - 2*x120*x310*x320 - 4*x120*x310*tf - 1/2*x120*x320^3 - x120*x320^2*tf - 2*x120*x320*tf^2 - 2*x210*x320^2 + 1/2*x220^2*x320^2 - 2*x220*x310*x320 - 1/2*x220*x320^3 - 2*x220*x320^2*tf + 4*x310^2 + 2*x310*x320^2 + 4*x310*x320*tf + 1/4*x320^4 + x320^3*tf + x320^2*tf^2

% Compute discriminant and roots
beta_6 = sqrt(b_6^2 - 4*a_6*c_6);
beta_61 = (-b_6 + beta_6) / (2*a_6);
beta_62 = (-b_6 - beta_6) / (2*a_6);

beta_min6 = min(beta_61, beta_62);

if (beta_min6 < 0)
    if (beta_min6 == beta_61)
        beta_min6 = beta_62;
    else
        beta_min6 = beta_61;
    end
end

% roots = [t_61, t_62];
% 
% % Filter only real positive roots
% valid_roots = roots(imag(roots) == 0 & roots > 0);
% 
% if isempty(valid_roots)
%     beta_min6 = NaN;
%     xc_6 = NaN;
%     yc_6 = NaN;
% else
%     beta_min6 = min(valid_roots);
        
% Calculate yc_5 and xc_5 using beta_min5
yc_6 =  -(- 2*x110 - 1/2*x120^2 - x120*tf + 2*x310 + 1/2*x320^2 + x320*tf)/(x120 - x320);
xc_6 =  -(- 1/4*yc_6*x220 + 1/4*yc_6*x320 - 1/2*yc_6*tf - 1/2*x210 + 1/8*x220^2 - 1/4*x220*tf - 1/2*x310 - 1/8*x320^2 - 1/4*x320*tf);

% yc*x120 - yc*x320 - 2*x110 - 1/2*x120^2 - x120*tf + 2*x310 + 1/2*x320^2 + x320*tf
% xc - 1/4*yc*x220 + 1/4*yc*x320 - 1/2*yc*tf - 1/2*x210 + 1/8*x220^2 - 1/4*x220*tf - 1/2*x310 - 1/8*x320^2 - 1/4*x320*tf,

% yc_6 = -( beta_min6*(x220 - x320) + 2*x210 - 1/2*x220^2 - 2*x310 + 1/2*x320^2)/(x220 - x320);
% xc_6 = -(yc_6*(- 1/2*beta_min6 + 1/4*x120 - 1/4*x320) - 1/4*beta_min6*(x120 + x320) - 1/2*x110 - 1/8*x120^2 - 1/2*x310 + 1/8*x320^2);

%% switching times %%
%% Agent-1 %%
swa1_1p_c6 = (yc_6 + beta_min6 - x120)/2;
swa1_2p_c6 = (yc_6 - beta_min6 + 2*tf - x120)/2;

swa1_1m_c6 = (-yc_6 + beta_min6 + x120)/2;
swa1_2m_c6 = (-yc_6 - beta_min6 + 2*tf + x120)/2;

%% Agent-2 %%
swa2_1p_c6 = (yc_6 + beta_min6 - x220)/2;
swa2_2p_c6 = (yc_6 - beta_min6 + 2*tf - x220)/2;

swa2_1m_c6 = (-yc_6 + beta_min6 + x220)/2;
swa2_2m_c6 = (-yc_6 - beta_min6 + 2*tf + x220)/2;

%% Agent-3 %%
swa3_1p_c6 = (yc_6 + beta_min6 - x320)/2;
swa3_2p_c6 = (yc_6 - beta_min6 + 2*tf - x320)/2;

swa3_1m_c6 = (-yc_6 + beta_min6 + x320)/2;
swa3_2m_c6 = (-yc_6 - beta_min6 + 2*tf + x320)/2;
end
