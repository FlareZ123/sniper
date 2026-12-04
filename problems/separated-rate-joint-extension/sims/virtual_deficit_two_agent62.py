"""Exact diagnostics for virtual dimension d-2 Jack positivity (Agent62).

Standard library only.  The unbounded proof is in the companion manuscript.
"""
from functools import lru_cache
from itertools import combinations
from fractions import Fraction as F

def trim(l):
    l = tuple(l)
    while l and l[-1] == 0:
        l = l[:-1]
    return l

def pad(l, n):
    return tuple(l) + (0,) * (n - len(l))

def partitions(n, d, m=None):
    if n == 0:
        yield ()
        return
    if d == 0:
        return
    if m is None:
        m = n
    for a in range(min(n, m), 0, -1):
        for p in partitions(n-a, d-1, a):
            yield (a,) + p

@lru_cache(None)
def b_cell(theta, lam, i, j):
    A = lam[i] - j
    L = sum(x >= j for x in lam[i+1:])
    return (A+theta*(L+1))/(A+1+theta*L)

@lru_cache(None)
def pieri(theta, lam, mu):
    n = max(len(lam), len(mu))
    l, m = pad(lam,n), pad(mu,n)
    added = [i for i in range(n) if l[i] > m[i]]
    assert all(l[i]-m[i] in (0,1) for i in range(n))
    cols = {l[i] for i in added}
    ans = F(1)
    for i in range(n):
        if i not in added:
            for j in cols:
                if m[i] >= j:
                    ans *= b_cell(theta,lam,i,j)/b_cell(theta,mu,i,j)
    return ans

@lru_cache(None)
def bnorm(theta, lam):
    ans = F(1)
    for i,a in enumerate(lam):
        for j in range(1,a+1):
            ans *= b_cell(theta,lam,i,j)
    return ans

def vertical(mu,k):
    n = len(mu)+k
    for rows in combinations(range(n),k):
        lam = list(pad(mu,n))
        for i in rows:
            lam[i] += 1
        if all(a>=b for a,b in zip(lam,lam[1:])):
            yield trim(lam)

@lru_cache(None)
def path_coeff(theta,d,lam):
    result={lam:F(1)}
    layer={lam:F(1)}
    k=0
    while layer:
        k+=1
        nxt={}
        for la,v in layer.items():
            for i,a in enumerate(la):
                if i+1<len(la) and la[i+1]==a:
                    continue
                mu=list(la)
                mu[i]-=1
                mu=trim(mu)
                c=pieri(theta,la,mu)*(a-1+theta*(d-2-i))
                if c:
                    nxt[mu]=nxt.get(mu,F(0))+v*c/k
        layer={p:c for p,c in nxt.items() if c}
        result.update(layer)
    return result

def run():
    pathpairs=piers=polys=0
    for theta in [F(1,4),F(1,2),F(3,4),F(1)]:
        for d in range(2,7):
            for degree in range(d,13):
                for lam in partitions(degree,d):
                    if len(lam)!=d:
                        continue
                    res=path_coeff(theta,d,lam)
                    for mu,v in res.items():
                        if len(mu)==d-1:
                            assert v<0
                            nu=mu+(1,)
                            pc=res.get(nu,F(0))
                            assert pc>0 and -v<=theta*pieri(theta,nu,mu)*pc
                            assert bnorm(theta,nu)==theta*pieri(theta,nu,mu)*bnorm(theta,mu)
                            pathpairs+=1
                        else:
                            assert len(mu)==d and v>0
                    if lam[-1]==1:
                        mu=lam[:-1]
                        for la in vertical(mu,d):
                            assert len(la)>=d
                            assert pieri(theta,la,lam)>=pieri(theta,la,mu)
                            piers+=1
                        polys+=1
    assert (pathpairs,piers,polys)==(7557,4756,596)
    print("PASS",pathpairs,"path comparisons;",piers,"vertical coefficients;",polys,"last-cell shapes")

if __name__=="__main__":
    run()
