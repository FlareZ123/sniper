#!/usr/bin/env python3
"""Exact minimal forbidden bipartite graphs for <=r row, <=c column covers (r,c<=2).
Rows are bit masks. Isolated vertices are discarded. The only bound used is
(r+1)(c+1) edges, proved by bivariate interpolation in the companion note.
"""
from itertools import combinations, permutations
from functools import lru_cache
from collections import Counter

def transpose(rows):
    return tuple(sum(1<<i for i,x in enumerate(rows) if x>>j&1)
                 for j in range(max(rows,default=0).bit_length()))

def components(rows):
    left=set(i for i,x in enumerate(rows) if x)
    while left:
        I={min(left)}; J=rows[min(left)]
        while True:
            K={i for i in left if rows[i]&J}
            if K==I:break
            I=K
            for i in I:J|=rows[i]
        js=[j for j in range(J.bit_length()) if J>>j&1]
        yield tuple(sum(1<<k for k,j in enumerate(js) if rows[i]>>j&1) for i in sorted(I))
        left-=I

@lru_cache(None)
def canonical_connected(rows):
    if len(rows)>max(rows).bit_length():return transpose(canonical_connected(transpose(rows)))
    C=transpose(rows); r=len(rows)
    # Relabel rows and sort columns. This is exact canonicalization, not a hash.
    return transpose(min(tuple(sorted(sum(1<<p[i] for i in range(r) if m>>i&1) for m in C))
                         for p in permutations(range(r))))

def canonical(rows):
    cs=sorted(canonical_connected(tuple(sorted(x))) for x in components(rows))
    out=[];offset=0
    for z in cs:
        out.extend(x<<offset for x in z);offset+=max(z).bit_length()
    return tuple(out)

def cover(rows,r,c):
    if len(rows)<=r:return True
    for R in combinations(range(len(rows)),r):
        z=0
        for i,x in enumerate(rows):
            if i not in R:z|=x
        if z.bit_count()<=c:return True
    return False

def minimal(rows,r,c):
    return not cover(rows,r,c) and all(cover(rows[:i]+(x^(1<<j),)+rows[i+1:],r,c)
                                      for i,x in enumerate(rows) for j in range(x.bit_length()) if x>>j&1)

def low_components(r,c,bound):
    # When all row degrees <=c and all column degrees <=r<=2, connected
    # components are alternating paths and even cycles (including one edge).
    out=set()
    for e in range(1,bound+1):
        for start in (0,1):
            # vertices numbered along path, even vertices on row side if start=0
            edges=[]
            for i in range(e):
                a,b=i,i+1
                if (a+start)%2: a,b=b,a
                edges.append((a//2,b//2))
            rows=[0]*(1+max(a for a,b in edges))
            for a,b in edges:rows[a]|=1<<b
            out.add(canonical(rows))
        if e>=4 and e%2==0:
            n=e//2;out.add(canonical(tuple((1<<i)|(1<<((i-1)%n)) for i in range(n))))
    return sorted((sum(x.bit_count() for x in z),z) for z in out
                  if all(x.bit_count()<=c for x in z) and all(x.bit_count()<=r for x in transpose(z)))

@lru_cache(None)
def obstructions(r,c):
    bound=(r+1)*(c+1);out=set()
    def add(rows):
        if sum(x.bit_count() for x in rows)>bound:return
        z=canonical(rows)
        if minimal(z,r,c):out.add(z)
    if r==0:
        # Exactly c+1 columns, each degree 1, with arbitrary partition into rows.
        def parts(n,lo,p):
            if not n:
                rows=[];offset=0
                for k in p:rows.append(((1<<k)-1)<<offset);offset+=k
                add(rows)
            for k in range(lo,n+1):parts(n-k,k,p+[k])
        parts(c+1,1,[]);return frozenset(out)
    if c==0:return frozenset(canonical(transpose(z)) for z in obstructions(0,r))
    # Forced row: degree exactly c+1; deleting it leaves a minimal (r-1,c) obstruction.
    for z in obstructions(r-1,c):
        n=max(z).bit_length()
        for k in range(min(c+1,n)+1):
            for I in combinations(range(n),k):
                add(z+(sum(1<<j for j in I)|(((1<<(c+1-k))-1)<<n),))
    # Forced column, the symmetric operation.
    for z in obstructions(r,c-1):
        z=transpose(z);n=max(z).bit_length()
        for k in range(min(r+1,n)+1):
            for I in combinations(range(n),k):
                add(transpose(z+(sum(1<<j for j in I)|(((1<<(r+1-k))-1)<<n),)))
    # No forced vertex: paths and even cycles, arbitrary multiset of components.
    low=low_components(r,c,bound)
    def rec(lo,left,rows,cols):
        if rows:add(rows)
        if rows and not cover(rows,r,c):return
        for k in range(lo,len(low)):
            e,z=low[k]
            if e>left:break
            rec(k,left-e,rows+tuple(x<<cols for x in z),cols+max(z).bit_length())
    rec(0,bound,(),0)
    return frozenset(out)

def types(n):
    return sorted({min(z,canonical(transpose(z))) for z in obstructions(2,2)
                   if len(z)<=n and max(z).bit_length()<=n},key=lambda z:(sum(x.bit_count() for x in z),z))

if __name__=='__main__':
    for r in range(3):
        for c in range(3):print((r,c),len(obstructions(r,c)))
    for n in (6,7,9):
        z=types(n);print('dimension',n,'types',len(z),'edge histogram',dict(sorted(Counter(sum(x.bit_count() for x in a) for a in z).items())))
        if n==7:
            for a in z:print(a)
