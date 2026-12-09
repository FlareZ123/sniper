#!/usr/bin/env python3
"""Exhaustive small instances for hierarchical-curve-projection-agent9.md.
Checks common-vertex intersection for each triangle type, not just disjoint pairs.
Parameters can restrict leading coefficient sets, line slopes and top labels.
"""
from itertools import combinations, product
from collections import Counter
from math import comb
from random import Random
import time


def run(p, A, B, slopes, hashes, ys, seed):
    rng = Random(seed)
    A, B = tuple(A), tuple(B)
    assert set(A).isdisjoint(B)
    non_square = next(d for d in range(1, p) if all(a*a % p != d for a in range(p)))
    E = list(product(range(p), repeat=2))
    def mul(a,b):
        x,y=a; z,w=b
        return ((x*z+non_square*y*w)%p, (x*w+y*z)%p)
    def sub(a,b): return ((a[0]-b[0])%p, (a[1]-b[1])%p)
    labels = sorted(product(hashes,ys))
    m = len(labels)
    groups = list(product(range(p), sorted(A)))
    inner = len(B)*len(slopes)
    M = len(groups)*inner
    suffixes = list(product(E,repeat=2))
    rng.shuffle(suffixes)
    suffixes = suffixes[:M]
    q = E[:]
    rng.shuffle(q)
    q=q[:m]
    P = [[sub(z,mul(qi,w)) for w,z in suffixes] for qi in q]
    collision = {}
    for u,v in combinations(range(M),2):
        j=[i for i in range(m) if P[i][u]==P[i][v]]
        assert len(j)<=1
        collision[u,v]=j[0] if j else None
    n=m*M
    colors={}; edges=[[0]*n for _ in range(n)]
    def color_id(c):
        if c not in colors: colors[c]=len(colors)+1
        return colors[c]
    def curve(x,y,d,a):
        c=(d-2*a*x)%p
        e=(y-a*x*x-c*x)%p
        return a,c,e
    for i,(x,y) in enumerate(labels):
        b_owner=[curve(x,y,d,a) for d,a in groups]
        c_owner=[]
        for d,a in groups:
            pairs=[(curve(x,y,d,ap),(s,(a-s*x)%p)) for ap,s in product(B,slopes)]
            rng.shuffle(pairs)
            c_owner.append(pairs)
        for u,v in combinations(range(M),2):
            gu,iu=divmod(u,inner); gv,iv=divmod(v,inner)
            d,a=groups[gu]
            j=collision[u,v]
            xp=labels[j][0] if j is not None else x
            r=((x^xp)&-(x^xp)).bit_length()-1 if xp!=x else 0
            variant=(r,(x>>r)&1)
            if gu!=gv:
                c=('B',b_owner[gu],iu,d%2,variant)
            else:
                c=('C',*c_owner[gu][iu],d%2,variant)
            edges[i*M+u][i*M+v]=color_id(c)
        for j in range(i+1,m):
            xp,yp=labels[j]
            base=((x+xp)%p,(y+yp)%p)
            for v in range(M):
                k=color_id(('X',base,x,P[i][v]))
                for u in range(M): edges[i*M+u][j*M+v]=k
    common={}
    reps={}
    masks=[1<<i for i in range(n)]
    counts=Counter()
    t0=time.monotonic()
    for i in range(n-2):
        row=edges[i]; mi=masks[i]
        for j in range(i+1,n-1):
            a=row[j]; rowj=edges[j]; mij=mi|masks[j]
            for k in range(j+1,n):
                typ=tuple(sorted((a,row[k],rowj[k])))
                mask=mij|masks[k]
                old=common.get(typ)
                if old is not None:
                    both=old & mask
                    assert both, (p,seed,typ,i,j,k,reps[typ])
                    common[typ]=both
                else:
                    common[typ]=mask; reps[typ]=(i,j,k)
                ti,tj,tk=i//M,j//M,k//M
                if ti==tk:
                    g1=(i%M)//inner; g2=(j%M)//inner; g3=(k%M)//inner
                    counts['internal_'+str(1+(g1!=g2)+(g2!=g3))]+=1
                elif ti==tj or tj==tk: counts['two_top']+=1
                else: counts['three_top']+=1
    assert sum(counts.values())==comb(n,3)
    print(dict(p=p,seed=seed,top=m,groups=len(groups),inner=inner,n=n,colors=len(colors),types=len(common),triangles=comb(n,3),cases=dict(counts),seconds=round(time.monotonic()-t0,3)),flush=True)
    return comb(n,3)

if __name__=='__main__':
    total=0
    for seed in range(3):
        total+=run(3,[0],[1,2],range(3),range(3),range(3),seed)
    for seed in range(2):
        total+=run(5,[0,1],[2,3],range(2),range(5),[0,1],seed+3)
    for seed in range(2):
        total+=run(7,[0,1],[2,3],range(2),[0,1,2],[0,1],seed+5)
    print('TOTAL',total,flush=True)
