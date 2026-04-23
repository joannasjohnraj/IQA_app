function [rr1, rr2] = getres(alres)

%T=cell2table(alres);
%G = findgroups(T.alres9);
%Tarray = table2array(T(:,1:end-1));


rr1(:,1) = alres(:,1);
rr1(:,2) = ones(size(alres,1), 1);
rr1(:,3) = alres(:, 2);
rr1(:,4) = alres(:,3);

rr2(:,1) = alres(:,2);
rr2(:,2) = ones(size(alres,1),1);
rr2(:,3) = alres(:,1);
rr2(:,4) = alres(:,4);