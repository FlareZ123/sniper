#!/usr/bin/env python3
"""Exact scaled interval transport and lower-tail schedule checks (Std Python)."""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import gcd

BLOCKS = [(150,1,5),(36,1,2),(161,10,2),(19,2,2),(13,2,2),
          (49,10,2),(39,10,2),(33,10,2),(14,5,2),(13,5,1),
          (23,10,2),(37,19,3),(7,4,2),(3,2,3)]

def transport(p,q,x,z):
    assert p>q>0 and q*z<=p*x and x<=z and 2*q<=p+1
    cols=defaultdict(int); end=0; rows=[]
    for y in range(1,z+2):
        low=(q*y+p-1)//p
        start=max(end,p*(low-1)); end=start+q
        assert end<=p*min(y,x+1)
        row=[]
        for j in range(start//p+1,(end-1)//p+2):
            w=min(end,p*j)-max(start,p*(j-1))
            assert w>0 and 1<=j<=min(y,x+1) and q*y<=p*j
            row.append((j,w));cols[j]+=w
        assert sum(w for j,w in row)==q
        rows.append(row)
    assert all(v<=p for v in cols.values())
    return rows

def schedule(k):
    c=[]; b=[]
    for p,q,d in BLOCKS:c.extend([F(p,q)]*d)
    for r in range(k):b.append(c[32*r//k])
    return b

def check_schedule():
    h=0;P=F(1);B=F(11,5);last=None
    for p,q,d in BLOCKS:
        c=F(p,q);assert c>=F(3,2) and 2*q<=p+1
        assert last is None or c<=last;last=c
        h+=d;P*=(c/(c-1))**d;assert P*c**h<=B**32
    assert h==32
    for k in range(1,151):
        x=F(1);X=F(0);D=F(0)
        for r,c in enumerate(schedule(k)):
            X+=x;x*=c/(c-1);D+=x*c**r
        assert X<=D<=3*k*B**k
    print('14 rational blocks; exact cross-products and all k<=150 PASS')

def check_transport():
    ct=0
    for q in range(1,12):
        for p in range(q+1,3*q+1):
            if gcd(p,q)>1 or 2*q>p+1:continue
            for x in range(1,31):
                for z in range(x,p*x//q+1):
                    transport(p,q,x,z);ct+=1
    # Explicit Hall failure at every reduced scale p/q<2-1/q.
    bad=0
    for q in range(2,65):
        for p in range(q+1,2*q-1):
            if gcd(p,q)>1:continue
            d=pow(p,-1,q);a=(-d)%q
            x=a+d;z=p*x//q;t=p*a//q+1
            assert q*(z+2-t)>p*(d+1)
            assert (q*t+p-1)//p==a+1
            bad+=1
    print(ct,'fractional transports;',bad,'explicit inadmissible-scale Hall obstructions PASS')

# Literal high-coordinate step; B index is after the i-th high or after a zero.
def transitions(x,sign):
    m=len(x)
    if sign==1:
        for y in range(1,x[0]+2):yield tuple([y]+[v+1 for v in x])
    else:
        for s in x+tuple(range(x[0]+1,m+1)):
            yield tuple(sorted([v+1 for v in x[1:]]+[s+1,s+1]))

@lru_cache(None)
def suffix(x,w):
    if not w:return 1
    return sum(suffix(t,w[1:]) for t in transitions(x,w[0]))

def allstates(m):
    if m==1:return {(1,)}
    return {t for x in allstates(m-1) for a in (0,1) for t in transitions(x,a)}

def check_paths():
    count=0
    for m in range(1,6):
        ss=sorted(allstates(m))
        for p,q in [(3,2),(5,3),(7,4),(2,1),(11,5),(3,1)]:
            for x in ss:
                for z in ss:
                    if not all(a<=b and q*b<=p*a for a,b in zip(x,z)):continue
                    for w in product((0,1),repeat=4):
                        r=sum(w)
                        assert q**r*suffix(z,w)<=p**r*suffix(x,w)
                        count+=1
    print(count,'exact four-step suffix comparisons PASS')

if __name__=='__main__':
    check_schedule();check_transport();check_paths()
