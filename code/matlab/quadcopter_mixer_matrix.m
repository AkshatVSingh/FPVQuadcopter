% X-quad normalized mixer matrix
% Inputs: [throttle; roll; pitch; yaw]
% Outputs: [m1; m2; m3; m4]

M = [ 1 -1  1 -1;
      1 -1 -1  1;
      1  1 -1 -1;
      1  1  1  1 ];

disp('Nano225 X-quad mixer matrix:');
disp(M);
