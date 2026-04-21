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

C.tau_yz = abs(F_z*Q/(I*D)); % psi
C.sigma_y = 0;

D.tau_yz = 0;
D.sigma_y =abs(r*M/I);


