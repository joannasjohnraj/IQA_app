function xprime = generate_ampli(ref, dist, alpha)

x=double(ref);
x_r=x(:,:,1);
x_g=x(:,:,2);
x_b=x(:,:,3);

x_hat=double(dist); 
x_hat_r=x_hat(:,:,1);
x_hat_g=x_hat(:,:,2);
x_hat_b=x_hat(:,:,3);
diff_r=[x_hat_r - x_r];
diff_g=[x_hat_g - x_g];
diff_b=[x_hat_b - x_b];

for i=1: size(diff_r,1)
  for j=1:size(diff_r,2)
           if diff_r(i,j)>0
                 alphamax_r=(255 - x_r(i,j))/(x_hat_r(i,j) - x_r(i,j));    
           elseif diff_r(i,j)<0
                  alphamax_r = -x_r(i,j)/(x_hat_r(i,j) - x_r(i,j));
           else 
                   alphamax_r = alpha;
           end 

           if diff_g(i,j)>0
                   alphamax_g=(255 - x_g(i,j))/(x_hat_g(i,j) - x_g(i,j));    
           elseif diff_g(i,j)<0
                   alphamax_g = -x_g(i,j)/(x_hat_g(i,j) - x_g(i,j));
           else 
                   alphamax_g = alpha;
           end

           if diff_b(i,j)>0
                   alphamax_b =(255 - x_b(i,j))/(x_hat_b(i,j) - x_b(i,j));    
           elseif diff_b(i,j)<0
                   alphamax_b = -x_b(i,j)/(x_hat_b(i,j) - x_b(i,j));
           else 
                   alphamax_b = alpha;
           end
      
    alphas=[alpha, alphamax_r, alphamax_g, alphamax_b] ;
    alpha_new= min(alphas);

    xprime(i,j,1:3)= x(i,j,1:3) + alpha_new * ( x_hat(i,j,1:3) - x(i,j,1:3) ); 
    xprime=uint8(xprime);
    end
end