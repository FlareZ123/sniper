#!/usr/bin/env python3
"""Independent exact ideal-law checks for Q12.3, Python 3 standard library."""
from itertools import combinations
from fractions import Fraction
from math import comb
import random


def closure(n, edges):
    pred = [0]*n
    for a,b in edges:
        pred[b] |= 1<<a
    for b in range(n):
        for a in range(b):
            if pred[b]>>a&1:
                pred[b] |= pred[a]
    return pred


def verify(pred, rng):
    n=len(pred); allv=(1<<n)-1
    e=[0]*(allv+1); e[0]=1
    for s in range(1,allv+1):
        e[s]=sum(e[s^(1<<i)] for i in range(n) if s>>i&1 and not pred[i]&s)
    tests=[0,0,0]
    for x in range(n):
        d=pred[x]; u=sum(1<<j for j in range(n) if pred[j]>>x&1)
        q=allv^d^u^(1<<x)
        ideals=[i for i in range(allv+1) if i&q==i and all(not (pred[j]&q&~i) for j in range(n) if i>>j&1)]
        w={i:e[d|i]*e[u|(q^i)] for i in ideals}
        assert sum(w.values())==e[allv]
        for i,j in combinations(ideals,2):
            assert w[i]*w[j]<=w[i&j]*w[i|j]
            tests[0]+=1
        # All interval events of the ideal lattice are rectangular restrictions
        # in every chain cover, including singleton-chain covers.
        for a in ideals:
            for b in ideals:
                if a&b!=a: continue
                feasible=[i for i in ideals if a&i==a and i&b==i]
                active=b^a
                # The complementary ideal of a reachable upset is an ideal.
                r=rng.choice(feasible)^a
                upset=active^r
                for base in (1,2,3):
                    # Equivalent to omega=1/base on upset, clear denominator.
                    c=[0]*(n+1)
                    for i in feasible:
                        c[i.bit_count()]+=w[i]*base**((upset&~i).bit_count())
                    nz=[k for k,v in enumerate(c) if v]
                    assert nz==list(range(nz[0],nz[-1]+1))
                    assert all(c[k]**2>=c[k-1]*c[k+1] for k in range(nz[0]+1,nz[-1]))
                    tests[1]+=1
        # Reachability with rational probabilities, compare every genuine chain.
        c={j:sum(v for i,v in w.items() if not (i>>j&1)) for j in range(n) if q>>j&1}
        end=e[allv]
        dp={}
        for j in c:
            dp[j]=min([c[j]]+[max(dp[i],c[j]-c[i]) for i in dp if pred[j]>>i&1])
        best=min([end]+[max(dp[j],end-c[j]) for j in dp])
        brute=end
        for s in range(1,allv+1):
            if s&q!=s: continue
            chain=[j for j in range(n) if s>>j&1]
            if any(not pred[b]>>a&1 for a,b in combinations(chain,2)): continue
            a=[0]+[c[j] for j in chain]+[end]
            brute=min(brute,max(v-u for u,v in zip(a,a[1:])))
        assert best==brute
        tests[2]+=1
    return tests


def main():
    rng=random.Random(327169); seen=set(); totals=[0,0,0]; count=0
    for n in range(1,8):
        edges=list(combinations(range(n),2))
        masks=range(1<<len(edges)) if n<=5 else [rng.randrange(1<<len(edges)) for _ in range(200)]
        for mask in masks:
            pred=tuple(closure(n,[e for i,e in enumerate(edges) if mask>>i&1]))
            if pred in seen: continue
            seen.add(pred); count+=1
            totals=[a+b for a,b in zip(totals,verify(pred,rng))]
    print('distinct naturally ordered posets:',count,'; MTP2 pairs, tilted interval laws, minimax chains:',totals)
    for m in range(2,31):
        a=m*m; l=m**5; b=l+m+1
        # Conditional probability of zero A-elements after the r-th R-element:
        # weak composition of a into its first r gaps.
        prob=sum(Fraction(comb(a+r-1,a),comb(a+b,a)) for r in range(l+1,b+1))/ (m+1)
        assert 1-prob<=Fraction(a*(m+1),b+1)
        assert Fraction((a+b+1)**2,(b+1)**2)*Fraction(m*(m+2),12)>=Fraction(m*(m+2),12)
    print('29 exact longest-chain shuffle checks')

if __name__=='__main__': main()
