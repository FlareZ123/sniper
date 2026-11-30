#!/usr/bin/env python3
"""Exact HT formula and strict discrete convexity regression for path-complete graphs."""
from fractions import Fraction as F
from itertools import combinations

def H(c,t,s):
    M=c*(c-1)//2; m=M+t+s; q=c-t
    ra=F(c+t,t*(c+1)); rb=F(c+t+1,t*c)
    rab=F(2*c+1,c*(c+1))+F(1,t*c*(c+1))
    A=1+F(2*M,t)-m*ra; B=1+F(c*c-1,t)-m*rb
    val=m*(F(t*(t-1),c+1)+F(q*(q-1),c)+t*q*rab)+t*q*abs(A-B)
    for l in range(s+1):
        z=l*(m-2*s+l)
        val+=t*(m*(ra+l)+abs(A+z))+q*(m*(rb+l)+abs(B+z))
    for k in range(1,2*s):
        lo=max(0,k-s); hi=(k-1)//2
        if hi>=lo:
            total_diff=(hi-lo+1)*(k-hi-lo)
            val+=total_diff*(m+abs(m-2*s+k))
    return val

def direct(c,t,s):
    n=c+1+s; adj=[set() for _ in range(n)]
    edges=list(combinations(range(c),2))+[(i,c) for i in range(t)]+[(i,i+1) for i in range(c,n-1)]
    for u,v in edges: adj[u].add(v); adj[v].add(u)
    h=[[F(0)]*n for _ in range(n)]
    for v in range(n):
        U=[u for u in range(n) if u!=v]
        mat=[[F(len(adj[u]) if u==w else -(w in adj[u])) for w in U]+[F(len(adj[u]))] for u in U]
        for j in range(n-1):
            p=next(i for i in range(j,n-1) if mat[i][j]); mat[j],mat[p]=mat[p],mat[j]
            q=mat[j][j]; mat[j]=[z/q for z in mat[j]]
            for i in range(n-1):
                if i==j: continue
                q=mat[i][j]
                if q: mat[i]=[x-q*y for x,y in zip(mat[i],mat[j])]
        for i,u in enumerate(U): h[u][v]=mat[i][-1]
    return sum(max(h[u][v],h[v][u]) for u,v in combinations(range(n),2))

if __name__=='__main__':
    count=0
    for c in range(2,7):
        for s in range(6):
            for t in range(1,c+1):
                assert H(c,t,s)==direct(c,t,s),(c,t,s)
                count+=1
    print(f'{count} exact independent Dirichlet comparisons passed')
    families=curv=0
    for c in range(2,31):
        for s in sorted(set(range(51))|{c*c//4,c*c//2,c*c,2*c*c}):
            v=[H(c,t,s) for t in range(1,c+1)]
            assert all(v[i-1]+v[i+1]>2*v[i] for i in range(1,c-1)),(c,s)
            families+=1;curv+=c-2
    print(f'{families} families; {curv} strict curvature comparisons passed')
