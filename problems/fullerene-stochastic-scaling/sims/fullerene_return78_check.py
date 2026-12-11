#!/usr/bin/env python3
"""Exact local cone return excess for fixed m<=39; floating illustration beyond.

The standard 5-sector triangular cone is truncated at outer side q=m+4.
A return path of length m is within length m/(2 sqrt(3)) of its root,
by using whichever of its two routes back is shorter. A regular disk of
radius r about a root at apex distance r embeds in the 5pi/3 cone (angle
span pi fits), so the return matches the plane if r>m/(2 sqrt(3)). The
outer truncation is farther than this loop radius from every retained root.
No approximation is made to the graph gluing or the exact fixed-time count.
"""
import argparse
from collections import defaultdict, Counter
from fractions import Fraction
from math import comb
import json
import numpy as np
from scipy.sparse import coo_matrix


def plane_count(m):
    if m%2: return 0
    k=m//2
    return sum((comb(k,a)*comb(k-a,b))**2 for a in range(k+1) for b in range(k-a+1))


def cone(m):
    q=m+4
    ids={}
    triangles=[]
    representatives=[]
    all_centers=[]
    def vertex(sector,i,j):
        # 0 apex, 1..5 outer sector ray endpoints. Sparse integer
        # barycentric weights ensure exact gluing on radial rays.
        keys=(0,sector+1,(sector+1)%5+1)
        key=tuple(sorted((k,w) for k,w in zip(keys,(q-i-j,i,j)) if w))
        return ids.setdefault(key,len(ids))
    for sector in range(5):
        def add(coords):
            v=tuple(vertex(sector,i,j) for i,j in coords)
            idx=len(triangles); triangles.append(v)
            a=sum(i for i,j in coords);b=sum(j for i,j in coords)
            # r^2=(a^2+ab+b^2)/9; cutoff m^2/12, include equality.
            if 4*(a*a+a*b+b*b)<=3*m*m:
                all_centers.append(idx)
                if sector==0 and a<=b:
                    representatives.append((idx,5 if a==b else 10))
        for i in range(q):
            for j in range(q-i):
                add(((i,j),(i+1,j),(i,j+1)))
                if i+j<=q-2:
                    add(((i+1,j),(i+1,j+1),(i,j+1)))
    assert sum(w for _,w in representatives)==len(all_centers)
    edges=defaultdict(list); primal_deg=Counter()
    for i,t in enumerate(triangles):
        primal_deg.update(t)
        for j in range(3): edges[tuple(sorted((t[j],t[(j+1)%3])))].append(i)
    assert primal_deg[ids[((0,q),)]]==5
    assert len(triangles)==5*q*q
    rows=[];cols=[]
    for e,faces in edges.items():
        assert len(faces) in (1,2)
        if len(faces)==2:
            a,b=faces;rows.extend((a,b));cols.extend((b,a))
    N=len(triangles)
    A=coo_matrix((np.ones(len(rows),dtype=np.int64),(rows,cols)),shape=(N,N)).tocsr()
    assert np.all(np.diff(A.indptr)<=3)
    return A,representatives


def check(m,batch=32):
    A,reps=cone(m)
    exact=m<=39
    if not exact: A=A.astype(float)/3
    planar=plane_count(m)
    val=0 if exact else 0.
    for k in range(0,len(reps),batch):
        pairs=reps[k:k+batch]
        idx=np.array([i for i,w in pairs]); w=[w for i,w in pairs]
        X=np.zeros((A.shape[0],len(pairs)),dtype=np.int64 if exact else float)
        X[idx,np.arange(len(pairs))]=1
        for _ in range(m): X=A@X
        returns=X[idx,np.arange(len(pairs))]
        if exact:
            val+=sum(weight*(int(ret)-planar) for ret,weight in zip(returns,w))
        else:
            baseline=planar/(3**m)
            val+=sum(weight*(float(ret)-baseline) for ret,weight in zip(returns,w))
    if exact:
        d=Fraction(val,3**m)
        if m==5: assert d==Fraction(10,3**5)
        if m<5: assert d==0
        return dict(m=m,exact=True,roots=sum(w for _,w in reps),numerator=d.numerator,denominator=d.denominator,local=float(d),global12=float(12*d))
    return dict(m=m,exact=False,roots=sum(w for _,w in reps),local=val,global12=12*val)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--m',nargs='+',type=int,default=[1,2,3,4,5,6,9,10,19,20,29,30,39,40,59,60]);p.add_argument('--batch',type=int,default=32)
    a=p.parse_args()
    for m in a.m: print(json.dumps(check(m,a.batch)),flush=True)
