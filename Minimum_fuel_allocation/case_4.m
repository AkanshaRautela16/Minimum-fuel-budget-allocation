function [xc_4, yc_4, beta_min4, swa1_1p_c4, swa1_2p_c4, swa1_1m_c4, swa1_2m_c4, swa2_1p_c4 ,swa2_2p_c4, swa2_1m_c4, swa2_2m_c4, swa3_1p_c4, swa3_2p_c4, swa3_1m_c4, swa3_2m_c4] = case_4(x110, x120,x210, x220, x310, x320, tf)

%% case4: s_3,s_1,s_1
a_4 = x220^2 - 2*x220*x320 + x320^2;
b_4 = - 2*x220^2*tf + 4*x220*x320*tf - 2*x320^2*tf;
c_4 = + 2*x110*x220^2 - 4*x110*x220*x320 + 2*x110*x320^2 + 1/2*x120^2*x220^2 - x120^2*x220*x320 + 1/2*x120^2*x320^2 + 2*x120*x210*x220 - 2*x120*x210*x320 - 1/2*x120*x220^3 + 1/2*x120*x220^2*x320 + 2*x120*x220^2*tf - 2*x120*x220*x310 + 1/2*x120*x220*x320^2 - 4*x120*x220*x320*tf + 2*x120*x310*x320 - 1/2*x120*x320^3 + 2*x120*x320^2*tf + 4*x210^2 - 2*x210*x220^2 + 2*x210*x220*x320 + 4*x210*x220*tf - 8*x210*x310 - 4*x210*x320*tf + 1/4*x220^4 - 1/2*x220^3*x320 - x220^3*tf + 1/2*x220^2*x320^2 + x220^2*x320*tf + x220^2*tf^2 + 2*x220*x310*x320 - 4*x220*x310*tf - 1/2*x220*x320^3 + x220*x320^2*tf - 2*x220*x320*tf^2 + 4*x310^2 - 2*x310*x320^2 + 4*x310*x320*tf + 1/4*x320^4 - x320^3*tf + x320^2*tf^2;

%beta^2*x220^2 - 2*beta^2*x220*x320 + beta^2*x320^2 - 2*beta*x220^2*tf + 4*beta*x220*x320*tf - 2*beta*x320^2*tf + 2*x110*x220^2 - 4*x110*x220*x320 + 2*x110*x320^2 + 1/2*x120^2*x220^2 - x120^2*x220*x320 + 1/2*x120^2*x320^2 + 2*x120*x210*x220 - 2*x120*x210*x320 - 1/2*x120*x220^3 + 1/2*x120*x220^2*x320 + 2*x120*x220^2*tf - 2*x120*x220*x310 + 1/2*x120*x220*x320^2 - 4*x120*x220*x320*tf + 2*x120*x310*x320 - 1/2*x120*x320^3 + 2*x120*x320^2*tf + 4*x210^2 - 2*x210*x220^2 + 2*x210*x220*x320 + 4*x210*x220*tf - 8*x210*x310 - 4*x210*x320*tf + 1/4*x220^4 - 1/2*x220^3*x320 - x220^3*tf + 1/2*x220^2*x320^2 + x220^2*x320*tf + x220^2*tf^2 + 2*x220*x310*x320 - 4*x220*x310*tf - 1/2*x220*x320^3 + x220*x320^2*tf - 2*x220*x320*tf^2 + 4*x310^2 - 2*x310*x320^2 + 4*x310*x320*tf + 1/4*x320^4 - x320^3*tf + x320^2*tf^2

