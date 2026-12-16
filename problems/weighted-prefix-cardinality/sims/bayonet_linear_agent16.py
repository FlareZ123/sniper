#!/usr/bin/env python3
"""Finite diagnostics for the bayonet weighted-cardinality proof; stdlib only."""
from fractions import Fraction
from math import comb
from random import Random

P=Fraction(2,3); Q=1-P

def ud_pairs(C):
    C=list(C); transitions={}
    for i,j in C:
        for ii,jj in C:
            transitions.setdefault(ii-i,set()).add(j-jj)
    reach=set(transitions.get(0,()))-{0}; queue=list(reach)
    for d in queue:
        for e in transitions.get(d,()):
            if e==0:return False
            if e not in reach:reach.add(e);queue.append(e)
    return True

def ud_literal(C):
    C=set(C); reach={v[len(u):] for u in C for v in C if v!=u and v.startswith(u)};queue=list(reach)
    for u in queue:
        for v in C:
            if u.startswith(v):x=u[len(v):]
            elif v.startswith(u):x=v[len(u):]
            else:continue
            if not x:return False
            if x not in reach:reach.add(x);queue.append(x)
    return True

def has_gaps(C,gaps):
    possible=set(C)
    for d in gaps:
        tails={j for i,j in possible}
        possible={(i,j) for i,j in C if d-i in tails}
    return bool(possible)

def check(C):
    K=max((i+j for i,j in C),default=-1)
    n=[0]*(K+2)
    for i,j in C:n[i+j]+=1
    m=next(s for s,x in enumerate(n) if x!=1)
    assert n[m]==0
    A={i for i,j in C if j==0};B={j for i,j in C if i==0}
    sums={}
    for i in A:
        for j in B:
            assert i+j not in sums
            sums[i+j]=(i,j)
    for s in range(m):
        assert sums[s] in C
        assert {(i,j) for i,j in C if i+j==s}=={sums[s]}
    gaps=(0,m,0) if m not in sums else (0,*sums[m],0)
    assert not has_gaps(C,gaps),(C,m,gaps)
    f=Q*sum((P**(i+j) for i,j in C),Fraction(0))
    assert 1-f >= Q**len(gaps)*P**m/len(gaps)
    c=n[m:];assert all(x<=3*(k+1) for k,x in enumerate(c))
    return m,len(gaps),c

def expand(R):
    return [R[0]]+[R[i]+R[i-1] for i in range(1,len(R))]+[R[-1]]

def take(R,W):
    count=0
    for a in range(len(R)-1,-1,-1):
        x=min(R[a],W>>a);R[a]-=x;W-=x<<a;count+=x
    assert W==0
    return count

def bridge(c,L=15,M=59,extra=14):
    R=[1]; N=0; n=sum(c); K=len(c)
    assert not c or c[0]==0
    assert sum((Q*P**i*x for i,x in enumerate(c)),Fraction())<=1-Fraction(1,324)
    for k in range(1,L+1):
        R=expand(R);N+=take(R,(c[k-1] if k<=K else 0)<<(k-1))
    a=max(i for i,x in enumerate(R) if x);R[a]-=1;b=L-a
    assert not R[L]
    for k in range(L+1,M+1):
        R=expand(R);N+=take(R,(c[k-1] if k<=K else 0)<<(k-1))
    B=b+extra
    for k in range(M+1,K+1):
        needed=(c[k-1]<<(B-1));assert needed<=comb(k-L-1,extra-1)
        N+=needed
    assert N<=n*(1<<(M-1))
    return N

def main():
    assert (2**15)*324<3**15
    assert comb(44,13)==51915526432>=3*60*2**28
    V=[(i,s-i) for s in range(5) for i in range(s+1)]
    good=both=longs=0
    for mask in range(1<<len(V)):
        C={V[i] for i in range(len(V)) if mask>>i&1}
        yes=ud_pairs(C)
        if mask.bit_count()<=5 or yes:
            assert yes==ud_literal({'a'*i+'b'+'a'*j for i,j in C});both+=1
        if yes:
            m,g,c=check(C);good+=1;longs+=g==4
            if good<=1000:bridge(c)
    R={(0,0),(0,1),(0,7),(0,13),(0,14),(3,0),(3,2),(3,4),(3,6),(8,0),(8,2),(8,4),(8,6),(11,0),(11,1),(11,2)}
    rng=Random(20261206)
    for t in (1,2,3,5,10,20):
        C={(t*i+r,t*j) for i,j in R for r in range(t)}
        assert ud_pairs(C);m,g,c=check(C);bridge(c)
    for trial in range(100):
        C=set();V=[(rng.randrange(80),rng.randrange(80)) for _ in range(30)]
        for w in V:
            D=C|{w}
            if ud_pairs(D):C=D
        m,g,c=check(C);bridge(c)
    print(f'PASS {1<<15:,} candidate sets, {both:,} literal SP comparisons, {good:,} UD sets ({longs:,} missing-product cases), six Shor dilations, 100 seeded long sets')
if __name__=='__main__':main()
