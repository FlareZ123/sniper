#!/usr/bin/env python3
"""Exact GF(2) diagnostic for residual-rank removal on arbitrary triangle orders.
No external packages. The proof is in residual-rank-removal-agent58.md.
"""
from random import Random
from itertools import permutations


def rank(xs):
    p = {}
    for x in xs:
        while x:
            h=x.bit_length()-1
            if h in p: x ^= p[h]
            else: p[h]=x; break
    return len(p)


def mx(A, x):
    y=0
    while x:
        b=x&-x; y ^= A[b.bit_length()-1]; x ^= b
    return y


def bil(A,x,y): return (mx(A,x)&y).bit_count()&1


def nullspace(rows,n):
    # Maintain a basis of solutions, intersecting with each row hyperplane.
    B=[1<<i for i in range(n)]
    for row in rows:
        j=next((i for i,x in enumerate(B) if (x&row).bit_count()&1),None)
        if j is None: continue
        v=B.pop(j)
        B=[x^v if (x&row).bit_count()&1 else x for x in B]
    return B


def parity(x,n): return sum((((x>>(3*i))&7).bit_count()&1)<<i for i in range(n))


def gram(A,B): return [sum(bil(A,x,y)<<j for j,y in enumerate(B)) for x in B]


def extend_form(H,G,n):
    # Extend a basis H to the coordinate space, then G by zero.
    B=H[:]
    for i in range(n):
        if rank(B+[1<<i])>len(B): B.append(1<<i)
    assert len(B)==n
    inv={mx(B,x):x for x in range(1<<n)}
    E=[inv[1<<i]&((1<<len(H))-1) for i in range(n)]
    return gram(G,E)


def remove(M,n):
    E=[(3<<3*i) for i in range(n)]+[(6<<3*i) for i in range(n)]
    k=rank(M); r=rank(gram(M,E)); d=rank([mx(M,x) for x in E]); s=d-r; g=k-r-2*s
    orth=nullspace([mx(M,x) for x in E],3*n)
    H=[]; lifts=[]
    for x in orth:
        p=parity(x,n)
        if rank(H+[p])>len(H): H.append(p); lifts.append(x)
    assert len(H)==n-s
    G=gram(M,lifts); assert rank(G)==g
    R=extend_form(H,G,n); assert rank(R)==g and gram(R,H)==G
    L=[sum(((R[i//3]>>(j//3))&1)<<j for j in range(3*n)) for i in range(3*n)]
    M0=[x^y for x,y in zip(M,L)]
    assert rank(M0)==k-g
    assert [mx(M0,x) for x in E]==[mx(M,x) for x in E]
    return M0,R,k,r,s,g


def rho(A,n):
    best=n
    for mask in range(1<<n):
        P=[i for i in range(n) if mask>>i&1]; m=len(P); d=n-m
        if d>=best: continue
        for order in permutations(P):
            B=[0]*m
            for i in range(m):
                for j in range(i+1,m):
                    if (A[order[j]]>>order[i])&1: B[i]|=1<<j; B[j]|=1<<i
            for diag in range(1<<m):
                best=min(best,d+rank([x^(((diag>>i)&1)<<i) for i,x in enumerate(B)]))
                if best==0:return 0
    return best


def instance(rng,n):
    A=[0]*n
    for i in range(n):
        for j in range(i+1,n):
            if rng.randrange(2): A[i]|=1<<j
            else:A[j]|=1<<i
    T=[rng.randrange(2) for _ in range(n)]
    order=list(range(3*n));rng.shuffle(order);pos={x:i for i,x in enumerate(order)}
    M=[0]*(3*n)
    for i in range(3*n):
        for j in range(i+1,3*n):
            if i//3!=j//3: forward=bool(A[i//3]>>(j//3)&1)
            else: forward=((j-i==1)^bool(T[i//3]))
            if forward!=(pos[i]<pos[j]): M[i]|=1<<j;M[j]|=1<<i
        M[i]|=rng.randrange(2)<<i
    M0,R,k,r,s,g=remove(M,n)
    A0=[A[i]^(R[i]&~(1<<i)) for i in range(n)]
    # Directly verify all backward bits of the perturbed blow-up, including
    # the full reversal of a local triangle when R_ii=1.
    for i in range(3*n):
        for j in range(i+1,3*n):
            if i//3!=j//3: forward=bool(A0[i//3]>>(j//3)&1)
            else: forward=((j-i==1)^bool(T[i//3])^bool(R[i//3]>>(i//3)&1))
            assert bool(M0[i]>>j&1)==(forward!=(pos[i]<pos[j]))
    if n<=4:
        a,b=rho(A,n),rho(A0,n);assert abs(a-b)<=g
        assert b-(k-g-n)>=a-(k-n)
    return g


if __name__=='__main__':
    rng=Random(58);count=positive=0
    for n in range(1,11):
        for _ in range(100):
            g=instance(rng,n);count+=1;positive+=g>0
    print('PASS',count,'literal rank/arc cases;',positive,'with positive residual rank; all small rho checks passed')
