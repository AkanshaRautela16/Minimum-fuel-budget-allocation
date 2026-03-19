function [xc_3, yc_3, beta_min3, swa1_1p_c3, swa1_2p_c3, swa1_1m_c3, swa1_2m_c3, swa2_1p_c3 ,swa2_2p_c3, swa2_1m_c3, swa2_2m_c3, swa3_1p_c3, swa3_2p_c3, swa3_1m_c3, swa3_2m_c3] = case_3(x110, x120,x210, x220, x310, x320, tf)

%% Case 3: s_1,s_3,s_3
a_3 = x220^2 - 2*x220*x320 + x320^2;
b_3 = - 2*x220^2*tf + 4*x220*x320*tf - 2*x320^2*tf;
c_3 = - 2*x110*x220^2 + 4*x110*x220*x320 - 2*x110*x320^2 + 1/2*x120^2*x220^2 - x120^2*x220*x320 + 1/2*x120^2*x320^2 - 2*x120*x210*x220 + 2*x120*x210*x320 - 1/2*x120*x220^3 + 1/2*x120*x220^2*x320 - 2*x120*x220^2*tf + 2*x120*x220*x310 + 1/2*x120*x220*x320^2 + 4*x120*x220*x320*tf - 2*x120*x310*x320 - 1/2*x120*x320^3 - 2*x120*x320^2*tf + 4*x210^2 + 2*x210*x220^2 - 2*x210*x220*x320 + 4*x210*x220*tf - 8*x210*x310 - 4*x210*x320*tf + 1/4*x220^4 - 1/2*x220^3*x320 + x220^3*tf + 1/2*x220^2*x320^2 - x220^2*x320*tf + x220^2*tf^2 - 2*x220*x310*x320 - 4*x220*x310*tf - 1/2*x220*x320^3 - x220*x320^2*tf - 2*x220*x320*tf^2 + 4*x310^2 + 2*x310*x320^2 + 4*x310*x320*tf + 1/4*x320^4 + x320^3*tf + x320^2*tf^2;

%beta^2*(x220^2 - 2*x220*x320 + x320^2) - 2*beta*x220^2*tf + 4*beta*x220*x320*tf - 2*beta*x320^2*tf + 2*x110*x220^2 - 4*x110*x220*x320 + 2*x110*x320^2 + 1/2*x120^2*x220^2 - x120^2*x220*x320 + 1/2*x120^2*x320^2 + 2*x120*x210*x220 - 2*x120*x210*x320 - 1/2*x120*x220^3 + 1/2*x120*x220^2*x320 + 2*x120*x220^2*tf - 2*x120*x220*x310 + 1/2*x120*x220*x320^2 - 4*x120*x220*x320*tf + 2*x120*x310*x320 - 1/2*x120*x320^3 + 2*x120*x320^2*tf + 4*x210^2 - 2*x210*x220^2 + 2*x210*x220*x320 + 4*x210*x220*tf - 8*x210*x310 - 4*x210*x320*tf + 1/4*x220^4 - 1/2*x220^3*x320 - x220^3*tf + 1/2*x220^2*x320^2 + x220^2*x320*tf + x220^2*tf^2 + 2*x220*x310*x320 - 4*x220*x310*tf - 1/2*x220*x320^3 + x220*x320^2*tf - 2*x220*x320*tf^2 + 4*x310^2 - 2*x310*x320^2 + 4*x310*x320*tf + 1/4*x320^4 - x320^3*tf + x320^2*tf^2

