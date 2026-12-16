#!/usr/bin/env python3
"""Literal closure checks for the graph-incidence uniformization theorem.
No external libraries. Tests are diagnostics, not premises of the proof.
"""
from itertools import combinations
from random import Random

def masks(n):
    return range(1 << n)

def close(seed, edges):
    while True:
        old = seed
        for e in edges:
            u = e & ~seed
            if u and not u & (u - 1):
                seed |= u
        if seed == old:
            return seed

def graph(m):
    # Small simple bridgeless prototypes, all nodes deg 3 except m terminal
    # nodes of deg 2. Large-girth construction is established analytically.
    if m == 1:
        e = [(a,b) for a,b in combinations(range(4),2) if (a,b)!=(0,1)]
        return 5, e+[(0,4),(1,4)], [4]
    if m == 2:
        return 4, [(a,b) for a,b in combinations(range(4),2) if (a,b)!=(0,1)], [0,1]
    return m, [(i,(i+1)%m) for i in range(m)], list(range(m))

def component_split(v, edges, terminals, seeded):
    p = list(range(v))
    def root(a):
        while p[a] != a:
            a = p[a]
        return a
    for i,(a,b) in enumerate(edges):
        if seeded >> i & 1:
            continue
        x,y = root(a),root(b)
        if x == y:
            return None
        p[x] = y
    parts = {}
    for i,x in enumerate(terminals):
        parts[root(x)] = parts.get(root(x),0) | 1<<i
    return tuple(parts.values())

def local_edges(v, edges, terminals):
    m = len(terminals)
    arr = [0]*v
    for i,(a,b) in enumerate(edges):
        arr[a] |= 1<<(m+i)
        arr[b] |= 1<<(m+i)
    for i,a in enumerate(terminals):
        arr[a] |= 1<<i
    assert all(x.bit_count()==3 for x in arr)
    assert all((a&b).bit_count()<=1 for a,b in combinations(arr,2))
    return arr

def test_local():
    count=0
    for m in range(1,10):
        v,es,ts=graph(m)
        arr=local_edges(v,es,ts)
        full=(1<<(m+len(es)))-1
        cost=len(es)-v+1
        for q in masks(len(es)):
            parts=component_split(v,es,ts,q)
            if parts is not None:
                assert q.bit_count()>=cost
            for s in masks(m):
                real=close(s|(q<<m),arr)
                if parts is None:
                    assert real!=full
                else:
                    projected=close(s,parts)
                    assert (real&((1<<m)-1))==projected
                    assert (real==full)==(projected==(1<<m)-1)
                count+=1
    return count

def transform(n, edges):
    out=[]; gadgets=[]; off=n; shift=0
    for edge in edges:
        members=[i for i in range(n) if edge>>i&1]
        v,es,ts=graph(len(members)); cost=len(es)-v+1
        arr=[0]*v
        for i,(a,b) in enumerate(es):
            arr[a] |= 1<<(off+i); arr[b] |= 1<<(off+i)
        for a,b in zip(ts,members):
            arr[a] |= 1<<b
        out.extend(arr); gadgets.append((off,v,es,ts,members,cost))
        off+=len(es); shift+=cost
    assert all(e.bit_count()==3 for e in out)
    assert all((a&b).bit_count()<=1 for a,b in combinations(out,2))
    return off,out,gadgets,shift

def min_family(n, edges):
    full=(1<<n)-1
    for k in range(n+1):
        seeds=[]
        for c in combinations(range(n),k):
            s=sum(1<<i for i in c)
            if close(s,edges)==full: seeds.append(s)
        if seeds:return k,seeds
    raise AssertionError('no minimum')

def union(xs):
    z=0
    for x in xs:z|=x
    return z

def test_global():
    cases=0;families=0;forced=0
    # All hypergraphs on three vertices with edges >=2, and all four-vertex
    # cases of up to two edges of size >=2; plus 3-vertex singleton cases.
    examples=[]
    for n in (2,3,4):
        es=[i for i in range(1,1<<n) if i.bit_count()>=2]
        cap=len(es) if n<=3 else 2
        for k in range(1,cap+1):
            examples.extend((n,e) for e in combinations(es,k))
    examples.extend((3,(1,e)) for e in range(2,8))
    for n,edges in examples:
        N,H,gs,C=transform(n,edges)
        k,ss=min_family(n,edges); kk,tt=min_family(N,H)
        assert kk==k+C
        oldmask=(1<<n)-1
        assert union(tt)==(union(ss)|( ((1<<N)-1)^oldmask ))
        # Every original subset prescribed in a minimum seed occurs iff
        # some original minimum seed contains it, even with multiple gadgets.
        for s in masks(n):
            assert any(t&s==s for t in ss)==any(t&s==s for t in tt)
            forced+=1
        # Each minimum transformed seed has the local forest condition and
        # its projected original seeds extend to a minimum original seed.
        for t in tt:
            assert any(s&(t&oldmask)==(t&oldmask) for s in ss)
            for off,v,es,ts,mem,cost in gs:
                q=(t>>off)&((1<<len(es))-1)
                assert component_split(v,es,ts,q) is not None
                assert q.bit_count()>=cost
        cases+=1;families+=len(tt)
    return cases,families,forced

if __name__=='__main__':
    print('local literal seed configurations:',test_local(),flush=True)
    c,f,p=test_global()
    print('global instances:',c,'minimum seed realizations:',f,'prescribed original subsets:',p,'PASS')
