function [xc_2, yc_2, beta_min2, swa1_1p_c2, swa1_2p_c2, swa1_1m_c2, swa1_2m_c2, swa2_1p_c2 ,swa2_2p_c2, swa2_1m_c2, swa2_2m_c2, swa3_1p_c2, swa3_2p_c2, swa3_1m_c2, swa3_2m_c2] = case_2(x110, x120,x210, x220, x310, x320, tf)

%% Case 2: s_1,s_1,s_3
a_2 = x120^2 - 2*x120*x220 + x220^2;
b_2 = - 2*x120^2*tf + 4*x120*x220*tf - 2*x220^2*tf;
c_2 = + 4*x110^2 - 2*x110*x120^2 + 2*x110*x120*x220 + 2*x110*x120*x320 + 4*x110*x120*tf - 8*x110*x210 - 2*x110*x220*x320 - 4*x110*x220*tf + 1/4*x120^4 - 1/2*x120^3*x220 - 1/2*x120^3*x320 - x120^3*tf + 1/2*x120^2*x220^2 + 1/2*x120^2*x220*x320 + x120^2*x220*tf + 2*x120^2*x310 + 1/2*x120^2*x320^2 + 2*x120^2*x320*tf + x120^2*tf^2 + 2*x120*x210*x220 - 2*x120*x210*x320 - 4*x120*x210*tf - 1/2*x120*x220^3 + 1/2*x120*x220^2*x320 + x120*x220^2*tf - 4*x120*x220*x310 - x120*x220*x320^2 - 4*x120*x220*x320*tf - 2*x120*x220*tf^2 + 4*x210^2 - 2*x210*x220^2 + 2*x210*x220*x320 + 4*x210*x220*tf + 1/4*x220^4 - 1/2*x220^3*x320 - x220^3*tf + 2*x220^2*x310 + 1/2*x220^2*x320^2 + 2*x220^2*x320*tf + x220^2*tf^2;

%%
% beta^2*x120^2 - 2*beta^2*x120*x220 + beta^2*x220^2 - 2*beta*x120^2*tf + 4*beta*x120*x220*tf - 2*beta*x220^2*tf + 4*x110^2 + 2*x110*x120^2 - 2*x110*x120*x220 - 2*x110*x120*x320 + 4*x110*x120*tf - 8*x110*x210 + 2*x110*x220*x320 - 4*x110*x220*tf + 1/4*x120^4 - 1/2*x120^3*x220 - 1/2*x120^3*x320 + x120^3*tf + 1/2*x120^2*x220^2 + 1/2*x120^2*x220*x320 - x120^2*x220*tf - 2*x120^2*x310 + 1/2*x120^2*x320^2 - 2*x120^2*x320*tf + x120^2*tf^2 - 2*x120*x210*x220 + 2*x120*x210*x320 - 4*x120*x210*tf - 1/2*x120*x220^3 + 1/2*x120*x220^2*x320 - x120*x220^2*tf + 4*x120*x220*x310 - x120*x220*x320^2 + 4*x120*x220*x320*tf - 2*x120*x220*tf^2 + 4*x210^2 + 2*x210*x220^2 - 2*x210*x220*x320 + 4*x210*x220*tf + 1/4*x220^4 - 1/2*x220^3*x320 + x220^3*tf - 2*x220^2*x310 + 1/2*x220^2*x320^2 - 2*x220^2*x320*tf + x220^2*tf^2
%%
% Compute discriminant and roots
beta_2 = sqrt(b_2^2 - 4*a_2*c_2);
beta_21 = (-b_2 + beta_2) / (2*a_2);
beta_22 = (-b_2 - beta_2) / (2*a_2);

beta_min2 = min(beta_21, beta_22);

if (beta_min2 < 0)
    if (beta_min2 == beta_21)
        beta_min2 = beta_22;
    else
        beta_min2 = beta_21;
    end
end

% roots = [t_21, t_22];

% % Filter only real positive roots
% valid_roots = roots(imag(roots) == 0 & roots > 0);
% 
% if isempty(valid_roots)
%     beta_min2 = NaN;
%     xc_2 = NaN;
%     yc_2 = NaN;
% else
%     beta_min2 = min(valid_roots);
% 
% Calculate yc_5 and xc_5 using beta_min5
yc_2 = -(+ 2*x110 - 1/2*x120^2 + x120*tf - 2*x210 + 1/2*x220^2 - x220*tf)/(x120 - x220);
xc_2 = -(- 1/4*yc_2*x220 + 1/4*yc_2*x320 - 1/2*yc_2*tf - 1/2*x210 + 1/8*x220^2 - 1/4*x220*tf - 1/2*x310 - 1/8*x320^2 - 1/4*x320*tf);

 
% yc*(x120 - x220) - 2*x110 - 1/2*x120^2 - x120*tf + 2*x210 + 1/2*x220^2 + x220*tf
% xc + 1/4*yc*x220 - 1/4*yc*x320 - 1/2*yc*tf - 1/2*x210 - 1/8*x220^2 - 1/4*x220*tf - 1/2*x310 + 1/8*x320^2 - 1/4*x320*tf


%% switching times %%
%% Agent-1 %%
swa1_1p_c2 = (yc_2 + beta_min2 - x120)/2;
swa1_2p_c2 = (yc_2 - beta_min2 + 2*tf - x120)/2;

swa1_1m_c2 = (-yc_2 + beta_min2 + x120)/2;
swa1_2m_c2 = (-yc_2 - beta_min2 + 2*tf + x120)/2;

%% Agent-2 %%
swa2_1p_c2 = (yc_2 + beta_min2 - x220)/2;
swa2_2p_c2 = (yc_2 - beta_min2 + 2*tf - x220)/2;

swa2_1m_c2 = (-yc_2 + beta_min2 + x220)/2;
swa2_2m_c2 = (-yc_2 - beta_min2 + 2*tf + x220)/2;

%% Agent-3 %%
swa3_1p_c2 = (yc_2 + beta_min2 - x320)/2;
swa3_2p_c2 = (yc_2 - beta_min2 + 2*tf - x320)/2;

swa3_1m_c2 = (-yc_2 + beta_min2 + x320)/2;
swa3_2m_c2 = (-yc_2 - beta_min2 + 2*tf + x320)/2;

end
