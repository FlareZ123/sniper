#!/usr/bin/env python3
"""Orbit-local alternating-path sibling/tuft bijection (Agent 61).
Pure Python construction. Optional atlas regression requires networkx.
No enumeration of all graphs is used by biject(); only local subsets and
canonical labelling of a given decorated graph.
A state is (adjacency bitmask rows, vertex colours); 0=structural,
1=attached positive leaf, 2=attached negative leaf.
"""
from functools import lru_cache
from itertools import permutations, product
from collections import defaultdict

U,P,N=0,1,2

def graph(n, edges):
    a=[0]*n
    for u,v in edges:
        assert 0<=u<n and 0<=v<n and u!=v
        a[u]|=1<<v; a[v]|=1<<u
    return tuple(a)

def neighbors(a,v):
    return [i for i in range(len(a)) if (a[v]>>i)&1]

def parity(seq):
    return sum(x>y for i,x in enumerate(seq) for y in seq[i+1:])%2

@lru_cache(maxsize=200000)
def canon(a,c):
    """Canonical graph/colour key; whether every stabilizer acts evenly on N.
    Equitable colour refinement is only a speedup. Exhaustive permutations
    within the final cells make the labelling exact.
    """
    n=len(a); assert len(c)==n
    buckets=defaultdict(list)
    for i in range(n): buckets[(c[i],a[i].bit_count())].append(i)
    cells=[tuple(buckets[k]) for k in sorted(buckets)]
    while True:
        masks=[sum(1<<v for v in cell) for cell in cells]
        new=[]
        for cell in cells:
            b=defaultdict(list)
            for i in cell: b[tuple((a[i]&m).bit_count() for m in masks)].append(i)
            new.extend(tuple(b[k]) for k in sorted(b))
        if len(new)==len(cells):break
        cells=new
    best=None; parities=set()
    for choices in product(*(permutations(cell) for cell in cells)):
        order=tuple(v for block in choices for v in block)
        idx={old:new for new,old in enumerate(order)}
        key=(tuple(sum(1<<idx[w] for w in neighbors(a,v)) for v in order),
             tuple(c[v] for v in order))
        if best is None or key<best:
            best=key; parities={parity([v for v in order if c[v]==N])}
        elif key==best:
            parities.add(parity([v for v in order if c[v]==N]))
    return best,len(parities)==1

def normalized(a,c):
    st,ok=canon(tuple(a),tuple(c))
    assert ok
    return st

def leaf_groups(a):
    groups=defaultdict(list)
    for v,row in enumerate(a):
        if row.bit_count()==1: groups[row.bit_length()-1].append(v)
    return dict(groups)

def stats(a):
    groups=defaultdict(int)
    for v,row in enumerate(a): groups[row|(1<<v)]+=1
    return max(groups.values(),default=1)-1,max(map(len,leaf_groups(a).values()),default=0)

def sign(st):
    return st[1].count(N)%2

def actual_state(a):
    return normalized(a,tuple(P if r.bit_count()==1 else U for r in a))

def induced(a,vertices):
    vertices=list(vertices);idx={v:i for i,v in enumerate(vertices)}
    return tuple(sum(1<<idx[w] for w in neighbors(a,v) if w in idx) for v in vertices)

def quotient(a,vertices):
    """True-twin quotient of induced graph, with classes as original labels."""
    vertices=list(vertices); mask=sum(1<<v for v in vertices)
    cl=defaultdict(list)
    for v in vertices:cl[(a[v]|(1<<v))&mask].append(v)
    classes=list(cl.values()); reps=[vs[0] for vs in classes]
    return induced(a,reps),classes

@lru_cache(maxsize=50000)
def reduction(a):
    """Canonical terminal graph of leaf/twin deletions (n>=1)."""
    while len(a)>1:
        leaves=[i for i,r in enumerate(a) if r.bit_count()==1]
        if leaves:
            a=induced(a,[v for v in range(len(a)) if v!=leaves[0]])
            continue
        b,_=quotient(a,range(len(a)))
        if len(b)==len(a):break
        a=b
    return canon(a,(U,)*len(a))[0][0]


def matching(active, make):
    """All admissible orbit states of subsets of active indices. The exterior
    algebra lemma guarantees a perfect matching using single-toggle edges.
    The lexicographically ordered augmenting-path algorithm depends only on
    the canonical orbit graph, not on the input labelling.
    """
    size=len(active); assert size>0
    keys=[]
    for mask in range(1<<size):
        keys.append(make({active[i] for i in range(size) if mask>>i&1}))
    adj=defaultdict(set)
    for m,x in enumerate(keys):
        if x is None:continue
        adj[x]
        for i in range(size):
            y=keys[m^(1<<i)]
            if y is not None:
                assert sign(x)!=sign(y)
                adj[x].add(y)
    left=sorted(x for x in adj if sign(x)==0)
    right=sorted(x for x in adj if sign(x)==1)
    assert len(left)==len(right), (len(left),len(right))
    mates={}
    def augment(x,seen):
        for y in sorted(adj[x]):
            if y in seen:continue
            seen.add(y)
            if y not in mates or augment(mates[y],seen):
                mates[y]=x
                return True
        return False
    for x in left:assert augment(x,set()), 'orbit matching failed'
    result=dict(mates)
    result.update({x:y for y,x in mates.items()})
    assert len(result)==len(adj)
    return result

