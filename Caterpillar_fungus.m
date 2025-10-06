
%% ***************************************************************
%  Caterpillar fungus Optimizer (CFO) source codes version 1.0
%  Developed in MATLAB R2022b 
%  A novel bio-inspired caterpillar fungus (Ophiocordyceps sinensis) optimizer for SOFC parameter identification via GRNN
%  Renewable Energy
%% ***************************************************************

 function [fxopt,xopt, FOPT]= Caterpillar_fungus(SS,MaxIt,lb,ub,dim,fobj,Initial_Sol)

 rand('state',sum(100*clock)); % Different random generator seeds per execution
 
 Acc = 1e-3; % Desired accuracy

 RunStats = [ ]; % Matrix of average statistics
  
 xopt=zeros(dim, 1);
 FOPT=zeros(MaxIt, 1);

Search_Num=SS;
    %% Pre-allocate variable memory
    Cordycepes_P = zeros(Search_Num,dim);
    Cordycepes_F = zeros(1,Search_Num);
%   initialization    =====================================================
Cordycepes_P=Initial_Sol;
for n=1:Search_Num
%     Cordycepes_P(n,:) = (ub-lb).*rand(1,dim)+lb;
    Cordycepes_P(n,:) = BoundCheck( Cordycepes_P(n,:), ub, lb); 
    XXX=Cordycepes_P(n,:);
    Cordycepes_F(1,n) = fobj(XXX);
end
%======================
% Main loop
%======================
for It=1:MaxIt
    
% Phase 1: Exploration_operator
[Search_Num,dim] = size( Cordycepes_P );
[Cordycepes_F,index] = sort( Cordycepes_F );
Cordycepes_P = Cordycepes_P(index,:);
[~,index] = min( Cordycepes_F );
if rand<0.5
     % Spiral rising operator
    r1 = rand;
    beta = 2*cos(pi*r1)*abs( (It/MaxIt)^( r1*randi([1 2]) ) );
    Population_inf(1,:)=Cordycepes_P(index,:)-rand(1,dim).*( Cordycepes_P(index,:)-Cordycepes_P(1,:) )+beta.*( Cordycepes_P(index,:)-Cordycepes_P(1,:) );
else
     % Wave advance operator
    r = rand(1,dim);
    alpha = 2.5*r.*abs( cos(pi*r) );
    Population_inf(1,:) = Cordycepes_P(1,:)-rand(1,dim).*( Cordycepes_P(index,:)-Cordycepes_P(1,:) )+alpha.*( Cordycepes_P(index,:)-Cordycepes_P(1,:) );
end
for n=2:Search_Num
    if rand<0.5
         % Spiral rising operator
        r1 = rand;
        beta = 2*cos(pi*r1)*abs( (It/MaxIt)^( r1*randi([1 2]) ) );
        Population_inf(n,:) = Cordycepes_P(index,:)-rand(1,dim).*( Cordycepes_P(n-1,:)-Cordycepes_P(n,:) )+beta.*( Cordycepes_P(index,:)-Cordycepes_P(n,:) );
    else
         % Wave advance operator
        r = rand(1,dim);
        alpha = 2.5*r.*abs( cos(pi*r) );
        Population_inf(n,:)=Cordycepes_P(n,:)-rand(1,dim).*( Cordycepes_P(n-1,:)-Cordycepes_P(n,:) )+alpha.*( Cordycepes_P(index,:)-Cordycepes_P(n,:) );
    end
end
for n=1:Search_Num
    Population_inf(n,:) = BoundCheck( Population_inf(n,:),ub,lb );
    XXX=Population_inf(n,:);
    Population_fitness(1,n) = fobj(XXX);    
    if Population_fitness(1,n) < Cordycepes_F(1,n)
        Cordycepes_F(1,n) = Population_fitness(1,n);
        Cordycepes_P(n,:) = Population_inf(n,:);
    end
end
newfitness=Cordycepes_F;
newposition=Cordycepes_P;    
    
% Phase 2: Parasitization_operation
[Search_Num,dim] = size( Cordycepes_P );
[~,index] = min( Cordycepes_F );
for n=1:Search_Num
    if rand<0.5
         % Re-parasitic behavior
        e = 3*randn(1,dim);
        Population_inf(n,:) = Cordycepes_P(n,:)+e.*( rand*Cordycepes_P(index,:)-rand*Cordycepes_P(n,:) );
    else
         % Optimal parasitic behavior
        f = rand*((1/MaxIt^2)*It^2-2/MaxIt*It+1);
        Population_inf(n,:) = Cordycepes_P(index,:)+f.*( rand*Cordycepes_P(index,:)-rand*Cordycepes_P(n,:) );
    end
end

for n=1:Search_Num
    Population_inf(n,:) = BoundCheck( Population_inf(n,:),ub,lb );
    XXX=Population_inf(n,:);
    Population_fitness(1,n) = fobj(XXX);    
    if Population_fitness(1,n) < Cordycepes_F(1,n)
        Cordycepes_F(1,n) = Population_fitness(1,n);
        Cordycepes_P(n,:) = Population_inf(n,:);
    end
end
           
% UPDATE Generation INDEXES(GENERAL)
[mm nn ]=sort(Cordycepes_F);
xopt(:,1)=Cordycepes_P(nn(1),:)';
fxopt=min(Cordycepes_F);
FOPT(It,1)=fxopt;  
end % End of loop 


function newX=BoundCheck( X, ub, lb)
    Flag4ub=X>ub;
    Flag4lb=X<lb;
    newX=( X.*(~ (Flag4ub+Flag4lb) ) )+( Flag4ub+Flag4lb ).*( (ub-lb).*rand( 1,length(X) )+lb );

   
