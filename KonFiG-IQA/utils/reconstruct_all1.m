function output =reconstruct_all1 (data )
t=cell2table(data);
g = findgroups(t.data13); %g = findgroups(t.data11); 
tarray = table2array(t(:,1:end));
%func = @(x)countvote(x, data{1,3});
func = @(x)countvote(x, data{1,3});
subvotes = splitapply(func,tarray,g); 
    
items=cell2mat( [subvotes(:,1); subvotes(:,2)] );
unitem=unique(items);
%
allres=[];
for i=1:size(subvotes,1)
    it_l=subvotes{i,1};
    it_r=subvotes{i,2};
    for j=1:size(unitem,1)
        if it_l ==unitem(j)
            v_l=j;
            break
        end
    end
    for j=1:size(unitem,1)
        if it_r==unitem(j)
            v_r=j;
            break
        end
    end
    sa=[v_l, v_r, subvotes{i,3}, subvotes{i,4}];
    allres=[allres;sa];
end

% reconstruction 
[rr1_1, rr2_1] =getres(allres);

x0 = sort(randn(13,1));
f1 = @(x)compute_baselinetc(x, rr1_1, rr2_1);
x = zeros(13,1);

options = optimoptions('fmincon','UseParallel', true,  'DiffMinChange', 0.00001);
try
[x, ~]= fmincon(f1,x0,[],[],[],[],[],[],[], options);
x=sort(abs(x));
[x, ~]= fmincon(f1,x,[],[],[],[],[],[],[], options);
end
x= ( x-x(1) )./0.6745 ;

output = [{[data{1,1}, '-', data{1,2}, '-', data{1,3}]},data{1,1}, data{1,2}, data{1,3}, x]       ;