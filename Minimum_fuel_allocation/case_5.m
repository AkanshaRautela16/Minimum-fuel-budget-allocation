function [xc_5, yc_5, beta_min5, swa1_1p_c5, swa1_2p_c5, swa1_1m_c5, swa1_2m_c5, swa2_1p_c5 ,swa2_2p_c5, swa2_1m_c5, swa2_2m_c5, swa3_1p_c5, swa3_2p_c5, swa3_1m_c5, swa3_2m_c5] = case_5(x110, x120,x210, x220, x310, x320, tf)

%% case5: s_3,,s_3,s_1
a_5 = x120^2 - 2*x120*x220 + x220^2 ;
b_5 = - 2*x120^2*tf + 4*x120*x220*tf - 2*x220^2*tf; 
c_5 = + 4*x110^2 - 2*x110*x120^2 + 2*x110*x120*x220 + 2*x110*x120*x320 + 4*x110*x120*tf - 8*x110*x210 - 2*x110*x220*x320 - 4*x110*x220*tf + 1/4*x120^4 - 1/2*x120^3*x220 - 1/2*x120^3*x320 - x120^3*tf + 1/2*x120^2*x220^2 + 1/2*x120^2*x220*x320 + x120^2*x220*tf + 2*x120^2*x310 + 1/2*x120^2*x320^2 + 2*x120^2*x320*tf + x120^2*tf^2 + 2*x120*x210*x220 - 2*x120*x210*x320 - 4*x120*x210*tf - 1/2*x120*x220^3 + 1/2*x120*x220^2*x320 + x120*x220^2*tf - 4*x120*x220*x310 - x120*x220*x320^2 - 4*x120*x220*x320*tf - 2*x120*x220*tf^2 + 4*x210^2 - 2*x210*x220^2 + 2*x210*x220*x320 + 4*x210*x220*tf + 1/4*x220^4 - 1/2*x220^3*x320 - x220^3*tf + 2*x220^2*x310 + 1/2*x220^2*x320^2 + 2*x220^2*x320*tf + x220^2*tf^2;

%beta^2*(x120^2 - 2*x120*x220 + x220^2) - 2*beta*x120^2*tf + 4*beta*x120*x220*tf - 2*beta*x220^2*tf + 4*x110^2 + 2*x110*x120^2 - 2*x110*x120*x220 - 2*x110*x120*x320 + 4*x110*x120*tf - 8*x110*x210 + 2*x110*x220*x320 - 4*x110*x220*tf + 1/4*x120^4 - 1/2*x120^3*x220 - 1/2*x120^3*x320 + x120^3*tf + 1/2*x120^2*x220^2 + 1/2*x120^2*x220*x320 - x120^2*x220*tf - 2*x120^2*x310 + 1/2*x120^2*x320^2 - 2*x120^2*x320*tf + x120^2*tf^2 - 2*x120*x210*x220 + 2*x120*x210*x320 - 4*x120*x210*tf - 1/2*x120*x220^3 + 1/2*x120*x220^2*x320 - x120*x220^2*tf + 4*x120*x220*x310 - x120*x220*x320^2 + 4*x120*x220*x320*tf - 2*x120*x220*tf^2 + 4*x210^2 + 2*x210*x220^2 - 2*x210*x220*x320 + 4*x210*x220*tf + 1/4*x220^4 - 1/2*x220^3*x320 + x220^3*tf - 2*x220^2*x310 + 1/2*x220^2*x320^2 - 2*x220^2*x320*tf + x220^2*tf^2

