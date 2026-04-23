function out = compute_baselinetc ( x0, rr1, rr2)
mus = [x0(rr1(:,1)), x0(rr1(:,2)), x0(rr1(:,3)) ];
al=0; 

pp = rr1(:,4);
qq = rr2(:,4);    

mxi = mus(:,1); mxj= 0; mxk = mus(:,3);
temp = mxi; mxi = mxj; mxj = temp; %swap
sigma = sqrt(0.5);

p = normcdf((mxk-mxj)./(sigma.*sqrt(2)));  %---pc
q = normcdf((mxk+mxj-2.*mxi)./(sigma.*sqrt(2)));


Pr = 1 - p - q + 2.*p.*q; 
qr = 1-Pr;

lss = log(   (Pr.^pp) .* (qr.^qq) );
al = sum(lss(:));

out = -al;