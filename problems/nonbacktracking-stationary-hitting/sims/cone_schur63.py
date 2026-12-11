"""Exact scalar certificate for the class-block Schur obstruction."""
from fractions import Fraction as F

PROFILES = [(40,19,24,18,22,11,9), (40,19,23,22,18,9,11),
            (30,9,13,18,12,4,6), (32,11,14,24,8,3,9)]

def parameters(s,k,l,nL,nH,a,b):
    N=[nL,nH]; counts=[[k-a,a],[b,l-b]]
    assert sum(N)==s and nL*a==nH*b
    q=[F(1,k+1),F(1,l+1)]; t=F(1,s); K=F(k*nL+l*nH,s)
    h=2*t/(K+2); c=[[1/(1-x-y) for y in q] for x in q]
    cs=[1/(1-t-x) for x in q]
    lam=[cs[i]+sum(counts[i][j]*c[i][j] for j in range(2))+c[i][i] for i in range(2)]
    D=[(1-t-x)*(x+t-h) for x in q]
    U=[(1-2*t)*(t-h/2)+(x-t)**2 for x in q]
    delta=[D[i]-U[i] for i in range(2)]
    m00=cs[0]+a*c[0][1]; m11=cs[1]+b*c[0][1]
    det=m00*m11-a*b*c[0][1]**2
    Q=[m11/det,m00/det]
    z=[N[i]*U[i]+delta[i]-Q[i] for i in range(2)]
    d=[N[i]-1-counts[i][i] for i in range(2)]
    return N,d,delta,z,lam,[c[0][0],c[1][1]]

for p in PROFILES:
    N,d,delta,z,lam,c=parameters(*p)
    margin=[(delta[i]-z[i])*(lam[i]+c[i]*d[i])-1 for i in range(2)]
    assert all(x<0 for x in margin)
    print(p, 'disconnect margins:', *margin)
N,d,delta,z,lam,c=parameters(*PROFILES[-1]); i=1
assert (N[i],d[i])==(8,2)
v=[3,2,0,-2,-3,-2,0,2]
Av=[v[(j-1)%8]+v[(j+1)%8] for j in range(8)]
assert sum(v)==0
norm=sum(x*x for x in v); prod=sum(x*y for x,y in zip(v,Av)); normA=sum(x*x for x in Av)
margin=(lam[i]*delta[i]-1)*norm+(c[i]*delta[i]-lam[i]*z[i]/2)*prod-c[i]*z[i]/2*normA
assert margin==F(-223536109,230338680)<0
print('C8 margin:',margin)
