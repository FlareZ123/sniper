#!/usr/bin/env python3
"""Independent F2 atlas/constructed-witness tests; analytic upper bounds elsewhere."""
from functools import lru_cache
from itertools import combinations
from math import comb, prod
import networkx as nx

def rank2(cols):
    pivots = {}
    for c in cols:
        while c:
            j = c.bit_length()-1
            if j in pivots:
                c ^= pivots[j]
            else:
                pivots[j] = c
                break
    return len(pivots)

def bettis(H):
    """Reduced Betti vector b[k] = dim H~_{k-1} Ind(H), F2."""
    H = nx.convert_node_labels_to_integers(H)
    n = len(H)
    adj = [sum(1<<j for j in H[i]) for i in range(n)]
    faces = [[0]] + [[] for _ in range(n)]
    independent = [False] * (1<<n)
    independent[0] = True
    for mask in range(1,1<<n):
        bit = mask & -mask
        i = bit.bit_length()-1
        tail = mask ^ bit
        if independent[tail] and not (adj[i]&tail):
            independent[mask] = True
            faces[mask.bit_count()].append(mask)
    ranks = [0] * (n+2)
    for k in range(1,n+1):
        pos = {mask:i for i,mask in enumerate(faces[k-1])}
        cols = []
        for mask in faces[k]:
            c = 0
            tail = mask
            while tail:
                bit = tail & -tail
                c |= 1<<pos[mask^bit]
                tail ^= bit
            cols.append(c)
        ranks[k] = rank2(cols)
    return [len(faces[k])-ranks[k]-ranks[k+1] for k in range(n+1)]

@lru_cache(None)
def joint(k,n,q):
    if k==0:
        return 1
    return max((d*joint(k-1,n-d-1,q-comb(d+1,2))
                for d in range(1,n) if comb(d+1,2)<=q), default=0)

@lru_cache(None)
def surplus(k,n,s):
    if k==0:
        return 1
    return max((d*surplus(k-1,n-d-1,s-comb(d,2))
                for d in range(1,n) if comb(d,2)<=s),default=0)

def balanced_budget(k,s,choose):
    if not k:
        return []
    a=1
    while k*choose(a+1)<=s:
        a+=1
    b=(s-k*choose(a))//(choose(a+1)-choose(a))
    assert 0<=b<k
    return [a]*(k-b)+[a+1]*b

def dense_formula(k,s):
    return prod(balanced_budget(k-1,s,lambda d:comb(d,2)))

def dense_witness(n,k,s):
    ds=balanced_budget(k-1,s,lambda d:comb(d,2))
    L=n-sum(d+1 for d in ds)-1
    H=nx.disjoint_union_all([nx.complete_graph(d+1) for d in ds]+[nx.star_graph(L)])
    extra=n-k+s-H.number_of_edges()
    start=n-L
    filler=list(combinations(range(start+1,n),2))
    assert 0<=extra<=len(filler)
    H.add_edges_from(filler[:extra])
    assert len(H)==n and H.number_of_edges()==n-k+s
    return H

@lru_cache(None)
def total_surplus(n,E):
    if E<0:
        return 0
    return max([1]+[d*total_surplus(n-d-1,E-(d*d-1))
                    for d in range(2,n) if d*d-1<=E])

def atlas_tests():
    atlas=list(nx.graph_atlas_g())
    maxima={}
    bcount=0
    for H in atlas:
        n=len(H);q=H.number_of_edges();bs=bettis(H)
        E=2*q-n
        assert sum(bs)<=total_surplus(n,E), (H,bs)
        for k,b in enumerate(bs):
            if k==0: continue
            assert b<=joint(k,n,q), (n,q,k,b)
            if b:
                assert n>=2*k and q-n+k>=0
                assert b<=surplus(k,n,q-n+k)
            s=q-n+k
            if s>=0 and n>=2*s+2*k:
                assert b<=dense_formula(k,s), (n,q,k,b)
                key=(n,q,k)
                maxima[key]=max(maxima.get(key,0),b)
            bcount+=1
    for (n,q,k),m in maxima.items():
        assert m==dense_formula(k,q-n+k),(n,q,k,m)
    print(f'atlas: {len(atlas)} graphs, {bcount} degree checks, {len(maxima)} exact dense layers')

def verify_joint_formula():
    count=0
    for n in range(2,31):
      for k in range(1,n//2+1):
        for q in range(k,min(comb(n,2),150)+1):
          ds=balanced_budget(k,q,lambda d:comb(d+1,2))
          S=min(sum(ds),n-k)
          a,b=divmod(S,k)
          val=a**(k-b)*(a+1)**b
          assert val==joint(k,n,q),(n,k,q,val,joint(k,n,q))
          count+=1
    print(f'joint closed formula: {count} integer DP checks')

def witness_tests():
    checks=0
    for n in range(2,15):
        for k in range(1,n//2+1):
            for s in range((n-2*k)//2+1):
                H=dense_witness(n,k,s)
                bs=bettis(H)
                assert bs[k]==dense_formula(k,s),(n,k,s,bs)
                checks+=1
    print(f'dense witnesses: {checks} direct F2 calculations')

def check_total_hull():
    assert 5**5<4**6
    assert 2**8>3**3
    assert 3**15>2**22
    assert 4**4>3**5
    print('piecewise-linear entropy hull: exact integer comparisons passed')


def stability_tests():
    rigid=tight=conn=0
    for H in nx.graph_atlas_g():
        n=len(H);q=H.number_of_edges()
        bs=bettis(H)
        comps=[H.subgraph(c) for c in nx.connected_components(H)]
        def clique(C):
            return C.number_of_edges()==comb(len(C),2)
        def star(C):
            return len(C)>=2 and C.number_of_edges()==len(C)-1 and max(dict(C.degree()).values())==len(C)-1
        for k,b in enumerate(bs):
            if k==0 or not b:
                continue
            if joint(k,n,q-1)<b:
                assert len(comps)==k and all(clique(C) for C in comps),(H,k,b)
                rigid+=1
            s=q-n+k
            if s>=0 and n>=2*s+2*k:
                v=dense_formula(k,s)
                if b==v and (s==0 or dense_formula(k,s-1)<v):
                    assert len(comps)==k and all(clique(C) or star(C) for C in comps),(H,k,b)
                    tight+=1
                if k>=2 and len(comps)==1:
                    assert s>=k-1
                    assert b<=dense_formula(k,s-k//2),(H,k,b)
                    conn+=1
    print(f'atlas: {rigid} rank-minimal rigidity, {tight} tight-layer rigidity, {conn} nonzero connected-window cases')

if __name__=='__main__':
    atlas_tests();verify_joint_formula();witness_tests();check_total_hull();stability_tests()
