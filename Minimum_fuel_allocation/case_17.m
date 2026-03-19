function [xc_17, yc_17, beta_min17, swa1_1p_c17, swa1_2p_c17, swa1_1m_c17, swa1_2m_c17, swa2_1p_c17 ,swa2_2p_c17, swa2_1m_c17, swa2_2m_c17, swa3_1p_c17, swa3_2p_c17, swa3_1m_c17, swa3_2m_c17] = case_17(x110,x120, x210, x220, x310, x320,tf)

%% case17: s_4,s_3,s_1
a_17 = 1;
b_17 = - 1/2*x220 + 1/2*x320 - tf;
c_17 = + x210 + 1/4*x220^2 - 1/2*x220*x320 + 1/2*x220*tf - x310 + 1/4*x320^2 - 1/2*x320*tf;

%beta^2+  beta*( -x120 + 1/2*x220 + 1/2*x320 - tf) + 1/2*x120^2 - 1/2*x120*x220 - 1/2*x120*x320 + x210 + 1/4*x220^2 + 1/2*x220*tf - x310 + 1/4*x320^2 - 1/2*x320*tf

% Compute discriminant and roots
beta_17 = sqrt(b_17^2 - 4*a_17*c_17);
beta_171 = (-b_17 + beta_17) / (2*a_17);
beta_172 = (-b_17 - beta_17) / (2*a_17);

beta_min17 = min(beta_171, beta_172);

if (beta_min17 < 0)
    if (beta_min17 == beta_171)
        beta_min17 = beta_172;
    else
        beta_min17 = beta_171;
    end
end

% roots = [t_171, t_172];
% 
% % Filter only real positive roots
% valid_roots = roots(imag(roots) == 0 & roots > 0);
% 
% if isempty(valid_roots)
%     beta_min17 = NaN;
%     xc_17 = NaN;
%     yc_17 = NaN;
% else
%     beta_min17 = min(valid_roots);
        
% Calculate yc_5 and xc_5 using beta_min5

yc_17 = -(+ beta_min17 - x220);
xc_17 =-(- 1/4*beta_min17*x220 + 1/4*beta_min17*x320 + 1/2*beta_min17*tf - 1/2*x210 + 1/8*x220^2 - 1/4*x220*x320 - 3/4*x220*tf - 1/2*x310 + 1/8*x320^2 - 1/4*x320*tf);

% yc + beta - x120
% xc - 1/4*beta*x220 + 1/4*beta*x320 + 1/2*beta*tf + 1/4*x120*x220 - 1/4*x120*x320 - 1/2*x120*tf - 1/2*x210 - 1/8*x220^2 - 1/4*x220*tf - 1/2*x310 + 1/8*x320^2 - 1/4*x320*tf

%% switching times %%
%% Agent-1 %%
swa1_1p_c17 = (yc_17 + beta_min17 - x120)/2;
swa1_2p_c17 = (yc_17 - beta_min17 + 2*tf - x120)/2;

swa1_1m_c17 = (-yc_17 + beta_min17 + x120)/2;
swa1_2m_c17 = (-yc_17 - beta_min17 + 2*tf + x120)/2;

%% Agent-2 %%
swa2_1p_c17 = (yc_17 + beta_min17 - x220)/2;
swa2_2p_c17 = (yc_17 - beta_min17 + 2*tf - x220)/2;

swa2_1m_c17 = (-yc_17 + beta_min17 + x220)/2;
swa2_2m_c17 = (-yc_17 - beta_min17 + 2*tf + x220)/2;

%% Agent-3 %%
swa3_1p_c17 = (yc_17 + beta_min17 - x320)/2;
swa3_2p_c17 = (yc_17 - beta_min17 + 2*tf - x320)/2;

swa3_1m_c17 = (-yc_17 + beta_min17 + x320)/2;
swa3_2m_c17 = (-yc_17 - beta_min17 + 2*tf + x320)/2;

if ~(xc_17 <= x110 +x120*tf - beta_min17^2/2 && xc_17 >= x110 +x120*tf-beta_min17*tf+beta_min17^2/2)
   beta_min17 = NaN;
end
end
