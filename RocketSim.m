function RocketSim(motor)

    h0 = 267;

    frequency = 1000;
    dt = 1/frequency;
    time = 100;

    t = 0:dt:time;
    accel = zeros(1, length(t));
    accel(1) = 0;
    vel = zeros(1, length(t));
    vel(1) = 0;
    pos = zeros(1, length(t));
    pos(1) = 0.0001;

    g           = -9.81;             % [m/s^2]
    rocketMass  = 1.5;                 % [kg]
    wetMass     = 0;
    motorMass   = 0;
    thrust      = 0;                 % [N] (avg thrust from motor website)
    force       = 0;                % [N]
    drag        = 0;                 % [N]
    burnTime    = 0;                 % [s]
    paraD1      = 12/(2*39.37);     % [m]
    paraD2      = 36/(2*39.37);     % [m]
    paraCd      = 1.5;
    para        = 0;                 % [N]
    rocketD     = 3.3/(2*39.37);     % [m]
    rocketCd    = 0.75;
    rho0        = 1.225;             % [kg/m^3]
    p0          = 101.325;             % [kPa]
    temp0       = 288.15;


    if motor == "I"
        fprintf("Cesaroni_382I170-14A: \n");
        T = csvread('./Cesaroni_382I170-14A.csv');
        thrust = T(1,2);
        burnTime = max(T(:,1));
        loadedMass = 0.392;
        propellantMass = 187.5;
        burnoutMass = 0.189;
    elseif motor == "H"
        fprintf("AeroTech_HP-H195NT: \n");
        T = csvread('./AeroTech_HP-H195NT.csv');
        thrust = T(1,2);
        burnTime = max(T(:,1));
        loadedMass = 0.196;
        propellantMass = 0.107;
        burnoutMass = loadedMass - propellantMass;
    end

    dryMass = rocketMass + burnoutMass;
    wetMass = rocketMass + loadedMass;

    ascent = true;
    apogee = false;

    i = 2;
    while pos(i-1) > 0 && i < length(t)
        temp = temp0 - 0.0065 * (pos(i-1) + h0);
        p = p0 * (1 - 22.558 * 10 ^ -6 * (pos(i-1) + h0)) ^ 4.2559;
        rho = rho0 * (1 - 22.558 * 10 ^ -6 * (pos(i-1) + h0)) ^ 5.2559;
        %rho = 1.225;

        drag = 0.5*vel(i-1)*vel(i-1)*pi*rocketD*rocketD*rho*rocketCd;

        if thrust != 0
            if ismember(t(i), T(:,1))
                j = find(T(:,1) == t(i));
                thrust = T(j, 2);
            end
            force = thrust + g*wetMass - drag;
            accel(i) = force / wetMass;
        elseif apogee == true
            if pos(i-1) > 250
                para = 0.5 * vel(i-1)*vel(i-1) * paraCd * rho * pi * paraD1*paraD1;
            else
                para = 0.5 * vel(i-1)*vel(i-1) * paraCd * rho * pi * paraD2*paraD2;
            end
            force = para + g*dryMass;
            accel(i) = force / dryMass;
        else
            force = g*dryMass - drag;
            accel(i) = force / dryMass;
        end
    
        vel(i) = vel(i-1) + accel(i)*dt;
        pos(i) = pos(i-1) + vel(i)*dt;
        %display(pos(i));

        if pos(i) <= pos(i - 1)
            ascent = false;
            apogee = true;
        end

        i = i + 1;
    end
    if i < length(t)
        accel(i) = -1 * vel(i-1);
    end
    save("sim_data.mat")
end
