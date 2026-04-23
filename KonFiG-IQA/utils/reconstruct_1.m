function output =reconstruct_1 (data, source, type, distortion )

mat1 = data (strcmp(data(:,2), source) ==1, :);
mat2= mat1(strcmp(mat1(:,3), type) ==1, :) ;
mat= mat2(strcmp(mat2(:,4), distortion) ==1, :) ;

for i = 1:size(mat, 1)
    mat{i, 10} = [mat{i, 6}, '-', mat{i,8}] ;
end

t=cell2table(mat);
g = findgroups(t.mat10); 
tarray = table2array(t(:,1:end));

func = @(x)countvote(x, type) ;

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

%% TRIPLET

[rr1_1, rr2_1] = getres(allres);

x0 = sort(randn(13,1));
f1 = @(x)compute_baselinetc(x, rr1_1, rr2_1);

options = optimoptions('fmincon','UseParallel', true,  'DiffMinChange', 0.000001);
[x, ~]= fmincon(f1,x0,[],[],[],[],[],[],[], options);
%
x=sort(abs(x));
[x, ~]= fmincon(f1,x,[],[],[],[],[],[],[], options);
x = (x - x(1))./0.6745 ; 

output = [{[source, '-', type, '-', distortion]},x] ;
     