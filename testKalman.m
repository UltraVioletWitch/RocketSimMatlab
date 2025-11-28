function [maxError avgError] = testKalman(motor, test)
    close all;

    generateSensor(motor);
    load "./sensor_data.mat"

    Xsaved = zeros(2, length(tAccel));
    Zsaved = zeros(1, length(tAccel));
    sumError = 0;
    error = 0;
    maxError = 0;
    avgError = 0;

    for k=1:length(tAccel)
        a = accelData(k);
        alt = altData(k);

        [p v] = Kalman(0, a, test);
        [p v] = Kalman(alt, 0, test);

        Xsaved(:, k) = [p v];
        j = find(t == tAlt(k));
        if pos(j) > 0
            sumError = sumError + abs((pos(j) - Xsaved(1, k)));
            error = abs((pos(j) - Xsaved(1,k)));
            avgError = (avgError * (k-1) + error) / k;
            if error > maxError
                maxError = error;
                maxIndex = k;
            end
        end
        Zsaved(k) = altData(k);
    end

    fprintf("The maximum error is %0.2f mm\n", maxError * 1000);
    fprintf("This occurs at time t = %0.2f s\n", tAlt(maxIndex));
    fprintf("The average error is %0.2f mm\n", avgError * 1000);

    hold on
    figure(1)
    plot(tAlt, Xsaved(1, :), 'b-')
    plot(tAlt, Zsaved, 'r*')
    plot(tAccel, posData, 'g*')
    plot(t, pos, 'k-')
end
