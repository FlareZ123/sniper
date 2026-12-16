#!/usr/bin/env python3
"""Joint histogram of length-two mesh patterns of both orientations, same mask."""
from collections import Counter,defaultdict
from mesh_dp import params,permutations,pair_hist
from equivalence import histogram_groups,orbit,transform,alg
from itertools import product
import argparse

def joint_dp(mask,N):
    p=[params(mask,e) for e in (0,1)]
    # Compress identical one-point coordinates across both patterns.
    windows=sorted(set(v for a,b,_ in p for v in (a,b)))
    ids={q:i for i,q in enumerate(windows)};d=len(windows)
    W=[tuple(tuple(1-(q>>j&1) for j in (3-e,e)) for q in windows) for e in (0,1)]
    # Pair exterior flags are independent of target orientation.
    C=[c[2] for c in p[0][2]]
    whole=[Counter() for n in range(N+1)];roots=[[Counter() for n in range(N+1)] for e in (0,1)]
    if N:whole[1][(1,)*d+(0,0)]=1
    for n in range(2,N+1):
        for e in (0,1):
            c_l,c_r=C[e];a,b,_=p[e];i,j=ids[a],ids[b];out=roots[e][n]
            for k in range(1,n):
                left=whole[k] if k==1 else roots[1-e][k]
                for L,x in left.items():
                    for R,y in whole[n-k].items():
                        s=tuple(l*L[h]+r*R[h] for h,(l,r) in enumerate(W[e]))
                        K=[c_l*L[d+v]+c_r*R[d+v] for v in (0,1)];K[e]+=L[i]*R[j]
                        out[s+tuple(K)]+=x*y
        whole[n]=roots[0][n]+roots[1][n]
    result=[]
    for C in whole:
        h=Counter()
        for v,c in C.items():h[v[-2:]]+=c
        result.append(h)
    return result

def same_masks():
    G=histogram_groups(5);ids={m:i for i,g in enumerate(G) for r in g for m in orbit(r)}
    return [m for m in range(512) if ids[m]==ids[transform(m,lambda x,y:(x,2-y))]]

def joint_groups(N):
    groups=defaultdict(list)
    for m in range(512):
        h=joint_dp(m,N)
        groups[tuple(tuple(sorted(c.items())) for c in h)].append(m)
    return sorted(groups.values())

def check(N):
    ms=same_masks();assert len(ms)==124
    G=joint_groups(5)
    assert len(G)==156
    assert joint_groups(N)==G
    cross=sorted(sorted(set(min(orbit(m)) for m in g)) for g in G if len(set(min(orbit(m)) for m in g))>1)
    assert cross==[[31,109],[45,105],[47,327],[55,301],[63,365],[191,367],[239,351],[247,379],[255,383,447,495],[375,431]],cross
    hs={m:joint_dp(m,N) for m in ms}
    assert all(all(h[a,b]==h[b,a] for a,b in h) for H in hs.values() for h in H)
    assert sum(all(m in ms for m in g) for g in G)==32
    from mesh_extrema import max_count
    fs=[lambda x,y:(x,2-y),lambda x,y:(2-x,y),lambda x,y:(y,2-x),lambda x,y:(2-y,x)]
    ns=[m for m in ms if not any(transform(m,f)==m for f in fs)]
    assert len(ns)==12 and all(max_count(m,20)==1 and max_count(transform(m,fs[0]),20)==1 for m in ns)
    print('156 ordered joint laws, 94 up to swap; 10 cross-orbit groups; 124 exchangeable masks in 32 joint laws')
    # Independent direct checker for every mask and both joint orientations.
    P=permutations(min(N,6));count=0
    for n in range(1,len(P)):
        H=[pair_hist(p) for p in P[n]]
        for m in range(512):
            want=Counter(tuple(sum(c for k,c in h[e].items() if not k&m) for e in (0,1)) for h in H)
            assert joint_dp(m,n)[n]==want,(m,n)
            count+=1
    print(f'{count} exact independent joint histogram checks; finite comparison through n={N}')

if __name__=='__main__':
 p=argparse.ArgumentParser(description=__doc__);p.add_argument('-n',type=int,default=8);a=p.parse_args();check(a.n)
