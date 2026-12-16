#!/usr/bin/env python3
"""Exact standard-library certificate for a three-cell EP-equivalent pair."""
from collections import Counter
from itertools import permutations, product

A = ((0,1),(0,4),(1,2),(1,4),(2,5),(2,7),(3,6),(3,7),(4,5),(4,7),(5,6),(5,7),(6,7))
B = ((0,1),(0,4),(0,7),(1,4),(2,6),(2,7),(3,4),(3,5),(3,6),(3,7),(4,7),(5,6),(5,7))
CA = (13,66,176) # {0,2,3}, {1,6}, {4,5,7}
CB = (38,65,152) # {1,2,5}, {0,6}, {3,4,7}


def adjacency(edges,n):
    adj=[0]*n
    for a,b in edges:
        adj[a]|=1<<b;adj[b]|=1<<a
    return adj


def partitions(n):
    blocks=[]
    def go(i):
        if i==n:
            yield tuple(blocks);return
        for j in range(len(blocks)):
            blocks[j]|=1<<i
            yield from go(i+1)
            blocks[j]^=1<<i
        blocks.append(1<<i)
        yield from go(i+1)
        blocks.pop()
    yield from go(0)


def profile(edges,n,cells=()):
    adj=adjacency(edges,n)
    ee=[0]*(1<<n)
    for mask in range(1,1<<n):
        l=mask&-mask;u=l.bit_length()-1
        ee[mask]=ee[mask^l]+(adj[u]&(mask^l)).bit_count()
    attributes=[(s.bit_count(),ee[s])+tuple((s&c).bit_count() for c in cells) for s in range(1<<n)]
    return Counter(tuple(sorted(attributes[b] for b in p)) for p in partitions(n))


def prime(edges,n):
    adj=adjacency(edges,n);U=(1<<n)-1
    for M in range(1,U):
        if M.bit_count()>1 and all(adj[v]&M in (0,M) for v in range(n) if not (M>>v)&1):
            return False
    return True


def connected(adj,mask):
    if not mask:return True
    seen=mask&-mask
    while True:
        reach=seen
        for v in range(len(adj)):
            if (seen>>v)&1: reach|=adj[v]&mask
        if reach==seen:return seen==mask
        seen=reach


def biconnected(edges,n):
    adj=adjacency(edges,n);U=(1<<n)-1
    return connected(adj,U) and all(connected(adj,U^(1<<v)) for v in range(n))


def isomorphic(E,F,n):
    a,b=adjacency(E,n),adjacency(F,n)
    da,db=[x.bit_count() for x in a],[x.bit_count() for x in b]
    if sorted(da)!=sorted(db):return False
    deg=sorted(set(da));groups=[[i for i in range(n) if da[i]==d] for d in deg]
    choices=[list(permutations(i for i in range(n) if db[i]==d)) for d in deg]
    for parts in product(*choices):
        p={i:j for X,Y in zip(groups,parts) for i,j in zip(X,Y)}
        if all((b[p[i]]>>p[j])&1 for i,j in E):return True
    return False


def rooted(edges,cells):return edges+tuple((8,v) for v in range(8) if cells[1]>>v&1)


def main():
    for cells in (CA,CB):
        assert sum(cells)==255 and (cells[0]|cells[1]|cells[2])==255
        assert [x.bit_count() for x in cells]==[3,2,3]
    p,q=profile(A,8,CA),profile(B,8,CB)
    assert p==q and sum(p.values())==4140
    assert len(p)==len(q)
    print('three-cell exact equality:',len(p),'terms,',sum(p.values()),'partitions')
    assert not isomorphic(A,B,8)
    for e,c in ((A,CA),(B,CB)):
        adj=adjacency(e,8)
        assert prime(e,8) and biconnected(e,8)
        assert all(x&(~c[1]&255) for x in adj)
        assert all(adj[v].bit_count()==3 for v in range(8) if c[1]>>v&1)
        assert connected(adj,255^c[1])
        assert max(x.bit_count() for x in adj)==5
        f=rooted(e,c)
        assert prime(f,9) and biconnected(f,9)
        assert max(x.bit_count() for x in adjacency(f,9))==5
    f,g=rooted(A,CA),rooted(B,CB)
    assert profile(f,9,(256,))==profile(g,9,(256,))
    print('rooted equality, prime/biconnected, max degree 5 verified; root deletion distinguishes cores')
    print('PASS')


if __name__=='__main__': main()
