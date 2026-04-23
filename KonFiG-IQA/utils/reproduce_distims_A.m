function reproduce_distims_A(allsav_paras, dirsav )
dirup='KonFiG-IQA/IMAGES/PartA/';

for i=1:size(allsav_paras,1)
    content=allsav_paras{i,1};
    c=strsplit(content, '-');
    type = c{2};
    source=c{1};
    grdname = [source,'_', type, '_0.png'];
    dirsub=[dirup, source, '/', type, '/', grdname];
    grd=imread(dirsub);
    paras=allsav_paras{i,2};
    mkdir([dirsav, source, '/', type, '/'])
    if strcmp(type, 'colordiffusion') ==1
        for j=1:size(paras,2)
            m= paras(j);
            savname = sprintf('%s%s%s%s%s%s%s%s%s%d%s',dirsav, source, '/', type, '/', source, '_', type,'_', j-1, '.png');
            if j==1
                im=grd;
            else
                im=im2uint8(imcolordiffuse(grd, m));
            end
         
            imwrite(im, savname)
        end
    elseif strcmp(type, 'highsharpen') ==1
         for j=1:size(paras,2)
             m= paras(j);
             savname = sprintf('%s%s%s%s%s%s%s%s%s%d%s',dirsav, source, '/', type, '/', source, '_', type,'_', j-1, '.png');
             if j==1
                 im=grd;
             else
                im=im2uint8(imsharpenHi(grd,m));
             end
            imwrite(im, savname)
         end
    elseif strcmp(type, 'jitter') ==1
        for j=1:size(paras,2)
            m= paras(j);
            savname = sprintf('%s%s%s%s%s%s%s%s%s%d%s',dirsav, source, '/', type, '/', source, '_', type,'_', j-1, '.png');
            if j==1
                 im=grd;
            else
                im=im2uint8(imjitter(grd, m));
            end
            imwrite(im, savname)
        end    
    elseif strcmp(type, 'motionblur') ==1
         for j=1:size(paras,2)
              m= paras(j);
              savname = sprintf('%s%s%s%s%s%s%s%s%s%d%s',dirsav, source, '/', type, '/', source, '_', type,'_', j-1, '.png');
              if j==1
                   im=grd;
              else
                   im=immotionblur(grd, m, 45);
              end
             imwrite(im, savname)
        end    
    elseif strcmp(type, 'lensblur') ==1
         for j=1:size(paras,2)
              m= paras(j);
              savname = sprintf('%s%s%s%s%s%s%s%s%s%d%s',dirsav, source, '/', type, '/', source, '_', type,'_', j-1, '.png');
              if j==1
                   im=grd;
              else
                   im=imlensblur(grd, m);
              end
              imwrite(im, savname)
        end    
    elseif strcmp(type, 'multinoise') ==1
         for j=1:size(paras,2)
               m= paras(j);
               savname = sprintf('%s%s%s%s%s%s%s%s%s%d%s',dirsav, source, '/', type, '/', source, '_', type,'_', j-1, '.png');
               if j==1
                   im=grd;
                else
                   im=imspecklenoise(grd, m);
                end
               imwrite(im, savname)
        end    
    elseif strcmp(type, 'jpeg2000')==1
          for j=1:size(paras,2)
                m=paras(j);
                if j==1
                     m=1;
                     imwrite(grd, sprintf('%s%s%s%s%s%s%s%s%s%d%s',dirsav, source, '/', type, '/', source, '_', type,'_', j-1, '.bmp'));
                else
                    imwrite(grd, sprintf('%s%s%s%s%s%s%s%s%s%d%s',dirsav, source, '/', type, '/', source, '_', type,'_', j-1, '.jp2'),'jp2','CompressionRatio', m);
                    imt=  imread(sprintf('%s%s%s%s%s%s%s%s%s%d%s',dirsav, source, '/', type, '/', source, '_', type,'_', j-1, '.jp2'));
                    fd=dirsav;
                    nam=sprintf('%s%s%s%s%s%s%s%s%s%d%s',fd,source,'/',type,'/', source, '_', type, '_',j-1, '.jp2');
                    t3=sprintf('%s%s%s%s%s%s%s%s%s%d%s',fd, source, '/', type, '/', source, '_', type,'_', j-1, '.bmp');
                    system(char(strcat('j2k_to_image -i', {' '} ,nam,{' '}, '-o ', {' '},t3)));
                    delete(nam)
                end
          end
    end
end