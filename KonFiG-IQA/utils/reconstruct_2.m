function output = reconstruct_2(data,  stilen, source, type)


mat1 = data (strcmp(data(:,2), source) ==1, :);
mat= mat1(strcmp(mat1(:,3), type) ==1, :) ;

res=[];

if strcmp(mat{1,3}, 'plain') == 1
    for i =1:size(mat,1)
        an = mat{i,8};
        if strcmp(an, 'no decision') ~=1
                if str2double(mat{i,5})<str2double(mat{i,7}) 
                        if strcmp(an, 'left') ==1 
                               re1 = [str2double(mat{i,5}), str2double(mat{i,6}), str2double(mat{i,7})];
                               re = [re1;re1];
                               res= [res;re];    
                        elseif strcmp(an, 'right') ==1
                               re1 = [str2double(mat{i,7}), str2double(mat{i,6}), str2double(mat{i,5})];
                               re = [re1;re1];
                               res= [res;re];
                        elseif strcmp(an, 'not sure') ==1 
                               re1 = [str2double(mat{i,5}), str2double(mat{i,6}), str2double(mat{i,7})];
                               re2 = [str2double(mat{i,7}), str2double(mat{i,6}), str2double(mat{i,5})];
                               re = [re1;re2];
                               res= [res;re];         
                        end        
                else 
                        if strcmp(an, 'left') ==1 
                               re1 = [str2double(mat{i,5}), str2double(mat{i,6}), str2double(mat{i,7})];
                               re = [re1;re1];
                               res= [res;re];    
                        elseif strcmp(an, 'right') ==1
                               re1 = [str2double(mat{i,7}), str2double(mat{i,6}), str2double(mat{i,5})];
                               re = [re1;re1];
                               res= [res;re];
                        elseif  strcmp(an, 'not sure') ==1
                               re1 = [str2double(mat{i,5}), str2double(mat{i,6}), str2double(mat{i,7})];
                               re2 = [str2double(mat{i,7}), str2double(mat{i,6}), str2double(mat{i,5})];
                               re = [re1;re2];
                               res= [res;re];        
                        end
                end          
                %
        end
    end

else
    for i =1:size(mat,1)
        an = mat{i,8};
        if strcmp(an, 'no decision') ~=1
                if str2double(mat{i,5})<str2double(mat{i,7}) 
                        if strcmp(an, 'left') ==1 
                               re1 = [str2double(mat{i,7}), str2double(mat{i,6}), str2double(mat{i,5})];
                               re = [re1;re1];
                               res= [res;re];    
                        elseif strcmp(an, 'right') ==1
                               re1 = [str2double(mat{i,5}), str2double(mat{i,6}), str2double(mat{i,7})];
                               re = [re1;re1];
                               res= [res;re];
                        elseif strcmp(an, 'not sure') ==1 
                               re1 = [str2double(mat{i,5}), str2double(mat{i,6}), str2double(mat{i,7})];
                               re2 = [str2double(mat{i,7}), str2double(mat{i,6}), str2double(mat{i,5})];
                               re = [re1;re2];
                               res= [res;re];         
                        end        
                else 
                        if strcmp(an, 'left') ==1 
                               re1 = [str2double(mat{i,7}), str2double(mat{i,6}), str2double(mat{i,5})];
                               re = [re1;re1];
                               res= [res;re];    
                        elseif strcmp(an, 'right') ==1
                               re1 = [str2double(mat{i,5}), str2double(mat{i,6}), str2double(mat{i,7})];
                               re = [re1;re1];
                               res= [res;re];
                        elseif  strcmp(an, 'not sure') ==1
                               re1 = [str2double(mat{i,5}), str2double(mat{i,6}), str2double(mat{i,7})];
                               re2 = [str2double(mat{i,7}), str2double(mat{i,6}), str2double(mat{i,5})];
                               re = [re1;re2];
                               res= [res;re];        
                        end
                end          
                %
        end
    end

end

x0 = sort(rescale(randn(stilen,1), 0, 1) );
%% fminsearch
f = @(x)compute_generaltc(x, res);
options = optimoptions('fmincon','UseParallel', true,  'DiffMinChange',  0.00001);
x = fmincon(f,x0,[],[],[],[],[],[],[], options);
x = sort(x);
x = fmincon(f,x,[],[],[],[],[],[],[], options);

x= (x-x(1) )./0.6745 ;

output = [{mat{1,2}},{mat{1,3}},x];
