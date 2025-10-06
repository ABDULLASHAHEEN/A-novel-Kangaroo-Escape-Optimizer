
%--------------------------------------------------------------------------------------------------------------------------------------------------------
% Main Paper
% Sulaiman Z. Almutairi, Abdullah M. Shaheen
% "A novel Kangaroo Escape Optimizer for Parameter Estimation of Solar Photovoltaic Cells/Modules Via One, Two and Three-Diode Equivalent Circuit Modeling 
% Scientific Reports 2025
%--------------------------------------------------------------------------------------------------------------------------------------------------------

% A novel Kangaroo Escape Optimizer

clear all 
clc
format long

% Initialize parameters
Num_Kangaroo = 50;
MaxIt = 500; 

lb = -100;             
ub = 100;              
dim = 10;

% Define IEEE CEC2022 Function (F1-F12)
No_Runs=5;

for kk=1:12
Fun = kk;

display(['Optimizing: ', num2str(Fun)]);

% Initialization
rng default
for rr=1:No_Runs
% Objective function for IEEE CEC2022 FunctionNum
fobj = @(x) cec22_test_func(x', Fun);

Initial_Sol = repmat(lb, Num_Kangaroo, 1) + rand(Num_Kangaroo, dim) .* (repmat(ub - lb, Num_Kangaroo, 1));

[Best_Score, Best_Sol, Conv_Curve] = KEO(Num_Kangaroo, MaxIt, lb, ub, dim, fobj,Initial_Sol);
display(['The best optimal value of the objective function found by KEO is: ', num2str(Best_Score)]);

[Best_Score, Best_Sol, Conv_Curve] = KEO_Energy_Decay(Num_Kangaroo, MaxIt, lb, ub, dim, fobj,Initial_Sol);
display(['The best optimal value of the objective function found by KEO_Energy_Decay is: ', num2str(Best_Score)]);

[Best_Score, Best_Sol, Conv_Curve] = Caterpillar_fungus(Num_Kangaroo, MaxIt, lb, ub, dim, fobj,Initial_Sol);
display(['The best optimal value of the objective function found by CFO is: ', num2str(Best_Score)]);

[Best_Score, Best_Sol, Conv_Curve] = DE(Num_Kangaroo, MaxIt, lb, ub, dim, fobj,Initial_Sol);
display(['The best optimal value of the objective function found by DE is: ', num2str(Best_Score)]);

[Best_Score, Best_Sol, Conv_Curve] = MShOA(Num_Kangaroo, MaxIt, lb, ub, dim, fobj,Initial_Sol);
display(['The best optimal value of the objective function found by MShOA is: ', num2str(Best_Score)]);

[Best_Score, Best_Sol, Conv_Curve] = PSO(Num_Kangaroo, MaxIt, lb, ub, dim, fobj,Initial_Sol);
display(['The best optimal value of the objective function found by PSO is: ', num2str(Best_Score)]);

[Best_Score, Best_Sol, Conv_Curve] = RIME(Num_Kangaroo, MaxIt, lb, ub, dim, fobj,Initial_Sol);
display(['The best optimal value of the objective function found by RIME is: ', num2str(Best_Score)]);

[Best_Score, Best_Sol, Conv_Curve] = WOA(Num_Kangaroo, MaxIt, lb, ub, dim, fobj,Initial_Sol);
display(['The best optimal value of the objective function found by WOA is: ', num2str(Best_Score)]);

[Best_Score, Best_Sol, Conv_Curve] = WUTP(Num_Kangaroo, MaxIt, lb, ub, dim, fobj,Initial_Sol);
display(['The best optimal value of the objective function found by WUTP is: ', num2str(Best_Score)]);
end

end