#!/usr/bin/env python3
"""Exact Gaussian-integer diagnostics for the correlated block weights."""
from itertools import product
from collections import Counter
from fractions import Fraction
from random import Random
from math import log2

# Python complex operations here would use doubles; instead use integer pairs.
I=[(1,0),(0,1),(-1,0),(0,-1)]
def add(a,b): return (a[0]+b[0],a[1]+b[1])
def mul(a,b): return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def scale(a,k): return a[0]*k,a[1]*k

def eval_monomial(m,z):
    p=(1,0)
    while m:
        t=m&-m; p=mul(p,z[t.bit_length()-1]); m^=t
    return p

def derivative_sum(F,T,z):
    s=(0,0)
    for A,w in F.items():
        if A&T==T:
            s=add(s,scale(eval_monomial(A,z),w))
    return s

def multiplicity(F,z):
    return min(T.bit_count() for T in range(1<<len(z)) if derivative_sum(F,T,z)!=(0,0))

def char(c,g):
    a,b=c; q,v=g
    return I[(a*q+2*((b&v).bit_count()%2))%4]

def signed(labels,x):
    return [((1 if not x>>i&1 else 3),v) for i,v in enumerate(labels)]

def gsum(gens,m):
    q=v=0
    for i,(a,b) in enumerate(gens):
        if m>>i&1: q=(q+a)%4; v^=b
    return q,v

F={m:2 for m in range(16) if m.bit_count()%2==0}
Fs={0:1,3:1,5:1,9:1}
R=Random(31130)
plane_checks=derivative_checks=pair_checks=0
for r in (2,3,4,5):
    chars=list(product(range(4),range(1<<r)))
    for _ in range(24):
        a,u,v=R.randrange(1<<r),R.randrange(1,1<<r),R.randrange(1,1<<r)
        while v==u: v=R.randrange(1,1<<r)
        labels=[a,a^u,a^v,a^u^v]
        for x in range(16):
            if x.bit_count()%2==0: continue
            gens=signed(labels,x)
            hist=Counter(); hists=Counter()
            for c in chars:
                z=[char(c,g) for g in gens]
                m=multiplicity(F,z); ms=multiplicity(Fs,z)
                hist[m]+=1; hists[ms]+=1
                if c[0]%2:
                    assert m==1
                else:
                    assert m==(0 if len(set(z))==1 else 2)
                derivative_checks+=2
            assert hist=={0:len(chars)//8,1:len(chars)//2,2:3*len(chars)//8}
            assert hists=={0:len(chars)//4,1:3*len(chars)//4}
            assert gsum(gens,15)==(2,0)
            for m in (3,5,9):
                g,h=gsum(gens,m),gsum(gens,m^15)
                assert g[0]%2==h[0]%2==0 and g[1]==h[1]!=0
                assert (g[0]+h[0])%4==2
                pair_checks+=1
            plane_checks+=1

# Exact weighted character annihilation on small fibres. All coefficients are
# Gaussian integers; character shifts multiply a block monomial by a unit.
fiber_checks=0
for trial in range(40):
    r=2; chars=list(product(range(4),range(4)))
    x1,x2=R.choice([1,2,4,8]),R.choice([1,2,4,8])
    G1=signed([0,1,2,3],x1); G2=signed([1,0,3,2],x2)
    gens=G1+G2
    for psi1,psi2 in product(chars,repeat=2):
        # Each shift is a character. A uniform positive minimum is enough.
        def times(c,p): return ((c[0]+p[0])%4,c[1]^p[1])
        nu=min(multiplicity(F,[char(times(c,psi1),g) for g in G1])+
               multiplicity(F,[char(times(c,psi2),g) for g in G2]) for c in chars)
        if nu==0: continue
        for T in range(256):
            if T.bit_count()>=nu: continue
            val=(0,0)
            for m1,w1 in F.items():
                for m2,w2 in F.items():
                    m=m1|(m2<<4)
                    if m&T!=T or gsum(gens,m)!=(0,0): continue
                    w=scale(mul(char(psi1,gsum(G1,m1)),char(psi2,gsum(G2,m2))),w1*w2)
                    val=add(val,w)
            assert val==(0,0)
            fiber_checks+=1
        break

# Isolator on arbitrary finite supports with fixed odd plane parity. The
# local monomial masks that can survive depend only on the tests, not on shifts.
iso_checks=cost_checks=0
odd=[x for x in range(16) if x.bit_count()%2]
for _ in range(1000):
    s=R.randrange(1,5); j=R.randrange(4)
    pts=list(product(*([odd]*s+[[0,1]]*j)))
    S=R.sample(pts,R.randrange(1,min(250,len(pts))+1))
    current=S[:]; tests=[[] for i in range(s)]; signs=set(); fixed=set()
    count=0
    for i in range(s):
        while True:
            def pbit(x,m): return (x[i]&m).bit_count()%2
            m=next((m for m in (3,5,9) if len({pbit(x,m) for x in current})>1),None)
            if m is None: break
            A=[x for x in current if pbit(x,m)==0]; B=[x for x in current if pbit(x,m)==1]
            current=min((A,B),key=len); tests[i].append(m); count+=1
            assert len(tests[i])<=2
    assert all(len({min(x[i],x[i]^15) for x in current})==1 for i in range(s))
    for i in range(s+j):
        if len({x[i] for x in current})<=1: continue
        vals=list({x[i] for x in current}); assert len(vals)==2
        A=[x for x in current if x[i]==vals[0]]; B=[x for x in current if x[i]==vals[1]]
        current=min((A,B),key=len); count+=1
        if i<s: signs.add(i)
        else: fixed.add(i)
    assert len(current)==1 and (1<<count)<=len(S)
    w=current[0]
    def survives(x):
        for i in fixed:
            if x[i]!=w[i]: return False
        for i in range(s):
            z=x[i]^w[i]
            if any((z&m).bit_count()%2 for m in tests[i]): return False
            if i in signs:
                if len(tests[i])==0 and z not in Fs: return False
                if len(tests[i])==1 and z not in (0,tests[i][0]): return False
                if len(tests[i])==2 and z!=0: return False
        return True
    assert [x for x in S if survives(x)]==[w]
    mu=sum((Fraction(5,4),Fraction(1),Fraction(1,2))[len(tests[i])]-Fraction(i in signs,2) for i in range(s))+Fraction(j-len(fixed),4)
    assert mu>=Fraction(5*s+j,4)-Fraction(count,2)
    iso_checks+=1; cost_checks+=1
print(dict(plane_checks=plane_checks,derivative_checks=derivative_checks,pair_checks=pair_checks,fiber_checks=fiber_checks,isolation_checks=iso_checks,cost_checks=cost_checks))
