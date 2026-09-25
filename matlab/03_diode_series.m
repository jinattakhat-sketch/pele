% 03 Series diode: supply Es, resistor Rs, silicon diode.
% Approximation: diode ON only when Es > 0.7 V.
Es = 5;
Rs = 1000;
Vdrop = 0.7;
if Es > Vdrop
    IF = (Es - Vdrop) / Rs;   % A
    VF = Vdrop;              % V
else
    IF = 0;
    VF = Es;
end
fprintf('Es = %.2f V: IF = %.2f mA, VF = %.2f V\n', ...
    Es, IF * 1000, VF)

% Sweep supply voltage; logical indexing avoids negative forward current.
EsValues = 0:0.1:12;
IFValues = zeros(size(EsValues));
VFValues = EsValues;
on = EsValues > Vdrop;
IFValues(on) = (EsValues(on) - Vdrop) / Rs;
VFValues(on) = Vdrop;
figure
plot(EsValues, IFValues * 1000, 'LineWidth', 1.5)
xlabel('Supply voltage Es (V)')
ylabel('Diode current IF (mA)')
title('Series diode: supply voltage versus current')
grid on

% Try: set Es to 0.5 V, 0.7 V and 12 V; then set Rs to 470 ohm.
% Optional: plot VFValues against IFValues; explain the vertical section.