%beta^2*(x220^2 - 2*x220*x320 + x320^2) - 2*beta*x220^2*tf + 4*beta*x220*x320*tf - 2*beta*x320^2*tf + 2*x110*x220^2 - 4*x110*x220*x320 + 2*x110*x320^2 + 1/2*x120^2*x220^2 - x120^2*x220*x320 + 1/2*x120^2*x320^2 + 2*x120*x210*x220 - 2*x120*x210*x320 - 1/2*x120*x220^3 + 1/2*x120*x220^2*x320 + 2*x120*x220^2*tf - 2*x120*x220*x310 + 1/2*x120*x220*x320^2 - 4*x120*x220*x320*tf + 2*x120*x310*x320 - 1/2*x120*x320^3 + 2*x120*x320^2*tf + 4*x210^2 - 2*x210*x220^2 + 2*x210*x220*x320 + 4*x210*x220*tf - 8*x210*x310 - 4*x210*x320*tf + 1/4*x220^4 - 1/2*x220^3*x320 - x220^3*tf + 1/2*x220^2*x320^2 + x220^2*x320*tf + x220^2*tf^2 + 2*x220*x310*x320 - 4*x220*x310*tf - 1/2*x220*x320^3 + x220*x320^2*tf - 2*x220*x320*tf^2 + 4*x310^2 - 2*x310*x320^2 + 4*x310*x320*tf + 1/4*x320^4 - x320^3*tf + x320^2*tf^2

% Compute discriminant and roots
beta_3 = sqrt(b_3^2 - 4*a_3*c_3);
beta_31 = (-b_3 + beta_3) / (2*a_3);
beta_32 = (-b_3 - beta_3) / (2*a_3);

beta_min3 = min(beta_31, beta_32);

if (beta_min3 < 0)
    if (beta_min3 == beta_31)
        beta_min3 = beta_32;
    else
        beta_min3 = beta_31;
    end
end

% roots = [t_31, t_32];
% 
% % Filter only real positive roots
% valid_roots = roots(imag(roots) == 0 & roots > 0);
% 
% if isempty(valid_roots)
%     beta_min3 = NaN;
%     xc_3 = NaN;
%     yc_3 = NaN;
% else
%     beta_min3 = min(valid_roots);
        
% Calculate yc_5 and xc_5 using beta_min5
yc_3 =  -(- 2*x210 - 1/2*x220^2 - x220*tf + 2*x310 + 1/2*x320^2 + x320*tf)/(x220 - x320);
xc_3 =  -(- 1/4*yc_3*x120 + 1/4*yc_3*x320 - 1/2*yc_3*tf - 1/2*x110 + 1/8*x120^2 - 1/4*x120*tf - 1/2*x310 - 1/8*x320^2 - 1/4*x320*tf);

% yc*x220 - yc*x320 + 2*x210 - 1/2*x220^2 + x220*tf - 2*x310 + 1/2*x320^2 - x320*tf
% xc + 1/4*yc*x120 - 1/4*yc*x320 - 1/2*yc*tf - 1/2*x110 - 1/8*x120^2 - 1/4*x120*tf - 1/2*x310 + 1/8*x320^2 - 1/4*x320*tf


%% switching times %%
%% Agent-1 %%
swa1_1p_c3 = (yc_3 + beta_min3 - x120)/2;
swa1_2p_c3 = (yc_3 - beta_min3 + 2*tf - x120)/2;

swa1_1m_c3 = (-yc_3 + beta_min3 + x120)/2;
swa1_2m_c3 = (-yc_3 - beta_min3 + 2*tf + x120)/2;

%% Agent-2 %%
swa2_1p_c3 = (yc_3 + beta_min3 - x220)/2;
swa2_2p_c3 = (yc_3 - beta_min3 + 2*tf - x220)/2;

swa2_1m_c3 = (-yc_3 + beta_min3 + x220)/2;
swa2_2m_c3 = (-yc_3 - beta_min3 + 2*tf + x220)/2;

%% Agent-3 %%
swa3_1p_c3 = (yc_3 + beta_min3 - x320)/2;
swa3_2p_c3 = (yc_3 - beta_min3 + 2*tf - x320)/2;

swa3_1m_c3 = (-yc_3 + beta_min3 + x320)/2;
swa3_2m_c3 = (-yc_3 - beta_min3 + 2*tf + x320)/2;

end
