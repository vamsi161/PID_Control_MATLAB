% function for outputing plots data

function [] = outputPlots( carSpeed)

figure(1)
plot(carSpeed)
xlabel('car speed')
ylabel('input')
grid on
end
