function [xc_16, yc_16, beta_min16, swa1_1p_c16, swa1_2p_c16, swa1_1m_c16, swa1_2m_c16, swa2_1p_c16 ,swa2_2p_c16, swa2_1m_c16, swa2_2m_c16, swa3_1p_c16, swa3_2p_c16, swa3_1m_c16, swa3_2m_c16] = case_16(x110,x120, x210, x220, x310, x320,tf)


%% case16: s_1,s_4,s_3
a_16 = 1;
b_16 =  1/2*x120 - x220 + 1/2*x320 - tf;
c_16 = - x110 + 1/4*x120^2 - 1/2*x120*x220 - 1/2*x120*tf + 1/2*x220^2 - 1/2*x220*x320 + x310 + 1/4*x320^2 + 1/2*x320*tf;

%beta^2 + beta*( 1/2*x120 - x220 + 1/2*x320 - tf) - x110 + 1/4*x120^2 - 1/2*x120*x220 - 1/2*x120*tf + 1/2*x220^2 - 1/2*x220*x320 + x310 + 1/4*x320^2 + 1/2*x320*tf

% Compute discriminant and roots
beta_16 = sqrt(b_16^2 - 4*a_16*c_16);
beta_161 = (-b_16 + beta_16) / (2*a_16);
beta_162 = (-b_16 - beta_16) / (2*a_16);

beta_min16 = min(beta_161, beta_162);

if (beta_min16 < 0)
    if (beta_min16 == beta_161)
        beta_min16 = beta_162;
    else
        beta_min16 = beta_161;
    end
end

% roots = [t_161, t_162];
% 
% % Filter only real positive roots
% valid_roots = roots(imag(roots) == 0 & roots > 0);
% 
% if isempty(valid_roots)
%     beta_min16 = NaN;
%     xc_16 = NaN;
%     yc_16 = NaN;
% else
%     beta_min16 = min(valid_roots);
        
% Calculate yc_5 and xc_5 using beta_min5

yc_16 = -(+beta_min16 - x220);
xc_16 = -(+ 1/4*beta_min16*x120 - 1/4*beta_min16*x320 + 1/2*beta_min16*tf - 1/2*x110 + 1/8*x120^2 - 1/4*x120*x220 - 1/4*x120*tf + 1/4*x220*x320 - 1/2*x220*tf - 1/2*x310 - 1/8*x320^2 - 1/4*x320*tf);

% yc + beta - x220
% xc + 1/4*beta*x120 - 1/4*beta*x320 + 1/2*beta*tf - 1/2*x110 + 1/8*x120^2 - 1/4*x120*x220 - 1/4*x120*tf + 1/4*x220*x320 - 1/2*x220*tf - 1/2*x310 - 1/8*x320^2 - 1/4*x320*tf
%% switching times %%
%% Agent-1 %%
swa1_1p_c16 = (yc_16 + beta_min16 - x120)/2;
swa1_2p_c16 = (yc_16 - beta_min16 + 2*tf - x120)/2;
%% 

swa1_1m_c16 = (-yc_16 + beta_min16 + x120)/2;
swa1_2m_c16 = (-yc_16 - beta_min16 + 2*tf + x120)/2;

%% Agent-2 %%
swa2_1p_c16 = (yc_16 + beta_min16 - x220)/2;
swa2_2p_c16 = (yc_16 - beta_min16 + 2*tf - x220)/2;

swa2_1m_c16 = (-yc_16 + beta_min16 + x220)/2;
swa2_2m_c16 = (-yc_16 - beta_min16 + 2*tf + x220)/2;

%% Agent-3 %%
swa3_1p_c16 = (yc_16 + beta_min16 - x320)/2;
swa3_2p_c16 = (yc_16 - beta_min16 + 2*tf - x320)/2;

swa3_1m_c16 = (-yc_16 + beta_min16 + x320)/2;
swa3_2m_c16 = (-yc_16 - beta_min16 + 2*tf + x320)/2;

if ~(xc_16 <= x210 +x220*tf - beta_min16^2/2 && xc_16 >= x210 +x220*tf-beta_min16*tf+beta_min16^2/2)
   beta_min16 = NaN;
end
end
