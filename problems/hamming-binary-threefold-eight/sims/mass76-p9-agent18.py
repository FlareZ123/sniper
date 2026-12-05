#!/usr/bin/env python3
"""Exact mass-76 p=9 shell, modulo the known ternary wt-9 classification."""
from itertools import combinations, product
from collections import Counter

V=range(10)
ED=list(combinations(V,2))
CUT=[c for c in range(1<<9) if c.bit_count()%2==0]
assert len(CUT)==256
# representatives not containing vertex 9; symmetric difference modulo complement
IDX={c:i for i,c in enumerate(CUT)}
def rep(c):return c^1023 if c>>9 else c
CHI={e:tuple(1-2*((c>>e[0]^c>>e[1])&1) for c in CUT) for e in ED}
SHAPES={
 'empty':[],
 'cycle4':[(0,1),(1,2),(2,3),(0,3)],
 'cycle6':[(0,1),(1,2),(2,3),(3,4),(4,5),(0,5)],
 'triangles_disjoint':[(0,1),(0,2),(1,2),(3,4),(3,5),(4,5)],
 'triangles_bowtie':[(0,1),(0,2),(1,2),(0,3),(0,4),(3,4)],
 'star_matching':[(0,1),(0,2),(0,3),(4,5),(6,7),(8,9)]}

# Exact R neighborhoods of all possible dummy vertices.
N={d:[tuple(IDX[rep(c^(1<<d)^(1<<j))] for j in V if j!=d) for c in CUT] for d in V}

def clique(adj,P,k):
    if k<=0:return True
    if P.bit_count()<k:return False
    # Greedy coloring into independent classes; reverse prefix bound.
    todo=P; order=[]; colors=[]; col=0
    while todo:
        col+=1;avail=todo
        while avail:
            b=avail&-avail;v=b.bit_length()-1
            order.append(v);colors.append(col)
            todo^=b;avail&=~(b|adj[v])
    for v,col in zip(reversed(order),reversed(colors)):
        if col<k:return False
        if clique(adj,P&adj[v],k-1):return True
        P^=1<<v
    return False

stats=Counter(); survivors=[]; seen=set()
for partsize in (0,2,4):
    J=partsize*(10-partsize);B0=180-3*J;Kmax=(192-B0)//12
    for pc in combinations(V,partsize):
        part=sum(1<<i for i in pc)
        cross={e:((part>>e[0]^part>>e[1])&1) for e in ED}
        b0={e:1 if cross[e] else -2 for e in ED}
        base=[sum(b0[e]*CHI[e][x] for e in ED) for x in range(256)]
        for name,es in SHAPES.items():
            if len(es)>Kmax:continue
            for vals in product((-1,1),repeat=len(es)):
                K=sum((2 if v==-1 else 4) if cross[e] else (5 if v==-1 else 1) for e,v in zip(es,vals))
                if K>Kmax:continue
                B=B0+12*K
                ce=[(c,e) for c in range(0,(192-B)//4+1,2) for e in range(0,(192-B)//6+1,2) if B+4*c+6*e==192]
                if not ce:continue
                for eps in (1,-1):
                    if sum(vals)%4!=(0 if eps==1 else 2):continue
                    b=tuple(eps*(b0[e]+(6*vals[es.index(e)] if e in es else 0)) for e in ED)
                    if b in seen:continue
                    seen.add(b)
                    stats[(partsize,eps,'spectral_budget')]+=1
                    # Explicit check avoids relying on congruence derivation in filtering t.
                    S=[eps*(base[x]+6*sum(v*CHI[e][x] for e,v in zip(es,vals))) for x in range(256)]
                    if any(s>14 or s%8!=6 for s in S):continue
                    t=[(18-s)//4 for s in S]
                    assert all(v>=1 and v%2==1 for v in t)
                    stats[(partsize,eps,'tpositive')]+=1
                    H=25 if eps==1 else 22
                    rv=1 if eps==1 else 2
                    for d in V:
                        ns=N[d];r=[rv if x in ns[0] else 0 for x in range(256)]
                        bvec=[t[x]-sum(r[y] for y in ns[x])-2*r[x] for x in range(256)]
                        if any(v<0 or v%3 for v in bvec):continue
                        bvec=[v//3 for v in bvec]
                        stats[(partsize,eps,'bpositive')]+=1
                        cand=[x for x in range(256) if r[x]==0 and bvec[x]>=2 and all(bvec[y]>=1 for y in ns[x])]
                        if len(cand)<H:continue
                        stats[(partsize,eps,'capacity')]+=1
                        adj=[]
                        for x in cand:
                            mask=0;nx=set(ns[x])
                            for j,y in enumerate(cand):
                                if x==y:continue
                                if y in nx and (bvec[x]<3 or bvec[y]<3):continue
                                if any(bvec[z]<2 for z in nx.intersection(ns[y])):continue
                                mask|=1<<j
                            adj.append(mask)
                        if not clique(adj,(1<<len(cand))-1,H):continue
                        stats[(partsize,eps,'clique')]+=1
                        survivors.append((b,d,ce,H,len(cand),bvec))
for key,v in sorted(stats.items()):print(key,v)
print('survivors',len(survivors))
for s in survivors:print('SURVIVOR',s)
