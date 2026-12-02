%% Cruise Control - Automated Validation

clear;
clc;
close all;

%% 1. Simulation

out = sim('Cruise_Control_Disturbance');

%% 2. Data extraction

t = out.velocity.Time;
v = out.velocity.Data;

%% 3. Test requirements

v_ref = 20;
max_overshoot = 5;
max_settling_time = 10;
max_final_error = 0.1;
disturbance_time = 30;

disp('Simulation completed successfully');
disp('Data extraction completed successfully');
%% 4. Overshoot calculation

v_max = max(v(t < disturbance_time));

overshoot = max(0, (v_max - v_ref) / v_ref * 100);

fprintf('\n--- TEST 1: Overshoot ---\n');
fprintf('Maximum speed: %.4f m/s\n', v_max);
fprintf('Overshoot: %.2f %%\n', overshoot);

if overshoot <= max_overshoot
    disp('Result: PASS');
else
    disp('Result: FAIL');
end
%% 5. Settling time calculation

t_nom = t(t < disturbance_time);
v_nom = v(t < disturbance_time);

tolerance = 0.05 * v_ref;

outside = find(abs(v_nom - v_ref) > tolerance);

if isempty(outside)
    settling_time = t_nom(1);
elseif outside(end) == length(v_nom)
    settling_time = Inf;
else
    settling_time = t_nom(outside(end) + 1);
end

fprintf('\n--- TEST 2: Settling Time ---\n');
fprintf('Settling time: %.4f s\n', settling_time);

if settling_time <= max_settling_time
    disp('Result: PASS');
else
    disp('Result: FAIL');
end
%% 6. Final error calculation

v_final = interp1(t, v, disturbance_time);

final_error = abs(v_ref - v_final);

fprintf('\n--- TEST 3: Final Error ---\n');
fprintf('Final speed: %.4f m/s\n', v_final);
fprintf('Final error: %.4f m/s\n', final_error);

if final_error <= max_final_error
    disp('Result: PASS');
else
    disp('Result: FAIL');
end
%% 7. Disturbance rejection test

t_dist = t(t >= disturbance_time);
v_dist = v(t >= disturbance_time);

v_min_dist = min(v_dist);

speed_drop = max(0, v_final - v_min_dist);

recovery_error = abs(v_ref - v_dist(end));

fprintf('\n--- TEST 4: Disturbance Rejection ---\n');
fprintf('Minimum speed: %.4f m/s\n', v_min_dist);
fprintf('Speed drop: %.4f m/s\n', speed_drop);
fprintf('Recovered speed: %.4f m/s\n', v_dist(end));
fprintf('Recovery error: %.4f m/s\n', recovery_error);

if recovery_error <= max_final_error
    disp('Result: PASS');
else
    disp('Result: FAIL');
end
%% 8. Automated validation report

Test = [
    "Overshoot";
    "Settling Time";
    "Final Error";
    "Disturbance Rejection"
    ];

Measured = [
    overshoot;
    settling_time;
    final_error;
    recovery_error
    ];

Requirement = [
    max_overshoot;
    max_settling_time;
    max_final_error;
    max_final_error
    ];

Unit = [
    "%";
    "s";
    "m/s";
    "m/s"
    ];

Status = repmat("FAIL", 4, 1);
Status(Measured <= Requirement) = "PASS";

Results = table(Test, Measured, Requirement, Unit, Status);

disp(' ');
disp('===== VALIDATION REPORT =====');
disp(Results);

passed = sum(Status == "PASS");
total = height(Results);

fprintf('Tests passed: %d/%d\n', passed, total);
fprintf('Success rate: %.2f %%\n', 100 * passed / total);
%% 9. Export validation results

filename = 'Cruise_Control_Test_Results.csv';

writetable(Results, filename);

fprintf('\nResults exported successfully.\n');
fprintf('File: %s\n', filename);
%% 10. Automatic performance visualization

figure('Color', 'w');

plot(t, v, 'b', 'LineWidth', 2);
hold on;

yline(v_ref, '--k', 'Reference');
yline(v_ref * 1.05, '--g', '+5%');
yline(v_ref * 0.95, '--g', '-5%');

xline(disturbance_time, '--r', 'Disturbance');

grid on;

xlabel('Time (s)');
ylabel('Speed (m/s)');
title('Cruise Control - Performance Validation');

legend('Simulated speed', 'Location', 'best');

exportgraphics(gcf, 'Cruise_Control_Performance.png', ...
    'Resolution', 300);

disp('Performance graph exported successfully.');