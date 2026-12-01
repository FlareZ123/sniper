"""Exact scalar checks for mixed-rank determinant-volume refinement."""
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

Ds=Q('.0039'); Dn=Q('.0027'); K=Q('.485'); L=Q('2.1')
Tl,Tu=Q('1.3027'),Q('1.3028')
assert Tl*Tl+Tl<3<Tu*Tu+Tu
zl,zu=Q('.528'),Q('.530')
assert exp_bounds(zl/2)[1]<Tl
assert exp_bounds(zu/2)[0]>Tu
assert Q('.073')**2>4*Ds/3
assert 1-Tu+3*zl-Ds-(zu+Q('.073'))>Q('.67')
assert 1-exp_bounds(-Q('.67'))[1]>1/L
assert zl-Q('.073')>Q('.39')
assert f_bounds(Q('1.1047'),Q('.453'))[1]<0
cl,cu=Q('1.102'),Q('1.103')
assert grad_bounds(cl,Q('.4526'))[1]<0
assert grad_bounds(cu,Q('.454'))[0]>0
c=Q('1.1057'); z=Q('.4532')
assert grad_bounds(c,Q('.452'))[1]<0
assert grad_bounds(c,Q('.455'))[0]>0
gl,gu=grad_bounds(c,z)
assert -Q('.002')<gl<=gu<Q('.002')
assert f_bounds(c,z)[0]-Q('.002')*Q('.002')>0
assert Q('.061')**2>4*Dn/3
assert Q('.4526')-Q('.061')>Q('.39')
assert 1-exp_bounds(-Q(1))[1]>1/L
assert exp_bounds(-Q('.09'))[0]-1+Q('.09')>Ds
assert Q(1,2)-Q('.09')/6==K
assert 2*Q('.09')<Q('.39')/2
assert Ds/Q('.195')<Q('.39')/2
assert Q('.39')-2*Q('.09')>Q('.09')
assert Q('.195')**2>Ds and Q('.195')**2>Ds*K
C=12+5/K
for D,lower in [(Ds,Tl-1+Ds),(Dn,3*Q('.4526')-cu)]:
    assert lower>L*D
    assert (lower-L*D)**2>C*D
print('All exact mixed-compression scalar bounds passed.')
