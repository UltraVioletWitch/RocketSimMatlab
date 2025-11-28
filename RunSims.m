clear; clc; clf;

RocketSim("H");
load sim_data.mat

hold on
figure(1)
set(gca, 'fontsize', 20)
xlabel("Time (s)")
ylabel("Position (m), Velocity (m/s), Acceleration (m/s^2)")
plot(t, pos, 'b-')
plot(t, vel, 'r-')
plot(t, accel, 'g-')
l = legend({"Position", "Velocity", "Acceleration"});
set(l, 'fontsize', 30)
fprintf("The maximum altitude is: %0.2f ft\n", max(pos)*3.281);
fprintf("The maximum velocity is: %0.2f ft/s\n", max(vel)*3.281);
fprintf("The maximum acceleration is: %0.2f g's\n", max(accel)/9.81);

clear;
RocketSim("I");
load sim_data.mat
plot(t, pos, 'b--')
plot(t, vel, 'r--')
plot(t, accel, 'g--')
l = legend({"Position", "Velocity", "Acceleration"});
set(l, 'fontsize', 30)
fprintf("The maximum altitude is: %0.2f ft\n", max(pos)*3.281);
fprintf("The maximum velocity is: %0.2f ft/s\n", max(vel)*3.281);
fprintf("The maximum acceleration is: %0.2f g's\n", max(accel)/9.81);
