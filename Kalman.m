function [pos vel] = Kalman(z, u, test)
        
    persistent F G H Q R
    persistent x P
    persistent firstRun

    if isempty(firstRun)
        dt = 0.01;

        F = [1, dt; 0, 1];
        G = [0.5*dt*dt; dt];

        H = [1, 0];

        Q = [0.01^2, 0; 0, 0.01^1];
        R = 0.25^2;

        x = [0; 0];
        P = 1 * eye(2);

        firstRun = 1;
    end

    %R = test;

    if z == 0
        x = F*x + G*u;
        P = F*P*F' + Q;
    elseif (z != 0) && (u != 0)
        x = F*x + G*u;
        P = F*P*F' + Q;

        K = P*H'*inv(H*P*H' + R);

        x = x + K*(z - H*x);
        P = (eye(2) - K*H)*P*(eye(2)-K*H)' + K*R*K';
    else 
        K = P*H'*inv(H*P*H' + R);

        x = x + K*(z - H*x);
        P = (eye(2) - K*H)*P*(eye(2)-K*H)' + K*R*K';
    end

    pos = x(1);
    vel = x(2);
end
