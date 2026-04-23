function reproduce_distims_B(allsav_paras, dirsav )
dirup='IMAGES/PartB/';

for i=1:size(allsav_paras,1)
    content=allsav_paras{i,1};
    c=strsplit(content, '-');
    type = c{2};
    source=c{1};
    grdname = [source,'_', type, '_PartB_0.png'];
    dirsub=[dirup, source, '/', type, '/', grdname];
    grd=imread(dirsub);
    paras=allsav_paras{i,2};
    mkdir([dirsav, source, '/', type, '/'])

         for j=1:size(paras,2)
              m= paras(j);
              savname = sprintf('%s%s%s%s%s%s%s%s%s%d%s',dirsav, source, '/', type, '/', source, '_', type,'_PartB_', j-1, '.png');
              if j==1
                   im=grd;
              else
                   im=immotionblur(grd, m, 45);
              end
             imwrite(im, savname)
        end    
 
end