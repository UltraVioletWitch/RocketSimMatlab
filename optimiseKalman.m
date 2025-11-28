function optimiseKalman(motor)
    clc;
    maxError = 0;
    avgError = 0;
    minMaxError = 100000;
    mintest = 0;

    for test = 0:100:1000
        [maxError avgError] = testKalman(motor, test);
        if maxError < minMaxError
            minAvgError = avgError;
            minMaxError = minMaxError;
            mintest = test;
        end
    end

    fprintf("The test value with the best performance is %d\n", mintest);
end
