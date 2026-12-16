# Exact terminal exclusion of (44,19,855,1980,1551,428), Agent57.
from fractions import Fraction as F
X,b,a,Y,g,v0=44,19,855,1980,1551,428
u=X-4;t=F(1,X+Y);w=F(1,u+a+1);v=F(1,v0+b+1);h=F(X,X+Y);eta=1/(h/w+(1-h)/v)
G=1/(1-t-w);Go=1/(1-t-v);ci=1/(1-2*w);co=1/(1-2*v);c=1/(1-w-v)
L=G+X*ci+a*c;lam=L-3*ci;go=Go+b*c+v0*co
D=(1-t-w)*(w+t-2*t*eta/(1+eta));U=(1-2*t)*t/(1+eta)+(w-t)**2;W=(1-2*t)*t/(1+eta)+(v-t)**2;Ccross=(1-2*t)*t/(1+eta)+(w-t)*(v-t)
Q=(1-t-w)*(h+(1-h)*w/(1-t));A=Q-X*U;delta=D-U;zeta=delta-A;C0=lam*delta-ci*zeta-1;eps=1-L*A
s0=zeta-3*ci/L**2;zmax=s0+ci/L**2;ds=1/L-A;H=Go+b*c+2*v0*co;K=c**2/(H*L**2)
def val(x,p):
    n,d=x.numerator,x.denominator;k=0
    while n%p==0:n//=p;k+=1
    while d%p==0:d//=p;k-=1
    return k
def res(x,p):return x.numerator*pow(x.denominator,-1,p)%p
p=37
assert [val(z,p) for z in [go,co,c,ci,lam,D,U,Q,W,Ccross]]==[-1,0,0,0,1,0,0,0,0,0]
kap=res(lam/p,p)*res(p*go,p)*pow(res(c,p),-2,p)%p
assert kap==3
ro=(Go+b*c)*Ccross-b*c*U;S=(X*C0+eps)/(b*c)
assert ro>3*c*zmax and s0>0 and eps>0
zcmax=(ro+3*c*zmax+co*S)/go
llo=(C0-3*ci*zmax)/(c*zcmax)
assert llo>162
assert min(l for l in range(163,Y+1) if l%37==kap)==188
mlo=2*a+2*188-Y
assert 4-5*F(b,X)>0
mhi=(s0/9-(1-F(50,9*X))*ds)*F(9,2)/(K*(4-5*F(b,X))**2)
assert mhi<96 and mlo==106 and mlo>mhi
print('prime, kappa =',p,kap)
print('contrast lower bound =',llo,'> 162; congruence implies >=188')
print('full-column upper bound =',mhi,'< 96; union implies >=',mlo)
print('PASS: X=44 residual excluded')