%beta^2*x220^2 - 2*beta^2*x220*x320 + beta^2*x320^2 - 2*beta*x220^2*tf + 4*beta*x220*x320*tf - 2*beta*x320^2*tf + 2*x110*x220^2 - 4*x110*x220*x320 + 2*x110*x320^2 + 1/2*x120^2*x220^2 - x120^2*x220*x320 + 1/2*x120^2*x320^2 + 2*x120*x210*x220 - 2*x120*x210*x320 - 1/2*x120*x220^3 + 1/2*x120*x220^2*x320 + 2*x120*x220^2*tf - 2*x120*x220*x310 + 1/2*x120*x220*x320^2 - 4*x120*x220*x320*tf + 2*x120*x310*x320 - 1/2*x120*x320^3 + 2*x120*x320^2*tf + 4*x210^2 - 2*x210*x220^2 + 2*x210*x220*x320 + 4*x210*x220*tf - 8*x210*x310 - 4*x210*x320*tf + 1/4*x220^4 - 1/2*x220^3*x320 - x220^3*tf + 1/2*x220^2*x320^2 + x220^2*x320*tf + x220^2*tf^2 + 2*x220*x310*x320 - 4*x220*x310*tf - 1/2*x220*x320^3 + x220*x320^2*tf - 2*x220*x320*tf^2 + 4*x310^2 - 2*x310*x320^2 + 4*x310*x320*tf + 1/4*x320^4 - x320^3*tf + x320^2*tf^2

% Compute discriminant and roots
beta_4 = sqrt(b_4^2 - 4*a_4*c_4);
beta_41 = (-b_4 + beta_4) / (2*a_4);
beta_42 = (-b_4 - beta_4) / (2*a_4);

beta_min4 = min(beta_41, beta_42);

if (beta_min4 < 0)
    if (beta_min4 == beta_41)
        beta_min4 = beta_42;
    else
        beta_min4 = beta_41;
    end
end

% roots = [t_41, t_42];
% 
% % Filter only real positive roots
% valid_roots = roots(imag(roots) == 0 & roots > 0);
% 
% if isempty(valid_roots)
%     beta_min4 = NaN;
%     xc_4 = NaN;
%     yc_4 = NaN;
% else
%     beta_min4 = min(valid_roots);
        
% Calculate yc_5 and xc_5 using beta_min5
yc_4 = -(+ 2*x210 - 1/2*x220^2 + x220*tf - 2*x310 + 1/2*x320^2 - x320*tf)/(x220 - x320);
xc_4 = - (+ 1/4*yc_4*x120 - 1/4*yc_4*x320 - 1/2*yc_4*tf - 1/2*x110 - 1/8*x120^2 - 1/4*x120*tf - 1/2*x310 + 1/8*x320^2 - 1/4*x320*tf);

% yc*x220 - yc*x320 + 2*x210 - 1/2*x220^2 + x220*tf - 2*x310 + 1/2*x320^2 - x320*tf;
% xc + 1/4*yc*x120 - 1/4*yc*x320 - 1/2*yc*tf - 1/2*x110 - 1/8*x120^2 - 1/4*x120*tf - 1/2*x310 + 1/8*x320^2 - 1/4*x320*tf


%% switching times %%
%% Agent-1 %%
swa1_1p_c4 = (yc_4 + beta_min4 - x120)/2;
swa1_2p_c4 = (yc_4 - beta_min4 + 2*tf - x120)/2;

swa1_1m_c4 = (-yc_4 + beta_min4 + x120)/2;
swa1_2m_c4 = (-yc_4 - beta_min4 + 2*tf + x120)/2;

%% Agent-2 %%
swa2_1p_c4 = (yc_4 + beta_min4 - x220)/2;
swa2_2p_c4 = (yc_4 - beta_min4 + 2*tf - x220)/2;

swa2_1m_c4 = (-yc_4 + beta_min4 + x220)/2;
swa2_2m_c4 = (-yc_4 - beta_min4 + 2*tf + x220)/2;

%% Agent-3 %%
swa3_1p_c4 = (yc_4 + beta_min4 - x320)/2;
swa3_2p_c4 = (yc_4 - beta_min4 + 2*tf - x320)/2;

swa3_1m_c4 = (-yc_4 + beta_min4 + x320)/2;
 swa3_2m_c4 = (-yc_4 - beta_min4 + 2*tf + x320)/2;

end
