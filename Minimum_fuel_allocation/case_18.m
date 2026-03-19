function [xc_18, yc_18, beta_min18, swa1_1p_c18, swa1_2p_c18, swa1_1m_c18, swa1_2m_c18, swa2_1p_c18 ,swa2_2p_c18, swa2_1m_c18, swa2_2m_c18, swa3_1p_c18, swa3_2p_c18, swa3_1m_c18, swa3_2m_c18] = case_18(x110,x120, x210, x220, x310, x320,tf)

%% Case18: s_4,s_1,s_3
a_18 = 1;
b_18 = - 1/2*x220 + 1/2*x320 - tf;
c_18 = - x210 + 1/4*x220^2 - 1/2*x220*x320 - 1/2*x220*tf + x310 + 1/4*x320^2 + 1/2*x320*tf;

%%beta^2 + beta*(- x120 + 1/2*x220 + 1/2*x320 - tf) + 1/2*x120^2 - 1/2*x120*x220 - 1/2*x120*x320 - x210 + 1/4*x220^2 - 1/2*x220*tf + x310 + 1/4*x320^2 + 1/2*x320*tf

% Compute discriminant and roots
beta_18 = sqrt(b_18^2 - 4*a_18*c_18);
beta_181 = (-b_18 + beta_18) / (2*a_18);
beta_182 = (-b_18 - beta_18) / (2*a_18);

beta_min18 = min(beta_181, beta_182);

if (beta_min18 < 0)
    if (beta_min18 == beta_181)
        beta_min18 = beta_182;
    else
        beta_min18 = beta_181;
    end
end

% roots = [t_181, t_182];
% 
% % Filter only real positive roots
% valid_roots = roots(imag(roots) == 0 & roots > 0);
% 
% if isempty(valid_roots)
%     beta_min18 = NaN;
%     xc_18 = NaN;
%     yc_18 = NaN;
% else
%     beta_min18 = min(valid_roots);
        
% Calculate yc_5 and xc_5 using beta_min5

yc_18 = -(+beta_min18 - x220);
xc_18 = -(+ 1/4*beta_min18*x220 - 1/4*beta_min18*x320 + 1/2*beta_min18*tf - 1/2*x210 - 1/8*x220^2 + 1/4*x220*x320 - 3/4*x220*tf - 1/2*x310 - 1/8*x320^2 - 1/4*x320*tf);

% yc + beta - x120
% xc + 1/4*beta*x220 - 1/4*beta*x320 + 1/2*beta*tf - 1/4*x120*x220 + 1/4*x120*x320 - 1/2*x120*tf - 1/2*x210 + 1/8*x220^2 - 1/4*x220*tf - 1/2*x310 - 1/8*x320^2 - 1/4*x320*tf
%% switching times %%
%% Agent-1 %%
swa1_1p_c18 = (yc_18 + beta_min18 - x120)/2;
swa1_2p_c18 = (yc_18 - beta_min18 + 2*tf - x120)/2;

swa1_1m_c18 = (-yc_18 + beta_min18 + x120)/2;
swa1_2m_c18 = (-yc_18 - beta_min18 + 2*tf + x120)/2;

%% Agent-2 %%
swa2_1p_c18 = (yc_18 + beta_min18 - x220)/2;
swa2_2p_c18 = (yc_18 - beta_min18 + 2*tf - x220)/2;

swa2_1m_c18 = (-yc_18 + beta_min18 + x220)/2;
swa2_2m_c18 = (-yc_18 - beta_min18 + 2*tf + x220)/2;

%% Agent-3 %%
swa3_1p_c18 = (yc_18 + beta_min18 - x320)/2;
swa3_2p_c18 = (yc_18 - beta_min18 + 2*tf - x320)/2;

swa3_1m_c18 = (-yc_18 + beta_min18 + x320)/2;
swa3_2m_c18 = (-yc_18 - beta_min18 + 2*tf + x320)/2;

if ~(xc_18 <= x110 +x120*tf - beta_min18^2/2 && xc_18 >= x110 +x120*tf-beta_min18*tf+beta_min18^2/2)
   beta_min18 = NaN;
end
end
