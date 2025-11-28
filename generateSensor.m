function generateSensor(motor)
    RocketSim(motor);
    load sim_data.mat;
    accelHz = 100;
    acceldt = 1/accelHz;
    altHz = 100;
    altdt = 1/altHz;

    tAccel = 0:acceldt:time;
    accelData = zeros(1, length(tAccel));
    velData = zeros(1, length(tAccel));
    posData = zeros(1, length(tAccel));
    posData(1) = 0.0001;
    tAlt = 0:altdt:time;
    altData = zeros(1, length(tAlt));
    altData(1) = 0.0001;

    i = 2;
    while posData(i-1) > 0 && i < length(tAccel)
        j = find(t == tAccel(i));

        accelData(i) = accel(j) + .01002582*randn;
        velData(i) = velData(i-1) + accelData(i)*acceldt;
        posData(i) = posData(i-1) + velData(i)*acceldt;
        i = i+1;
        %display(accelData(i));
    end

    
    k = 2;
    while k < length(tAlt)
        j = find(t == tAlt(k));
        altData(k) = pos(j) + 0.025*randn;
        %display(j);
        k = k+1;
    end

    save("sensor_data.mat")

    % fprintf("The maximum altitude is: %0.2f ft\n", max(altData)*3.281);
    % fprintf("The maximum velocity is: %0.2f ft/s\n", max(velData)*3.281);
    % fprintf("The maximum acceleration is: %0.2f g's\n", max(accelData)/9.81);

    %clf;
    %figure(1)
    %hold on
    %plot(tAlt, altData, 'r*');
    %plot(t, pos, 'b-')
    %plot(tAccel, posData, 'g*');
    %hold off
end
