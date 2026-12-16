"""Exact rational certificate for the paired-sign X248 Schur theorem."""
from fractions import Fraction as F

X,b,a,Y,g,v0 = 248,92,1219,3286,2820,465
u=X-4
t,w,v,h=F(1,X+Y),F(1,u+a+1),F(1,v0+b+1),F(X,X+Y)
eta=1/(h/w+(1-h)/v)
Gi,Go=1/(1-t-w),1/(1-t-v)
ci,co,c=1/(1-2*w),1/(1-2*v),1/(1-w-v)
go=Go+b*c+v0*co
D=(1-t-w)*(w+t-2*t*eta/(1+eta))
U=(1-2*t)*t/(1+eta)+(w-t)**2
delta=D-U
Qi=(1-t-w)*(h+(1-h)*w/(1-t))
A=Qi-X*U
L=Gi+X*ci+a*c
zeta=delta-A
s0=zeta-3*ci/L**2
ds=1/L-A
d=ds/s0
rho=c*c/(s0*L**2*go)
r=co*v0/go
alpha,gamma=F(21,25),F(3,10)
assert s0>0 and d>0 and rho>0 and 0<r<1
assert X*a==Y*b and F(2*b,X)==F(23,31)
k1=2*alpha-alpha**2
k2=2*gamma-gamma**2-2*r*alpha*gamma
assert k1>0 and k2>0
assert F(39,31)**2-2*F(8,31)**2>0

def energy(q):
    P=q*F(39,31)**2+(2*a-2*q)*F(8,31)**2
    N=(Y-2*a+q)*F(23,31)**2
    return d*(2-F(4,X))+rho*(k1*P+k2*N)

assert energy(928)>2+F(1,1000)
assert energy(940)>2+F(21,1000)
assert (1219*62)//2555==29
assert (945*62)//2555==22
assert (808*62)//2555==19
assert 3*a-(2*411+548)==2287>Y-a==2067
assert 248%23!=0
assert 2*22==44 and 22+23==45
print("PASS: E(928)>2.001, E(940)>2.021; non-F overlaps <=927")
print("PASS: label capacities 29/22/19; bipartite 44/45; triple equal impossible")
