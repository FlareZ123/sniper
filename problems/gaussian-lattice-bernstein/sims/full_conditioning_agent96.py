#!/usr/bin/env python3
"""Exact finite regression for A96 hereditary full-conditioning amplification.

The test checks projection leverage, the fixed fourth-power row-sum bound,
exact masking, and recursive polynomial reconstruction. It does NOT prove the
singular-value determinant estimate, analytic shell theorem, or external
novelty. Rational synthetic projections exercise both the theorem's rank
threshold and deeper recursion under a deliberately relaxed rank threshold.
"""
from fractions import Fraction as F
import random

ZERO, ONE = F(0), F(1)

def dot(a,b):
    return sum((x*y for x,y in zip(a,b) if x and y), ZERO)

def solve(A, b):
    n=len(b)
    a=[list(row)+[v] for row,v in zip(A,b)]
    for i in range(n):
        k=next(k for k in range(i,n) if a[k][i])
        a[i],a[k]=a[k],a[i]
        p=a[i][i]
        if p!=1:
            a[i]=[x/p for x in a[i]]
        for k in range(n):
            if k!=i and a[k][i]:
                p=a[k][i]
                a[k]=[x-p*y if y else x for x,y in zip(a[k],a[i])]
    return [r[-1] for r in a]

def projection(n, kernels):
    # P = I - U (U^T U)^(-1) U^T, for independent kernel columns.
    A=[[F(i==j) for j in range(n)] for i in range(n)]
    if not kernels:
        return A
    gram=[[dot(u,v) for v in kernels] for u in kernels]
    for j in range(n):
        c=solve(gram,[u[j] for u in kernels])
        for i in range(n):
            A[i][j]-=sum((u[i]*z for u,z in zip(kernels,c) if u[i] and z),ZERO)
    return A

def sparse_kernels(n,u,rng,uniform=False):
    # Disjoint supports. A dominant entry causes an actual bad node.
    U=[]
    for j in range(u):
        k=n*j//u
        v=[ZERO]*n
        end=n*(j+1)//u
        v[k]=F(1 if uniform else 7)
        for i in range(k+1,min(end,k+(5 if uniform else 4))):
            v[i]=F(1 if uniform else rng.randint(1,3))
        U.append(v)
    return U

def check_projection(P,u):
    n=len(P)
    assert sum((P[i][i] for i in range(n)),ZERO)==n-u
    for j in range(n):
        assert ZERO<=P[j][j]<=ONE
        assert dot(P[j],P[j])==P[j][j]
        assert all(P[i][j]==P[j][i] for i in range(n))
        # Verify full idempotence; sparse-support rows make this inexpensive.
        for i in range(j):
            assert dot(P[i],P[j])==P[i][j]

def sup(v):
    return max(map(abs,v),default=ZERO)

def stage(P,v):
    n=len(v)
    G=[i for i in range(n) if P[i][i]>=F(3,4)]
    B=[i for i in range(n) if P[i][i]<F(3,4)]
    assert G
    w=[[P[j][i]/P[i][i] for i in G] for j in range(n)]
    for t,i in enumerate(G):
        assert w[i][t]==ONE
        assert sum((w[j][t]**2 for j in range(n) if j!=i),ZERO)<=F(1,3)
    g=[[x**4 for x in row] for row in w]
    for j in range(n):
        assert sum((w[j][t]**2 for t,i in enumerate(G) if i!=j),ZERO)<=F(4,9)
        assert sum((g[j][t] for t,i in enumerate(G) if i!=j),ZERO)<=F(4,27)
    H=[g[j] for j in G]
    a=solve(H,[v[j] for j in G])
    b=solve(H,[ONE]*len(G))
    assert sup(a)<=F(27,23)*sup(v)
    assert sup(b)<=F(27,23)
    L=[dot(row,a) for row in g]
    W=[ONE-dot(row,b) for row in g]
    assert all(L[j]==v[j] and W[j]==ZERO for j in G)
    assert all(abs(L[j])<=F(4,23)*sup(v) and abs(W[j]-1)<=F(4,23) for j in B)
    vp=[(v[j]-L[j])/W[j] for j in B]
    assert sup(vp)<=F(27,19)*sup(v)
    return G,B,w,g,a,b,L,W,vp

def recursive_values(v,rng,divisor):
    n=len(v)
    if n<=1:
        return v[:],0
    u=n//divisor
    P=projection(n,sparse_kernels(n,u,rng))
    check_projection(P,u)
    G,B,_,_,_,_,L,W,vp=stage(P,v)
    assert len(B)<=4*u
    if divisor==64:
        assert len(B)*16<=n
    assert len(B)<n
    if B:
        child,depth=recursive_values(vp,rng,divisor)
        for j,c in zip(B,child):
            L[j]+=W[j]*c
    else:
        depth=0
    assert L==v
    return L,depth+1

