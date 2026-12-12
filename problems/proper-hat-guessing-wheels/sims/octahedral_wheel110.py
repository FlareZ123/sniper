#!/usr/bin/env python3
"""Literal fixed-pairing construction: rim budget 1, hub budget 2, palette 15.
Only standard library. The source seven-site template is PathSevenAgent19.lean.
The 34-block schedule is checked, not assumed from the search solver.
"""
from itertools import combinations,product
from collections import Counter
from functools import lru_cache
from math import comb
Q=tuple(range(15));C=tuple(range(12));PAIRS=tuple((2*i,2*i+1) if i<7 else (14,) for i in range(8))
SCHEDULE=(((2,3,5),(4,6,7),(0,1)),((1,5,7),(2,3,6),(0,4)),((1,3,7),(2,4,6),(0,5)),((1,2,7),(3,4,5),(0,6)),((0,4,7),(2,5,6),(1,3)),((0,2,6),(3,5,7),(1,4)),((0,3,6),(2,4,7),(1,5)),((0,4,6),(2,3,7),(1,5)),((0,2,5),(3,4,7),(1,6)),((0,3,4),(2,5,7),(1,6)),((0,5,6),(1,4,7),(2,3)),((0,3,7),(1,5,6),(2,4)),((0,1,4),(3,6,7),(2,5)),((0,1,3),(4,5,7),(2,6)),((0,4,5),(1,3,6),(2,7)),((0,1,2),(5,6,7),(3,4)),((0,1,5),(2,6,7),(3,4)),((0,6,7),(1,2,4),(3,5)),((0,1,6),(2,4,5),(3,7)),((0,2,3),(1,6,7),(4,5)),((0,5,7),(1,2,3),(4,6)),((0,3,5),(1,2,6),(4,7)),((0,1,7),(2,3,4),(5,6)),((0,2,7),(1,3,4),(5,6)),((0,2,4),(1,3,5),(6,7)),((0,2),(1,3),(4,6),(5,7)),((0,3),(1,7),(2,6),(4,5)),((0,7),(1,4),(2,5),(3,6)),((1,2,5),(0,4),(3,6)),((1,4,5),(0,6),(2,3)),((1,4,6),(0,2),(3,5)),((3,4,6),(0,5),(1,2)),((3,5,6),(0,1),(2,4)),((4,5,6),(0,3),(1,2)))
# Each occurrence of a two-pair component doubles a different ordinary pair.
# Triples of pair vertices are all single selections, including singleton 14.
blocks=[];seen=Counter()
for row in SCHEDULE:
    block=[]
    for X in row:
        slots=[]
        if len(X)==3:slots=[PAIRS[x] for x in X]
        else:
            y=[x for x in X if x!=7][seen[X]]
            seen[X]+=1
            for x in X:slots.extend([(c,) for c in PAIRS[x]] if x==y else [PAIRS[x]])
        assert len(slots)==3
        block.append(tuple(slots))
    blocks.append(tuple(block))
blocks=tuple(blocks)

def missing_sets(slots):return [tuple(sorted(H)) for H in product(*slots)]
@lru_cache(None)
def coding(slots):
    # Singleton slots are fixed absent; pair slots reserve one code.
    # Every other colour gets its own code.
    active={x for S in slots for x in S};groups=[S for S in slots if len(S)==2]+[(x,) for x in Q if x not in active]
    assert len(groups)==12
    enc={x:c for c,G in enumerate(groups) for x in G}
    reserve={enc[S[0]]:j for j,S in enumerate(slots) if len(S)==2}
    owner={x:j for j,S in enumerate(slots) for x in S}
    return groups,enc,reserve,owner

def allocate(slots,targets):
    assert len(targets)<=3 and len(set(targets))==len(targets)
    _,_,reserve,_=coding(slots);out=[None]*3;rest=[]
    for c in targets:
        if c in reserve:out[reserve[c]]=c
        else:rest.append(c)
    it=iter(rest)
    for j in range(3):
        if out[j] is None:out[j]=next(it,None)
    assert set(targets)=={c for c in out if c is not None}
    return out

def lift(slots,h,targets):
    groups,enc,reserve,owner=coding(slots);c=allocate(slots,targets)[owner[h]]
    if c is None:return None
    G=groups[c]
    if len(G)==2:assert h in G;return G[1] if h==G[0] else G[0]
    return G[0]

L0=(3814,3548,3001,1907,3694,3533,2971,1847,1774,3293,2491,887)
L1=(3854,3853,251,247,4064,4048,191,127,3824,3568,2831,1807)
L2=(3852,3852,243,243,4032,4032,63,63,3312,3312,783,783)
R0=(3546,3813,1913,2998,3757,3422,2967,1899,2797,1502,2487,1659)
R1=(3854,253,251,3847,239,4048,4016,127,3599,3568,3056,1807)
R2=(3846,249,249,3846,111,3984,3984,111,1551,2544,2544,1551)
def mem(R,c,a):return (R[c]>>a)&1

