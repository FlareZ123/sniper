"""Finite distinct-type check for the proposed all-core (4,5,m) lemma."""
from itertools import combinations
import json
from check_core_small import dominating_pairs
from check_core12_plus2 import two_turn, verify_two_turn_certificate

def graph(us, vs):
    xy=[(0,0),(0,0),(0,1),(1,0),(1,1)]
    cols=us+vs; n=9+len(cols); adj=[1<<i for i in range(n)]
    for group in (range(4),range(4,9),range(9,n)):
        mask=sum(1<<i for i in group)
        for i in group:adj[i]|=mask
    def edge(a,b):adj[a]|=1<<b;adj[b]|=1<<a
    for r,(x,y) in enumerate(xy):edge(x,4+r);edge(2+y,4+r)
    for j,z in enumerate(cols):
        for i in ((0,1) if j<len(us) else (2,3)):edge(i,9+j)
        for r in range(5):
            if z>>r&1:edge(4+r,9+j)
    return adj

def type_sets():
    columns=[12,13,14,17,18,19]
    sets=[]
    for n in range(2,7):
        for zs in combinations(columns,n):
            un=0;inter=31
            for z in zs:un|=z;inter&=z
            if un==31 and inter==0:sets.append(zs)
    return sets

def main():
    sets=type_sets(); counts={'type_sets':len(sets),'graphs':0,'dominating':0,'two_turn':0}
    for us in sets:
        for vs in sets:
            counts['graphs']+=1;adj=graph(us,vs)
            if dominating_pairs(adj):counts['dominating']+=1;continue
            cert=two_turn(adj)
            if cert is None:
                raise ValueError(f'Missing direct short certificate: {us=} {vs=}')
            verify_two_turn_certificate(adj,cert);counts['two_turn']+=1
    print(json.dumps({'verdict':'PASS','counts':counts},sort_keys=True))

if __name__=='__main__':main()
