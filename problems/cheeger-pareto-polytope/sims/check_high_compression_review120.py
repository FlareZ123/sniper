#!/usr/bin/env python3
"""Second exact 226-edge check within the Agent120 author team.

Reconstruct literal edges, obtain P states by all 256 actual subsets, retain
all ordered P quadruples and all 16 actual H subsets, and minimize Q choices
by exact cardinality convolution. No greedy/parity shortcut or P-permutation
quotient is used. This is not a second persistent-identity review.
"""
from itertools import combinations,product
from pathlib import Path
import json

P=[list(range(8*i,8*i+8)) for i in range(4)]
pairs=list(combinations(range(4),2))
Q=[list(range(32+4*i,36+4*i)) for i in range(6)]
H=list(range(56,60));edges=set()
def add(a,b):
    e=tuple(sorted((a,b)));assert a!=b and e not in edges;edges.add(e)
for cell in P:
    add(cell[0],cell[1])
    for hub in cell[:2]:
        for leaf in cell[2:]:add(hub,leaf)
    for j in (2,4,6):add(cell[j],cell[j+1])
for cell,(i,j) in zip(Q,pairs):
    add(cell[0],cell[1]);add(cell[2],cell[3])
    for v in cell:
        for w in P[i][:2]+P[j][:2]+H[:2]:add(v,w)
for a,b in combinations(H,2):add(a,b)
assert len(edges)==226 and set().union(*(set(e) for e in edges))==set(range(60))
adj=[set() for _ in range(60)]
for a,b in edges:adj[a].add(b);adj[b].add(a)
for cell in P:
    assert adj[cell[0]]-set(cell)==adj[cell[1]]-set(cell)
    assert all(not(adj[v]-set(cell)) for v in cell[2:])
for cell in Q:
    assert all(adj[v]-set(cell)==adj[cell[0]]-set(cell) for v in cell)

state_min={}
internal=[e for e in edges if e[0] in P[0] and e[1] in P[0]]
for mask in range(256):
    selected={v for v in P[0] if mask>>v&1}
    key=(sum(v in selected for v in P[0][:2]),sum(v in selected for v in P[0][2:]))
    cut=sum((u in selected)!=(v in selected) for u,v in internal)
    state_min[key]=min(state_min.get(key,1000),cut)
states=[(a,b,state_min[a,b]) for a,b in sorted(state_min)]
assert len(states)==21

# Precompute exact minimum Q contribution for each cardinality, rather than
# relying on sorted linear marginals and the parity formula.
tables={};q_subsets=0
for hubs in product(range(3),repeat=4):
    for hmask in range(16):
        selected=set().union(*(set(P[i][:hubs[i]]) for i in range(4)))
        selected.update(H[j] for j in range(4) if hmask>>j&1)
        dp=[0]
        for cell in Q:
            cellset=set(cell);cost=[1000]*5
            inside=[e for e in edges if e[0] in cellset and e[1] in cellset]
            for mask in range(16):
                subset={cell[j] for j in range(4) if mask>>j&1};q_subsets+=1
                change=sum(len(adj[v]-cellset)-2*len((adj[v]-cellset)&selected) for v in subset)
                change+=sum((a in subset)!=(b in subset) for a,b in inside)
                cost[len(subset)]=min(cost[len(subset)],change)
            nextdp=[1000]*(len(dp)+4)
            for before,value in enumerate(dp):
                for amount,inc in enumerate(cost):nextdp[before+amount]=min(nextdp[before+amount],value+inc)
            dp=nextdp
        expansion=[];mass=[]
        for c in range(25):
            expansion.append(min(dp[q]-2*q for q in range(c+1)))
            mass.append(min(dp[:c+1]))
        tables[hubs,hmask]=(expansion,mass)

minimum=[1000,1000];profiles=skipped=0
for quad in product(states,repeat=4):
    hubs=tuple(v[0] for v in quad)
    total=sum(a+b for a,b,c in quad)
    pcuts=sum(c for a,b,c in quad)
    for hmask in range(16):
        hs={H[j] for j in range(4) if hmask>>j&1}
        z=len(hs);active=len(hs&set(H[:2]));capacity=30-total-z
        if capacity<0:skipped+=1;continue
        profiles+=1
        hcut=sum((a in hs)!=(b in hs) for a,b in edges if a in H and b in H)
        base=pcuts+hcut+12*sum(hubs)+24*active
        ex,ma=tables[hubs,hmask]
        values=[base-2*(total+z)+ex[min(24,capacity)],base-24*active+ma[min(24,capacity)]]
        for i,value in enumerate(values):
            assert value>=0,(quad,hmask,i,value)
            minimum[i]=min(minimum[i],value)

tight=[]
for i in range(4):
    selected=set(P[i]+H)
    for cell,pair in zip(Q,pairs):
        if i in pair:selected.update(cell)
    cut=sum((a in selected)!=(b in selected) for a,b in edges)
    assert len(selected)==24 and cut==48 and set(H[:2])<=selected
    tight.append({'size':24,'cut':48,'mass':48})
result={'status':'PASS','vertices':60,'edges':len(edges),'P_actual_subsets':256,'P_compressed_states':len(states),'ordered_P_quadruples':len(states)**4,'actual_H_subsets':16,'Q_actual_subset_evaluations':q_subsets,'Q_cardinality_convolutions':len(tables),'admissible_profiles':profiles,'skipped_profiles':skipped,'minimum_expansion_slack':minimum[0],'minimum_mass_slack':minimum[1],'four_tight_cover_sets':tight,'method':'literal P subsets; all ordered P states; actual H subsets; Q cardinality convolution; one persistent author identity'}
Path(__file__).with_name('high-compression-review120.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps(result,sort_keys=True))
