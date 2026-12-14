"""Exact scalar certificate for cubic residual X=2668."""
from fractions import Fraction as F
X,b,a,Y,g,v0=2668,782,1479,5046,4610,435
u=X-4;t=F(1,X+Y);w=F(1,u+a+1);v=F(1,v0+b+1);h=F(X,X+Y);eta=1/(h/w+(1-h)/v)
G=1/(1-t-w);Go=1/(1-t-v);ci=1/(1-2*w);co=1/(1-2*v);c=1/(1-w-v)
L=G+X*ci+a*c;D=(1-t-w)*(w+t-2*t*eta/(1+eta));U=(1-2*t)*t/(1+eta)+(w-t)**2
Q=(1-t-w)*(h+(1-h)*w/(1-t));A=Q-X*U;zeta=D-U-A;s0=zeta-3*ci/L**2;ds=1/L-A;H=Go+b*c+2*v0*co;K=c**2/(H*L**2)
assert s0>0 and ds>0
edgeupper=1-(1-F(2,X))*ds/s0-(1-F(2*b,X))*K*a/s0
assert edgeupper<F(1,2)
q=[F(1),F(3,4),F(1,2),F(1,4)];norm=q[0]**2+sum(3*2**(j-1)*q[j]**2 for j in range(1,4));energy=2*sum(2**(j-1)*q[j-1]*q[j] for j in range(1,4));theta=1+3*(2**3-1)
assert norm==F(79,16) and energy==4 and theta==22
assert 1-energy/norm<(1-F(theta,X))*ds/s0
print('edgeupper',edgeupper,'< 1/2')
print('1-kappa',1-energy/norm,'< centered margin',(1-F(theta,X))*ds/s0)
print('PASS: X=2668 residual excluded')
