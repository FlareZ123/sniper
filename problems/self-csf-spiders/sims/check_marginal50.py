#!/usr/bin/env python3
"""Independent exact one-variable marginal check for spider legs.
No external packages. The proof is analytic; this is a regression checker.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from functools import lru_cache
from itertools import combinations
from math import comb
import random
import sys


def add(a,b):
    z=[0]*max(len(a),len(b))
    for i,x in enumerate(a): z[i]+=x
    for i,x in enumerate(b): z[i]+=x
    return tuple(z)


def mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]+=x*y
    return tuple(z)


@lru_cache(None)
def leg(l, side):
    # root on A (parity zero); side selects the class with weight t.
    # a,b are partition functions below an unselected/selected parent.
    a=b=(1,)
    for j in range(l,0,-1):
        selected=(0,)+b if j%2==side else b
        a,b=add(a,selected),a
    return a,b


def marginal(legs,side):
    a=b=(1,)
    for l in legs:
        x,y=leg(l,side)
        a,b=mul(a,x),mul(b,y)
    return add(a,(0,)+b if side==0 else b)


def inv(legs):
    E=sum(l//2 for l in legs); o=sum(l%2 for l in legs)
    a,b=1+E,E+o
    A=marginal(legs,0); B=marginal(legs,1)
    A=A+(0,)*(a+1-len(A)); B=B+(0,)*(b+1-len(B))
    assert len(A)==a+1 and len(B)==b+1
    S=add(add(A,A[::-1]),add(B,B[::-1]))
    return (len(legs),E,o,legs.count(1),a,b),S


def partitions(n,lo=1):
    if n==0:
        yield ()
    for i in range(lo,n+1):
        for rest in partitions(n-i,i):
            yield (i,)+rest


def p2(n): return Fraction(2)**n


def coeff(poly,k): return poly[k] if k<len(poly) else 0


def compare(L,M,ivL,ivM):
    (d,E,o,r1,a,b),P=ivL; (d2,E2,o2,r12,a2,b2),Q=ivM
    assert (d,E,o,r1)==(d2,E2,o2,r12)
    X,Y=Counter(L),Counter(M)
    m=min(l//2 for l in X.keys()|Y.keys() if X[l]!=Y[l])
    assert m>=1
    x=X[2*m]-Y[2*m]; y=X[2*m+1]-Y[2*m+1]; D=d-2
    A=p2(E+o-2*m-2)*(1-p2(-D))
    expected=-x*(1+A)+y*(p2(r1)-1)
    assert all(coeff(P,k)==coeff(Q,k) for k in range(m+1)), (L,M,'early')
    assert coeff(P,m+1)-coeff(Q,m+1)==expected, (L,M,'first',expected,coeff(P,m+1)-coeff(Q,m+1))
    if r1 or x: return False
    z=X[2*m+2]-Y[2*m+2]; h=E-2*m-3
    A=p2(h+o-1)*(1-p2(-D))
    beta=y*X[3] if m>1 else comb(X[3],2)-comb(Y[3],2)
    expected=(y-z)*A+y*D*(1+p2(h))+beta-z
    assert coeff(P,m+2)-coeff(Q,m+2)==expected,(L,M,'second',expected,coeff(P,m+2)-coeff(Q,m+2))
    return True


def run(nmax=24, census_max=36):
    pairs=second=orient=census=0
    for n in range(4,census_max+1):
        by=defaultdict(list); seen={}; orient_groups=defaultdict(list)
        for L in partitions(n-1):
            if len(L)<3: continue
            I,P=inv(L); d,E,o,r1,a,b=I
            sig=(d, min(a,b),max(a,b),r1,P)
            assert sig not in seen,(n,L,seen.get(sig),'collision')
            seen[sig]=L; census+=1
            if n<=nmax:
                by[I].append((L,(I,P)))
                if abs(a-b)==1 and r1==0:
                    orient_groups[(d,min(a,b),max(a,b))].append((L,(I,P)))
        for group in by.values():
            for (L,V),(M,W) in combinations(group,2):
                second+=compare(L,M,V,W); pairs+=1
        for group in orient_groups.values():
            for (L,V),(M,W) in combinations(group,2):
                I,P=V; J,Q=W
                if I[2]==J[2]: continue
                if I[2]==0: I,J,P,Q=J,I,Q,P
                d,_,o,_,a,b=I
                assert o==2 and J[2]==0 and b==a+1
                assert coeff(P,1)-coeff(Q,1)==p2(a-d)+(d-3)*p2(a-2),(L,M,'orientation')
                orient+=1
        print(f'n={n}: spiders={len(seen)}, cumulative pairs={pairs}, second={second}, orientation={orient}',flush=True)
    print(f'PASS {census} distinct signatures, {pairs} pair formulas ({second} second-order), {orient} orientation comparisons')

if __name__=='__main__':
    run(*(int(x) for x in sys.argv[1:]))
