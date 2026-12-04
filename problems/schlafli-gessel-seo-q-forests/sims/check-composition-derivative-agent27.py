#!/usr/bin/env python3
"""Exact small independent-variable checks for the derivative-to-composition theorem."""
from itertools import combinations
from functools import lru_cache


def run(L,N,H):
    z=(0,)*L; one={z:1}
    def add(a,b,s=1):
        c=a.copy()
        for k,v in b.items():
            c[k]=c.get(k,0)+s*v
            if c[k]==0:del c[k]
        return c
    def mul(a,b):
        c={}
        for k,v in a.items():
            for h,w in b.items():
                j=tuple(x+y for x,y in zip(k,h))
                c[j]=c.get(j,0)+v*w
        return {k:v for k,v in c.items() if v}
    e=[{} for _ in range(L+1)]
    for k in range(L+1):
        for S in combinations(range(L),k):
            e[k][tuple(int(i in S) for i in range(L))]=1
    d=[{k:(i+1)*v for k,v in e[i+1].items()} for i in range(L)]
    M=[[one]+[{} for _ in range(H)]]
    for u in range(1,N+1):
        row=[]
        for k in range(H+1):
            a={}
            for j in range(1,min(k,L)+1):a=add(a,mul(M[-1][k-j],e[j]))
            row.append(a)
        M.append(row)
    def check_mat(get,maxrow,maxcol,maxorder):
        @lru_cache(None)
        def det(I,J):
            if not I:return one
            if len(I)==1:return get(I[0],J[0])
            a={}
            for k,j in enumerate(J):
                b=get(I[0],j)
                if b:a=add(a,mul(b,det(I[1:],J[:k]+J[k+1:])),(-1)**k)
            return a
        count=terms=0
        for m in range(1,maxorder+1):
            for I in combinations(range(maxrow+1),m):
                for J in combinations(range(maxcol+1),m):
                    p=det(I,J)
                    assert all(v>=0 for v in p.values()),(L,I,J,p)
                    count+=bool(p); terms+=len(p)
        return count,terms
    a=check_mat(lambda i,j:d[i-j] if 0<=i-j<L else {},5,5,3)
    b=check_mat(lambda i,j:M[i][j],N,H,3)
    print(f'L={L}: derivative {a}; composition {b}',flush=True)
    return a,b

if __name__=='__main__':
    for L,N,H in ((2,4,7),(3,4,7),(4,3,6)):
        run(L,N,H)
