"""Exact Bence-Muk Q6.2 certificates. Python 3 standard library only.
No optimization, randomization or floating-point decisions.
"""
from collections import defaultdict
from itertools import combinations
from math import comb

CUTS = {
    55: [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 5, 6, 6, 7, 7, 7, 8, 8, 9, 9, 9, 10, 10, 10, 11, 11, 12, 12, 12, 13, 13, 13, 15, 14, 15, 15, 15, 16, 16, 16, 17, 17, 17, 19, 18, 19, 19, 19, 20, 20, 20, 21, 21, 21, 22, 22, 22, 24, 23, 23, 25, 24, 25, 25, 25, 26, 26, 26, 27, 27, 27, 28, 28, 28, 29, 29, 29, 30, 30, 30, 31, 31, 31, 32, 32, 32, 33, 33, 33, 34, 34, 34, 35, 35, 35, 36, 36, 36, 37, 37, 37, 38, 38, 38, 39, 39, 39, 40, 40, 40, 41, 41, 41, 42, 42, 42, 43, 43, 43, 44, 44, 44, 44, 45, 45, 45, 46, 46, 46, 47, 47, 47, 48, 48, 48, 48, 49, 49, 49, 50, 50, 50, 51, 51, 51, 51, 52, 52, 52, 53, 53, 53, 53, 54, 54, 54, 55, 55, 55, 55, 56, 56, 56, 56, 56, 56, 56],
    56: [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 5, 6, 6, 7, 7, 7, 8, 8, 9, 9, 9, 10, 10, 11, 11, 11, 12, 12, 12, 13, 13, 13, 14, 14, 15, 15, 15, 16, 16, 16, 17, 17, 17, 18, 18, 19, 19, 19, 20, 20, 20, 21, 21, 21, 22, 22, 22, 23, 23, 23, 24, 24, 25, 25, 25, 26, 26, 26, 27, 27, 27, 28, 28, 28, 29, 29, 29, 30, 30, 30, 31, 31, 31, 32, 32, 32, 33, 33, 33, 34, 34, 34, 35, 35, 35, 36, 36, 36, 37, 37, 37, 38, 38, 38, 39, 39, 39, 40, 40, 40, 41, 41, 41, 42, 42, 42, 43, 43, 43, 44, 44, 44, 45, 45, 45, 45, 46, 46, 46, 47, 47, 47, 48, 48, 48, 49, 49, 49, 50, 50, 50, 50, 51, 51, 51, 52, 52, 52, 52, 53, 53, 53, 54, 54, 54, 54, 55, 55, 55, 56, 56, 56, 56, 57, 57, 57, 57, 57, 57, 57],
}


def count(r, u, predicate):
    n = 3*r+1
    p = [1]+[0]*r
    assert predicate(0, 0)
    for t in range(1, n+1):
        p = [(p[k]+(p[k-1] if k else 0)) if predicate(t, k) else 0
             for k in range(r+1)]
    return p[r]


def neighbors(r, u, ori1, ori2):
    """Count allowed paths satisfying either/both potential P directions.
    h records a viable orientation-1 hit; c is the least surviving
    orientation-2 candidate cut (r+1 means none)."""
    n = 3*r+1
    states = {(0, False, r+1, False): 1}
    lmax = 0
    for t in range(1, n+1):
        l = max(0, t-2*u[t]+1)
        lmax = max(lmax, l)
        nxt = defaultdict(int)
        for (s, h, c, allowed), v in states.items():
            for k in (s, s+1):
                if k > r or t-k > n-r:
                    continue
                if ori1 and 2*l+k > t:
                    continue
                cap = t-2*k
                if ori2 and cap < lmax:
                    continue
                hh = (h or (u[t] <= r and 2*u[t]+k <= t)) if ori1 else False
                cc = c if c <= cap else r+1
                if u[t] <= r and u[t] <= cap:
                    cc = min(cc, u[t])
                if not ori2:
                    cc = r+1
                nxt[k, hh, cc, allowed or 3*k>t] += v
        states = nxt
    return sum(v for (s,h,c,a),v in states.items()
               if s==r and a and (h or not ori1) and (c<=r or not ori2))


def certificate(r, u):
    n = 3*r+1
    assert len(u)==n+1 and all(3*u[t]>t for t in range(n+1))
    assert u[0]==1 and u[n]==r+1
    V = comb(n,r)
    U = V-comb(n-2,r)
    F = count(r,u,lambda t,k: 3*k<=t)
    L = count(r,u,lambda t,k: 2*u[t]+k>t)
    B = count(r,u,lambda t,k: 2*u[t]+k>t and k<u[t])
    A,H = V-F,L-B
    N1=neighbors(r,u,True,False)
    N2=neighbors(r,u,False,True)
    I=neighbors(r,u,True,True)
    N=N1+N2-I
    assert 0<=I<=min(N1,N2) and 0<=N<=A-H
    gap3=A+H-3*U
    gap6=3*A+H-N-6*U
    print(r, dict(V=V,U=U,F=F,L=L,B=B,A=A,H=H,N1=N1,N2=N2,I=I,N=N,gap3=gap3,gap6=gap6))
    return gap3,gap6


def brute_check(r, u):
    """Independent tiny-instance check directly over all paths and pairs."""
    n=3*r+1
    paths=[]
    for e in combinations(range(n),r):
        E=set(e)
        a=[0]
        for t in range(n): a.append(a[-1]+(t in E))
        paths.append(a)
    A=[a for a in paths if any(3*k>t for t,k in enumerate(a))]
    H=[a for a in paths if all(2*u[t]+k>t for t,k in enumerate(a)) and
                           any(k>=u[t] for t,k in enumerate(a))]
    def p(a,b): return all(2*k+l<=t for t,(k,l) in enumerate(zip(a,b)))
    counts=[0,0,0]
    for a in A:
        h1=any(p(b,a) for b in H)
        h2=any(p(a,b) for b in H)
        counts[0]+=h1;counts[1]+=h2;counts[2]+=h1 and h2
    assert counts==[neighbors(r,u,True,False),neighbors(r,u,False,True),neighbors(r,u,True,True)]


if __name__ == '__main__':
    for r in range(1,5):
        n=3*r+1
        for q in range(3):
            u=[1]+[t//3+1+int((t+q)%4==0) for t in range(1,n)]+[r+1]
            brute_check(r,u)
    assert certificate(55,CUTS[55])[1]==300242804115894117798813787291755396035261
    assert certificate(56,CUTS[56])[0]==1125118151816655056557764597402977360461987
    print('All exact certificates and tiny brute-force checks passed.')
