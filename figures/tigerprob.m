%sets
action = ['listen' 'open left' 'open right'];
states = ['isLeft' 'isRight'];
observations = ['isInLeft' 'isInRight'];

nActions = 3;
nStates = 2;
nObservations = 2;
h = 7; %time horizon of the problem

% Transition Probabilies
P_listen = [1 0; 0 1];
P_left = [0.5 0.5; 0.5 0.5];
P_right = [0.5 0.5; 0.5 0.5];
PCell = cell(1,3);
PCell{1} = P_listen;
PCell{2} = P_left;
PCell{3} = P_right;
% Observation Probabilies
O_listen = [0.85 0.15; 0.15 0.85];
O_left = [0.5 0.5; 0.5 0.5];
O_right = [0.5 0.5; 0.5 0.5];
OCell = cell(1,3);
OCell{1} = O_listen;
OCell{2} = O_left;
OCell{3} = O_right;
% Immediate Rewards
R_listen = [-1; -1];
R_left = [-100; 10];
R_right = [10; -100];
RCell = cell(1,3);
RCell{1} = R_listen;
RCell{2} = R_left;
RCell{3} = R_right;

alphaVectors = [0 0]'; %there are no immediate rewards at the first moment
%alphaVectors = [3 5; 6 3; 2 1;9 3; 5 6]';


% Belief Space
b = 0:.0001:1;
b0 = [b' 1-b'];
