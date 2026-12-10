"""Exact checks of the complement expansion and matching-complement formulas.
Run: python3 nb_near_complete2.py. Standard library only.
This is a finite diagnostic, not a proof of the limiting probability laws.
"""
from fractions import Fraction as F
from itertools import combinations
from random import Random


def inverse(a):
    n = len(a)
    t = [[F(x) for x in row] + [F(i == j) for j in range(n)]
         for i, row in enumerate(a)]
    for i in range(n):
        k = next(k for k in range(i, n) if t[k][i])
        t[i], t[k] = t[k], t[i]
        v = t[i][i]
        t[i] = [x/v for x in t[i]]
        for k in range(n):
            if k != i and t[k][i]:
                v = t[k][i]
                t[k] = [x-v*y for x, y in zip(t[k], t[i])]
    return [row[n:] for row in t]


def matmul(a, b):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*b)] for row in a]


def matvec(a, v):
    return [sum(x*y for x,y in zip(row,v)) for row in a]


def graph(n, missing):
    missing = {tuple(sorted(e)) for e in missing}
    a = [[F(i != j and tuple(sorted((i,j))) not in missing) for j in range(n)]
         for i in range(n)]
    d = list(map(sum, a)); N = sum(d)
    assert min(d) >= 3
    c = [[a[i][j]/(1-1/d[i]-1/d[j]) if a[i][j] else F(0)
          for j in range(n)] for i in range(n)]
    L = [[(sum(c[i]) if i == j else -c[i][j]) for j in range(n)] for i in range(n)]
    inv = inverse([[L[i][j]+F(1,n) for j in range(n)] for i in range(n)])
    pi = [x/N for x in d]
    base = []
    for v in range(n):
        f = matvec(inv, [F(i == v)-pi[i] for i in range(n)])
        base.append([c[v][u]*(f[v]-f[u]) if a[v][u] else F(0) for u in range(n)])
        assert sum(base[v]) == 1-pi[v]
    return a, d, N, c, base


def matching(n, m):
    a, d, N, c, base = graph(n, [(2*i,2*i+1) for i in range(m)])
    g,b,h = F(n-1),F(2*m),F(n-2); z = F(n)-b
    D = g*g-3*g+1; k = 1/D
    vnorm = F(0); direct = F(0)
    for v in range(n):
        r = [base[v][u] for u in range(n) if a[v][u]]
        direct += sum((x-sum(r)/len(r))**2 for x in r)
    if z >= 2 and b:
        v = int(b)
        u, w = base[v][v+1], base[v][0]
        assert u == 1/(n+b*k)
        assert u-w == (b-3*g+1)/((D*n+b)*N)
        vnorm += z*(z-1)*b/g*(u-w)**2
    if b >= 4 and z:
        u,w = base[0][int(b)],base[0][2]
        assert u-w == (1/N-k*(1-h/N)-k/(h-z*k))/(n-z*k)
        vnorm += b*z*(b-2)/h*(u-w)**2
    assert vnorm == direct
    return vnorm


def check_expansion(n, missing, p):
    A,d,N,c,base = graph(n,missing)
    P = [[F(i==j)-F(1,n) for j in range(n)] for i in range(n)]
    q = 1-p; a = p*n; d0 = p*(n-1)
    s = [d0-di for di in d]; mean = sum(s)/n
    W = [[A[i][j]-p*F(i!=j) for j in range(n)] for i in range(n)]
    ell = [[s[i]*F(i==j)+W[i][j] for j in range(n)] for i in range(n)]
    c0 = 1/(1-2/d0)
    delta = [[c[i][j]/c0-A[i][j] for j in range(n)] for i in range(n)]
    E = [[sum(delta[i]) if i==j else -delta[i][j] for j in range(n)] for i in range(n)]
    X = [[ell[i][j]-E[i][j] for j in range(n)] for i in range(n)]
    Q = matmul(W,W); ell2 = matmul(ell,ell)
    for i,j in combinations(range(n),2):
        if A[i][j]:
            assert X[i][j] == q+delta[i][j]
            assert ell2[i][j] == Q[i][j]+q*(s[i]+s[j])
    assert all(sum(row)==0 for row in X)
    t = [(si-mean)/N for si in s]
    M = inverse([[F(i==j)-X[i][j]/a for j in range(n)] for i in range(n)])
    for v in range(n):
        z = matvec(M, [P[i][v]+t[i] for i in range(n)])
        for u in range(n):
            if A[v][u]:
                assert base[v][u] == (1+delta[v][u])*(z[v]-z[u])/a
    return sum(map(sum,A))


def main():
    mcases=0
    for n in range(5,21):
        for m in range(n//2+1):
            matching(n,m); mcases += 1
    rng=Random(20261210); cases=ports=0
    for n in range(6,15):
        pairs=list(combinations(range(n),2))
        for _ in range(8):
            missing=[e for e in pairs if rng.randrange(8)==0]
            if max(sum(i in e for e in missing) for i in range(n))>n-4:
                continue
            for p in (F(1,2),F(4,5),F(1)):
                ports += check_expansion(n,missing,p); cases += 1
    print(f"PASS matching complements: {mcases}; exact resolvent cases: {cases}; ports: {ports}")


if __name__ == '__main__': main()
