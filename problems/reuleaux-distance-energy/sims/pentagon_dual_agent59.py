#!/usr/bin/env python3
"""Exact regular Reuleaux pentagon strict-gap certificate.
Only Python standard library is needed; all interval arithmetic is integer.
Input file: rows (normalized half-arc coordinate numerator, signed weight numerator).
Both denominators are fixed; see accompanying proof.
"""
from fractions import Fraction
from math import isqrt, factorial
from functools import lru_cache
from pathlib import Path
import sys
S = 2**120
V = 10**10
W = 10**18
DELTA_DEN = 2*10**10

def ceildiv(a,b):
    assert b>0
    return -((-a)//b)

def rat(a,b=1):
    return (a*S//b,ceildiv(a*S,b))

def add(a,b): return (a[0]+b[0],a[1]+b[1])
def neg(a): return (-a[1],-a[0])
def sub(a,b): return add(a,neg(b))
def mul(a,b):
    p=[x*y for x in a for y in b]
    return (min(p)//S,ceildiv(max(p),S))
def scale(a,n,d=1):
    if n<0:return scale(neg(a),-n,d)
    return (a[0]*n//d,ceildiv(a[1]*n,d))
def square(a):
    lo=0 if a[0]<=0<=a[1] else min(abs(a[0]),abs(a[1]))
    hi=max(abs(a[0]),abs(a[1]))
    return (lo*lo//S,ceildiv(hi*hi,S))
def inv(a):
    assert a[0]>0
    return (S*S//a[1],ceildiv(S*S,a[0]))

def atan_recip(q):
    # Alternating arctan series: next term brackets the remainder.
    v=sum((Fraction((-1)**j,(2*j+1)*q**(2*j+1)) for j in range(50)),Fraction())
    t=Fraction(1,101*q**101)
    return (v,v+t)

def pi_interval():
    a,b=atan_recip(5),atan_recip(239)
    l=16*a[0]-4*b[1];u=16*a[1]-4*b[0]
    return (l.numerator*S//l.denominator,ceildiv(u.numerator*S,u.denominator))
PI=pi_interval()
assert 3*S<PI[0]<PI[1]<4*S
# Terms through degrees 79 (sin) and 78 (cos). Lagrange remainders.
assert S*7**80<factorial(80) and S*7**79<factorial(79)
def trig(a):
    assert -7*S<=a[0]<=a[1]<=7*S
    z=square(a);ts=a;tc=(S,S);sn=ts;cs=tc
    for j in range(1,40):
        ts=scale(neg(mul(ts,z)),1,(2*j)*(2*j+1))
        tc=scale(neg(mul(tc,z)),1,(2*j-1)*(2*j))
        sn=add(sn,ts);cs=add(cs,tc)
    return ((sn[0]-1,sn[1]+1),(cs[0]-1,cs[1]+1))
R=inv(scale(trig(scale(PI,1,10))[1],2))
ROT=[trig(scale(PI,2*j,5)) for j in range(5)]

@lru_cache(maxsize=None)
def point(a,b):
    # v=a/b in [0,1]; angle s=(v-1)*pi/10.
    sn,cs=trig(scale(PI,a-b,10*b))
    return (sub(cs,R),sn)

def orbit(v):
    p=point(v,V);res=[]
    for reflected in (False,True):
        x,y=p if not reflected else (p[0],neg(p[1]))
        for j,(sn,cs) in enumerate(ROT):
            X=sub(mul(cs,x),mul(sn,y));Y=add(mul(sn,x),mul(cs,y))
            r2=add(square(add(X,R)),square(Y))
            # Geometric own-circle incidences: all j=0, plus endpoints
            # from rotating the unreflected left or reflected right vertex.
            own=j==0 or (v==0 and ((not reflected and j==1) or (reflected and j==4)))
            if own:
                assert r2[0]<=S<=r2[1]
                nlo=nhi=0
            else:
                assert not(r2[0]<=S<=r2[1])
                lo=min(abs(S-r2[0]),abs(S-r2[1]));hi=max(abs(S-r2[0]),abs(S-r2[1]))
                nlo=lo*lo;nhi=hi*hi
            res.append((X,Y,own,nlo,nhi))
    return res

def dist(p,q):
    dx=sub(p[0],q[0]);dy=sub(p[1],q[1]);
    lo=lambda a:0 if a[0]<=0<=a[1] else min(abs(a[0]),abs(a[1]))
    hi=lambda a:max(abs(a[0]),abs(a[1]))
    l=lo(dx)**2+lo(dy)**2;u=hi(dx)**2+hi(dy)**2
    a=isqrt(l);b=isqrt(u);return a,b+(b*b<u)

def load(path):
    rows=[tuple(map(int,l.split())) for l in Path(path).read_text().splitlines() if l.strip() and not l.startswith('#')]
    assert rows and all(0<=v<=V and w for v,w in rows)
    assert all(rows[i][0]<rows[i+1][0] for i in range(len(rows)-1))
    assert sum(w for _,w in rows)==0
    assert sum(abs(w) for _,w in rows)<=W
    return rows

def verify(rows):
    nodes=sorted(set([0,V]+[v for v,w in rows]))
    terms=[(w,*im) for v,w in rows for im in orbit(v)]
    D=10*W*S
    @lru_cache(maxsize=None)
    def potential(v):
        p=point(v,V);u=0
        for w,X,Y,_,_,_ in terms:
            l,h=dist(p,(X,Y));u+=w*(l if w>0 else h)
        return u
    def curvature(a,b,H):
        p=point(a+b,2*V);hh=ceildiv(H,2);z=0
        for w,X,Y,own,nlo,nhi in terms:
            dl,du=dist(p,(X,Y));dl=max(0,dl-hh);du+=hh
            if not own and dl==0:return None
            if w>0:
                K=0 if own else ceildiv(S*S*nhi,4*dl**3)
                z+=w*(K-dl//4)
            else:
                K=0 if own else S*S*nlo//(4*du**3)
                z+=(-w)*(-K+ceildiv(du,4))
        return max(0,z)
    queue=list(zip(nodes[:-1],nodes[1:]));accepted=0;split=0;min_scaled=None
    while queue:
        a,b=queue.pop();assert a<b
        pa,pb=potential(a),potential(b)
        # If any endpoint has certified lower bound below delta, fail.
        assert min(pa,pb)*DELTA_DEN>D,('endpoint',a,b, min(pa,pb)/D)
        H=ceildiv(PI[1]*(b-a),10*V)
        C=curvature(a,b,H)
        # Lower bound in units 1/(8*S^2*D).
        lower=None if C is None else 8*S*S*min(pa,pb)-C*H*H
        if lower is not None and lower*DELTA_DEN>8*S*S*D:
            accepted+=1
            # Conservative 10^-15 units for output only.
            val=lower*10**15//(8*S*S*D)
            min_scaled=val if min_scaled is None else min(min_scaled,val)
        else:
            m=(a+b)//2;assert a<m<b,('resolution',a,b,lower)
            queue.append((a,m));queue.append((m,b));split+=1
        if (accepted+split)%500==0:print('checked',accepted,'splits',split,'pending',len(queue),flush=True)
    print('PASS supports',len(rows),'orbits',len(terms),'sum_weight',sum(w for _,w in rows),'TV numerator',sum(abs(w) for _,w in rows))
    print('accepted',accepted,'splits',split,'unique endpoints',potential.cache_info().currsize,'minimum certified lower in units 1e-15',min_scaled)
    print('U_sigma > 5e-11 on whole pentagon')

if __name__=='__main__':
    verify(load(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_suffix('.txt')))
