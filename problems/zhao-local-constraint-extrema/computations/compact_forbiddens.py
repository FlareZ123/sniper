#!/usr/bin/env python3
"""Exact enumeration for compact cubic-necklace induced exclusions.
No external libraries, random search, graph-isomorphism heuristics, or hashes.
"""
from itertools import combinations
from functools import lru_cache
from collections import Counter, defaultdict

# graph represented by adjacency bitmasks, canonical integer adjacency code
# exact individualization/refinement, no hash collisions

def neighbors(mask):
    while mask:
        l=mask & -mask
        yield l.bit_length()-1
        mask ^= l

def encoding(a, order):
    z=0; k=0
    for j in range(1,len(a)):
        for i in range(j):
            z |= ((a[order[i]]>>order[j])&1)<<k
            k+=1
    return z

def refine(a, cells):
    while True:
        masks=[sum(1<<v for v in c) for c in cells]
        new=[]
        for c in cells:
            groups=defaultdict(list)
            for v in c:
                groups[tuple((a[v]&m).bit_count() for m in masks)].append(v)
            new.extend(tuple(groups[key]) for key in sorted(groups))
        if len(new)==len(cells): return tuple(new)
        cells=tuple(new)

@lru_cache(maxsize=500000)
def canon(a):
    n=len(a)
    cells=tuple(tuple(v for v in range(n) if a[v].bit_count()==d) for d in range(4))
    cells=tuple(c for c in cells if c)
    def rec(cells):
        cells=refine(a,cells)
        if len(cells)==n: return encoding(a,[c[0] for c in cells])
        idx=min((i for i,c in enumerate(cells) if len(c)>1),key=lambda i:len(cells[i]))
        c=cells[idx]
        return min(rec(cells[:idx]+((v,),tuple(w for w in c if w!=v))+cells[idx+1:]) for v in c)
    return n,rec(cells)

def decode(key):
    n,z=key; a=[0]*n;k=0
    for j in range(1,n):
        for i in range(j):
            if (z>>k)&1:a[i]|=1<<j;a[j]|=1<<i
            k+=1
    return tuple(a)

def induced(a,vs):
    vs=list(vs)
    return tuple(sum(1<<j for j,w in enumerate(vs) if (a[v]>>w)&1) for v in vs)

def connected(a):
    if not a:return False
    seen=1; frontier=1
    while frontier:
        nxt=0
        for i in neighbors(frontier):nxt|=a[i]
        frontier=nxt&~seen;seen|=frontier
    return seen==(1<<len(a))-1

# Infinite chain, indices 0..10 suffice for normalized min index zero, <=10 vertices.
block_edges=[(0,2),(0,3),(1,2),(1,3),(2,3),(0,4),(1,5),(4,5)]
N=66
LA=[0]*N
for k in range(11):
    for i,j in block_edges: LA[6*k+i]|=1<<(6*k+j);LA[6*k+j]|=1<<(6*k+i)
    if k+1<11: LA[6*k+5]|=1<<(6*(k+1)+4);LA[6*(k+1)+4]|=1<<(6*k+5)

allowed={};sets={1<<i for i in range(6)}
for n in range(1,11):
    allowed[n]={canon(induced(LA,neighbors(s))) for s in sets}
    print('allowed',n,len(sets),len(allowed[n]),flush=True)
    if n==10:break
    nextsets=set()
    for s in sets:
        ns=0
        for i in neighbors(s):ns|=LA[i]
        for v in neighbors(ns&~s):nextsets.add(s|(1<<v))
    sets=nextsets

forbid={}; alltested=set()
for n in range(2,11):
    absent=set()
    for key in allowed[n-1]:
        a=decode(key);available=[i for i in range(n-1) if a[i].bit_count()<3]
        for k in range(1,min(3,len(available))+1):
            for vs in combinations(available,k):
                b=list(a)+[sum(1<<i for i in vs)]
                for i in vs:b[i]|=1<<(n-1)
                b=tuple(b); c=canon(b)
                if c not in allowed[n]:absent.add(c)
    good=set()
    for c in absent:
        a=decode(c)
        for i in range(n):
            b=induced(a,(j for j in range(n) if j!=i))
            if connected(b) and canon(b) not in allowed[n-1]:break
        else:good.add(c)
    forbid[n]=good
    print('minimal forbidden',n,len(good),'absent candidates',len(absent),flush=True)

