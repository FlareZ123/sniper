#!/usr/bin/env python3
"""Exact F2 diagonal-rank formula and sharp saturated family.

No dependency on a numerical solver.  The census is a diagnostic only.
"""
from itertools import product

def basis(rows):
    p = {}
    for x in rows:
        while x:
            j = x.bit_length() - 1
            if j in p: x ^= p[j]
            else: p[j] = x; break
    return tuple(p[j] for j in sorted(p, reverse=True))

def rk(rows): return len(basis(rows))

def parity(x): return x.bit_count() & 1

def null_basis(rows, r):
    piv = {}
    for x in rows:
        while x:
            j = x.bit_length()-1
            if j in piv: x ^= piv[j]
            else: piv[j]=x; break
    out=[]
    for j in range(r):
        if j in piv: continue
        x=1<<j
        for k in sorted(piv):
            if parity(piv[k]&x): x ^= 1<<k
        out.append(x)
    return out

def base_matrix(m,n,c):
    """All within-clique entries, including the diagonal, are one."""
    return [(1<<m)-1 | (c[i]<<m) for i in range(m)] + [
        (((1<<n)-1)<<m) | sum(((c[i]>>j)&1)<<i for i in range(m)) for j in range(n)]

def direct(A):
    N=len(A)
    return min(rk([a ^ (((s>>i)&1)<<i) for i,a in enumerate(A)]) for s in range(1<<N))

def principal_basis(A):
    # The classes of coordinate vectors span the nondegenerate quotient;
    # any basis extracted from this spanning list gives invertible Gram.
    inds=[]; b=[]
    for i,a in enumerate(A):
        if rk(b+[a])>len(b): inds.append(i); b.append(a)
    return inds

def formula(A):
    N=len(A); I=principal_basis(A); r=len(I)
    # Let X=A[:,I] and K=A[I,I].  Then A=X K^{-1} X^T.
    X=[sum(((a>>j)&1)<<k for k,j in enumerate(I)) for a in A]
    K=[X[i] for i in I]
    def bil(z,w): return parity(sum(parity(row&w)<<j for j,row in enumerate(K)) & z)
    # Only closed unflipped sets are candidates.  In the tiny diagnostic
    # enumerate all subspaces by adding spans of rows; a practical algorithm
    # may enumerate row subsets of size <=r to avoid constructing all spaces.
    def canon(bs):
        bs=list(basis(bs))
        for i in range(len(bs)-1,-1,-1):
            p=1<<(bs[i].bit_length()-1)
            for j in range(i):
                if bs[j]&p: bs[j]^=bs[i]
        return tuple(bs)
    spaces={()}
    for x in set(X):
        spaces |= {canon(list(B)+[x]) for B in spaces}
    best=r
    for B in spaces:
        k=len(B)
        S=[x for x in X if rk(list(B)+[x])>k]
        if len(S)>2*r: continue
        Z=null_basis(B,r)
        H=[sum((bil(z,w)^ (sum(parity(x&z)*parity(x&w) for x in S)&1))<<j for j,w in enumerate(Z)) for z in Z]
        best=min(best,len(S)+2*k-r+rk(H))
    return best

def saturated_family(t):
    assert t>=2
    U=[1<<i for i in range(t)]+[3]
    C=[sum(parity(u&v)<<j for j,v in enumerate(U)) for u in U]
    # Double each row and column, creating true twins on each clique.
    c=[sum(((x>>j)&1)<<(2*j+h) for j in range(t+1) for h in range(2)) for x in C for _ in range(2)]
    m=n=2*(t+1)
    A=base_matrix(m,n,c)
    I=list(range(0,m,2))+list(range(m,m+n,2))
    J=[i+1 for i in I]
    offdiag_submatrix=[sum(((A[i]>>j)&1)<<k for k,j in enumerate(J)) for i in I]
    assert rk(c)==t and all(c) and all(any(x>>j&1 for x in c) for j in range(n))
    assert rk(A)==rk(offdiag_submatrix)==2*t+2

if __name__=='__main__':
    count=0
    for N in range(0,7):
        for m in range(N+1):
            n=N-m
            for c in product(range(1<<n), repeat=m):
                A=base_matrix(m,n,c)
                d=direct(A); f=formula(A)
                assert d==f,(m,n,c,d,f)
                count+=1
    for t in range(2,81): saturated_family(t)
    n1=0
    for a,b in product(range(1,4),repeat=2):
        for u,v in product(range(4),repeat=2):
            c=[(1<<b)-1]*a+[0]*u
            got=direct(base_matrix(a+u,b+v,c))
            if u==v==0: exp=1
            elif v==0: exp=2 if a==1 or u==b==1 else 3
            elif u==0: exp=2 if b==1 or v==a==1 else 3
            else: exp=3 if min(u,v)==1 or a==b==1 else 4
            assert got==exp,(a,b,u,v,got,exp)
            n1+=1
    print(f'PASS exact closed-set formula on {count} partitioned F2 graphs of order 0..6; sharp saturated family ranks 2..80; {n1} rank-one size profiles')
