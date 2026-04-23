function out =compute_generaltc( x0, rr1)
rr1 = rr1+1;
mus = [x0(rr1(:,1)), x0(rr1(:,2)), x0(rr1(:,3)) ];

al=0; 

qq = 0; pp = 1;    
mxi = mus(:,1); mxj=mus(:,2); mxk = mus(:,3);
u0 = -(2*mxj-mxi-mxk)./sqrt(3);
v0 = -(mxi-mxk)./sqrt(1);
Pr = 1 - normcdf(u0)  - normcdf(v0)  + 2.* normcdf(u0).*normcdf(v0);
qr = 1-Pr;
lss = log(   (Pr.^pp) .* (qr.^qq) );
al = sum(lss(:));

out = -al;