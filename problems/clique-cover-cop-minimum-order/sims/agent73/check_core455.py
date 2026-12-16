"""Finite check of the remaining all-core 4,5,5 normal form."""
from itertools import combinations,combinations_with_replacement
from collections import Counter
import json,time
from check_core_small import dominating_pairs
from check_core12_plus2 import two_turn,verify_two_turn_certificate

def graph(columns):
    xy=[(0,0),(0,0),(0,1),(1,0),(1,1)]
    n=14;adj=[1<<i for i in range(n)]
    for group in (range(4),range(4,9),range(9,14)):
        mask=sum(1<<i for i in group)
        for i in group:adj[i]|=mask
    def edge(a,b):adj[a]|=1<<b;adj[b]|=1<<a
    for r,(x,y) in enumerate(xy):edge(x,4+r);edge(2+y,4+r)
    for j,z in enumerate(columns):
        for i in ((0,1) if j<2 else (2,3)):edge(i,9+j)
        for r in range(5):
            if z>>r&1:edge(4+r,9+j)
    return adj

def run():
    xy=[(0,0),(0,0),(0,1),(1,0),(1,1)];full=31
    ok=[]
    for z in range(32):
        if all({(row[c],(z>>r)&1) for r,row in enumerate(xy)}=={(0,0),(0,1),(1,0),(1,1)} for c in range(2)):ok.append(z)
    counts=Counter();examples=[]
    for z in ok:
        if z>full^z:continue
        for ys in combinations_with_replacement(ok,3):
            counts['templates']+=1
            if (ys[0]&ys[1]&ys[2]) or (ys[0]|ys[1]|ys[2])!=full:continue
            cols=(z,full^z)+ys;adj=graph(cols)
            counts['admissible']+=1
            if dominating_pairs(adj):counts['dominating_pair']+=1;continue
            cert=two_turn(adj)
            verify_two_turn_certificate(adj,cert)
            counts['two_turn']+=1
    return {'allowed_columns':ok,'counts':dict(counts),'examples':examples}

if __name__=='__main__':print(json.dumps(run(),sort_keys=True))
