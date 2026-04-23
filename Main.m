% Name: Crank Shaft
% Purpose: To model a crank shaft in ASEN3712
% Date: 4/20/2026
% Authors: Alexander Godbout, Katherine Korobov

clear; clc; close all;

%%----------------------- % 
% ------- Variables ----- %
% ----------------------- % 
b = 4.5; % in
a = 2.5; % in
G = 1.8; % in
D = 0.9; % in
r = D/2; % in
P = 2500; % lbf


%%----------------------- % 
% ---- Reaction Forces -- %
% ----------------------- % 

F_z =-P/2;
T = G*P;
F_x = 0;

% Geometric Parameters

J = pi/2*r^4;
I = pi/4*r^4;
Q = 2/3*r^3;

% Solving
M = F_z*a;

tau_Cyz = abs(F_z*Q/(I*D)); % psi
sigma_Cy = 0;

tau_Dyz = 0;
sigma_Dy =(r*M/I);

% Von Mises
sigma_CVM = sqrt(sigma_Cy^2 + 3*tau_Cyz^2);
sigma_DVM = sqrt(sigma_Dy^2 + 3*tau_Dyz^2);

% FOS
%Only analize Point D as it experiences peak Von Mises Stress
sigma_yeild_titanium = 120*1000; % psi
sigma_yeild_AISI_4140 = 131*1000; % psi
sigma_yeild_AISI_1040 = 90*1000; % psi

n_titanium = sigma_yeild_titanium/sigma_DVM
n_AISI_4140 = sigma_yeild_AISI_4140/sigma_DVM
n_AISI_1040 = sigma_yeild_AISI_1040/sigma_DVM


