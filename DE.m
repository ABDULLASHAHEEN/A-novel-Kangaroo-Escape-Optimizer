
% Differential Evilution optimizer

%% IMPLEMENTATION OF Grey Wolf Optimizer (GWO) %%
 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
 function [fxopt,xopt, FOPT]= DE(SS,MaxIt,lb,ub,dim,fobj,Initial_Sol)

 rand('state',sum(100*clock)); % Different random generator seeds per execution
 
 Acc = 1e-3; % Desired accuracy

 RunStats = [ ]; % Matrix of average statistics
 
 xopt=zeros(dim, 1);
 FOPT=zeros(MaxIt, 1);
  
F=0.5;     %differentiation (or mutation) constant 
CR=0.2;    %crossover constant

%   initialization    =====================================================
X=Initial_Sol;

% for jj=1:dim
% for k=1:SS
% X(k,jj)=lb(1,jj) + (ub(1,jj)-lb(1,jj))*rand();
% end
% end

% Evaluation
for ii=1:SS
XXX=X(ii,:);

old_fitness(ii)=fobj(XXX);
end   
[fitness_sorted I]=sort(old_fitness);
xopt(:,1)=X(I(1),:)';
fxopt=fitness_sorted(1);
FOPT(1,1)=fxopt;
J=old_fitness;  
XX=X;   %Initial population
%======================
 % LOOP OF EVOLUTION OF THE GWO
 %======================
for iter=2:MaxIt         

 %   mutation opeartor ====================================================

for jj = 1:SS % for each individual
% choose three random individuals from population, mutually different and different from j
r(1) = floor(rand()* SS) + 1;
while r(1)==jj
r(1) = floor(rand()* SS) + 1;
end
r(2) = floor(rand()* SS) + 1;
while (r(2)==r(1))||(r(2)==jj)
r(2) = floor(rand()* SS) + 1;
end
r(3) = floor(rand()* SS) + 1;
while (r(3)==r(2))||(r(3)==r(1))||(r(3)==jj)
r(3) = floor(rand()* SS) + 1;
end
b(jj,:)=r;    %to save the different values of r in a matrix
end
   for k=1:SS
   for g=1:dim
v(k,g)=XX(b(k,3),g)+F*(XX(b(k,1),g)-XX(b(k,2),g));
   end
   end
   
%  crossover operator =====================================================
 
for gg=1:dim
    for kk=1:SS
        rr=rand();
        if rr<CR
            U(kk,gg)=v(kk,gg);   %where U is a trial individual (solution)
        else
            U(kk,gg)=XX(kk,gg);
        end
    end
end
 
%check constaraints for control variables================================
%  verify boundary constraintsIf some of parameters of the trial individual 
%  violate the constraints, it is naturally returned into the feasible area.

for i = 1:dim
      for k=1:SS
if (U(k,i)<lb(1,1))|(U(k,i)>ub(1,1))
U(k,i) = lb(1,1) + (ub(1,1)-lb(1,1))*rand();
end
      end
end          

% for i = 1:dim
%       for k=1:SS
% if (U(k,i)<lb(k,i))
% U(k,i) = lb(k,i);
% elseif (U(k,i)>ub(k,i))
% U(k,i) = ub(k,i);
% end
%       end
% end 
       
         
for ii=1:SS
XXX=U(ii,:);

fitness(ii)=fobj(XXX);
end  

JJ=fitness;          %objective function

% Selection operator =====================================================

evaluation=[J' JJ' old_fitness' fitness'];

for d=1:SS
    if evaluation(d,1)< evaluation(d,2)
        new_generation(d,:)=XX(d,:);
        new_eval(d)=J(d);
    else
         new_generation(d,:)=U(d,:);
         new_eval(d)=JJ(d);
    end
end
solution=[new_generation new_eval'];
z=sortrows(solution,(1+dim));
XX=new_generation;
J=new_eval;     
     
% UPDATE Generation INDEXES(GENERAL)
     fxopt=z(1,1+dim);
     xopt(:,1) =z(1,1:dim)';
     FOPT(iter,1)=fxopt;   
 end % End of loop 

% PLOT Convergence characteristics
         

 