"""Outward-rounded fixed-point interval certificate for the Zagreb scalar phase.
All interval endpoints are integers in units 2^-80. Analytic bridges in manuscript.
The floating root seed is optional and is never trusted by the certificate.
"""
from dataclasses import dataclass
from functools import lru_cache
from fractions import Fraction
from math import log as flog
S=1<<80

def ceildiv(n,d):return -((-n)//d)
@dataclass(frozen=True)
class I:
    lo:int
    hi:int
    def __post_init__(self):assert self.lo<=self.hi
    @staticmethod
    def of(x):
        if isinstance(x,I):return x
        f=Fraction(x);return I(f.numerator*S//f.denominator,ceildiv(f.numerator*S,f.denominator))
    def __add__(x,y):
        y=I.of(y);return I(x.lo+y.lo,x.hi+y.hi)
    __radd__=__add__
    def __neg__(x):return I(-x.hi,-x.lo)
    def __sub__(x,y):return x+-I.of(y)
    def __rsub__(x,y):return I.of(y)+-x
    def __mul__(x,y):
        y=I.of(y);v=[a*b for a in (x.lo,x.hi) for b in (y.lo,y.hi)]
        return I(min(v)//S,ceildiv(max(v),S))
    __rmul__=__mul__
    def reciprocal(x):
        if x.hi<0:return -(-x).reciprocal()
        assert x.lo>0,x
        return I(S*S//x.hi,ceildiv(S*S,x.lo))
    def __truediv__(x,y):return x*I.of(y).reciprocal()
    def __rtruediv__(x,y):return I.of(y)*x.reciprocal()
    def mid(x):return I((x.lo+x.hi)//2,(x.lo+x.hi)//2)
    def approx(x):return (x.lo/S,x.hi/S)

ONE=I.of(1)
TWO=I.of(2)
# 2*sum_{k=0}^{31} y^(2k+1)/(2k+1), 0<=y<=1/3.
# Remaining tail <= 2*(1/3)^65/(65*(1-1/9)) < 2^-80.
assert Fraction(2,3**65)*Fraction(9,65*8)<Fraction(1,S)
def log_series(y):
    assert y.lo>=0 and y.hi<=ceildiv(S,3)
    p=y;y2=y*y;t=I.of(0)
    for k in range(32):
        t=t+p/(2*k+1);p=p*y2
    t=2*t
    return I(t.lo,t.hi+1)
LOG2=log_series(I.of(Fraction(1,3)))
@lru_cache(maxsize=250000)
def log_point(n):
    assert n>0
    d=S;k=0
    while n<d:n*=2;k-=1
    while n>=2*d:d*=2;k+=1
    y=I.of(Fraction(n-d,n+d))
    return log_series(y)+k*LOG2

def ln(x):
    x=I.of(x);assert x.lo>0,x
    return I(log_point(x.lo).lo,log_point(x.hi).hi)

# exp reduced to [0,1/2]; through degree 26 the positive tail is
# <=2/(2^27*27!) < 2^-80. All operations rounded outward.
from math import factorial
assert Fraction(2,2**27*factorial(27))<Fraction(1,S)
@lru_cache(maxsize=250000)
def exp_point(n):
    if n<0:return exp_point(-n).reciprocal()
    d=S;k=0
    while 2*n>d:d*=2;k+=1
    y=I.of(Fraction(n,d));p=ONE;t=ONE
    for j in range(1,27):p=p*y/j;t=t+p
    t=I(t.lo,t.hi+1)
    for _ in range(k):t=t*t
    return t

def exp(x):
    x=I.of(x);return I(exp_point(x.lo).lo,exp_point(x.hi).hi)

def power(x,a):return exp(I.of(a)*ln(x))

def station(a,q):return (1-1/q)*(power(q+1,a)-1)-a
@lru_cache(maxsize=None)
def q_point(a):
    a=I.of(a);lo=S;hi=2*S
    # q(1)=2; station(1)<0, station(2)>=0 for a>=1.
    for _ in range(43):
        m=(lo+hi)//2;v=station(a,I(m,m))
        if v.hi<0:lo=m
        elif v.lo>0:hi=m
        else:
            # If rounding gives ambiguity, station slope >=1/4 on [1,2].
            # Thus root distance from midpoint <=4*max(abs(v.lo),abs(v.hi)).
            b=4*max(abs(v.lo),abs(v.hi));lo=max(lo,m-b);hi=min(hi,m+b);break
    return I(lo,hi)

def q_interval(al,ah):
    # q(a) decreases, so endpoint bounds contain every root.
    return I(q_point(ah).lo,q_point(al).hi)

def R(a,q,u):return (a+1)*power(1-u,a)/power(q+u,a-1)+(a-1)*q-(a+1)*u

def u_interval(a,q):
    # Any rational u0 strictly between 0 and 1 is allowed. A cheap float
    # bisection proposes one. The exact residual and analytic derivative
    # bound R_u<=-(a+1) certify the returned interval regardless of seed.
    aa=(a.lo+a.hi)/(2*S);qq=(q.lo+q.hi)/(2*S)
    l=0.;h=1.
    for _ in range(32):
        u=(l+h)/2
        v=(aa+1)*(1-u)**aa/(qq+u)**(aa-1)+(aa-1)*qq-(aa+1)*u
        if v>0:l=u
        else:h=u
    m=int((l+h)/2*S);assert 0<m<S
    u0=I(m,m);res=R(a,q,u0)
    diff=I(min(0,res.lo),max(0,res.hi))/(a+1)
    return u0+diff

def D(a,q,u):return (q-u)*power(q+u,a)-power(1-u,a+1)-(a+1)*q+power(TWO,-a)

def derivative(a,q,u):
    qp=power(q+1,a)
    qprime=(1-(1-1/q)*qp*ln(q+1))/((qp-1)/(q*q)+(1-1/q)*a*power(q+1,a-1))
    Dpart=(q-u)*power(q+u,a)*ln(q+u)-power(1-u,a+1)*ln(1-u)-q-power(TWO,-a)*LOG2
    Dq=power(q+u,a-1)*((a+1)*q-(a-1)*u)-(a+1)
    return Dpart+Dq*qprime

# exact rational intervals; adaptive subdivision proves every point.
def interval_value(al,ah,kind):
    a=I(I.of(al).lo,I.of(ah).hi);q=q_interval(al,ah);u=u_interval(a,q)
    if u.lo<=0 or u.hi>=S:return None
    if kind=='D':
        direct=D(a,q,u)
        mid=(al+ah)/2;am=I.of(mid);qm=q_point(mid);um=u_interval(am,qm)
        if um.lo<=0 or um.hi>=S:return direct
        refined=D(am,qm,um)+derivative(a,q,u)*(a-am)
        return I(max(direct.lo,refined.lo),min(direct.hi,refined.hi))
    if kind=='derivative':return derivative(a,q,u)
    if kind=='u>1/2':return u-I.of(Fraction(1,2))
    raise ValueError(kind)

def cover(al,ah,kind,sign,depth=0,stats=None):
    if stats is None:stats=[0,0,None,0]
    stats[0]+=1
    v=interval_value(al,ah,kind)
    if v is not None:
        margin=v.lo if sign>0 else -v.hi
        if margin>0:
            stats[1]+=1;stats[2]=margin if stats[2] is None else min(stats[2],margin);stats[3]=max(stats[3],depth)
            return stats
    assert depth<24,(al,ah,kind,None if v is None else v.approx())
    mid=(al+ah)/2
    cover(al,mid,kind,sign,depth+1,stats);cover(mid,ah,kind,sign,depth+1,stats)
    return stats

def run():
    tasks=[(Fraction(1),Fraction(6,5),'derivative',-1),
           (Fraction(6,5),Fraction(2),'D',-1),
           (Fraction(2),Fraction(11,5),'derivative',1),
           (Fraction(11,5),Fraction(6),'D',1),
           (Fraction(2),Fraction(3),'u>1/2',1)]
    for al,ah,kind,sgn in tasks:
        st=cover(al,ah,kind,sgn)
        print(kind,sgn,al,ah,'nodes leaves minmargin maxdepth',st[0],st[1],st[2]/S,st[3],flush=True)
    for al in [Fraction(2085936,1000000),Fraction(2085937,1000000)]:
        v=interval_value(al,al,'D');print('root endpoint',al,v.approx(),flush=True)
        assert v.hi<0 if al==Fraction(2085936,1000000) else v.lo>0
def critical_comparison():
    al=Fraction(2085936,1000000);ah=Fraction(2085937,1000000)
    a=I(I.of(al).lo,I.of(ah).hi);q=q_interval(al,ah);u=u_interval(a,q)
    x=1/(q+1);w=x*(1-u)
    F2=-2*(1-power(x,a))-2*a*(1-2*x)*power(x,a-1)-a*(a-1)*(1-x)*power(x,a-1)
    assert F2.hi<0
    db=1-(a+1)*power(x/2,a);dg=3-(a+1)*power(x,a)-2*power(1-w,a)
    for e in [0,1]:
        cb=-e*(a-1)*power(x/2,a)
        cg=-2+(2+e)*power(1-w,a)+e*a*(1-2*x+w)*power(1-w,a-1)
        mb=cb-db*db/(2*F2);mg=cg-dg*dg/(2*F2)
        comparison=mg-mb-F2/8 if e==0 else mg-mb+F2/8
        print('critical comparison e',e,comparison.approx(),flush=True)
        assert comparison.hi<0 if e==0 else comparison.lo>0
if __name__=='__main__':run();critical_comparison()
