"""Exact scalar certificate for cancellation of the mixed hyperplane denominator."""
from fractions import Fraction as Q
from math import factorial

def exp_bounds(x):
    x=Q(x)
    if x<0:
        l,u=exp_bounds(-x); return 1/u,1/l
    N=32
    assert x<N+2
    l=sum((x**j/factorial(j) for j in range(N+1)),Q(0))
    return l,l+x**(N+1)/factorial(N+1)/(1-x/(N+2))

def f_bounds(c,z):
    a,b=exp_bounds(-2*c); d,e=exp_bounds(z); g,h=exp_bounds(z/2)
    base=c-3*z-4
    return base+(1+a)*d+2*g,base+(1+b)*e+2*h

def grad_bounds(c,z):
    a,b=exp_bounds(-2*c); d,e=exp_bounds(z); g,h=exp_bounds(z/2)
    return -3+(1+a)*d+g,-3+(1+b)*e+h

Ds=Q('.0084'); Dn=Q('.00618'); K=Q('.4775'); L=Q('2.1'); A=Q('1.05')
Tl,Tu=Q('1.3027'),Q('1.3028')
assert Tl*Tl+Tl<3<Tu*Tu+Tu
zl,zu=Q('.528'),Q('.530')
assert exp_bounds(zl/2)[1]<Tl
assert exp_bounds(zu/2)[0]>Tu
assert Q('.106')**2>4*Ds/3
assert zl-Q('.106')>Q('.42')
assert exp_bounds(Q('.42'))[0]+exp_bounds(Q('.21'))[0]/2>2*A
assert Q('.090')**2>Ds/A
assert 1-Tu+3*zl-Ds-(zu+Q('.090'))>Q('.65')
assert 1-exp_bounds(-Q('.65'))[1]>1/L
assert (zu+Q('.090'))/(1-Tu+3*zl-Ds)<Q('.6')
cl,cu=Q('1.0988'),Q('1.0989')
assert f_bounds(cl+Dn,Q('.45309'))[1]<0
c=cu+Dn; z=Q('.4531')
assert grad_bounds(c,Q('.452'))[1]<0
assert grad_bounds(c,Q('.455'))[0]>0
gl,gu=grad_bounds(c,z)
assert -Q('.001')<gl<=gu<Q('.001')
assert f_bounds(c,z)[0]-Q('.001')*Q('.002')>0
assert grad_bounds(cl,Q('.452'))[1]<0
assert grad_bounds(cu,Q('.453'))[0]>0
assert Q('.091')**2>4*Dn/3
assert Q('.452')-Q('.091')>Q('.36')
assert (1+exp_bounds(-2*cu)[0])*exp_bounds(Q('.36'))[0]+exp_bounds(Q('.18'))[0]/2>2*A
assert Q('.077')**2>Dn/A
assert (Q('.453')+Q('.077'))/cl<Q('.6')
assert 1-exp_bounds(-Q(1))[1]>1/L
assert exp_bounds(-Q('.135'))[0]-1+Q('.135')>Ds
assert Q(1,2)-Q('.135')/6==K
assert L*Q('.135')<1
assert Q('.36')/2>Q('.135')
assert (Q('.36')/2)**2>Ds
for D,center in [(Ds,zl),(Dn,Q('.452'))]:
    assert D<A*center**2/(32*A+1)
C=9/A+1/K
for D,lower in [(Ds,Tl-1+Ds),(Dn,3*Q('.452')-cu)]:
    assert lower**2>C*D
print('All exact denominator-cancellation scalar checks passed.')
