#!/usr/bin/env python3
"""Exact density-only strictness demonstrations for joint pattern recovery."""
from itertools import combinations
from functools import reduce
from operator import or_
q=7;W=127;r=10

def maximal(ms):
    out=[]
    for m in sorted(set(ms),key=lambda x:(-x.bit_count(),x)):
        if not any(m&n==m for n in out):out.append(m)
    return tuple(sorted(out))

def data(A,B):
    D=[sum(1<<i for i in C)for k in range(B+1)for C in combinations(range(len(A)),k)]
    sw=[s for s in range(1,W)if all(not(s>>i&1)or s>>j&1 for i,j in A)]
    cut={s:sum(1<<k for k,(i,j)in enumerate(A)if not(s>>i&1)and s>>j&1)for s in sw}
    opts={}
    for s in sw:
        if cut[s].bit_count()<=B:continue
        masks=[sum(1<<k for k,(i,j)in enumerate(A)if cut[s]>>k&1 and x!=i and x!=j)for x in range(q)]
        z=[sum(1<<k for k,d in enumerate(D)if d&g==g)if g.bit_count()<=B else 0 for g in masks]
        if not any(z):continue
        opts[s]={0:reduce(or_,z,0),**{1<<i:b for i,b in enumerate(z)if b}}
    return D,sw,opts

def patterns(state,sw,opts):
    u,v,p=state
    for L in range(128):
        if not 0<=u-L.bit_count()<=3:continue
        for R in range(128):
            if R.bit_count()!=v or (L&R).bit_count()!=p:continue
            if any(u-(s&L).bit_count()+(s&R).bit_count()>9 for s in sw):continue
            yield L,R,[d.get((s&~L)|((W^s)&~R),0)for s,d in opts.items()]

def pair_bound(bs):
    best=len(bs)
    for v in (bs,bs[::-1]):
        gs=[]
        for b in v:
            for g in gs:
                if all(not(b&c)for c in g):g.append(b);break
            else:gs.append([b])
        best=min(best,len(gs))
    return best

def triple_demo():
    A=((0,1),(0,3),(0,6),(1,2),(1,5),(3,5),(3,6),(4,6));D,sw,opts=data(A,4)
    old=pair=joint=0;n=0
    for L,R,bits in patterns((8,6,6),sw,opts):
        n+=1;bs=[b for b in bits if b]
        old=max(old,len(bs));pair=max(pair,pair_bound(bs))
        joint=max(joint,max(sum(bool(b>>i&1)for b in bs)for i in range(len(D))))
    print('TRIPLE',len(D),len(sw),len(opts),n,old,pair,joint)
    assert (len(D),len(sw),len(opts),n,old,pair,joint)==(163,21,5,14,5,5,4)

def population_demo():
    A=((0,1),(0,2),(0,4),(0,5),(1,5),(2,3),(2,4),(2,5),(2,6),(4,5),(4,6),(5,6))
    D,sw,opts=data(A,3);F=list(opts);full=(1<<len(F))-1
    states=((5,4,3),(1,6,1),(4,3,1),(6,3,2),(6,3,3))
    masks=[maximal(sum(1<<j for j,b in enumerate(bs)if b)for L,R,bs in patterns(z,sw,opts))for z in states]
    assert F==[72,96,98,104,112,114,120,122,124,126]
    assert masks==[(516,777,961,1008),(1,2),(48,336),(1008,),(1008,)]
    H=[sum(1<<j for j,s in enumerate(F)if s.bit_count()==k)for k in range(1,7)]
    H=[h for h in H if h]+[full]
    assert all(sum(max((m&h).bit_count()for m in ms)for ms in masks)>=h.bit_count()for h in H)
    assert reduce(or_,(m for ms in masks for m in ms),0)==full
    poss=(0,)
    for ms in masks:poss=maximal(a|b for a in poss for b in ms)
    assert max(x.bit_count()for x in poss)==9 and full not in poss
    assert sum(max((m&15).bit_count()for m in ms)for ms in masks)==3
    print('POPULATION',len(D),len(sw),len(F),'rank capacities pass, each switch individually possible, exact maximum union',max(x.bit_count()for x in poss),'of',len(F))
    print('maximal masks',masks)
if __name__=='__main__':
    triple_demo();population_demo()