assert [len(allowed[i]) for i in range(1,11)]==[1,1,2,4,5,9,13,25,44,89]
assert sum(map(len,forbid.values()))==20
print('total',sum(map(len,forbid.values())))
for n,cs in forbid.items():
    for key in sorted(cs):
        a=decode(key);print(n,key[1],','.join(str(i)+'-'+str(j) for i in range(n) for j in neighbors(a[i]) if j>i))


def second_layers(res, low=1):
    if not any(res):
        yield ()
        return
    for m in range(low,8):
        if all(res[j] >= ((m>>j)&1) for j in range(3)):
            for tail in second_layers(tuple(res[j]-((m>>j)&1) for j in range(3)),m):
                yield (m,)+tail

def layer_edges(caps):
    n=len(caps); pairs=list(combinations(range(n),2)); rem=list(caps); edges=[]
    def go(t):
        if t==len(pairs):
            yield tuple(edges); return
        i,j=pairs[t]
        yield from go(t+1)
        if rem[i]>0 and rem[j]>0:
            rem[i]-=1; rem[j]-=1;edges.append((i,j))
            yield from go(t+1)
            edges.pop();rem[i]+=1;rem[j]+=1
    yield from go(0)

bad=set();good=set();raw=0
for e in range(8):
    p=tuple((i,j) for k,(i,j) in enumerate(combinations(range(3),2)) if e>>k&1)
    res=tuple(2-sum(j in edge for edge in p) for j in range(3))
    for layer in second_layers(res):
        for le in layer_edges([3-m.bit_count() for m in layer]):
            n=4+len(layer); a=[0]*n
            def edge(i,j): a[i]|=1<<j;a[j]|=1<<i
            for i in range(1,4):edge(0,i)
            for i,j in p:edge(i+1,j+1)
            for i,m in enumerate(layer):
                for j in neighbors(m):edge(j+1,i+4)
            for i,j in le:edge(i+4,j+4)
            key=canon(tuple(a));raw+=1
            (good if key in allowed[n] else bad).add(key)
assert (raw,len(good),len(bad))==(2616,3,188)
print('balls',raw,len(good),len(bad),Counter(n for n,_ in bad),flush=True)
F=sorted(set.union(*forbid.values()))
index={key:i for i,key in enumerate(F)}
cover=Counter();examples={}
for key in sorted(bad):
    a=decode(key);n=len(a);mask=0
    for s in range(1,1<<n):
        if s.bit_count()<4:continue
        b=induced(a,neighbors(s))
        if connected(b):
            x=index.get(canon(b))
            if x is not None:mask|=1<<x
    assert mask,key
    cover[mask]+=1;examples[mask]=key
print('cover masks',len(cover),flush=True)
minimal_masks=sorted(m for m in cover if not any(m!=t and m&t==t for t in cover))
mandatory=sum(m for m in minimal_masks if m.bit_count()==1)
print('minimal masks',len(minimal_masks), 'mandatory',mandatory.bit_count(),[F[i] for i in neighbors(mandatory)])
print('constraints',[[F[i] for i in neighbors(m)] for m in minimal_masks])
for j in range(21):
    opts=[]
    for select in combinations(range(len(F)),j):
        m=sum(1<<i for i in select)
        if all(m&c for c in minimal_masks):opts.append(m)
    if opts:
        assert j==10 and len(opts)==1
        assert [F[i] for i in neighbors(opts[0])]==[(4,30),(4,63),(5,880),(6,3440),(6,14240),(6,20257),(7,255492),(7,389888),(7,449024),(9,18145624064)]
        print('min cover size',j,'count',len(opts));
        for m in opts[:30]:print([F[i] for i in neighbors(m)])
        break
# smallest maximum order sufficient
for n in range(4,11):
    m=sum(1<<i for i,k in enumerate(F) if k[0]<=n)
    if all(m&c for c in minimal_masks):
        assert n==9
        print('min max order',n);break
    print('order',n,'not cover',sum(cover[c] for c in cover if not m&c))
