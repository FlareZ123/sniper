#!/usr/bin/env python3
"""Exact literal hosts for rank-two product-face extensions (two-edge core).

The median locus is a weight-two 3-vertex path, with t and s unit square
collars glued along its first and second edge respectively. All four block
profiles are constructed and checked independently by graph distances.
"""
from collections import deque
from itertools import product
import argparse


def expected(t, s, thin):
    h = [4 if a else 5 for a in thin]
    k = sum(thin)
    cost = 0 if k == 0 else 4*k+2
    return h[0]+h[1]-1+t*h[0]+s*h[1]+cost


def build(t,s,thin):
    # Endpoint 0/1, middle elements 2,3 (plus 4 for thick).
    sizes = [4 if a else 5 for a in thin]
    root_labels = [(0,0),(1,0),(1,1)]
    root_labels = [p+(0,)*(t+s) for p in root_labels]
    roots=set(root_labels)
    for i in range(t+s):
        for p in root_labels[:2] if i<t else root_labels[1:]:
            v=list(p); v[2+i]=1; roots.add(tuple(v))
    base=set(roots)
    # Complete each cubical heavy face; here there is never a heavy-heavy square.
    for v in roots:
        for j in range(2):
            if v[j] != 0: continue
            u=list(v); u[j]=1
            if tuple(u) in roots:
                for a in range(2,sizes[j]):
                    u[j]=a; base.add(tuple(u))
    tags=[]
    if any(thin):
        for a in (2,3):
            f=set()
            for j in range(2):
                if thin[j]:
                    x,y=root_labels[j:j+2]
                    z=list(x); z[j]=a
                    f.update((x,tuple(z),y))
            tags.append(f)
    points=[(0,x) for x in sorted(base)]
    for i,f in enumerate(tags,1): points += [(i,x) for x in sorted(f)]
    index={p:i for i,p in enumerate(points)}
    g=[set() for _ in points]
    def add(a,b):
        if b in index:
            j=index[b]; g[a].add(j);g[j].add(a)
    for i,(q,x) in enumerate(points):
        if q: add(i,(0,x))
        for j,c in enumerate(x):
            neigh=([0,1] if c>=2 else list(range(2,sizes[j]))) if j<2 else [1-c]
            for z in neigh:
                y=list(x); y[j]=z;add(i,(q,tuple(y)))
    return g,points,{index[0,x] for x in roots}


def verify(t,s,thin):
    g,points,roots=build(t,s,thin)
    n=len(g)
    assert n==expected(t,s,thin),(t,s,thin,n)
    ds=[]
    for a in range(n):
        d=[-1]*n; d[a]=0; q=deque([a])
        while q:
            b=q.popleft()
            for c in g[b]:
                if d[c]<0: d[c]=d[b]+1;q.append(c)
        assert min(d)>=0
        ds.append(d)
    # Compute literal medicos with interval bitsets.
    I=[[0]*n for _ in range(n)]
    for a in range(n):
        for b in range(a,n):
            mask=sum(1<<c for c in range(n) if ds[a][c]+ds[c][b]==ds[a][b])
            I[a][b]=I[b][a]=mask
    medicos={r for r in range(n) if all((I[a][b]&I[r][a]&I[r][b]).bit_count()==1
                                        for a in range(n) for b in range(a+1,n))}
    assert medicos==roots,(t,s,thin,medicos^roots)
    for a,b in product(roots,repeat=2):
        x,y=points[a][1],points[b][1]
        assert ds[a][b]==sum((2 if j<2 else 1)*(x[j]!=y[j]) for j in range(t+s+2))
    return n,len(roots)


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--max',type=int,default=5)
    args=ap.parse_args(); n=0
    for t,s in product(range(args.max+1),repeat=2):
        for thin in product((False,True),repeat=2):
            verify(t,s,thin);n+=1
    table={thin:expected(5,5,thin) for thin in product((False,True),repeat=2)}
    print(f'PASS: {n} literal hosts, all medicos and weighted distances verified')
    print('t=s=5 profile orders:',table,'minimum',min(table.values()))
