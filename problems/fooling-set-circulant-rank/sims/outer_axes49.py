#!/usr/bin/env python3
"""Exact rational constructions for the adjacent no-outer-mixed rank theorem.

No numerical Fourier transforms, no search limit. Pair products are checked by
all distinct paired row-value types, with origin flags, which is an exact
compression of all X*P*Q entries. Fourier blocks are computed by integer
subgroup-average differences on the two nontrivial sectors and pure mean.
"""
from fractions import Fraction as F
from itertools import product
from math import gcd, lcm


def prime_power(n):
    p = next((p for p in range(2, n+1) if n % p == 0))
    a, t = 0, n
    while t % p == 0:
        a += 1
        t //= p
    assert t == 1, n
    return p, a


def arrays(g, n, M):
    """Rows with prescribed sum L*M; column sums g(t) and g(-t)."""
    L = len(g)
    assert n >= 3 and L >= 5 and sum(g) == n*L*M
    G = [[F(0)]*L for _ in range(n)]
    A = [[F(0)]*L for _ in range(n)]
    G[0] = list(g)
    A[1] = [g[(-t) % L] for t in range(L)]
    A[2][1], A[1][1] = A[1][1], F(0)
    G[2][3], G[0][3] = G[0][3], F(0)
    for i, t in [(1, 1)] + [(i, 2) for i in range(2, n)]:
        u = L*M-sum(G[i]); G[i][t] += u; G[0][t] -= u
    for i, t in [(0, 3)] + [(i, 4) for i in range(2, n)]:
        u = L*M-sum(A[i]); A[i][t] += u; A[1][t] -= u
    assert all(sum(row) == L*M for row in G+A)
    assert all(sum(row[t] for row in G) == g[t] for t in range(L))
    assert all(sum(row[t] for row in A) == g[-t % L] for t in range(L))
    assert all(G[i][t]*A[i][t] == 0 for i,t in product(range(n),range(L)))
    return G,A


def construct(X,P,Q):
    """Return rational rows U[y][x], V[y][z] with f=U+V."""
    p,a = prime_power(P)
    assert a >= 2 and X >= 4 and X % 4 == 0 and Q >= 3 and Q % 2
    assert abs(X-Q) == 1 and gcd(X,P)==gcd(X,Q)==gcd(P,Q)==1
    U = [[F(0)]*X for _ in range(P)]
    V = [[F(0)]*Q for _ in range(P)]
    muQ = F(Q-1,2*Q)
    J = [F(0) if z == 0 or z > (Q-1)//2 else F(1) for z in range(Q)]
    if a == 2:
        if X > Q:
            for y in range(P):
                U[y][0] = 1
                V[y] = [-J[z] if z else -F(1 <= y <= (P-1)//2) for z in range(Q)]
        else:
            U[0][0] = 1
            for y in range(P): V[y] = [-j for j in J]
        return U,V
    d,e = P//p, P//p**2
    h,n = P//d,d//e
    if X > Q:
        L = X
        mu = F(h*Q-1,2*h*Q); M = F(1,X)-mu
        def selector(t,z): return J[z] if z else F(1 <= t <= (h-1)//2)
        avg = [sum(selector(t,z) for t in range(h))/h for z in range(Q)]
        g = [F(x==0)+n*M-F(1,X) for x in range(X)]
    else:
        L = Q
        M = F(1,X*h)-muQ
        g = [n*M+muQ-j for j in J]
    G,A = arrays(g,n,M)
    for y in range(P):
        v = y % d; w = v % e
        if v == 0:
            if X > Q:
                U[y][0] = 1
                V[y] = [-selector(y//d,z) for z in range(Q)]
            else:
                U[y][0] = int(y==0)
                V[y] = [-j for j in J]
        elif w == 0:
            if y == v:
                if X > Q:
                    V[y] = [h*(F(1,X)-t) for t in avg]
                else:
                    U[y] = [F(x==0)-h*muQ for x in range(X)]
        else:
            if w < e-w:
                r = G[(v-w)//e]
            else:
                u = (-v)%d; ww = u%e
                r = [A[(u-ww)//e][-t%L] for t in range(L)]
            if X > Q: U[y] = list(r)
            else: V[y] = list(r)
    return U,V


def project_row(row,p,j):
    d=p**j; n=len(row); assert n%d==0
    s=[0]*d
    for i,v in enumerate(row):s[i%d]+=v
    if not j:return [s[0]]*n
    dd=d//p; s0=[0]*dd
    for i,v in enumerate(s):s0[i%dd]+=v
    return [d*s[i%d]-dd*s0[i%dd] for i in range(n)]


def phi(p,j):return (p-1)*p**(j-1) if j else 1


def rank_2d(A,p,a,r,b):
    """A[y][t], Y=p^a, T=r^b. Return nonzero conductor pairs (j,i)."""
    assert len(A)==p**a and len(A[0])==r**b
    S=[]
    for i in range(b+1):
        if i==0: continue # centered nontrivial T sector
        B=[project_row(row,r,i) for row in A]
        cols=list(zip(*B))
        for j in range(a+1):
            if any(any(project_row(col,p,j)) for col in cols):S.append((j,i))
    return S


def verify(X,P,Q):
    U,V=construct(X,P,Q)
    D=lcm(*(F(t).denominator for row in U+V for t in row))
    U=[[int(t*D) for t in row] for row in U]
    V=[[int(t*D) for t in row] for row in V]
    assert U[0][0]+V[0][0]==D
    pairs=0
    for y in range(P):
        ny=(-y)%P
        A={(U[y][x],U[ny][-x%X], x==0) for x in range(X)}
        B={(V[y][z],V[ny][-z%Q], z==0) for z in range(Q)}
        for (u,u2,x0),(v,v2,z0) in product(A,B):
            assert (u+v)*(u2+v2)==(D*D if y==0 and x0 and z0 else 0),(X,P,Q,y,u,u2,v,v2)
            pairs+=1
    # The decomposition makes the simultaneous nontrivial X,Q sector identically zero.
    p,a=prime_power(P); r,b=prime_power(X); s,c=prime_power(Q)
    us=[sum(row) for row in U]; vs=[sum(row) for row in V]
    CU=[[X*t-us[y] for t in row] for y,row in enumerate(U)]
    CV=[[Q*t-vs[y] for t in row] for y,row in enumerate(V)]
    M=[Q*us[y]+X*vs[y] for y in range(P)]
    SX=rank_2d(CU,p,a,r,b); SQ=rank_2d(CV,p,a,s,c)
    SM=[j for j in range(a+1) if any(project_row(M,p,j))]
    rank=sum(phi(p,j)*phi(r,i) for j,i in SX)+sum(phi(p,j)*phi(s,c) for j,c in SQ)+sum(phi(p,j) for j in SM)
    L,S=max(X,Q),min(X,Q)
    target=L+P*S-P//p**2
    assert rank==target,(X,P,Q,rank,target,SX,SQ,SM)
    print('PASS X,P,Q',X,P,Q,'N',X*P*Q,'exact rank',rank,'CRT branch',L+P*S-1,'denominator',D,'paired types',pairs,flush=True)
    print('  X sector',SX,'Q sector',SQ,'mean',SM,flush=True)
    return rank


if __name__=='__main__':
    profiles=[(8,9,7),(8,27,7),(16,27,17),(4,27,5),(32,27,31),(32,25,31),
              (128,81,127),(128,125,127),(256,27,257),(256,81,257),(256,125,257),(256,243,257),
              (8,125,9)]
    for t in profiles:verify(*t)
    print('ALL EXACT CONSTRUCTIONS PASS',len(profiles))
