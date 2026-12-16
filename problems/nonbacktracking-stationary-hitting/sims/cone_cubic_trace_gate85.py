"""Exact rational threshold for the global opposite-spectrum trace gate."""
from fractions import Fraction as F

X,b,a,Y,g,v0=248,92,1219,3286,2820,465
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
K=c*c/((Go+b*c+2*v0*co)*L**2)
q0=1-(1-F(2,X))*ds/s0-(1-F(2*b,X))*K*a/s0
ell=1-2*q0
alpha=s0/A**2
beta=ci*(1/(A**2*L**2)-1)
eps=1/A-L
m=alpha+3*beta
lo=alpha*ell+beta
hi=alpha*q0+beta
assert 0<zeta<delta and ci/L**2+s0*ell>0
assert s0>0 and A>0 and eps>0 and beta>0 and alpha>0
assert lo<0<hi<m and m-eps>0 and lo==m-2*hi
assert 6*hi*hi+2*lo*lo>=2*m*m
T0=3*X*ci-X*zeta/delta**2-X/delta*(zeta/delta)**2/(1-zeta/delta)+3*eps
M0=go*T0+3*c*c*a*b
B=(m-eps)**2*3*X+X*(m*m+6*hi*hi+2*lo*lo)-9*eps**2
rhs2=co*co*(Y*v0-v0*v0)*B
lhs=M0-2*c*c*26068
assert lhs>0 and lhs*lhs>rhs2
assert 24*1074<26069<=25*1074
print("PASS: total F-edge overlaps >=26069, spanning active support omits >=25 edges")
