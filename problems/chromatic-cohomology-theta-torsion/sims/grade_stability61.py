#!/usr/bin/env python3
"""Literal integer graded presentations of active-star algebras.

Checks the sharp degree-m torsion-stability theorem without using the
Vandermonde basis or the theoretical splitting in the matrix construction.
Requires SymPy; default deterministic tests run quickly. No random inference
is used in the theorem.
"""
from collections import defaultdict
from itertools import combinations, combinations_with_replacement
from math import comb
import random
from sympy import Matrix, ZZ
from sympy.matrices.normalforms import smith_normal_form


def monomials(n, d):
    return list(combinations_with_replacement(range(n), d))


def multiply(p, q):
    out = defaultdict(int)
    for a, x in p.items():
        for b, y in q.items():
            out[tuple(sorted(a+b))] += x*y
    return {a:x for a,x in out.items() if x}


def relations(n, stars, m):
    # Variables 0..n-1 are terminals, n+i is star i's center.
    # Literal products omitting one terminal, plus optional terminal powers.
    for i, S in enumerate(stars):
        z = n+i
        for k in range(len(S)):
            p = {():1}
            for j, a in enumerate(S):
                if j != k:
                    p = multiply(p, {(z,):1, (a,):-1})
            yield p
    if m is not None:
        for i in range(n):
            yield {(i,)*m:1}


def smith_grade(n, stars, r, m=None):
    N = n+len(stars)
    mons = monomials(N,r)
    col = {x:i for i,x in enumerate(mons)}
    rows = []
    for p in relations(n,stars,m):
        d = len(next(iter(p)))
        if d > r:
            continue
        for v in monomials(N,r-d):
            rows.append({col[tuple(sorted(v+w))]:c for w,c in p.items()})
    # Unit pivots preserve the integral presentation. Earlier rules can
    # contain later pivot variables, but never conversely.
    piv = {}
    def reduce_row(row):
        while True:
            k = next((k for k in row if k in piv),None)
            if k is None:
                return row
            a = row.pop(k)
            for j,b in piv[k].items():
                x = row.get(j,0)-a*b
                if x:
                    row[j]=x
                else:
                    row.pop(j,None)
    while True:
        remain=[]
        added=0
        for row in rows:
            row=reduce_row(row)
            if not row:
                continue
            k=next((k for k,x in row.items() if abs(x)==1),None)
            if k is None:
                remain.append(row)
                continue
            a=row.pop(k)
            piv[k]={j:a*b for j,b in row.items()}
            added+=1
        rows=remain
        if not added:
            break
    cols=sorted(set().union(*(row.keys() for row in rows))) if rows else []
    if rows:
        D=smith_normal_form(Matrix([[row.get(k,0) for k in cols] for row in rows]),domain=ZZ)
        ds=[abs(int(D[i,i])) for i in range(min(D.shape)) if D[i,i]]
    else:
        ds=[]
    return len(mons)-len(piv)-len(ds),tuple(x for x in ds if x>1)


def classes(n, stars):
    p=list(range(n))
    def root(a):
        while p[a]!=a:
            a=p[a]
        return a
    for s in stars:
        if len(s)==2:
            p[root(s[0])]=root(s[1])
    return len({root(i) for i in range(n)})


def main():
    rng=random.Random(6108)
    cases=[]
    for n in range(2,5):
        S=[s for k in range(2,n+1) for s in combinations(range(n),k)]
        cases += [(n,())]+[(n,(s,)) for s in S]
        cases += [(n,tuple(rng.choice(S) for _ in range(rng.randrange(1,4)))) for _ in range(16)]
    ncheck=0
    for n,stars in cases:
        for m in range(max([2]+[len(s) for s in stars]),5):
            for r in range(m+1):
                f0,t0=smith_grade(n,stars,r)
                f1,t1=smith_grade(n,stars,r,m)
                assert t0==t1,(n,stars,m,r,t0,t1)
                assert f0-f1==(classes(n,stars) if r==m else 0),(n,stars,m,r,f0,f1)
                ncheck+=1
    print('PASS stable grades and exact split ranks:',ncheck,flush=True)
    pent=tuple(tuple((i+j)%5 for j in range(3)) for i in range(5))
    for m in (3,):
        a=smith_grade(5,pent,m+1)
        b=smith_grade(5,pent,m+1,m)
        assert a[1]==() and b[1]==(comb(m,2),),(m,a,b)
        print('PASS sharp pentagon boundary',m,a,b,flush=True)
    # Six-vertex RP2 triangulation: nontrivial stable integral torsion.
    rp=((0,1,2),(0,1,3),(0,2,4),(0,3,5),(0,4,5),
        (1,2,5),(1,3,4),(1,4,5),(2,3,4),(2,3,5))
    a=smith_grade(6,rp,3,3)
    b=smith_grade(6,rp,3)
    assert a[1]==(2,) and b[1]==(2,) and b[0]-a[0]==6,(a,b)
    print('PASS RP2 degree 3 and untruncated degree 3',a,b,flush=True)

if __name__=='__main__':
    main()
