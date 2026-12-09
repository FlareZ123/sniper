# Independent adaptive dyadic interval certification of cut estimates.
# Endpoints are fractions; only square root uses integer outward rounding.
from fractions import Fraction as Q
from math import isqrt, factorial
from dataclasses import dataclass

@dataclass(frozen=True)
class I:
    a: Q
    b: Q
    def __init__(self,a,b=None):
        object.__setattr__(self,'a',Q(a)); object.__setattr__(self,'b',Q(a if b is None else b))
        assert self.a<=self.b
    def __add__(x,y):
        y=as_i(y); return I(x.a+y.a,x.b+y.b)
    __radd__=__add__
    def __neg__(x):return I(-x.b,-x.a)
    def __sub__(x,y):return x+-as_i(y)
    def __rsub__(x,y):return as_i(y)+-x
    def __mul__(x,y):
        y=as_i(y); z=[x.a*y.a,x.a*y.b,x.b*y.a,x.b*y.b]; return I(min(z),max(z))
    __rmul__=__mul__
    def __truediv__(x,y):
        y=as_i(y)
        if y.a<=0<=y.b:raise ValueError('zero denominator')
        return x*I(1/y.b,1/y.a)
    def __rtruediv__(x,y):return as_i(y)/x
    def __pow__(x,n):
        assert n>=0
        if n==0:return I(1)
        if n%2==1:return I(x.a**n,x.b**n)
        return I(0 if x.a<=0<=x.b else min(x.a**n,x.b**n),max(x.a**n,x.b**n))
    def sqrt(x):
        if x.a<0:raise ValueError('negative radicand')
        D=2**72
        def floor(q):return isqrt((q.numerator*D*D)//q.denominator)
        return I(Q(floor(x.a),D),Q(floor(x.b)+1,D))

def as_i(x):return x if isinstance(x,I) else I(x)
def imax(*args):
    z=[as_i(x) for x in args];return I(max(x.a for x in z),max(x.b for x in z))
def exp_bound(x):
    if x.a<0:raise ValueError('negative exponential lower bound')
    return sum(x.a**j/factorial(j) for j in range(13))
def evaluate(v,region):
    D=(1+6*v**2-3*v**4).sqrt()
    f=3*(1+v)*(D+2*v**2)/((2+D)*(1+7*v**2))
    Y=(1-v)*f; X=v*Y
    B=(1+X)/(1-X)
    E=(1+3*v**4)*D+8*v**3
    P=(1-v**2)*(1+3*v**2)*(D+2*v)/E
    HB=2*Y/(1-X)
    HP=2*(v*(1-3*v**2)*D+1-2*v**2-3*v**4)/E
    SB=(HB**2+12*B/(1+3*v**2)).sqrt()
    SP=(HP**2+12*P/(1+3*v**2)).sqrt()
    G=(1+3*v**2)*(1+3*v**2).sqrt()/(2*I(27).sqrt().sqrt()*(1+v))
    if region==1:
        a=imax(4*v,Q(3,2))
        e=2*a*Y
        rat=G*(SP+Q(3,2)/(a-v/2))*(SB*(2*a+v)+B)/(B**2*exp_bound(e))
        return e.a,rat.b
    b=imax(4*(1-v),Q(3,2)*(1-v)/v,Q(83,100)*(1+3*v**2))
    J=3*(1-v)/(2*(b-(1-v)/2))
    rat=G*(v*SP+J)*(v*SB+B*J)/(v*B*(B-P)*exp_bound(2*b*v*f))
    return Q(2),rat.b

def certify(a,b,region,target):
    pending=[(Q(a),Q(b),0)]; accepted=0; maxdepth=0; worst=Q(0); minexp=Q(100)
    while pending:
        a,b,d=pending.pop()
        try: e,rat=evaluate(I(a,b),region)
        except ValueError: e,rat=Q(0),Q(100)
        if e>=1 and rat<target:
            accepted+=1; maxdepth=max(maxdepth,d); worst=max(worst,rat); minexp=min(minexp,e)
        else:
            assert d<20,(region,a,b,e,rat)
            m=(a+b)/2;pending.extend([(a,m,d+1),(m,b,d+1)])
    print('region',region,'leaves',accepted,'depth',maxdepth,'worst',float(worst),'minexp',float(minexp),'target',target)

if __name__=='__main__':
    certify(0,Q(9,20),1,Q(5,4))
    certify(Q(9,20),1,2,Q(9,10))