def valid_canon(a,c):
    x,ok=canon(a,tuple(c))
    return x if ok else None

@lru_cache(maxsize=100000)
def I1(st,t):
    """Cancel structural vs negative leaves, keeping positive counts fixed."""
    a,c=st; groups=leaf_groups(a)
    p={v:sum(c[w]==P for w in ls) for v,ls in groups.items()}
    assert all(0<=pv<=t for pv in p.values())
    active=tuple(v for v,ls in groups.items() if len(ls)>p[v])
    if not active:return st
    def make(selected):
        col=[U]*len(a)
        for v,ls in groups.items():
            for w in ls[:p[v]]:col[w]=P
            if v in selected:col[ls[p[v]]]=N
        return valid_canon(a,col)
    return matching(active,make)[st]

@lru_cache(maxsize=100000)
def I2(st,t):
    """Cancel positive vs negative attachment at fixed total attachments."""
    a,c=st
    groups={v:tuple(w for w in ls if c[w]!=U) for v,ls in leaf_groups(a).items()}
    groups={v:ls for v,ls in groups.items() if ls}
    assert all(len(ls)<=t+1 for ls in groups.values())
    active=tuple(v for v,ls in groups.items() if len(ls)<=t)
    forced={v for v,ls in groups.items() if len(ls)==t+1}
    if not active:return st
    def make(selected):
        col=[U]*len(a); neg=forced|selected
        for v,ls in groups.items():
            for w in ls:col[w]=P
            if v in neg:col[ls[0]]=N
        return valid_canon(a,col)
    return matching(active,make)[st]


def ghost_data(st,t):
    """Recover B, weights, ghost positions from I2-fixed A state."""
    a,c=st; retained=[v for v in range(len(a)) if c[v]==U]
    b,classes=quotient(a,retained)
    groups=leaf_groups(a)
    weights=[]; ghosts=set()
    for j,vs in enumerate(classes):
        count=0; total=len(vs)
        for v in vs:
            attached=[w for w in groups.get(v,[]) if c[w]!=U]
            if attached:
                assert len(attached)==t+1 and sum(c[w]==N for w in attached)==1
                count+=1;total+=len(attached)
        assert count<=1
        if count:ghosts.add(j)
        weights.append(total)
    assert sum(weights)==len(a)
    return b,tuple(weights),ghosts


def from_ghost(b,weights,ghosts,s,t):
    """Expand a weighted ghost skeleton, return canonical A or None."""
    roots=[];groot={};col=[];edges=[]
    for j,w in enumerate(weights):
        g=int(j in ghosts);a=w-(t+2)*g
        assert 0<=a<=s+1 and a+g>0
        vs=list(range(len(col),len(col)+a+g));roots.append(vs)
        col.extend([U]*(a+g))
        if g:groot[j]=vs[-1]
        edges.extend((x,y) for i,x in enumerate(vs) for y in vs[i+1:])
    for j,row in enumerate(b):
        for k in neighbors(b,j):
            if j<k:edges.extend((u,v) for u in roots[j] for v in roots[k])
    for j in sorted(groot):
        v=groot[j]
        for c in [P]*t+[N]:
            edges.append((v,len(col)));col.append(c)
    assert len(col)==sum(weights)
    return valid_canon(graph(len(col),edges),col)

@lru_cache(maxsize=100000)
def I3(st,s,t):
    """Cancel overlapping bare and ghost weights, keeping B and weights."""
    b,weights,ghosts=ghost_data(st,t)
    active=tuple(j for j,w in enumerate(weights) if t+2<=w<=s+1)
    if not active:return st
    forced={j for j,w in enumerate(weights) if w>s+1}
    return matching(active,lambda sel:from_ghost(b,weights,forced|sel,s,t))[st]


def cross(st,s,t):
    b,w,g=ghost_data(st,t)
    assert all((1<=x<=min(s,t)+1 if j not in g else max(s,t)+2<=x<=s+t+3)
               for j,x in enumerate(w))
    out=from_ghost(b,w,g,t,s)
    assert out is not None
    return out


def bounds(pair,side,i,j):
    s,t=pair;s-=i;t-=j
    return (s,t) if side==0 else (t,s)

def J(pair,node):
    side,i,j,st=node;s,t=bounds(pair,side,i,j)
    out=I2(st,t)
    if out!=st:return side,i,j,out
    out=I3(st,s,t)
    if out!=st:return side,i,j,out
    return 1-side,i,j,cross(st,s,t)

def I(pair,node):
    side,i,j,st=node;s,t=bounds(pair,side,i,j)
    out=I1(st,t)
    if out!=st:return side,i,j,out
    ss,tt=stats(st[0]);v,w=(ss,tt) if side==0 else (tt,ss)
    if v<pair[0]:return side,1-i,j,st
    if w<pair[1]:return side,i,1-j,st
    assert i==j==0 and (v,w)==pair
    return node

