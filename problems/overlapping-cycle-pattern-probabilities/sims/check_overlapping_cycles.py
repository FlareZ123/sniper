#!/usr/bin/env python3
"""Exact coefficient extraction and exhaustive pair-of-cycles cross-check.
Only Python standard library. Run: python check_overlapping_cycles.py
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import permutations, product
from math import factorial, prod, comb
from random import Random


def rising(l, n):
    return prod(range(l, l+n))


def falling(l, n):
    return prod(range(l-n+1, l+1)) if n <= l else 0


def coefficient_law(m, types):
    """Return {cycle count on union: P(pattern and cycle count)} for m>=1.
    types: list of (number of marked overlap/private A/private C points in block).
    E_j stores homogeneous t^r(1-t)^(j-r), not standard t polynomials.
    """
    assert m >= 1 and all(sum(v)>0 and min(v)>=0 for v in types)
    multiplicities=Counter(types)
    ts=tuple(sorted(multiplicities)); b=tuple(multiplicities[t] for t in ts)
    R,P,Q=(sum(t[i]*multiplicities[t] for t in ts) for i in range(3))
    den=falling(m,R)*rising(m,P)*rising(m,Q)
    assert den
    zeros=(0,)*len(ts)
    ns=[]
    for n in product(*(range(v+1) for v in b)):
        marks=tuple(sum(t[i]*v for t,v in zip(ts,n)) for i in range(3))
        ns.append((n,*marks,prod(factorial(v) for v in n)))
    H=[None]+[[(n,F(falling(l,r)*rising(l,p)*rising(l,q),fac))
               for n,r,p,q,fac in ns if r<=l] for l in range(1,m+1)]
    E=[{(zeros,0,0):F(1)}]
    for j in range(1,m+1):
        out=defaultdict(F)
        for l in range(1,j+1):
            for (prev,t_power,c),v in E[j-l].items():
                for n,h in H[l]:
                    nn=tuple(u+w for u,w in zip(prev,n))
                    if any(u>w for u,w in zip(nn,b)): continue
                    w=v*h/j
                    out[nn,t_power,c+1]+=w
                    out[nn,t_power+l,c+1]+=(-1)**(l+1)*w
        E.append({k:v for k,v in out.items() if v})
    ans=defaultdict(F)
    pref=F(m*prod(factorial(v) for v in b),den*factorial(m+1))
    for (n,r,c),v in E[m].items():
        if n==b:
            ans[c]+=pref*factorial(r)*factorial(m-r)*v
    return {c:p for c,p in ans.items() if p}


def one_block(m,r,p,q):
    den=falling(m,r)*rising(m,p)*rising(m,q)
    val=sum((1-F((-1)**l,comb(m-1,l)))*
            F(falling(l,r)*rising(l,p)*rising(l,q),l) for l in range(1,m))
    val+=F(1-(-1)**m,m+1)*falling(m,r)*rising(m,p)*rising(m,q)
    return val/den


def kcycles(support,N):
    for tail in permutations(support[1:]):
        L=(support[0],)+tail
        p=list(range(N))
        for x,y in zip(L,L[1:]+L[:1]): p[x]=y
        yield p


def brute_law(k,m):
    N=2*k-m
    sig=list(kcycles(tuple(range(k)),N))
    tau=list(kcycles(tuple(range(m))+tuple(range(k,N)),N))
    freq=Counter()
    for s in sig:
        for t in tau:
            pi=[s[t[i]] for i in range(N)]
            labels=[-1]*N;c=0
            for i in range(N):
                if labels[i]>=0: continue
                j=i
                while labels[j]<0:
                    labels[j]=c;j=pi[j]
                c+=1
            freq[tuple(labels),c]+=1
    return freq


def pattern_law(freq,blocks):
    den=sum(freq.values()); ans=Counter()
    for (label,c),v in freq.items():
        if all(all(label[u]==label[B[0]] for u in B) for B in blocks):
            ans[c]+=v
    return {c:F(v,den) for c,v in ans.items() if v}


def all_partitions(L):
    if not L:
        yield [];return
    x,*rest=L
    for p in all_partitions(rest):
        yield [[x]]+p
        for i in range(len(p)):
            yield p[:i]+[[x]+p[i]]+p[i+1:]


def stirling1(n,j):
    a=[1]+[0]*n
    for i in range(n): a=[i*a[0]]+[a[k-1]+i*a[k] for k in range(1,n+1)]
    return a[j]


def main():
    rng=Random(514021);tested=0;single=0;direct_pairs=0
    for k in range(1,7):
        for m in range(1,k+1):
            N=2*k-m;freq=brute_law(k,m);direct_pairs+=sum(freq.values())
            patterns=[[]]
            # Exhaust all marked subsets and their partitions at N<=5.
            if N<=5:
                for mask in range(1,1<<N):
                    patterns.extend(all_partitions([i for i in range(N) if mask>>i&1]))
            else:
                for _ in range(80):
                    L=list(range(N));rng.shuffle(L);L=L[:rng.randrange(N+1)]
                    B=[]
                    for x in L:
                        j=rng.randrange(len(B)+1)
                        if j==len(B): B.append([x])
                        else:B[j].append(x)
                    patterns.append(B)
                patterns.extend([[list(range(N))]])
            cache={}
            for B in patterns:
                ts=tuple(sorted((sum(x<m for x in block),sum(m<=x<k for x in block),sum(x>=k for x in block)) for block in B))
                if ts not in cache:cache[ts]=coefficient_law(m,ts)
                got=cache[ts];want=pattern_law(freq,B)
                assert got==want,(k,m,B,got,want)
                if len(ts)==1:
                    assert one_block(m,*ts[0])==sum(got.values()),(m,ts,got)
                    single+=1
                tested+=1
    for m in range(1,20):
        expected={j:F(2*stirling1(m+1,j),factorial(m+1)) for j in range(1,m+1) if j%2==m%2}
        assert coefficient_law(m,[])==expected
    print(f'PASS {tested} pattern/overlap exact joint-law checks ({single} one-block checks); {direct_pairs} ordered cycle pairs enumerated; Stirling marginal m=1..19')


if __name__=='__main__':main()
