#!/usr/bin/env python3
"""Exact rational diagnostics for the dense-complement resistance theorem.

Every test F is a graph on k named vertices with n-k additional isolated
vertices. The isolates are a single equitable class except for selected
endpoints. Solve the normalized weighted Laplacian plus J on this quotient;
no floating point, no use of the perturbation formula in the solve.
"""
from fractions import Fraction as Q
from itertools import combinations
import random


def solve(matrix, rhs):
    a = [list(row) + [v] for row,v in zip(matrix,rhs)]
    n = len(a)
    for i in range(n):
        p = next(j for j in range(i,n) if a[j][i])
        a[i],a[p] = a[p],a[i]
        v = a[i][i]
        a[i] = [x/v for x in a[i]]
        for j in range(n):
            if j != i and a[j][i]:
                v = a[j][i]
                a[j] = [x-v*y for x,y in zip(a[j],a[i])]
    return [row[-1] for row in a]


def case(k, pairs, n, i, j):
    adj = [set() for _ in range(k)]
    for a,b in pairs:
        adj[a].add(b); adj[b].add(a)
    deg = [len(x) for x in adj]
    D = max(deg,default=0); B = D+1
    assert n >= 16*B and n>=k+3 and i!=j
    assert j not in (adj[i] if i<k else set())
    # Singleton classes for original vertices and each endpoint that is
    # an isolate; remaining isolates form one class.
    single = list(range(k)) + sorted({p for p in (i,j) if p>=k})
    size = [1]*len(single)+[n-len(single)]
    aa = [deg[p] if p<k else 0 for p in single]+[0]
    q = [Q(1,n-1-x) for x in aa]
    N = len(size)
    adj_class = [[False]*N for _ in range(N)]
    for p in range(k):
        for r in adj[p]: adj_class[p][r]=True
    norm = Q(n-2,n)
    w = [[Q(0) if p==r or adj_class[p][r] else norm/(1-q[p]-q[r])
          for r in range(N)] for p in range(N)]
    M = [[Q(size[r]) + (sum(size[h]*w[p][h] for h in range(N)) if p==r else -size[r]*w[p][r])
          for r in range(N)] for p in range(N)]
    ii,jj=single.index(i),single.index(j)
    rhs=[Q(int(p==ii)-int(p==jj)) for p in range(N)]
    z=solve(M,rhs)
    actual=z[ii]-z[jj]
    beta=1+Q(sum(deg),n)
    h=Q(2,n)/(n-beta)
    target=(1-q[ii]-q[jj])*(q[ii]+q[jj]-h)/norm
    ai,aj=aa[ii],aa[jj]
    common=len(adj[i]&adj[j]) if i<k and j<k else 0
    g=Q(1,n-ai)+Q(1,n-aj)
    lead_actual=g-Q(2+2*beta+2*common,n**3)
    lead_target=g-Q(2+2*beta,n**3)
    assert abs(actual-lead_actual)<=Q(100*B*B,n**4)
    assert abs(target-lead_target)<=Q(51*B*B,n**4)
    assert abs((target-actual)-Q(2*common,n**3))<=Q(151*B*B,n**4)
    if n>=100*B*B and common:
        assert target>actual
        assert target-actual>=Q(49,100*n**3)
    return common, abs((target-actual)-Q(2*common,n**3))*n**4/(B*B)


def main():
    rng=random.Random(8122026)
    count=0; positive=0; high=0; worst=Q(0)
    for k in range(1,9):
        edge_list=list(combinations(range(k),2))
        masks=range(1<<len(edge_list)) if k<=4 else [rng.randrange(1<<len(edge_list)) for _ in range(24)]
        for mask in masks:
            pairs=[e for p,e in enumerate(edge_list) if mask>>p&1]
            deg=[sum(i in e for e in pairs) for i in range(k)]
            B=1+max(deg,default=0)
            n0=max(16*B,k+3)
            for n in (n0,100*B*B):
                for i,j in combinations(range(k+2),2):
                    if (i,j) in pairs: continue
                    c,e=case(k,pairs,n,i,j)
                    count+=1; positive+=bool(c); high+=bool(c and n>=100*B*B)
                    worst=max(worst,e)
    print(f'PASS {count} exact weighted solves; {positive} positive complement codegrees, {high} above threshold')
    print(f'Maximum scaled absolute residual / B^2 <= {float(worst):.8f} (display only; all gates exact)')


if __name__=='__main__': main()