%beta^2*x120^2 - 2*beta^2*x120*x220 + beta^2*x220^2 - 2*beta*x120^2*tf + 4*beta*x120*x220*tf - 2*beta*x220^2*tf + 4*x110^2 + 2*x110*x120^2 - 2*x110*x120*x220 - 2*x110*x120*x320 + 4*x110*x120*tf - 8*x110*x210 + 2*x110*x220*x320 - 4*x110*x220*tf + 1/4*x120^4 - 1/2*x120^3*x220 - 1/2*x120^3*x320 + x120^3*tf + 1/2*x120^2*x220^2 + 1/2*x120^2*x220*x320 - x120^2*x220*tf - 2*x120^2*x310 + 1/2*x120^2*x320^2 - 2*x120^2*x320*tf + x120^2*tf^2 - 2*x120*x210*x220 + 2*x120*x210*x320 - 4*x120*x210*tf - 1/2*x120*x220^3 + 1/2*x120*x220^2*x320 - x120*x220^2*tf + 4*x120*x220*x310 - x120*x220*x320^2 + 4*x120*x220*x320*tf - 2*x120*x220*tf^2 + 4*x210^2 + 2*x210*x220^2 - 2*x210*x220*x320 + 4*x210*x220*tf + 1/4*x220^4 - 1/2*x220^3*x320 + x220^3*tf - 2*x220^2*x310 + 1/2*x220^2*x320^2 - 2*x220^2*x320*tf + x220^2*tf^2

% Compute discriminant and roots
beta_5 = sqrt(b_5^2 - 4*a_5*c_5);
beta_51 = (-b_5 + beta_5) / (2*a_5);
beta_52 = (-b_5 - beta_5) / (2*a_5);

beta_min5 = min(beta_51, beta_52);

if (beta_min5 < 0)
    if (beta_min5 == beta_51)
        beta_min5 = beta_52;
    else
        beta_min5 = beta_51;
    end
end

% roots = [t_51, t_52];
% 
% % Filter only real positive roots
% valid_roots = roots(imag(roots) == 0 & roots > 0);
% 
% if isempty(valid_roots)
%     beta_min5 = NaN;
%     xc_5 = NaN;
%     yc_5 = NaN;
% else
%     beta_min5 = min(valid_roots);
        
% Calculate yc_5 and xc_5 using beta_min5
yc_5 =  -(+ 2*x110 - 1/2*x120^2 + x120*tf - 2*x210 + 1/2*x220^2 - x220*tf)/(x120 - x220);
xc_5 = - (- 1/4*yc_5*x220 + 1/4*yc_5*x320 - 1/2*yc_5*tf - 1/2*x210 + 1/8*x220^2 - 1/4*x220*tf - 1/2*x310 - 1/8*x320^2 - 1/4*x320*tf);


% yc*x120 - yc*x220 - 2*x110 - 1/2*x120^2 - x120*tf + 2*x210 + 1/2*x220^2 + x220*tf
% xc + 1/4*yc*x220 - 1/4*yc*x320 - 1/2*yc*tf - 1/2*x210 - 1/8*x220^2 - 1/4*x220*tf - 1/2*x310 + 1/8*x320^2 - 1/4*x320*tf


%% switching times %%
%% Agent-1 %%
swa1_1p_c5 = (yc_5 + beta_min5 - x120)/2;
swa1_2p_c5 = (yc_5 - beta_min5 + 2*tf - x120)/2;

swa1_1m_c5 = (-yc_5 + beta_min5 + x120)/2;
swa1_2m_c5 = (-yc_5 - beta_min5 + 2*tf + x120)/2;

%% Agent-2 %%
swa2_1p_c5 = (yc_5 + beta_min5 - x220)/2;
swa2_2p_c5 = (yc_5 - beta_min5 + 2*tf - x220)/2;

swa2_1m_c5 = (-yc_5 + beta_min5 + x220)/2;
swa2_2m_c5 = (-yc_5 - beta_min5 + 2*tf + x220)/2;

%% Agent-3 %%
swa3_1p_c5 = (yc_5 + beta_min5 - x320)/2;
swa3_2p_c5 = (yc_5 - beta_min5 + 2*tf - x320)/2;

swa3_1m_c5 = (-yc_5 + beta_min5 + x320)/2;
swa3_2m_c5 = (-yc_5 - beta_min5 + 2*tf + x320)/2;

end
