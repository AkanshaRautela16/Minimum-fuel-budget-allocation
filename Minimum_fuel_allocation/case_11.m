function [xc_11, yc_11, beta_min11, swa1_1p_c11, swa1_2p_c11, swa1_1m_c11, swa1_2m_c11, swa2_1p_c11 ,swa2_2p_c11, swa2_1m_c11, swa2_2m_c11, swa3_1p_c11, swa3_2p_c11, swa3_1m_c11, swa3_2m_c11] = case_11(x110,x120, x210, x220, x310, x320,tf)

%% case11:s_2,s_3,s_1
a_11 = 1;
b_11 = x120 - 1/2*x220 - 1/2*x320 - tf;
c_11 = + 1/2*x120^2 - 1/2*x120*x220 - 1/2*x120*x320 + x210 + 1/4*x220^2 + 1/2*x220*tf - x310 + 1/4*x320^2 - 1/2*x320*tf;

% beta^2 + beta*( 1/2*x220 - 1/2*x320 - tf) + x210 + 1/4*x220^2 - 1/2*x220*x320 + 1/2*x220*tf - x310 + 1/4*x320^2 - 1/2*x320*tf

% Compute discriminant and roots
beta_11 = sqrt(b_11^2 - 4*a_11*c_11);
beta_111 = (-b_11 + beta_11) / (2*a_11);
beta_112 = (-b_11 - beta_11) / (2*a_11);

beta_min11 = min(beta_111, beta_112);

if (beta_min11 < 0)
    if (beta_min11 == beta_111)
        beta_min11 = beta_112;
    else
        beta_min11 = beta_111;
    end
end

% roots = [t_111, t_112];
% 
% % Filter only real positive roots
% valid_roots = roots(imag(roots) == 0 & roots > 0);
% 
% if isempty(valid_roots)
%     beta_min11 = NaN;
%     xc_11 = NaN;
%     yc_11 = NaN;
% else
%     beta_min11 = min(valid_roots);
        
% Calculate yc_5 and xc_5 using beta_min5

yc_11 = -(-beta_min11 - x120);
xc_11 = -( + 1/4*beta_min11*x220 - 1/4*beta_min11*x320 - 1/2*beta_min11*tf + 1/4*x120*x220 - 1/4*x120*x320 - 1/2*x120*tf - 1/2*x210 - 1/8*x220^2 - 1/4*x220*tf - 1/2*x310 + 1/8*x320^2 - 1/4*x320*tf);

% yc - beta - x220
% xc + 1/4*beta*x220 - 1/4*beta*x320 - 1/2*beta*tf - 1/2*x210 + 1/8*x220^2 - 1/4*x220*x320 - 3/4*x220*tf - 1/2*x310 + 1/8*x320^2 - 1/4*x320*tf
%% switching times %%
%% Agent-1 %%
swa1_1p_c11 = (yc_11 + beta_min11 - x120)/2;
swa1_2p_c11 = (yc_11 - beta_min11 + 2*tf - x120)/2;

swa1_1m_c11 = (-yc_11 + beta_min11 + x120)/2;
swa1_2m_c11 = (-yc_11 - beta_min11 + 2*tf + x120)/2;

%% Agent-2 %%
swa2_1p_c11 = (yc_11 + beta_min11 - x220)/2;
swa2_2p_c11 = (yc_11 - beta_min11 + 2*tf - x220)/2;

swa2_1m_c11 = (-yc_11 + beta_min11 + x220)/2;
swa2_2m_c11 = (-yc_11 - beta_min11 + 2*tf + x220)/2;

%% Agent-3 %%
swa3_1p_c11 = (yc_11 + beta_min11 - x320)/2;
swa3_2p_c11 = (yc_11 - beta_min11 + 2*tf - x320)/2;

swa3_1m_c11 = (-yc_11 + beta_min11 + x320)/2;
swa3_2m_c11 = (-yc_11 - beta_min11 + 2*tf + x320)/2;

if ~(xc_11 >= x110 +x120*tf + beta_min11^2/2 && xc_11 <= x110 +x120*tf+beta_min11*tf-beta_min11^2/2)
   beta_min11 = NaN;
end
end
