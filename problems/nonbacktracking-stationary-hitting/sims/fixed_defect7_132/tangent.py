from spectral7 import *

def derivatives(w,H,beta):
 r=len(w);A=sum(1/x for x in w);H0=sum(w[a]+w[b]for a,b in H);E2=sum(w[a]*w[b]for a,b in H);h=[sum(a in e for e in H)for a in range(r)];hw=[sum(w[b if a==i else a]for a,b in H if i in(a,b))for i in range(r)]
 # F_M=H0+r-r(3+A)/beta. derivative at fixed beta
 M=[h[i]+F(r,1)/(beta*w[i]**2)for i in range(r)];Mb=F(r,1)*(3+A)/beta**2
 # F_Q=2 beta E2 - W0 - r^2-r/beta
 Q=[2*beta*hw[i]-1 for i in range(r)];Qb=2*E2+F(r,1)/beta**2
 D=[Q[i]-Qb/Mb*M[i]for i in range(r)]
 return M,Mb,Q,Qb,D

