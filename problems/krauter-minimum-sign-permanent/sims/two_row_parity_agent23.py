#!/usr/bin/env python3
"""Exact minimum-valuation feasibility/count for arbitrary two-row sign completions."""
from itertools import permutations
from random import Random
from typing import Sequence

def charpoly(rows: Sequence[int]) -> int:
    """Return det(t I + K) over F2 as a polynomial bit mask."""
    a=list(rows); n=len(a)
    for j in range(n-2):
        k=j+1
        pivot=next((i for i in range(k,n) if (a[i]>>j)&1),None)
        if pivot is None: continue
        if pivot!=k:
            a[k],a[pivot]=a[pivot],a[k]
            flip=(1<<k)|(1<<pivot)
            for i in range(n):
                if ((a[i]>>k)^(a[i]>>pivot))&1:a[i]^=flip
        for i in range(k+1,n):
            if (a[i]>>j)&1:
                a[i]^=a[k]
                for r in range(n):
                    if (a[r]>>i)&1:a[r]^=1<<k
    # Leading-principal Hessenberg determinant recurrence.
    p=[1]
    for k in range(n):
        f=p[k]<<1
        if (a[k]>>k)&1:f^=p[k]
        for i in range(k-1,-1,-1):
            if not ((a[i+1]>>i)&1):break
            if (a[i]>>k)&1:f^=p[i]
        p.append(f)
    return p[-1]

def gram(rows: Sequence[int], n: int) -> list[int]:
    a=[0]*n
    for x in rows:
        t=x
        while t:
            b=t&-t;i=b.bit_length()-1;a[i]^=x;t^=b
    return a

def principal(a: Sequence[int], delete: Sequence[int]) -> list[int]:
    delete=sorted(delete,reverse=True); ds=set(delete)
    out=[]
    for i,x in enumerate(a):
        if i in ds:continue
        for k in delete:
            x=(x&((1<<k)-1))|((x>>(k+1))<<k)
        out.append(x)
    return out

def lead(n: int) -> list[int]:
    h=(n+1).bit_length()-1
    return [n-m for m in range(n+1) if m.bit_count()==h]

def parity_functional(poly: int, size: int, shift: int, degs: Sequence[int]) -> int:
    return sum((poly>>(size-d+shift))&1 for d in degs if shift<=d<=size+shift)&1

def model(base: Sequence[int], n: int):
    assert len(base)==n-2 and all(0<=x<1<<n for x in base)
    a=gram(base,n);ds=lead(n)
    def coeff(delete):
        b=principal(a,delete);return parity_functional(charpoly(b),len(b),len(delete),ds)
    c=coeff([]);ell=0;H=[0]*n
    for i in range(n):
        ell|=coeff([i])<<i
        for j in range(i):
            if coeff([i,j]):H[i]|=1<<j;H[j]|=1<<i
    return c,ell,H

def value(model,x,y):
    c,l,H=model
    z=c^((l&(x^y)).bit_count()&1)
    for i in range(len(H)):
        if (x>>i)&1:z^=(H[i]&y).bit_count()&1
    return z

def rank(rows):
    piv={}
    for x in rows:
        while x:
            i=x.bit_length()-1
            if i in piv:x^=piv[i]
            else:piv[i]=x;break
    return len(piv)

def count(model):
    c,l,H=model;n=len(H);r=rank(H)
    assert r%2==0
    if rank(H+[l])>r:return 1<<(2*n-1)
    return (1<<(2*n-1))+(2*c-1)*(1<<(2*n-r-1))

def actual(base,x,y,n):
    """Independent full Gram characteristic-coefficient calculation."""
    return parity_functional(charpoly(gram([*base,x,y],n)),n,0,lead(n))

def permanent(rows,n):
    a=[[1-2*((row>>j)&1) for j in range(n)] for row in rows]
    return sum(__import__('math').prod(a[i][p[i]] for i in range(n)) for p in permutations(range(n)))

def test():
    rng=Random(20261130);total=0;perchecks=0
    for n in range(2,8):
        for k in range(16 if n<=5 else 8):
            base=[rng.randrange(1<<n) for _ in range(n-2)];mod=model(base,n)
            if n<=5:
                xs=range(1<<n);ys=range(1<<n)
                vals=sum(value(mod,x,y) for x in xs for y in ys)
                assert vals==count(mod)
                for x in xs:
                    for y in ys:
                        assert value(mod,x,y)==actual(base,x,y,n)
                        total+=1
            for _ in range(12):
                x=rng.randrange(1<<n);y=rng.randrange(1<<n)
                d=1<<(n-((n+1).bit_length()-1))
                p=permanent([*base,x,y],n);assert p%d==0
                assert (p//d)&1==value(mod,x,y);perchecks+=1
    print('checked',total,'full Gram completions and',perchecks,'independent permutation sums')

if __name__=='__main__':
    import sys
    if len(sys.argv)==1:test()
    else:
        rows=[sum((c=='-')<<j for j,c in enumerate(s.strip())) for s in open(sys.argv[1]) if s.strip()]
        n=len(rows)+2;mod=model(rows,n);r=rank(mod[2]);num=count(mod)
        print('n',n,'constant',mod[0],'linear',hex(mod[1]),'alternating rank',r,'count',num,'of',1<<(2*n),'fraction',num/(1<<(2*n)))