def template(i,a,b):
    if i==0:return tuple(x for x in C if x!=b and not mem(L0,b,x))
    if i==6:return tuple(x for x in C if x!=a and not mem(R0,a,x))
    if i==3:return tuple(x for x in C if mem(L2,x,a) and mem(R2,x,b))
    X,Y=((L0,L1) if i==1 else (L1,L2) if i==2 else (R1,R2) if i==4 else (R0,R1))
    if i>=4:a,b=b,a
    return tuple(x for x in C if x!=b and mem(X,x,a) and not mem(Y,b,x))

def rule(block,site,h,a,b):
    # The ignored endpoint observation is not used. None means no guess.
    for slots in blocks[block]:
        groups,enc,reserve,owner=coding(slots)
        if h not in owner:continue
        if site==0:a=None
        if site==6:b=None
        # No compatible missing triple with this h and view: arbitrary miss.
        if any(x is not None and x not in enc for x in (a,b)):return None
        if any(h==x for x in (a,b)):return None
        # If both members of a different single pair appear, the view is
        # incompatible with every missing triple of this component.
        if a is not None and b is not None and a!=b and enc[a]==enc[b]:return None
        T=template(site,enc[a] if a is not None else None,enc[b] if b is not None else None)
        v=lift(slots,h,T)
        return v if v not in (h,a,b) else None
    return None

def wheel_rim(m,i,h,a,b):
    assert m>=238 and 0<=i<m
    if i>=238:return None
    return rule(i//7,i%7,h,a,b)

def wheel_hub(rim):
    m=len(rim);assert m>=238
    bad=[h for h in Q if h not in rim and all(wheel_rim(m,i,h,rim[(i-1)%m],rim[(i+1)%m])!=rim[i] for i in range(m))]
    assert len(bad)<=2
    return tuple(bad)

def verify():
    assert len(blocks)==34
    cover={};occ=Counter();components=0
    for b,row in enumerate(blocks):
        flat=[x for slots in row for S in slots for x in S];assert len(flat)==len(set(flat))
        for slots in row:
            components+=1
            active={x for S in slots for x in S};occ.update(active)
            groups,enc,reserve,owner=coding(slots)
            for H in missing_sets(slots):
                assert H not in cover;cover[H]=(b,slots)
                D=[x for x in Q if x not in H];assert set(enc[x] for x in D)==set(C) and len({enc[x] for x in D})==len(D)
                for r in range(4):
                    for targets in combinations(C,r):
                        want={x for x in D if enc[x] in targets};got={lift(slots,h,targets) for h in H}-{None};assert want==got
    assert set(cover)==set(combinations(Q,3));assert all(occ[x]==34 for x in range(14)) and occ[14]==28
    n=0
    for i in range(7):
        for a,b in product([None] if i==0 else C,[None] if i==6 else C):
            T=template(i,a,b);assert len(T)<=3 and len(set(T))==len(T);n+=1
    # Verify the template bridge by every locally missed transition. This
    # avoids billions of words: the relation implications are sufficient.
    for R in (L0,R0):
        for a,b in product(C,repeat=2):
            if a!=b and not mem(R,b,a):assert a in (template(0,None,b) if R==L0 else template(6,b,None))
    for i,X,Y in [(1,L0,L1),(2,L1,L2),(5,R0,R1),(4,R1,R2)]:
        for a,b,c in product(C,repeat=3):
            if a!=b and b!=c and mem(X,b,a) and not mem(Y,c,b):assert b in (template(i,a,c) if i<3 else template(i,c,a))
    for b,c,d in product(C,repeat=3):
        if b!=c and c!=d and mem(L2,c,b) and mem(R2,c,d):assert c in template(3,b,d)
    # Directly check actual per-view transport on every candidate missing set.
    views=0
    for H,(j,slots) in cover.items():
        _,enc,_,_=coding(slots);D=[x for x in Q if x not in H]
        for i in range(7):
            for a,b in product([None] if i==0 else D,[None] if i==6 else D):
                T=template(i,enc[a] if a is not None else None,enc[b] if b is not None else None)
                want={x for x in D if x not in (a,b) and enc[x] in T};got={rule(j,i,h,a,b) for h in H}-{None};assert want==got;views+=1
    print('PASS blocks',len(blocks),'components',components,'missing triples',len(cover),'allocations',len(cover)*sum(comb(12,r) for r in range(4)),'template views',n,'literal transported views',views,'occupancy',dict(sorted(occ.items())))

if __name__=='__main__':verify()
