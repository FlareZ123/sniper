"""Exact full-history covariance domination and tagged-leaf drift diagnostics."""
from collections import Counter
from fractions import Fraction as F

def profile(parents):
    n = len(parents)+2
    g = [set() for _ in range(n)]
    g[0].add(1); g[1].add(0)
    for v,u in enumerate(parents,2):
        g[v].add(u); g[u].add(v)
    deg = [len(x) for x in g]
    return deg, Counter((deg[v],sum(deg[u]==1 for u in g[v]))
                        for v in range(n))

def psd(A):
    A = [r[:] for r in A]
    n = len(A)
    for i in range(n):
        p = A[i][i]
        assert p >= 0
        if p == 0:
            assert all(A[i][j] == 0 for j in range(i+1,n))
        else:
            for j in range(i+1,n):
                for k in range(j,n):
                    A[j][k] -= A[i][j]*A[i][k]/p
                    A[k][j] = A[j][k]

def run(a,d):
    histories = {():F(1)}
    checks = 0
    for n in range(2,9):
        nxt = {}
        dist = Counter()
        for par,p in histories.items():
            ds,x = profile(par)
            if n>=3:
                dist[tuple(sorted(x.items()))] += p
            if n<8:
                S = (a+d)*n-2*d
                for v,k in enumerate(ds):
                    nxt[par+(v,)] = p*F(a+d*(k-1),S)
        if n>=3:
            assert sum(dist.values())==1
            coords = sorted({i for x in dist for i,_ in x})
            mu = [F(0)]*len(coords)
            raw = [[F(0) for _ in coords] for _ in coords]
            for x,p in dist.items():
                x = dict(x)
                for i,u in enumerate(coords):
                    z = x.get(u,0)
                    mu[i] += p*z
                    if z:
                        for j,v in enumerate(coords):
                            raw[i][j] += p*z*x.get(v,0)
            A = [[(4*mu[i] if i==j else 0)-raw[i][j]+mu[i]*mu[j]
                  for j in range(len(coords))] for i in range(len(coords))]
            psd(A)
            checks += 1
        histories = nxt
    return checks

if __name__=="__main__":
    total = sum(run(a,d) for a,d in [(1,2),(1,1),(2,1),(4,1),(1,0)])
    print("PASS:",total,"exact all-history covariance PSD cases, sizes 3..8, five models")
