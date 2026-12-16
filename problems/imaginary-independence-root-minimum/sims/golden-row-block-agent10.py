#!/usr/bin/env python3
"""Exact replay of the second order-27 witness and the full-row zeta formula."""
from random import Random
from math import comb
A27 = [23953406,121208829,53051387,53051383,57769967,4653023,68353983,54099839,46038783,53870079,54131711,126580735,4354047,53043199,83640319,116786784,117321375,90020192,127648545,57109903,29870034,126478239,127651889,125159680,117321375,32354206,31967298]
C27 = [1,27,239,999,2596,5130,7827,9046,8088,5694,3178,1388,456,105,15,1]
Z = (0,0,0,0)
ONE = (1,0,0,0)
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def mulx(a): return (-a[3],a[0],a[1]-3*a[3],a[2])
def residue(c):
    z=Z
    for a in reversed(c): z=add((a,0,0,0),mulx(z))
    return z

def clique_poly(A):
    n=len(A)
    assert all(0<=a<1<<n and not(a>>i&1) for i,a in enumerate(A))
    assert all((A[i]>>j&1)==(A[j]>>i&1) for i in range(n) for j in range(n))
    c=[0]*(n+1)
    def visit(S,k):
        c[k]+=1
        while S:
            b=S&-S; S^=b
            visit(S&A[b.bit_length()-1],k+1)
    visit((1<<n)-1,0)
    while len(c)>1 and c[-1]==0: c.pop()
    return c

def row_zeta(r,C,E,v):
    """For every M subset of K_r, residue of cliques containing exterior v."""
    N=1<<r; z=[Z]*N
    X=[ONE]
    for _ in E: X.append(mulx(X[-1]))
    def visit(U,S,k):
        z[U]=add(z[U],X[k])
        while S:
            b=S&-S;S^=b;u=b.bit_length()-1
            visit(U&C[u],S&E[u],k+1)
    visit(N-1,E[v],1)
    for i in range(r):
        b=1<<i
        for m in range(N):
            if not m&b: z[m]=add(z[m],z[m|b])
    for m in range(N):
        for _ in range(m.bit_count()): z[m]=mulx(z[m])
    for i in range(r):
        b=1<<i
        for m in range(N):
            if m&b: z[m]=add(z[m],z[m^b])
    return z

def direct(r,C,E,v,M):
    c=[0]*(r+len(E)+1)
    def visit(U,S,k):
        for j in range(U.bit_count()+1): c[k+j]+=comb(U.bit_count(),j)
        while S:
            b=S&-S;S^=b;u=b.bit_length()-1
            visit(U&C[u],S&E[u],k+1)
    visit(M,E[v],1)
    return residue(c)

def main():
    c=clique_poly(A27)
    assert c==C27 and residue(c)==Z
    q=c[:]
    for k in range(len(c)-1,3,-1):
        b=q[k];q[k]=0;q[k-2]-=3*b;q[k-4]-=b
    assert not any(q)
    rng=Random(10); count=0
    for _ in range(100):
        r,s=5,7;C=[rng.randrange(1<<r) for v in range(s)]; E=[0]*s
        for v in range(s):
            for u in range(v):
                if rng.randrange(2): E[v]|=1<<u;E[u]|=1<<v
        for v in range(s):
            z=row_zeta(r,C,E,v)
            for m in range(1<<r): assert z[m]==direct(r,C,E,v,m);count+=1
    print('PASS: independent clique enumeration, exact quartic division,',count,'row-mask checks')
    print('C27 =',c)
if __name__=='__main__':main()
