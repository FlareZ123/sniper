"""Sparse exact polynomial certificates for the three-offset ribbon proof."""
from fractions import Fraction as F
from collections import Counter
from functools import reduce
from operator import mul

class Poly:
    def __init__(self,a=0):
        if isinstance(a,Poly): self.d=a.d.copy()
        elif isinstance(a,dict): self.d={k:F(v) for k,v in a.items() if v}
        else: self.d={(0,0):F(a)} if a else {}
    def __add__(self,b):
        b=Poly(b); d=self.d.copy()
        for k,v in b.d.items():d[k]=d.get(k,0)+v
        return Poly(d)
    __radd__=__add__
    def __neg__(self):return Poly({k:-v for k,v in self.d.items()})
    def __sub__(self,b):return self+-Poly(b)
    def __rsub__(self,b):return Poly(b)+-self
    def __mul__(self,b):
        b=Poly(b); d={}
        for (i,j),v in self.d.items():
            for (k,l),w in b.d.items():d[i+k,j+l]=d.get((i+k,j+l),0)+v*w
        return Poly(d)
    __rmul__=__mul__
    def __pow__(self,n):return reduce(mul,[self]*n,Poly(1))

def term(num,den='',scalar=1):return (Poly(num)*F(scalar),tuple(den.split()))
def scale(ts,m):return [(num*m,den) for num,den in ts]

def expressions(r,s):
    n,p=r+s,r*s
    q0=6*n**3+6*n*n*p+18*n*n+4*n*p*p+12*n*p+12*n+p**3+5*p*p+4*p
    q1=11*n*n+5*n*p+33*n+p*p+7*p+22
    q2=6*n+p+12
    d0=[term(r,'r1 r2 s1'),term(2,'r1 s1 s2')]
    d3=[term(1,'r1 s2'),term(-1,'r2 s1')]
    P0=[term(r,'r2 r3'),term(6,'s1 s2 s3')]+d0+[term(-q0,'n n1 n2 n3 s1 s2')]
    P1=[term(1,scalar=F(1,3)),term(-r*r+r+1,'r1 r2 r3'),term(s*s+9*s-4,'s1 s2 s3',F(1,2))]+d3+scale(d0,-2)+[term(q1,'n1 n2 n3 s1 s2')]
    P2=[term(1,scalar=F(1,2)),term(-2*r,'r1 r2 r3'),term(-3,'s2 s3')]+d0+scale(d3,-2)+[term(-q2,'n2 n3 s1 s2')]
    P3=[term(1,scalar=F(1,6)),term(-1,'r1 r2 r3'),term(-1,'s3',F(1,2))]+d3+[term(1,'n3 s1 s2')]
    Tmean=[term((r+1)*(r+2)*p*p*(n-2),'rm sm nm n n1 n2 n3')]
    factors={'rm':r-1,'sm':s-1,'nm':n-1,'n':n}
    for i in range(1,4):factors.update({f'r{i}':r+i,f's{i}':s+i,f'n{i}':n+i})
    return (P0,P1,P2,P3),Tmean,factors

def cleared(ts,factors):
    common=Counter()
    for _,den in ts:common|=Counter(den)
    # Every denominator factor has strictly positive constant and nonnegative remaining coefficients.
    for k in common:
        f=factors[k]
        assert f.d.get((0,0),0)>0 and all(v>=0 for v in f.d.values())
    out=Poly(0)
    for num,den in ts:
        m=common-Counter(den)
        out+=num*reduce(mul,(factors[k]**v for k,v in m.items()),Poly(1))
    return out

def check(name,a,b,j,lo=None,hi=None,fixr=False,fixs=False,margin=False):
    r=Poly(a)+Poly({(1,0):1} if not fixr else 0)
    s=Poly(b)+Poly({(0,1):1} if not fixs else 0)
    P,T,fac=expressions(r,s)
    ts=P[j]
    if margin:ts=ts+T+[term(-1,'n',F(1,2))]
    elif lo is not None:ts=ts+[term(-lo)]
    elif hi is not None:ts=scale(ts,-1)+[term(hi)]
    q=cleared(ts,fac)
    assert q.d and all(v>=0 for v in q.d.values()),(name,q.d)
    print(name,len(q.d),'nonzero nonnegative coefficients')

if __name__=='__main__':
    for j in (1,2,3):
        check(f'P{j} upper',1,1,j,hi=2)
        check(f'P{j} basic lower',1,1,j,lo=F(1,48 if j==3 else 12))
    check('P0 upper',1,1,0,hi=1)
    for j in (1,2):check(f'P{j} both arms >=2',2,2,j,lo=F(1,4))
    for a,b in [(256,2),(2,256)]:check(f'P3 large {a},{b}',a,b,3,lo=F(1,16))
    check('P0 r=1',1,1,0,lo=F(1,12),fixr=True)
    check('P0 s=1',1,1,0,lo=F(1,12),fixs=True)
    check('P0 r=2',2,256,0,lo=F(1,24),fixr=True)
    check('P0 s=2',256,2,0,lo=F(1,24),fixs=True)
    check('P0 plus Tmean margin',2,2,0,margin=True)
    print('PASS 16 exact symbolic inequalities')
