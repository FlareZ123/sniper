#!/usr/bin/env python3
"""Exact sparse-integer certificates for the all-order block-graph minimum."""
from fractions import Fraction as F
from itertools import product

class Poly:
    def __init__(self,value=0):
        if isinstance(value,Poly): self.c=value.c
        elif isinstance(value,dict): self.c={a:b for a,b in value.items() if b}
        else: self.c={(0,0,0):value} if value else {}
    def __add__(self,other):
        c=dict(self.c)
        for a,b in Poly(other).c.items(): c[a]=c.get(a,0)+b
        return Poly(c)
    __radd__=__add__
    def __neg__(self): return Poly({a:-b for a,b in self.c.items()})
    def __sub__(self,other): return self+-Poly(other)
    def __rsub__(self,other): return Poly(other)+-self
    def __mul__(self,other):
        c={}
        for (i,j,k),a in self.c.items():
            for (p,q,r),b in Poly(other).c.items():
                u=i+p,j+q,k+r;c[u]=c.get(u,0)+a*b
        return Poly(c)
    __rmul__=__mul__
    def __pow__(self,p):
        assert p>=0
        ans=Poly(1);a=self
        while p:
            if p&1: ans=ans*a
            p//=2
            if p:a=a*a
        return ans

X=Poly({(1,0,0):1});Y=Poly({(0,1,0):1});Z=Poly({(0,0,1):1})

def positive(name,p,expected):
    assert p.c and all(isinstance(v,int) and v>0 for v in p.c.values()),name
    assert p.c.get((0,0,0),0)>0,name
    data=(len(p.c),min(p.c.values()),p.c[(0,0,0)])
    assert data==expected,(name,data,expected)
    print(name,': terms / min / constant =',data,flush=True)

def merge():
    k=X+Y+3;l=Y+3;T=Z+2;h=k+l-2
    a=k*(k-1);b=l*(l-1);A=h*(h-1);M=a+b;Mp=A+2
    q=M+T;Q=Mp+T;delta=Mp-M;K=k*k*l*l*h*h
    positive('merge first moment',l*h*h*q-(h*l+2*a)*Q,(29,1,288))
    KS1=2*(h-1)*k*k*l*l+A*(h+1)**2*k*k*l*l+K
    KS0=2*(k-1)*l*l*h*h+2*(l-1)*k*k*h*h+a*(2*k+l)**2*h*h+b*k*k*h*h
    KB0=k*k*h*h*((1-h)*l-2*a)**2;KB1=K*(1-h*h)**2
    KE0=2*k*l*l*h*h*(a*q-a*(k-1)+(b+T)**2)+2*k*k*l*h*h*(b*q-b*(l-1)+a*a+T*T)
    KE1=2*k*k*l*l*h*(A*Q-A*(h-1)+(2+T)**2)+K*(2*Q-2+A*A+T*T)
    p=(KS1-KS0)*q*q*Q*Q+KB0*q*Q*Q-KB1*q*q*Q-2*delta*K*q*Q+KE0*Q*Q-KE1*q*q
    positive('merge improvement',p,(427,1,117139968))

def ND(k,l,t):
    """Numerator and positive denominator of exact barbell derivative."""
    a=k*(k-1);b=l*(l-1);q=a+b+2*t;n=k+l+t-1;K=k*k*l*l
    E=12*(n-2)*K*q+12*(n-1)*K+12*k*l*l*(b+2*t)**2+12*k*k*l*(a+2*t)**2+6*K*(t*(a*a+b*b)+2*(a+b)*t*(t-1))+8*K*t*(t-1)*(2*t-1)
    I=(12*(k-1)*l*l+12*(l-1)*k*k+3*K*t)*q*q
    V=q*(6*a*b*(k*l*t+k+l)**2+K*(a+b)*t*(4*t*t-1)+12*K*(k+l-2)*t*t+12*k*l*((k-1)*l+(l-1)*k)*t+2*K*t*t*(t*t-1))
    return E-I-V,6*K*q*q

def diff(k,l,t,k1,l1,t1):
    a,b=ND(k,l,t);c,d=ND(k1,l1,t1);return a*d-c*b

def homogenize(p,A,B):
    """(1+z)^d p(x,y,A+B*z/(1+z)); z>=0 covers [A,A+B)."""
    d=max(k for _,_,k in p.c); C=A+(A+B)*Z;D=1+Z
    groups=[{} for _ in range(d+1)]
    for (i,j,k),c in p.c.items():groups[k][(i,j,0)]=c
    return sum((Poly(g)*C**k*D**(d-k) for k,g in enumerate(groups) if g),Poly())

def sizes():
    l=Y+2;k=l+X+1;t=Z
    p=diff(k,l,t,k-1,l,t+1)
    positive('decrease larger, t<2k',homogenize(p,Poly(0),2*k),(1327,36,132212736))
    positive('decrease larger, t=2k',diff(k,l,2*k,k-1,l,2*k+1),(193,144,4673562624))
    t=2*k+1+Z
    positive('increase smaller, t>=2k+1',diff(k,l,t,k,l+1,t-1),(839,72,89243036928))
    k=X+2;l=k;t=2*k+4+Z
    positive('equal-size step up, t>=2k+4',diff(k,l,t,k+1,l+1,t-2),(108,576,49164226560))
    t=Z;p=diff(k+1,l+1,t-2,k,l,t)
    positive('equal-size step down, 2<=t<2k+3',homogenize(p,Poly(2),2*k+1),(137,1152,3457769472))
    t=2*k+3
    positive('equal-size step down, t=2k+3',diff(k+1,l+1,t-2,k,l,t),(18,1728,18271982592))

def chain_score(ks):
    masses=[k*(k-1) for k in ks];q=sum(masses)
    E=F(0);M1=F(0);M2=F(0);I=F(0);u=0;p=F(0)
    for k,m in zip(ks,masses):
        r=F(2,k);c=p+r/2;v=q-u-m
        ps=[F(u+k-1,q),F(v+k-1,q)]+[F(k-1,q)]*(k-2)
        E+=sum(((int(j==0)-p0)**2+(int(j==1)-p0)**2)/k for j,p0 in enumerate(ps))
        I+=2*(k-1)*F(1,k*k);M1+=m*c;M2+=m*c*c;u+=m;p+=r
    return E-I-M2+M1*M1/q

def formula_checks():
    count=0
    for k,l,t in product(range(2,9),range(2,9),range(9)):
        a,b=ND(k,l,t)
        assert F(a,b)==chain_score((k,)+(2,)*t+(l,));count+=1
    print('independent block-energy checks:',count)
    def comps(s):
        if s==0:yield ()
        else:
            for a in range(1,s+1):
                for r in comps(s-a):yield (a+1,)+r
    count=0
    for n in range(3,12):
        k=max(2,(n+1)//4);target=(k,)+(2,)*(n+1-2*k)+(k,)
        value=chain_score(target)
        for ks in comps(n-1):
            x=chain_score(ks);assert x>=value,(n,ks,x,value)
            if x==value:assert ks==target,(n,ks,target)
            count+=1
    print('exact exhaustive clique-chain regressions:',count)

if __name__=='__main__':
    merge();sizes();formula_checks();print('BLOCK MINIMUM CERTIFICATE PASS')