def add(p,q):
    r=[ZERO]*max(len(p),len(q))
    for i,x in enumerate(p): r[i]+=x
    for i,x in enumerate(q): r[i]+=x
    return trim(r)

def trim(p):
    while len(p)>1 and not p[-1]: p.pop()
    return p

def scale(p,c):
    return trim([c*x for x in p])

def mul(p,q):
    r=[ZERO]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q):
            r[i+j]+=x*y
    return trim(r)

def evaluate(p,x):
    s=ZERO
    for c in reversed(p): s=s*x+c
    return s

def norm(p):
    return sum(map(abs,p),ZERO)

def lagrange(xs,vals):
    out=[ZERO]
    for i,x in enumerate(xs):
        p=[ONE]
        den=ONE
        for j,y in enumerate(xs):
            if j!=i:
                p=mul(p,[-y,ONE])
                den*=x-y
        out=add(out,scale(p,vals[i]/den))
    assert [evaluate(out,x) for x in xs]==vals
    return out

def polynomial_recursive(xs,v,rng):
    n=len(xs)
    if n<=1: return (v[:],0)
    # Surjective degree n-1 (all univariate nodes distinct).
    # Artificial rank n//4 exercises a nonempty bad-set recursion at small n.
    u=n//4
    P=projection(n,sparse_kernels(n,u,rng))
    G,B,w,g,a,b,_,_,L,W,vp=stage(P,v)
    polys=[]
    for t,i in enumerate(G):
        f=lagrange(xs,[w[j][t] for j in range(n)])
        f2=mul(f,f)
        f4=mul(f2,f2)
        assert len(f4)-1<=4*(n-1)
        assert norm(f4)<=norm(f)**4
        polys.append(f4)
    h=[ZERO]
    mask=[ONE]
    for f,aa,bb in zip(polys,a,b):
        h=add(h,scale(f,aa))
        mask=add(mask,scale(f,-bb))
    assert [evaluate(h,x) for x in xs]==L
    assert [evaluate(mask,x) for x in xs]==W
    if B:
        q,depth=polynomial_recursive([xs[j] for j in B],vp,rng)
        out=add(h,mul(mask,q))
    else:
        out,depth=h,0
    assert [evaluate(out,x) for x in xs]==v
    assert len(out)-1<=4*(n-1)*(depth+1)
    return out,depth+1

def main():
    rng=random.Random(9604)
    count=0
    for n in (1,2,7,31,63,64,96,128):
        v=[F(rng.randint(-12,12),rng.randint(1,7)) for _ in range(n)]
        _,depth=recursive_values(v,rng,64)
        print(f"theorem rank threshold n={n}: exact reconstruction depth={depth}")
        count+=1
    # Deep recursion with relaxed synthetic rank threshold, not a claim about
    # actual singular subspaces of the arithmetic evaluation matrices.
    for n in (16,32,64,80):
        v=[F(rng.randint(-20,20),rng.randint(1,8)) for _ in range(n)]
        _,depth=recursive_values(v,rng,8)
        assert depth>=2
        print(f"relaxed synthetic recursive stress n={n}: depth={depth}")
        count+=1
    # Full-support kernels, not just coordinate blocks.
    for _ in range(60):
        n=rng.randrange(5,15)
        u=rng.randrange(1,max(2,n//4))
        U=[]
        # Independent columns: identity on the first u rows.
        for i in range(u):
            U.append([F(i==j) for j in range(u)]+
                     [F(rng.randint(-5,5),rng.randint(1,5)) for _ in range(n-u)])
        P=projection(n,U)
        check_projection(P,u)
        v=[F(rng.randint(-30,30),rng.randint(1,11)) for _ in range(n)]
        stage(P,v)
        count+=1
    # Rank loss need not create any bad coordinate.
    for n in (5,10,20):
        U=sparse_kernels(n,n//5,rng,uniform=True)
        P=projection(n,U)
        check_projection(P,len(U))
        G,B,*_=stage(P,[F(i-3,7) for i in range(n)])
        assert len(G)==n and not B
        count+=1
    # Exact polynomial coefficients, not only value-space arithmetic.
    for n in (2,4,5,8,9):
        xs=[F(i*i+2*i+1,19) for i in range(n)]
        v=[F(rng.randint(-7,7),rng.randint(1,5)) for _ in xs]
        out,depth=polynomial_recursive(xs,v,rng)
        print(f"polynomial reconstruction n={n}: degree={len(out)-1}, depth={depth}")
        count+=1
    print(f"PASS {count} exact rational projection/mask/reconstruction cases")
if __name__=="__main__":
    main()
