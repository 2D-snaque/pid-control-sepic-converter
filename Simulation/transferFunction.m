syms s;
L1 = 82e-6;
L2 = L1;
C1 = 82e-6;
C2 = 180e-6;
D = 0.6944;
Vg = 6.6;
R = 12.63;
V1 = 6.6;
V2 = 15;
I1 = 2.7;
I2 = 1.188;

A = [0, 0, -(1-D)/L1, -(1-D)/L1; 
     0, 0, D/L2, -(1-D)/L2;
     (1-D)/C1,-D/C1, 0, 0;
     (1-D)/C2, (1-D)/C2, 0, -1/(R*C2)]

B = [1/L1, (V1 + V2)/L1;
    0, (V1 + V2)/L2;
    0, -(I1 + I2)/C1;
    0, -(I1 + I2)/C2]

C = [0 0 0 1];

G = C * inv(s*eye(4)-A) * B;

sym_tf = G(1, 2); 

[n, d] = numden(sym_tf);

num = sym2poly(n);
den = sym2poly(d);

G_tf = tf(num, den)

% 6. Plot the root locus
figure;
rlocus(G_tf);
grid on;
title('Root Locus of Symbolic Transfer Function');

figure;
bode(G_tf);

% 
% [Gm, ~, ~, Wcg] = margin(G_tf);
% 
% if isinf(Gm) || Gm <= 0
%     error('Ziegler-Nichols closed-loop tuning failed. The system does not cross -180 degrees and cannot oscillate stably.');
% end
% 
% 
% Ku = Gm;                     % Ultimate Gain is the absolute open-loop Gain Margin
% Tu = (2 * pi) / Wcg;         % Ultimate Period derived from Phase Crossover Frequency (rad/s)
% 
% fprintf('--- Ziegler-Nichols Ultimate Parameters ---\n');
% fprintf('Ultimate Gain (Ku)     : %0.4f\n', Ku);
% fprintf('Critical Freq (Wcg)    : %0.4f rad/s\n', Wcg);
% fprintf('Ultimate Period (Tu)   : %0.4f seconds\n\n', Tu);
% 
% 
% Kp = 0.60 * Ku;
% Ti = 0.50 * Tu;
% Td = 0.125 * Tu;
% 
% Ki = Kp / Ti;
% Kd = Kp * Td;
% 
% fprintf('--- Calculated PID Parameter Options ---\n');
% 
% fprintf('| Configuration | Proportional (Kp) | Integral (Ki) | Derivative (Kd) |\n');
% fprintf('|---------------|-------------------|---------------|-----------------|\n');
% fprintf('| Classic PID   | %17.4f | %13.4f | %15.4f |\n', Kp, Ki, Kd);
% 
% fprintf('| Pessen Rule   | %17.4f | %13.4f | %15.4f |\n', 0.70*Ku, (0.70*Ku)/(0.40*Tu), (0.70*Ku)*(0.15*Tu));
% 
% fprintf('| No Overshoot  | %17.4f | %13.4f | %15.4f |\n\n', 0.20*Ku, (0.20*Ku)/(0.50*Tu), (0.20*Ku)*(0.33*Tu));
% 
% 
% s = tf('s');
% Controller = Kp + (Ki / s) + (Kd * s); 
% 
% ClosedLoopSys = feedback(Controller * G_tf, 1);
% 
% %% 5. SIMULATE AND PLOT STEP RESPONSE
% figure('Name', 'Ziegler-Nichols PID Closed-Loop Verification', 'Color', [1 1 1]);
% step(ClosedLoopSys, 15); % Simulates step response for 15 seconds
% grid on;
% title('Closed-Loop System Step Response (Classic Z-N PID)');
% xlabel('Time (seconds)');
% ylabel('Amplitude');
% 
% info = stepinfo(ClosedLoopSys);
% fprintf('--- Closed-Loop Transient Response Metrics ---\n');
% fprintf('OvershootPercentage : %0.2f %%\n', info.Overshoot);
% fprintf('RiseTime            : %0.4f seconds\n', info.RiseTime);
% fprintf('SettlingTime        : %0.4f seconds\n', info.SettlingTime);
