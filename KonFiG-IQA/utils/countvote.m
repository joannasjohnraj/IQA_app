function sa=countvote(data, type)

c_l=0;
c_r=0;
if strcmp(type, 'F') ==1 || strcmp(type, 'AF') ==1 || strcmp(type, 'ZF') ==1 || strcmp(type, 'AZF') ==1 % with flicker
     for i=1:size(data,1)
            if strcmp( data{i,10}, 'right') ==1 % if strcmp( data{i,5}, 'right') ==1
                c_l=c_l+2;
            elseif strcmp( data{i,10}, 'left') ==1 % elseif strcmp( data{i,5}, 'left') ==1
                c_r=c_r+2;
            else
                c_l=c_l+1;
                c_r=c_r+1;
            end   
     end
else     % without flicier
    for i=1:size(data,1)
            if strcmp( data{i,10}, 'left') ==1  % if strcmp( data{i,5}, 'left') ==1
                c_l=c_l+2;
            elseif strcmp( data{i,10}, 'right') ==1 %  elseif strcmp( data{i,5}, 'right') ==1
                c_r=c_r+2;
            else
                c_l=c_l+1;
                c_r=c_r+1;
            end
    end
end

sa=[{str2double(data{1,4})}, str2double(data{1,6}), c_l, c_r]; %
