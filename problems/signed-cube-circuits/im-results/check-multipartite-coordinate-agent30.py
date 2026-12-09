"""Exact construction and small quotient counts; Python standard library only."""
import itertools as it
import random
import math
from fractions import Fraction as Q
from pathlib import Path
import runpy

rankmod=runpy.run_path(str(Path(__file__).with_name("check-near-complete-coordinate-agent30.py")))["rankmod"]

def check_general(d,b,a,edges,w,F_expected):
    y=[[0]*d for _ in range(d)]
    for i,j in edges:
        y[i][j]=1
        y[j][i]=-1
    D=[sum(w[j]*y[i][j] for j in range(d)) for i in range(d)]
    W=sum(w)
    assert D[a]!=0
    q=[Q(1)]*d
    q[b]=-Q(W-w[b],w[b])
    t=Q(W,w[b]*D[a])
    v=[[Q(q[i]-q[j],W)+t*(y[i][j]-Q(D[i]-D[j],W))
        for j in range(d)] for i in range(d)]
    F=[(i,j) for i,j in it.combinations(range(d),2) if v[i][j]]
    assert set(F)==set(F_expected) and v[a][b]==0
    assert all(sum(w[j]*v[i][j] for j in range(d))==q[i] for i in range(d))
    rows=[]
    for i in range(d):
        if q[i]==1:
            rows.append([w[j] if u==i else -w[u] if j==i else 0 for u,j in F])
    for i,j,k in it.combinations(range(d),3):
        if v[i][j]+v[j][k]+v[k][i]==0:
            rows.append([int((u,l) in ((i,j),(j,k)))-int((u,l)==(i,k)) for u,l in F])
    assert rankmod(rows)==len(F)
    return F

def integer_partitions(n,m=1):
    if n==0:
        yield ()
    for v in range(m,n+1):
        for rest in integer_partitions(n-v,v):
            yield (v,)+rest

def make_half(parts,rootgroup,b):
    remaining=[[i for i in g if i!=b] for g in parts]
    k=len(parts)
    p=k//2
    ids=list(range(k))
    if k%2:
        ids.remove(next(i for i in ids if i!=rootgroup))
    A=ids[:p]
    B=ids[p:]
    return [(u,v) for i,gi in enumerate(A) for j,gj in enumerate(B)
            if i+j>=p-1 for u in remaining[gi] for v in remaining[gj]]

def expected(parts):
    d=sum(map(len,parts))
    return [(i,j) for i,j in it.combinations(range(d),2)
            if not any(i in P and j in P for P in parts)]

def connected_twinfree(masks,q):
    p=len(masks)
    if 0 in masks or len(set(masks))!=p:
        return False
    cols=[sum(((m>>j)&1)<<i for i,m in enumerate(masks)) for j in range(q)]
    if 0 in cols or len(set(cols))!=q:
        return False
    rows=1
    while True:
        c=0
        for i,m in enumerate(masks):
            if rows>>i&1:
                c|=m
        rr=0
        for j,m in enumerate(cols):
            if c>>j&1:
                rr|=m
        if rr==rows:
            return rows==(1<<p)-1
        rows=rr

def fixed_bipartite_count(p,q):
    return sum(connected_twinfree(masks,q)
               for masks in it.permutations(range(1,1<<q),p))

def countB(k):
    if k<2:
        return 0
    total=0
    for p in range(1,k//2+1):
        q=k-p
        if q>2**p-1:
            continue
        total+=math.comb(k,p)*fixed_bipartite_count(q,p)//(2 if p==q else 1)
    return total

def main():
    rng=random.Random(3013)
    checks=0
    for d in range(3,10):
        for sizes in integer_partitions(d):
            if len(sizes)<2 or max(sizes)==1:
                continue
            parts=[]
            pos=0
            for s in sizes:
                parts.append(list(range(pos,pos+s)))
                pos+=s
            g=next(i for i,P in enumerate(parts) if len(P)>=2)
            b,a=parts[g][:2]
            E=make_half(parts,g,b)
            for w in ([1]*d,[rng.randint(1,9) for _ in range(d)]):
                check_general(d,b,a,E,w,expected(parts))
                checks+=1
    assert checks==158
    d=6
    E=[(1,2),(3,2),(3,4),(5,4)]
    F=[(i,j) for i,j in it.combinations(range(d),2) if {i,j}!={0,1}]
    check_general(d,0,1,E,[2**i for i in range(d)],F)
    rng=random.Random(3014)
    tested=0
    for k in range(4,9):
        p=k//2
        q=k-p
        for _ in range(200):
            masks=[rng.randrange(1,1<<q) for i in range(p)]
            if not connected_twinfree(masks,q):
                continue
            sizes=[1+rng.randrange(2) for _ in range(k)]
            parts=[]
            pos=1
            for z in sizes:
                parts.append(list(range(pos,pos+z)))
                pos+=z
            b=0
            a=parts[0][0]
            d=pos
            E=[(u,v) for i,m in enumerate(masks) for j in range(q) if m>>j&1
               for u in parts[i] for v in parts[p+j]]
            parts[0]=[0]+parts[0]
            check_general(d,b,a,E,[2**i for i in range(d)],expected(parts))
            tested+=1
            if tested>=5*(k-3):
                break
    assert tested==25
    B=[countB(k) for k in range(1,9)]
    assert B==[0,1,0,12,60,1320,26880,898800]
    assert [2*(B[k-1]+(k-1)*B[k-2]) for k in range(3,9)]==[4,24,216,3240,69600,2173920]
    print("PASS:",checks,"all-weight multipartite,",tested,"generic blowups, 1 path, B_1..B_8",B)

if __name__=="__main__":
    main()
