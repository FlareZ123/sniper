#!/usr/bin/env python3
"""Exact residue-onset formula versus literal capacity and monomial tests."""
from itertools import product
from math import gcd, lcm
from collections import defaultdict
from functools import lru_cache


def compositions(d,n,minv=1):
    if n==1:
        if d>=minv: yield (d,)
        return
    for a in range(minv,d-(n-1)*minv+1):
        for b in compositions(d-a,n-1,minv): yield (a,)+b


def formula(w, detail=False):
    """All minimum onsets for a positive support mixed weight tuple."""
    d=sum(w); n=len(w); L=lcm(*(d//gcd(d,wi) for wi in w))
    assert n>=2 and all(wi>0 for wi in w)
    res=[tuple(h*wi%d for wi in w) for h in range(L)]
    sigma=[sum(s)//d for s in res]
    hres=[defaultdict(list) for _ in w]
    for h in range(1,L):
        for i,s in enumerate(res[h]): hres[i][s].append(h)
    onsets={}; reps={}
    for r in product(*(range(gcd(d,wi)-1,d,gcd(d,wi)) for wi in w)):
        if d-1 not in r: continue
        g=[sig-sum(x>y for x,y in zip(s,r)) for s,sig in zip(res,sigma)]
        active=[i for i in range(n) if r[i]<d-1]
        if not active:
            q=(0,)*n; hs=[]
        else:
            hs=[next((h for h in hres[i][r[i]+1] if g[h]==0),None) for i in active]
            if None in hs: continue
            q=tuple(max(0,max((h*w[j]-r[j]-(i==j)+d-1)//d for i,h in zip(active,hs))) for j in range(n))
        a=tuple(qi*d+ri for qi,ri in zip(q,r))
        H=min([L-1]+[ai//wi for ai,wi in zip(a,w)])
        if max(g[:H+1])>0: continue
        k=sum(q)+1; E=sum(r)-d+1
        assert E>=0 and k<=L
        if hs:
            assert k==max(hs)+(hs.count(max(hs))>1)
        if E not in onsets or k<onsets[E]: onsets[E]=k; reps[E]=(r,hs,a,H)
    assert onsets and max(onsets.values())<=L-1, (w,L,onsets)
    return (onsets,reps) if detail else onsets


def literal(w, limit, product_check=False):
    """Enumerate all exponent vectors in the possible degree interval.

    Membership uses all h=0,...,k, with no cyclic-order compression or
    residue-gain formula. For selected cases also use direct generator sums.
    """
    d=sum(w); n=len(w)
    gs=[tuple(d*(j==i) for j in range(n)) for i in range(n)]+[w]
    layer={(0,)*n}
    profiles=[]; candidates=0; memberships=0
    for k in range(1,limit+1):
        if product_check:
            layer={tuple(x+y for x,y in zip(p,g)) for p in layer for g in gs}
        @lru_cache(maxsize=None)
        def member(a):
            nonlocal memberships
            memberships+=1
            ans=False
            for h in range(k+1):
                b=tuple(ai-h*wi for ai,wi in zip(a,w))
                if min(b)>=0 and sum(x//d for x in b)>=k-h:
                    ans=True; break
            if product_check:
                assert ans==any(all(x<=y for x,y in zip(p,a)) for p in layer), (w,k,a)
            return ans
        defects=set()
        for E in range((n-1)*(d-1)+1):
            for a in compositions(d*k+E-1,n,0):
                # Necessary exponent congruence: a_i+1 must be an exponent
                # of some product in that coordinate, since augmentation
                # is in the power but the monomial itself is not.
                if any((x+1)%gcd(d,wi) for x,wi in zip(a,w)): continue
                if any(x>=d*k for x in a): continue
                candidates+=1
                if member(a): continue
                if all(member(tuple(x+(j==i) for j,x in enumerate(a))) for i in range(n)):
                    defects.add(E)
        profiles.append(defects)
    return profiles,candidates,memberships


def main():
    cases=layers=points=memberships=0
    # Include all unordered positive supports through n=4,d=5 and n=3,d=7.
    # Full product membership is cross-checked on the small bivariate cases.
    for n,maxd in [(2,9),(3,7),(4,5)]:
        for d in range(n,maxd+1):
            for w in compositions(d,n):
                if tuple(sorted(w))!=w: continue
                onsets=formula(w); L=lcm(*(d//gcd(d,wi) for wi in w))
                lim=L+1
                profiles,p,c=literal(w,lim,product_check=n==2 and d<=6)
                for k,actual in enumerate(profiles,1):
                    predicted={E for E,K in onsets.items() if K<=k}
                    assert actual==predicted,(w,k,actual,predicted,onsets)
                cases+=1; layers+=lim; points+=p; memberships+=c
    # Much wider exact formula-only sweep, including the equal-weight theorem.
    sweeps=0
    for n,maxd in [(2,35),(3,15),(4,10),(5,8)]:
        for d in range(n,maxd+1):
            for w in compositions(d,n):
                if tuple(sorted(w))!=w: continue
                formula(w); sweeps+=1
    for n in range(2,7):
        for g in range(1,4):
            d=n*g
            onsets=formula((g,)*n)
            expected={g*(j*(j-1)//2+(n-j)*(n-1)-n+1)+(n-1)*(g-1):j for j in range(1,n)}
            assert onsets==expected,(n,g,onsets,expected)
    print(f'PASS {cases} literal parameter sets, {layers} literal power layers, {points} candidate exponents, {memberships} membership queries; {sweeps} wider formula parameter sets; 18 equal-weight profiles.')

if __name__=='__main__': main()
