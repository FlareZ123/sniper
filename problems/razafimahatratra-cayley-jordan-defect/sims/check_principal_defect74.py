#!/usr/bin/env python3
"""Exact trace coefficient diagnostics for PSL(2,q) principal blocks.
Standard library only. Two independent counts: direct trace-2 unipotent
matrices and quadratic discriminant formula. Finite diagnostic, not premise.
"""
from collections import Counter
from math import isqrt
import sys

def prime(n):
    return n >= 2 and all(n%d for d in range(2,isqrt(n)+1))

def prime_power(q):
    p=next(d for d in range(2,q+1) if q%d==0)
    assert prime(p)
    n,k=q,0
    while n%p==0: n//=p; k+=1
    assert n==1
    return p,k

def digits(a,p,k):
    return [(a//p**i)%p for i in range(k)]

def rem(a,b,p):
    a=a[:]
    while a and a[-1]==0: a.pop()
    while len(a)>=len(b):
        c=a[-1]*pow(b[-1],-1,p)%p;j=len(a)-len(b)
        for i,v in enumerate(b): a[i+j]=(a[i+j]-c*v)%p
        while a and a[-1]==0: a.pop()
    return a

def tables(q):
    p,k=prime_power(q)
    if k==1:
        A=[[(a+b)%p for b in range(q)] for a in range(q)]
        M=[[(a*b)%p for b in range(q)] for a in range(q)]
    else:
        f=next(digits(a,p,k)+[1] for a in range(1,q) if a%p and all(
            rem(digits(a,p,k)+[1],digits(b,p,d)+[1],p)
            for d in range(1,k//2+1) for b in range(p**d)))
        D=[digits(a,p,k) for a in range(q)]; pw=[p**i for i in range(k)]
        A=[[sum(((u+v)%p)*w for u,v,w in zip(x,y,pw)) for y in D] for x in D]
        def mul(x,y):
            c=[0]*(2*k-1)
            for i,u in enumerate(x):
                for j,v in enumerate(y): c[i+j]=(c[i+j]+u*v)%p
            for i in range(2*k-2,k-1,-1):
                t=c[i]
                for j in range(k): c[i-k+j]=(c[i-k+j]-t*f[j])%p
            return sum(c[i]*pw[i] for i in range(k))
        M=[[mul(x,y) for y in D] for x in D]
    neg=[row.index(0) for row in A]
    inv=[0]+[M[a].index(1) for a in range(1,q)]
    Q={M[a][a] for a in range(1,q)}
    assert len(Q)==(q-1)//2 and neg[1] not in Q
    return p,A,M,neg,inv,Q

def check(q):
    assert q%4==3
    p,A,M,neg,inv,Q=tables(q)
    pairs=[(1,-1)] if p==3 else [(1,-1),(1,2),(-2,-1)]
    U=[(a,M[neg[M[a][a]]][inv[c]],c) for c in range(1,q) for a in range(q)]
    U += [(0,b,0) for b in range(1,q)]
    assert len(U)==q*q-1
    coeff={z:0 for z in Q}
    for r,s in pairs:
        r%=p;s%=p; sr=A[s][neg[r]]
        direct=Counter()
        for a,b,c in U:
            u=A[1][neg[M[r][a]]];v=A[1][M[s][A[c][neg[a]]]]
            if u and v:
                z=M[A[1][M[sr][A[a][b]]]][M[inv[u]][inv[v]]]
                if z in Q: direct[z]+=1
        ratio=M[s][inv[r]]
        for z in Q:
            C=Counter(A[A[M[z][u]][inv[u]]][neg[A[z][1]]] for u in range(1,q))
            fourz=M[4%p][z]
            for w in range(q):
                t=A[A[w][z]][1];disc=A[M[t][t]][neg[fourz]]
                assert C[w]==(1 if disc==0 else 2 if disc in Q else 0)
            count=sum(C[w]*C[M[ratio][w]] for w in range(q))-(z==1)
            assert direct[z]==count,(q,r,s,z,direct[z],count)
            coeff[z]+=count
    exc={z for z in Q if A[A[M[z][z]][neg[M[34%p][z]]]][1]==0} if p!=3 else set()
    assert len(exc)==(2 if q%8==7 else 0)
    for z in Q:
        want=0 if z==1 else 6 if z in exc else 4
        assert coeff[z]%8==want,(q,z,coeff[z],want)
    h=1
    if exc:
        z=next(iter(exc));a=z
        while a!=1: a=M[a][z];h+=1
    m=(q-1)//2
    assert m%h==0
    unresolved=(m//h-1)//2 if exc else 0
    print(f'q={q}: {len(pairs)*m} coefficient identities; {m} mod-8 identities; exceptional order={h if exc else "none"}; residual principal types={unresolved}',flush=True)

if __name__=='__main__':
    for q in map(int,sys.argv[1:] or ['3','7','11','19','23','27','31','43','47','59','67','71','79','83','103','127','243','343']): check(q)
