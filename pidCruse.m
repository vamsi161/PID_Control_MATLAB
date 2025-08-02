
%start up code
run('initVars.m');
tic
posHistory = zeros(1,100); 

%main logic
for index = 1:1:100
    initError = cruseSpeed - currentSpeed;
    integralError = integralError + initError *dt;  % Accumulate error
    derivativeError = (initError - prevError) / dt;
    currentSpeed = currentSpeed + (initError * Kp) + (Ki * integralError);
    currentSpeed = currentSpeed + (Kd * derivativeError);
    posHistory(index) = currentSpeed;  
    prevError = initError;
end

%output code
outputPlots( posHistory)
toc