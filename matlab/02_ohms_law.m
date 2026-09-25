% 02 Ohm's law: current in A = voltage in V / resistance in ohms.
V = 12;
R = 1000;
I = V / R;
fprintf('I = %.2f mA\n', I * 1000)

% Compare two resistors over 0..12 V.
V = 0:1:12;
I1 = V / 1000;
I2 = V / 2000;
figure
plot(V, I1 * 1000, 'LineWidth', 1.5)
hold on
plot(V, I2 * 1000, 'LineWidth', 1.5)
hold off
xlabel('Voltage (V)')
ylabel('Current (mA)')
title('Ohm''s law: current versus voltage')
legend('R = 1000 ohm', 'R = 2000 ohm', 'Location', 'northwest')
grid on

% Try: change R and explain why the slope changes.
