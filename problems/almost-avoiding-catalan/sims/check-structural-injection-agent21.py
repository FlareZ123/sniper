#!/usr/bin/env python3
"""Finite signed-sequence bijection in structural-injection-agent21.md.
No permutation/class rank. Tokens carry arbitrary distinct (or repeated) payloads.
"""
from collections import Counter, defaultdict
from itertools import product
from math import comb
import argparse

# (number of compulsory Y, number of C words, number of B words).
R = [(3+i,1+j,1) for i,j in product(range(2),repeat=2)]
R += 2*[(4,2,2),(5,2,2)] + 2*[(4,3,1)]
R += [(5,2,3),(6,2,3)] + 2*[(5,3,2)] + [(4,3,2)]
S_base = [(3,1,2),(3,2,1),(4,3,1),(4,2,1),(4,2,1)]
S = [(d+k,a,b+(k>0)) for d,a,b in S_base for k in range(3)]
GRAMMARS = (R,S)
EMPTY = (None,)*3
WORDS = ((),)*3

def tag_degree_sign(side, tag):
    t, cs, bs = tag
    d,a,b = GRAMMARS[side][t]
    assert cs[:a] == (0,)*a and bs[:b] == (0,)*b
    k = sum(x!=0 for x in cs+bs)
    return d+k, (-1)**k

def tags(side):
    for t,(_,a,b) in enumerate(GRAMMARS[side]):
        for cs in product(range(2), repeat=3-a):
            for bs in product(range(3), repeat=3-b):
                yield t,(0,)*a+cs,(0,)*b+bs

def finite_matching():
    groups = defaultdict(lambda: {1:[], -1:[]})
    polys = [Counter(),Counter()]
    for side in range(2):
        for tag in tags(side):
            deg,sign = tag_degree_sign(side,tag)
            polys[side][deg] += sign
            groups[deg][sign*(-1)**side].append((side,tag))
    want={3:2,4:-4,5:-1,6:7,7:-9,8:4}
    assert [{k:v for k,v in p.items() if v} for p in polys] == [want,want]
    match={}
    for group in groups.values():
        assert len(group[1]) == len(group[-1])
        for a,b in zip(sorted(group[1]), sorted(group[-1])):
            match[a]=b;match[b]=a
    return match
MATCH=finite_matching()

def replace(seq,i,v):
    return seq[:i]+(v,)+seq[i+1:]

def toggle(prefix,word):
    """Cancel nonunit element of (1-L)*Seq(L), changing its sign."""
    if prefix is None:
        assert word
        return word[0],word[1:]
    return None,(prefix,)+word

def endpoint_edge(side,level,state):
    end,mid=(0,1) if side==0 else (5,4)
    if level==end:
        return mid,(state,EMPTY,EMPTY,WORDS,WORDS)
    obj,dc,db,qc,qb=state
    for i in range(3):
        if dc[i] is not None or qc[i]:
            p,w=toggle(dc[i],qc[i])
            return mid,(obj,replace(dc,i,p),db,replace(qc,i,w),qb)
    for i in range(3):
        if db[i] is not None or qb[i]:
            p,w=toggle(db[i],qb[i])
            return mid,(obj,dc,replace(db,i,p),qc,replace(qb,i,w))
    return end,obj

def polynomial_edge(side,level,state):
    mid,poly=(1,2) if side==0 else (4,3)
    if level==poly:return mid,state
    obj,dc,db,qc,qb=state
    t,ys,cs,bs=obj
    for i,w in enumerate(cs):
        if dc[i] is not None or w:
            p,w=toggle(dc[i],w)
            return mid,((t,ys,replace(cs,i,w),bs),replace(dc,i,p),db,qc,qb)
    for i,w in enumerate(bs):
        if db[i] is not None or w:
            p,w=toggle(db[i],w)
            return mid,((t,ys,cs,replace(bs,i,w)),dc,replace(db,i,p),qc,qb)
    return poly,state

def middle_edge(level,state):
    side=level-2
    (t,ys,cs,bs),dc,db,qc,qb=state
    assert not any(cs) and not any(bs)
    tag=(t,tuple(int(p is not None) for p in dc),tuple(p[0] if p is not None else 0 for p in db))
    payloads=ys+tuple(p for p in dc if p is not None)+tuple(p[1] for p in db if p is not None)
    side2,(t2,cs2,bs2)=MATCH[side,tag]
    d,a,b=GRAMMARS[side2][t2]
    it=iter(payloads[d:])
    dc2=tuple(next(it) if p else None for p in cs2)
    db2=tuple((p,next(it)) if p else None for p in bs2)
    assert next(it,None) is None
    return side2+2,((t2,payloads[:d],((),)*a,((),)*b),dc2,db2,qc,qb)

def walk(obj,side=0):
    level=0 if side==0 else 5
    edge=0 if side==0 else 4
    steps=0
    while True:
        assert edge in (level-1,level)
        if edge==0: level,state=endpoint_edge(0,level,obj)
        elif edge==1: level,state=polynomial_edge(0,level,obj)
        elif edge==2: level,state=middle_edge(level,obj)
        elif edge==3: level,state=polynomial_edge(1,level,obj)
        else: level,state=endpoint_edge(1,level,obj)
        obj=state;steps+=1
        if level in (0,5):
            assert level==(5 if side==0 else 0)
            return obj,steps
        edge=level if edge==level-1 else level-1

def compositions(n,k):
    if k==0:
        if n==0: yield ()
    else:
        for i in range(n+1):
            for rest in compositions(n-i,k-1):yield (i,)+rest

def objects(side,n):
    for t,(d,a,b) in enumerate(GRAMMARS[side]):
        if d>n:continue
        for sizes in compositions(n-d,a+b):
            for cols in product((1,2),repeat=sum(sizes[a:])):
                it=iter(range(d,n));col=iter(cols)
                cs=tuple(tuple(next(it) for _ in range(k)) for k in sizes[:a])
                bs=tuple(tuple((next(col),next(it)) for _ in range(k)) for k in sizes[a:])
                yield (t,tuple(range(d)),cs,bs)

def skeleton(obj):
    t,ys,cs,bs=obj
    return t,len(ys),tuple(map(len,cs)),tuple(tuple(c for c,_ in w) for w in bs)

def payloads(obj):
    _,ys,cs,bs=obj
    return ys+tuple(p for w in cs for p in w)+tuple(p for w in bs for _,p in w)

def main(max_tokens):
    tested=0;longest=0
    for n in range(max_tokens+1):
        expected={skeleton(o) for o in objects(1,n)}
        count=0
        for obj in objects(0,n):
            out,k=walk(obj,0)
            back,j=walk(out,1)
            assert back==obj and j==k and sorted(payloads(out))==list(range(n))
            expected.remove(skeleton(out));count+=1
            longest=max(longest,k)
        assert not expected
        print(n,count)
        tested+=count
    print('round trips',tested,'longest local matching path',longest)

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--max-tokens',type=int,default=10)
    main(parser.parse_args().max_tokens)
