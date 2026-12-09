"""Independent exact all-width leading coefficient comparison.

Only rational arithmetic. The gap transfer computes leading coefficients
from the maximal-degree final state. The reversed-volume transfer enumerates
legal arrival orders in integer time intervals and separately counts the
fixed suffix. Neither computation uses the cone asymptotic.
"""
from collections import defaultdict
from fractions import Fraction as Q
from functools import lru_cache
from itertools import product
from math import comb, factorial, prod

def gap_leading(a, R):
    d = len(a)
    C = sum(a)
    dp = {a: 1}
    out = []
    for r in range(1, R+1):
        nxt = defaultdict(int)
        for u,w in dp.items():
            lost = r*C-sum(u)
            assert lost >= 0
            for ell in product(*(range(v+1) for v in u)):
                weight = w*comb(lost+ell[0],ell[0])
                weight *= prod(comb(ell[i]+a[i-1]-1,a[i-1]-1) for i in range(1,d))
                b = tuple(a[i]+u[i]-ell[i]+(ell[i+1] if i+1<d else 0) for i in range(d))
                nxt[b] += weight
        dp = nxt
        degree = (r+1)*C-min(map(sum,dp))
        assert degree == sum(a[i]*max(r-i,0) for i in range(d))
        out.append(Q(sum(w for u,w in dp.items() if sum(u)==(r+1)*C-degree),factorial(degree)))
    return out

def suffix_count(a):
    d = len(a)
    caps = tuple((i+1)*a[i]+1 for i in range(d))
    @lru_cache(None)
    def f(u):
        if u==caps: return 1
        s=0
        for i,k in enumerate(u):
            if k==caps[i]: continue
            if i and k%a[i]==0 and k<caps[i]-1:
                if u[i-1] <= (k//a[i])*a[i-1]: continue
            b=list(u);b[i]+=1
            s+=f(tuple(b))
        return s
    return f((0,)*d)

def bridge_volume(a,r):
    d = len(a)
    assert r>=d-1
    caps = tuple(a[i]*(r-i) for i in range(d))
    f = {(0,)*d:Q(1)}
    for k in range(1,r+1):
        nxt=defaultdict(Q)
        for u,w in f.items():
            g={u:1}
            for b in product(*(range(x,y+1) for x,y in zip(u,caps))):
                h=g.get(b,0)
                if not h: continue
                if b[0]>=a[0]*k:
                    nxt[b]+=w*Q(h,factorial(sum(b)-sum(u)))
                for i in range(d):
                    if b[i]>=caps[i]: continue
                    if i+1<d and b[i+1]<a[i+1]*min((b[i]+1)//a[i],r-i-1): continue
                    z=list(b);z[i]+=1;z=tuple(z)
                    g[z]=g.get(z,0)+h
        f=nxt
    return f[caps]

if __name__=='__main__':
    cases=0
    for d,R in [(1,6),(2,5),(3,4),(4,4)]:
        for a in product(range(1,3),repeat=d):
            if d==4 and sum(a)>6: continue
            L=gap_leading(a,R)
            K=suffix_count(a)
            for r in range(max(1,d-1),R+1):
                V=K*bridge_volume(a,r)
                assert V==L[r-1],(a,r,V,L[r-1],K)
                cases+=1
            print(a,'suffix',K,'leading',L,flush=True)
    print(f'{cases} all-width volume/weighted-gap comparisons: PASS')
