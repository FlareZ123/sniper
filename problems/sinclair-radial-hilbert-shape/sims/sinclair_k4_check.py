#!/usr/bin/env python3
"""Independent exact flat-coordinate verification for K4 + q ears + p coloops.
No external packages. Formula arithmetic checks are not a proof of all sizes.
"""
from fractions import Fraction as Q
from itertools import combinations, product
from math import comb
import argparse

def C(n,k): return comb(n,k) if 0 <= k <= n else 0

def formula(q,p):
    s=q+p; m=s-1; r=s+3
    b=lambda j:C(m,j) if m>=0 else 0
    i=lambda j:min(b(j),b(j-1))
    h0=[C(s,d)+6*C(s,d-1)+6*C(s,d-2)+C(s,d-3)+q*(b(d-1)+3*b(d-2)+b(d-3)) for d in range(r+1)]
    hb=[h0[d]+C(s,d-1)+q*(i(d-1)+2*i(d-2)) for d in range(r+1)]
    return h0,hb

def graph(q,p):
    edges=list(combinations(range(4),2))
    for i in range(4,4+q): edges.extend([(0,i),(1,i)])
    for i in range(4+q,4+q+p): edges.append((0,i))
    return 4+q+p,edges

def closure(v,edges,mask):
    parent=list(range(v))
    def root(a):
        while parent[a]!=a: a=parent[a]
        return a
    rank=0
    for i,(a,b) in enumerate(edges):
        if mask>>i&1:
            a,b=root(a),root(b)
            if a!=b: parent[a]=b;rank+=1
    cl=sum(1<<i for i,(a,b) in enumerate(edges) if root(a)==root(b))
    return rank,cl

def insert(v,basis):
    # Sparse fraction Gaussian elimination, normalized leading pivot.
    v={k:Q(x) for k,x in v.items() if x}
    while v:
        k=min(v); a=v[k]
        if k not in basis:
            basis[k]={j:x/a for j,x in v.items()};return
        for j,x in basis[k].items():
            v[j]=v.get(j,0)-a*x
            if not v[j]: del v[j]

def exact(q,p):
    v,edges=graph(q,p);n=len(edges);r=v-1
    # Enumerate all flats independently via upward closure, not by symmetry.
    levels=[{0}]
    for _ in range(r):
        levels.append({closure(v,edges,X|1<<a)[1] for X in levels[-1] for a in range(n) if not X>>a&1})
    levels=list(map(sorted,levels))
    h=[]
    for weighted in [False,True]:
        basis={0:{0:Q(1)}};profile=[1]
        for k in range(r,0,-1):
            hi,lo=levels[k],levels[k-1];idx={X:j for j,X in enumerate(hi)}
            mats=[[] for _ in range(n+int(weighted))]
            for i,X in enumerate(lo):
                radial={}
                for a in range(n):
                    if X>>a&1: continue
                    Y=closure(v,edges,X|1<<a)[1]; j=idx[Y]
                    mats[a].append((i,j,Q(1)))
                    radial[j]=radial.get(j,0)+1
                if weighted:
                    mats[-1].extend((i,j,Q(k*w,n-X.bit_count())) for j,w in radial.items())
            nb={}
            for M in mats:
                for vec in basis.values():
                    out={}
                    for i,j,w in M:
                        if j in vec: out[i]=out.get(i,0)+w*vec[j]
                    insert(out,nb)
                    if len(nb)==len(lo): break
                if len(nb)==len(lo): break
            basis=nb;profile.append(len(basis))
        h.append(profile)
    return tuple(h)

def unimodal(a):
    return all(not(a[i]<a[i-1] and any(x<y for x,y in zip(a[i:],a[i+1:]))) for i in range(1,len(a)))

def main():
    parser=argparse.ArgumentParser();parser.add_argument('--exact-max',type=int,default=3);parser.add_argument('--formula-max',type=int,default=100);args=parser.parse_args()
    count=0
    for s in range(args.exact_max+1):
        for q in range(s+1):
            p=s-q;a,b=exact(q,p);aa,bb=formula(q,p)
            assert (a,b)==(aa,bb),(q,p,a,b,aa,bb)
            print('exact',q,p,a,b,flush=True);count+=1
    total=0
    for s in range(args.formula_max+1):
        for q in range(s+1):
            a,b=formula(q,s-q);delta=[y-x for x,y in zip(a,b)]
            assert a==a[::-1]
            assert all(x>=0 for x in delta) and unimodal(delta),(s,q,delta)
            assert all(b[i]**2>b[i-1]*b[i+1] for i in range(1,len(b)-1)),(s,q,b)
            total+=1
    print('PASS exact profiles',count,'formula shape cases',total)
if __name__=='__main__': main()