def global_sign(node):
    side,i,j,st=node
    return (side+i+j+sign(st))%2


def biject(a, audit=False, trace=False):
    """Construct the involutive graph map. Input is a connected simple graph.
    Output is an unlabelled canonical adjacency tuple; stats swapped, same n.
    """
    a=canon(tuple(a),(U,)*len(a))[0][0]
    s,t=stats(a)
    if len(a)<=2 or s==t:return (a,0) if trace else a
    pair=tuple(sorted((s,t)));side=int((s,t)!=pair)
    node=(side,0,0,actual_state(a));start=node;steps=0
    assert I(pair,node)==node
    core=reduction(a) if audit else None
    seen={node} if audit else None
    while True:
        nxt=J(pair,node);steps+=1
        assert global_sign(node)!=global_sign(nxt)
        if audit:
            assert J(pair,nxt)==node
            assert reduction(nxt[3][0])==core
        end=I(pair,nxt)
        if end==nxt:
            assert nxt[0]!=side and nxt[1]==nxt[2]==0
            out=canon(nxt[3][0],(U,)*len(a))[0][0]
            assert stats(out)==(t,s)
            return (out,steps) if trace else out
        assert global_sign(end)!=global_sign(nxt)
        if audit:
            assert I(pair,end)==nxt and reduction(end[3][0])==core
            assert end not in seen;seen.add(end)
        node=end


@lru_cache(maxsize=50000)
def naive_swap(a):
    """The optional literal tag-swap on its valid domain (n>=3).
    Return None if the swapped decoration violates the source conditions.
    """
    n=len(a)
    if n<3:return None
    lg=leaf_groups(a)
    leaves={w for ls in lg.values() for w in ls}
    cls=defaultdict(list)
    for v in range(n):
        if v not in leaves:cls[a[v]|(1<<v)].append(v)
    classes=list(cls.values()); h=induced(a,[vs[0] for vs in classes])
    tags=[]
    for vs in classes:
        if len(vs)>1:
            assert all(v not in lg for v in vs)
            tags.append(('T',len(vs)-1)) # new tag
        else:
            k=len(lg.get(vs[0],[]));tags.append(('S',k) if k else ('U',0))
    for v,r in enumerate(h):
        kind,k=tags[v]
        if r==0 and kind!='U' and k==1:return None
        if r.bit_count()==1 and kind=='U' and tags[r.bit_length()-1][0]!='S':return None
        for w in range(v):
            if (r|(1<<v))==(h[w]|(1<<w)) and kind!='T' and tags[w][0]!='T':return None
    roots=[];edges=[];size=0
    for kind,k in tags:
        m=k+1 if kind=='S' else 1
        roots.append(list(range(size,size+m)));size+=m
        vs=roots[-1];edges.extend((u,v) for i,u in enumerate(vs) for v in vs[i+1:])
    for j,row in enumerate(h):
        for k in neighbors(h,j):
            if j<k:edges.extend((u,v) for u in roots[j] for v in roots[k])
    for j,(kind,k) in enumerate(tags):
        if kind=='T':
            for _ in range(k):edges.append((roots[j][0],size));size+=1
    assert size==n
    return canon(graph(size,edges),(U,)*n)[0][0]


def biject_extended(a,audit=False):
    """Also agree with the source's optional valid literal tag-swap rule."""
    a=canon(tuple(a),(U,)*len(a))[0][0]
    t=naive_swap(a)
    if t is not None:
        if audit:assert naive_swap(t)==a
        return t
    b=biject(a,audit=audit)
    seen={a} if audit else None
    while True:
        t=naive_swap(b)
        if t is None:return b
        if audit:
            assert t not in seen;seen.add(t)
            assert naive_swap(t)==b
        b=biject(t,audit=audit)


def atlas_test(max_n=7):
    import networkx as nx
    from time import monotonic
    count=defaultdict(int);extended_count=0;longest=(0,None,None);start=monotonic()
    for G in nx.graph_atlas_g():
        n=len(G)
        if not n or n>max_n or not nx.is_connected(G):continue
        a=canon(graph(n,G.edges()),(U,)*n)[0][0]
        b,steps=biject(a,audit=True,trace=True)
        assert biject(b,audit=True)==a
        assert reduction(a)==reduction(b)
        assert stats(b)==stats(a)[::-1]
        d=biject_extended(a,audit=True)
        assert biject_extended(d,audit=True)==a
        assert stats(d)==stats(a)[::-1] and reduction(d)==reduction(a)
        if naive_swap(a) is not None:
            assert d==naive_swap(a);extended_count+=1
        count[n]+=1
        if steps>longest[0]:longest=(steps,a,b)
    print('PASS connected atlas counts:',dict(sorted(count.items())))
    print('Valid literal tag-swaps honoured:',extended_count)
    print('Longest alternating path (J-edges):',longest)
    print('Seconds:',round(monotonic()-start,3))

if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--atlas',type=int,default=7)
    args=p.parse_args();atlas_test(args.atlas)
