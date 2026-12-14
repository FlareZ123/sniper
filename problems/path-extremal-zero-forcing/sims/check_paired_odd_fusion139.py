#!/usr/bin/env python3
"""Exact checks for odd-factor matching-component extension."""
from itertools import product
from random import Random
from check_odd_fusion139 import P,C,mul,add,scale,ge,prod,independent,rotate,patterns

def weighted_pair(a,b):
    # (C_a + ((b+1)/(2b)) (P_a-C_a))*C_b >= C_{a+b}
    # Use cleared integer coefficients.
    x=add(scale(C(a),b-1),scale(P(a),b+1))
    return ge(mul(x,C(b)),scale(C(a+b),2*b))

def sample_graph(lengths,pairs,seed):
    rng=Random(seed);off=0;cycles=[]
    for n in lengths: cycles.append(list(range(off,off+n)));off+=n
    n=off;odds=[i for i,c in enumerate(cycles) if len(c)%2];evens=[i for i,c in enumerate(cycles) if len(c)%2==0]
    adj=[set() for _ in range(n)];mate={}
    for c in cycles:
        for x,y in zip(c,c[1:]+c[:1]):adj[x].add(y);adj[y].add(x)
    def join(x,y):
        assert y not in adj[x] and x not in mate and y not in mate
        mate[x]=y;mate[y]=x;adj[x].add(y);adj[y].add(x)
    for i,j in pairs: join(rng.choice(cycles[i]),rng.choice(cycles[j]))
    # Match some remaining vertices of each odd cycle by chords.
    for i in odds:
        left=[v for v in cycles[i] if v not in mate];rng.shuffle(left)
        for x,y in zip(left[::2],left[1::2]):
            if y not in adj[x] and rng.randrange(3)==0:join(x,y)
    ov=[v for i in odds for v in cycles[i] if v not in mate]
    ev=[v for i in evens for v in cycles[i]]
    assert len(ov)<=len(ev)
    for _ in range(1000):
        rng.shuffle(ev);rest=ev[len(ov):]
        if all(y not in adj[x] for x,y in zip(rest[::2],rest[1::2])):break
    else: raise AssertionError('matching failed')
    for x,y in zip(ov,ev):join(x,y)
    for x,y in zip(rest[::2],rest[1::2]):join(x,y)
    assert all(len(a)==3 for a in adj)
    # For each fixed even-core selection, enumerate exactly all selections on
    # each single odd cycle or isolated paired component that are stalled by
    # the specified factor+matching rule (each pair endpoint's mate is white).
    pairmap={i:j for a,b in pairs for i,j in ((a,b),(b,a))}
    components=[(i,) if i not in pairmap else (i,pairmap[i])
                for i in odds if i not in pairmap or i<pairmap[i]]
    core_choices=[[m for m in range(1<<len(cycles[i])) if independent(len(cycles[i]),m)] for i in evens]
    local_choices={i:[s for s in range(1<<len(cycles[i])) if
                       (s&rotate(len(cycles[i]),s)).bit_count()<=1] for i in odds}
    total=[0]
    for masks in product(*core_choices):
        X={v for i,m in zip(evens,masks) for j,v in enumerate(cycles[i]) if m>>j&1}
        local=[]
        for ids in components:
            count=[0]*(sum(len(cycles[i]) for i in ids)+1)
            for pat in product(*(local_choices[i] for i in ids)):
                S={v for i,m in zip(ids,pat) for j,v in enumerate(cycles[i]) if m>>j&1}
                valid=True
                for i in ids:
                    c=cycles[i]
                    for v,w in zip(c,c[1:]+c[:1]):
                        if v in S and w in S and (mate[v] in X|S or mate[w] in X|S):valid=False
                if valid:count[len(S)]+=1
            local.append(count)
        total=add(total,[0]*len(X)+prod(local))
    assert ge(total,C(n)),(lengths,pairs,seed,total,C(n))
    return 1

if __name__=='__main__':
    k=0
    for a,b in product(range(3,102,2),repeat=2):
        assert weighted_pair(a,b),(a,b);k+=1
    print('weighted ordered odd-pair inequalities:',k)
    k=0
    for ls,pairs in [((3,3,4),((0,1),)),((5,3,6),((0,1),)),((5,5,8),((0,1),)),
                      ((3,3,3,3,8),((0,1),(2,3))),((3,3,3,3,10),((0,1),)),
                      ((3,3,5,5,6,6),((0,1),(2,3))),((3,3,3,3,3,3,6,6),((0,1),(2,3),(4,5)))]:
        for seed in range(5):k+=sample_graph(ls,pairs,seed)
    print('explicit matching-component enumerations:',k)
