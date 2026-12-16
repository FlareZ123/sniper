#!/usr/bin/env python3
"""Exact compressed three-guard game on I_m join a fixed oriented graph B.
For m>=4 clip at three (exact game) or two (relaxed game).
"""
from itertools import combinations,combinations_with_replacement,product
from collections import Counter

def solve(b,arcs,capacity,*,small=False,certificate=False):
    # ids 0,...,b-1 for B; b+t for A type t (t's 1 bits are A->B)
    types=tuple(b+t for t,c in enumerate(capacity) if c)
    vs=tuple(range(b))+types
    out={v:[] for v in vs}
    for i,j in arcs:out[i].append(j)
    for a in types:
        t=a-b
        for j in range(b):
            if t>>j&1:out[a].append(j)
            else:out[j].append(a)
    def cap(v):return 1 if v<b else capacity[v-b]
    def admissible(s):
        n=Counter(s)
        if not small and sum(v>=b for v in s)==3:return False
        if any(c>cap(v) for v,c in n.items()):return False
        return all(n[v]==cap(v) or any(v in out[u] for u in s) for v in vs)
    states=[s for s in combinations_with_replacement(vs,3) if admissible(s)]
    idx={s:i for i,s in enumerate(states)}
    # Each response records the possible final multisets for one unoccupied vertex/type attack.
    responses=[]
    for s in states:
        n=Counter(s)
        att=[v for v in vs if n[v]<cap(v)]
        row={v:0 for v in att}
        for dest in product(*[[u]+out[u] for u in s]):
            target=tuple(sorted(dest))
            j=idx.get(target)
            if j is None:continue
            # B vertex attacked iff in target. An unused A clone attacked iff some B guard enters its type.
            for v in att:
                if (v<b and v in target) or (v>=b and any(u<b and w==v for u,w in zip(s,dest))):
                    row[v]|=1<<j
        responses.append(row)
    alive=(1<<len(states))-1
    ranks={};rounds=0
    while True:
        remove=0
        for i,row in enumerate(responses):
            if alive>>i&1:
                for v,rs in row.items():
                    if not rs&alive:
                        remove|=1<<i
                        ranks[i]=(rounds,v)
                        break
        if not remove:break
        alive^=remove;rounds+=1
    if certificate:
        for i,(r,v) in ranks.items():
            assert all(j in ranks and ranks[j][0]<r for j in range(len(states)) if responses[i][v]>>j&1)
    return [s for i,s in enumerate(states) if alive>>i&1],len(states),rounds


def all_k1k2(limit=3):
    b=3;arcs=[(0,1)];ncase=nstate=0;depth=Counter();win=[];maxstate=0
    for counts in product(range(limit+1),repeat=6):
        # Strong orientation has neither all-in nor all-out type in A.
        if sum(counts)<4 and limit not in counts:continue
        capacity=(0,)+counts+(0,)
        w,n,r=solve(b,arcs,capacity,certificate=True)
        ncase+=1;nstate+=n;depth[r]+=1;maxstate=max(maxstate,n)
        if w:win.append((capacity,w))
    print('cases',ncase,'states',nstate,'max states',maxstate,'depths',sorted(depth.items()),'winning cases',len(win),flush=True)
    for item in win[:10]:print(item,flush=True)
    return win

if __name__=='__main__':
    assert not all_k1k2(2)
    assert not all_k1k2(3)
