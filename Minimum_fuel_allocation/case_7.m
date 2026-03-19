function [xc_7, yc_7, beta_min7, swa1_1p_c7, swa1_2p_c7, swa1_1m_c7, swa1_2m_c7, swa2_1p_c7 ,swa2_2p_c7, swa2_1m_c7, swa2_2m_c7, swa3_1p_c7, swa3_2p_c7, swa3_1m_c7, swa3_2m_c7] = case_7(x110, x120, x210, x220, x310, x320, tf)

%% case7: s_3,s_2,s_1
% beta_min7 =  (2*x110 + 1/2*x120^2 - x120*x220 + x120*tf + x220*x320 - 2*x310 - 1/2*x320^2 - x320*tf)/(x120 - x320);
a_7 = 1;
b_7 = - 1/2*x120 + x220 - 1/2*x320 - tf;
c_7 = + x110 + 1/4*x120^2 - 1/2*x120*x220 + 1/2*x120*tf + 1/2*x220^2 - 1/2*x220*x320 - x310 + 1/4*x320^2 - 1/2*x320*tf;

% beta^2+ beta*(- 1/2*x120 + x220 - 1/2*x320 - tf) + x110 + 1/4*x120^2 - 1/2*x120*x220 + 1/2*x120*tf + 1/2*x220^2 - 1/2*x220*x320 - x310 + 1/4*x320^2 - 1/2*x320*tf

% Compute discriminant and roots
beta_7 = sqrt(b_7^2 - 4*a_7*c_7);
beta_71 = (-b_7 + beta_7) / (2*a_7);
beta_72 = (-b_7 - beta_7) / (2*a_7);

beta_min7 = min(beta_71, beta_72);

if (beta_min7 < 0)
    if (beta_min7 == beta_71)
        beta_min7 = beta_72;
    else
        beta_min7 = beta_71;
    end
end

% roots = [t_71, t_72];
% 
% % Filter only real positive roots
% valid_roots = roots(imag(roots) == 0 & roots > 0);
% 
% if isempty(valid_roots)
%     beta_min7 = NaN;
%     xc_7 = NaN;
%     yc_7 = NaN;
% else
%     beta_min7 = min(valid_roots);
        
% Calculate yc_5 and xc_5 using beta_min5

yc_7 = -(- beta_min7 - x220);
xc_7 = -( + 1/4*beta_min7*x120 - 1/4*beta_min7*x320 - 1/2*beta_min7*tf - 1/2*x110 - 1/8*x120^2 + 1/4*x120*x220 - 1/4*x120*tf - 1/4*x220*x320 - 1/2*x220*tf - 1/2*x310 + 1/8*x320^2 - 1/4*x320*tf);

% yc_7 = -(-beta_min7 - x220);
% xc_7 = -( - 1/2*beta_min7^2 - 1/2*beta_min7*x220 + 1/2*beta_min7*x320 - 1/4*x220^2 + 1/2*x220*x320 - 1/2*x220*tf - x310 - 1/4*x320^2 - 1/2*x320*tf);

%% switching times %%
%% Agent-1 %%
swa1_1p_c7 = (yc_7 + beta_min7 - x120)/2;
swa1_2p_c7 = (yc_7 - beta_min7 + 2*tf - x120)/2;

swa1_1m_c7 = (-yc_7 + beta_min7 + x120)/2;
swa1_2m_c7 = (-yc_7 - beta_min7 + 2*tf + x120)/2;

%% Agent-2 %%
swa2_1p_c7 = (yc_7 + beta_min7 - x220)/2;
swa2_2p_c7 = (yc_7 - beta_min7 + 2*tf - x220)/2;

swa2_1m_c7 = (-yc_7 + beta_min7 + x220)/2;
swa2_2m_c7 = (-yc_7 - beta_min7 + 2*tf + x220)/2;

%% Agent-3 %%
swa3_1p_c7 = (yc_7 + beta_min7 - x320)/2;
swa3_2p_c7 = (yc_7 - beta_min7 + 2*tf - x320)/2;

swa3_1m_c7 = (-yc_7 + beta_min7 + x320)/2;
swa3_2m_c7 = (-yc_7 - beta_min7 + 2*tf + x320)/2;
if ~(xc_7 >= x210 +x220*tf + beta_min7^2/2 && xc_7 <= x210 +x220*tf+beta_min7*tf-beta_min7^2/2)
   beta_min7 = NaN;
end

end
