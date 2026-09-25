% 04 Half-wave rectifier: diode and resistive load (no filter capacitor).
f = 50;                     % Hz
Vm = 10;                    % V peak
RL = 1000;                  % ohm
Vdrop = 0.7;                % V
t = 0:0.0001:0.04;           % s: two cycles at 50 Hz
Vin = Vm * sin(2 * pi * f * t);
Vout = zeros(size(Vin));
on = Vin > Vdrop;
Vout(on) = Vin(on) - Vdrop;
Iout = Vout / RL;            % A

figure
plot(t * 1000, Vin, t * 1000, Vout, 'LineWidth', 1.5)
xlabel('Time (ms)')
ylabel('Voltage (V)')
title('Half-wave rectifier')
legend('Vin', 'Vout')
grid on

figure
plot(t * 1000, Iout * 1000, 'LineWidth', 1.5)
xlabel('Time (ms)')
ylabel('Load current (mA)')
title('Half-wave rectifier: load current')
grid on

fprintf('Peak Vout = %.2f V; peak Iout = %.2f mA\n', ...
    max(Vout), max(Iout) * 1000)
% Try: Vm = 5, 12, 24 V; f = 50 or 60 Hz; RL = 220, 1000, 4700 ohm.
% For 60 Hz, choose t = 0:0.0001:(2/f) to view about two periods.
