% Initialization
tigerprob
% Computation of rewards for fixed action
R_left_b00 = b0*R_left;
R_right_b00 = b0*R_right;
R_listen_b00 = b0*R_listen;
% Plot value functions
subplot(6,1,1)
area([0 0 0.1 0.1], [0 1 1 0],'\pi_0')
hold on;
area([0.9 0.9 1 1], [0 1 1 0],'FaceColor','g')
area([0.1 0.1 0.9 0.9], [0 1 1 0],'FaceColor','r')
hold off;axis([0 1 0 1]);set(gca,'yTick',[]);
set(gca,'xTick',[0.05 0.5 0.95],'XTickLabel', ...
{'Open-Left','Listen','Open-Right'});
title('Optimal Policy');
subplot(6,1,2:6)
plot(b,R_left_b00,'b','LineWidth',2)
hold on;grid on;
plot(b,R_right_b00,'g','LineWidth',2)
plot(b,R_listen_b00,'r','LineWidth',2)
hold off;
legend('Open-Left','Open-Right','Listen','Location','SouthEast')
ylabel('Value function, V(\pi)')
xlabel('Belief Space for \pi_0=Pr(S1=tiger-left)')

print -deps epsFig