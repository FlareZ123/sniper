#!/usr/bin/env python3
"""Independent exact marked-overlap formula (no permutation enumeration in formula).
The self-test deliberately uses unequal support sizes and the
full marked partition jointly with the cycle count.  Standard library only.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import permutations, product
from math import comb, factorial, prod
from functools import lru_cache


def rising(a, n):
    return prod(a+i for i in range(n))


def falling(a, n):
    return prod(a-i for i in range(n))


@lru_cache(None)
def pole_coeffs(r, p, q):
    """c_a: sum_{l>=1} P(l) u^l = sum c_a ((1-u)^(-a)-1)."""
    s = r+p+q
    assert s >= 1
    def P(l):
        return falling(l,r)*rising(l,p)*rising(l,q)//l
    delta = [P(l) for l in range(1,s+1)]
    out = [0]*(s+1)
    for j in range(s):
        for a in range(1,j+2):
            out[a] += delta[0]*comb(j+1,a)*(-1)**(j+1-a)
        delta = [b-a for a,b in zip(delta,delta[1:])]
    assert out[s] == factorial(s-1)
    return tuple(out)


def mul(A,B):
    C=defaultdict(F)
    for (i,j),a in A.items():
        for (u,v),b in B.items():
            C[i+u,j+v]+=a*b
    return {k:v for k,v in C.items() if v}


def add_scaled(A,B,s):
    for k,v in B.items(): A[k]+=s*v


@lru_cache(None)
def L(r,p,q):
    return {(i,0):F(c) for i,c in enumerate(pole_coeffs(r,p,q)) if c} | {(0,i):F(-c) for i,c in enumerate(pole_coeffs(r,p,q)) if c}


@lru_cache(None)
def polynomial(types,h,exact):
    """Coefficient for distinct-cycle or containment event; includes block factorials."""
    if exact:
        out={(0,0):F(1)}
        for v in types:
            out=mul(out,{k:h*c for k,c in L(*v).items()})
        return out
    # Exponential formula, truncated in z. Recurrence by selecting a distinguished
    # first labelled block and grouping it with any subset of the remaining blocks.
    # Multivariate count vectors combine identical block types, not permutations.
    if not types: return {(0,0):F(1)}
    freq=Counter(types); vs=tuple(sorted(freq)); b=tuple(freq[v] for v in vs)
    chosen=vs[0]
    remaining=list(b); remaining[0]-=1
    out=defaultdict(F)
    for n in product(*(range(v+1) for v in remaining)):
        mult=prod(comb(v,w) for v,w in zip(remaining,n))
        r,p,q=(chosen[i]+sum(w*t[i] for w,t in zip(n,vs)) for i in range(3))
        rest=tuple(t for t,v,w in zip(vs,remaining,n) for _ in range(v-w))
        add_scaled(out,mul(L(r,p,q),polynomial(rest,h,False)),h*mult)
    return {k:v for k,v in out.items() if v}


def formula(m,types,h=1,exact=False):
    h=F(h); types=tuple(sorted(types))
    R,P,Q=(sum(t[i] for t in types) for i in range(3))
    assert m>=1 and R<=m
    D=falling(m,R)*rising(m,P)*rising(m,Q)
    total=F(0)
    for (i,j),c in polynomial(types,h,exact).items():
        total+=c*F(m,m+i+j)*(rising(h+i,m+1)+(-1)**m*rising(j-h,m+1))/factorial(m+1)
    return total/D


def uniform_limit(types,h=1,exact=False):
    """Ewens(h) probability of the same pattern on only its marked points."""
    K=sum(map(sum,types));h=F(h)
    return polynomial(tuple(sorted(types)),h,exact).get((K,0),0)/rising(h,K)


def cycles(support,N):
    for tail in permutations(support[1:]):
        xs=(support[0],)+tail;p=list(range(N))
        for u,v in zip(xs,xs[1:]+xs[:1]):p[u]=v
        yield p


def partition(xs):
    if not xs: yield ();return
    x,*rest=xs
    for p in partition(rest):
        yield ((x,),)+p
        for i in range(len(p)):
            yield p[:i]+((x,)+p[i],)+p[i+1:]


def counts(k,l,m):
    N=k+l-m
    sig=list(cycles(tuple(range(k)),N));tau=list(cycles(tuple(range(m))+tuple(range(k,N)),N))
    freq=Counter()
    for s in sig:
        for t in tau:
            pi=[s[t[i]] for i in range(N)]
            lab=[-1]*N;c=0
            for i in range(N):
                if lab[i]>=0:continue
                j=i
                while lab[j]<0:lab[j]=c;j=pi[j]
                c+=1
            freq[tuple(lab),c]+=1
    return freq


def expected(freq,blocks,h,exact):
    num=F(0);den=sum(freq.values())
    for (lab,c),v in freq.items():
        ids=[lab[b[0]] for b in blocks]
        if any(any(lab[x]!=z for x in b) for b,z in zip(blocks,ids)):continue
        if exact and len(set(ids))!=len(ids):continue
        num+=v*h**c
    return num/den


def main():
    # Independent pole expansion verification at integer l values via coefficient
    # extraction, not rational interpolation.  This also covers zero falling factors.
    pole_checks=0
    for r,p,q in product(range(5),repeat=3):
        if not (r+p+q):continue
        cs=pole_coeffs(r,p,q)
        for l in range(1,17):
            got=sum(c*comb(l+a-1,a-1) for a,c in enumerate(cs) if a and c)
            want=falling(l,r)*rising(l,p)*rising(l,q)//l
            assert got==want,(r,p,q,l,got,want)
            pole_checks+=1
    # Directly enumerate unequal (and some equal) designated supports; all marked
    # subsets and all partitions of each subset, with <= 6 union vertices.
    checks=0;pairs=0;patterns=0
    for k in range(1,5):
        for l in range(1,6):
            for m in range(1,min(k,l)+1):
                N=k+l-m
                if N>6:continue
                freq=counts(k,l,m);pairs+=sum(freq.values())
                cache={}
                for mask in range(1<<N):
                    for B in partition([i for i in range(N) if mask>>i&1]):
                        ts=tuple(sorted((sum(x<m for x in b),sum(m<=x<k for x in b),sum(x>=k for x in b)) for b in B))
                        for exact in (False,True):
                            # Enough distinct h evaluations to determine the degree-m PGF.
                            for h in range(m+1):
                                key=(ts,h,exact)
                                if key not in cache:cache[key]=formula(m,ts,h,exact)
                                got=cache[key];want=expected(freq,B,F(h),exact)
                                assert got==want,(k,l,m,B,h,exact,got,want)
                                checks+=1
                        patterns+=1
    # Check asymptotic/Ewens expressions on a fixed marked set.  Pure singleton
    # containment is identically one at h=1; exact partition is an Ewens event.
    ts=((1,0,0),(0,1,0),(0,0,1),(1,1,0))
    for h in (F(1,2),F(1),F(2),F(3)):
        for exact in (False,True):
            target=uniform_limit(ts,h,exact)
            # Enumerating K! permutations, independent of the overlap formula.
            K=sum(map(sum,ts));blocks=[];start=0
            for t in ts:blocks.append(tuple(range(start,start+sum(t))));start+=sum(t)
            perms=Counter()
            for perm in permutations(range(K)):
                lab=[-1]*K;c=0
                for i in range(K):
                    if lab[i]>=0:continue
                    j=i
                    while lab[j]<0:lab[j]=c;j=perm[j]
                    c+=1
                perms[tuple(lab),c]+=1
            direct=expected(perms,blocks,h,exact)*factorial(K)/rising(h,K)
            assert target==direct,(h,exact,target,direct)
            ratio=formula(300,ts,h,exact)/formula(300,(),h,False)
            assert abs(float(ratio-target))<.025,(h,exact,ratio,target)
    print(f'PASS {pole_checks} exact pole checks; {checks} PGF evaluations; {patterns} patterns; {pairs} ordered cycle pairs; 8 exact Ewens comparisons and tilted limits')


if __name__=='__main__':main()
