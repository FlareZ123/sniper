#!/usr/bin/env python3
"""Deterministic seed diagnostic for robust-profile-rank-agent55.md. Python stdlib only."""
from random import Random
from itertools import combinations


def rank(rows):
    piv = {}
    for x in rows:
        while x:
            j = x.bit_length() - 1
            if j in piv:
                x ^= piv[j]
            else:
                piv[j] = x
                break
    return len(piv)


def tournament(n, rng):
    B = [[0]*n for _ in range(n)]
    for i, j in combinations(range(n), 2):
        B[i][j] = rng.randrange(2)
        B[j][i] = 1-B[i][j]
    return B


def cost(M, p):
    return sum(p[i]*p[j]*M[i][j] for i in range(len(p)) for j in range(len(p)))


def check_merge(M, p):
    p = p[:]
    m = len(p)
    while True:
        edge = next(((i,j) for i,j in combinations(range(m),2) if p[i] and p[j] and M[i][j]), None)
        if edge is None:
            break
        i, j = edge
        u = sum(p[k]*M[i][k] for k in range(m) if k not in edge)
        v = sum(p[k]*M[j][k] for k in range(m) if k not in edge)
        if v < u:
            i,j = j,i
        old = cost(M,p)
        p[i] += p[j]
        p[j] = 0
        assert cost(M,p) <= old
    return p


def affine_trial(rng):
    n = rng.randrange(1,19)
    B = tournament(n,rng)
    p = [rng.randrange(1,40) for _ in range(n)]
    S = rng.sample(range(n),rng.randrange(1,n+1))
    d = rng.randrange(0, min(n,7)+1)
    offset = rng.getrandbits(n)
    basis = [rng.getrandbits(n) for _ in range(d)]
    approx = {}
    for i in S:
        a = offset ^ (rng.randrange(2)*((1<<n)-1))
        for b in basis:
            if rng.randrange(2):
                a ^= b
        approx[i] = [(a>>j)&1 for j in range(n)]
    M = [[approx[i][j]^approx[j][i]^1 for j in S] for i in S]
    r = rank([sum(x<<j for j,x in enumerate(row)) for row in M])
    w = sum(p[i] for i in S)
    error = sum(p[i]*p[j]*(B[i][j]^approx[i][j]) for i in S for j in range(n))
    mass = cost(M,[p[i] for i in S])
    assert 1 <= r <= 2*d+2
    assert mass <= sum(p[i]**2 for i in S)+2*error
    assert w*w <= r*mass
    q = check_merge(M,[p[i] for i in S])
    assert sum(q)==w and sum(x>0 for x in q)<=r and cost(M,q)<=mass
    assert w*w <= (2*d+2)*(sum(p[i]**2 for i in S)+2*error)


def block_trial(rng):
    n = rng.randrange(10,25)
    B=tournament(n,rng)
    r=rng.choice([4,8])
    X=rng.sample(range(n),r); z=X[0]; Y=X[1:]
    sigma=B[z]
    C=[[B[i][j]^sigma[i]^sigma[j] for j in range(n)] for i in range(n)]
    old=[sum(B[i][j] for j in X)%2 for i in X]
    new=[sum(C[i][j] for j in X)%2 for i in X]
    sub=[sum(C[i][j] for j in Y)%2 for i in Y]
    assert all((u^v)==(sum(sigma[i] for i in X)%2) for u,v in zip(old,new))
    assert (len(set(old))==1)==all(x==1 for x in sub)
    for y in range(n):
        assert (sum(C[i][y] for i in Y)^sum(B[i][y] for i in X)^sum(sigma[i] for i in Y))%2==0
    k=rng.choice([1,3,5])
    Q=rng.sample(range(n),2*k); U,V=Q[:k],Q[k:]
    assert (sum(B[i][j] for i in U for j in V)+sum(B[j][i] for i in U for j in V))%2==1


if __name__=='__main__':
    rng=Random(5504915)
    for _ in range(5000):
        affine_trial(rng)
        block_trial(rng)
    print('PASS: 5000 weighted affine-rank/merge trials and 5000 block/root-switch trials')
