#!/usr/bin/env python3
"""Literal connected PSD forts; no forcing simulator.
Requires Python 3.10+ and networkx for the optional full atlas replay.
Run without options for gadget + rooted profile; --atlas for all 1252 graphs,
--sums for every rooted pair of connected atlas graphs of order 2..5.
"""
from collections import Counter
from itertools import product
import argparse

def bits(mask):
    while mask:
        b = mask & -mask
        yield b
        mask ^= b

def adjacency(n, edges):
    a = [0]*n
    for u,v in edges:
        assert 0 <= u < n and 0 <= v < n and u != v
        a[u] |= 1<<v
        a[v] |= 1<<u
    return a

def components(a, mask):
    while mask:
        seen = front = mask & -mask
        while front:
            b = front & -front
            front ^= b
            add = a[b.bit_length()-1] & mask & ~seen
            seen |= add
            front |= add
        yield seen
        mask ^= seen

def connected_forts(a):
    V=(1<<len(a))-1
    return [f for f in range(1,V+1)
            if next(components(a,f)) == f
            and all((a[b.bit_length()-1]&f).bit_count()!=1 for b in bits(V^f))]

def all_irred(a, forts):
    V=(1<<len(a))-1
    I=set()
    for s in range(V+1):
        private=0
        for f in forts:
            t=f&s
            if t and not(t&(t-1)): private |= t
        if private == s: I.add(s)
    return I

def maximal(sets, universe):
    return {s for s in sets if all((s|b) not in sets for b in bits(universe^s))}

def rooted(a, r):
    V=(1<<len(a))-1; b=1<<r
    forts=connected_forts(a)
    P={s for s in all_irred(a,forts) if not s&b}
    Q={s for s in P if all(any(f&s==c and not f&b for f in forts) for c in bits(s))}
    F={s for s in P if any(f&b and not f&s for f in forts)}
    families={'P':P,'Q':Q,'PF':P&F,'QF':Q&F}
    maxima={name:maximal(sets,V^b) for name,sets in families.items()}
    return P,Q,F,maxima

def profiles(a,r):
    P,Q,F,M=rooted(a,r)
    result={}
    for name,sets in M.items():
        d={}
        for s in sets:
            state=(int(s in Q),int(s in F))
            d[state]=min(d.get(state,len(a)+1),s.bit_count())
        result[name]=d
    return result

def gadget():
    edges=[(0,1),(0,2),(0,3),(0,4),(1,2),(1,6),(2,6),(3,4),(3,5),(4,5),(5,6)]
    a=adjacency(7,edges); forts=connected_forts(a)
    expected={'P':{(0,0):4},'Q':{(1,1):3},'PF':{(1,1):3,(0,1):2},'QF':{(1,1):3}}
    assert profiles(a,0)==expected
    I=all_irred(a,forts); M=maximal(I,127)
    assert len(M)==25 and {s.bit_count() for s in M}=={4}
    P,Q,F,R=rooted(a,0)
    assert 96 in R['PF'] and 96 not in Q
    assert [f for f in forts if f&1 and not f&96]==[31]
    print('gadget: 45 connected forts; 25 maximal sets, all size 4; rooted profile',expected)

def atlas():
    import networkx as nx
    stats=Counter()
    for G in nx.graph_atlas_g():
        if not G: continue
        n=len(G); V=(1<<n)-1; a=adjacency(n,G.edges()); delta=min(x.bit_count() for x in a)
        forts=connected_forts(a); I=all_irred(a,forts); M=maximal(I,V)
        stats.update(graphs=1,forts=len(forts),irred=len(I),maximal=len(M))
        assert min(s.bit_count() for s in M)>=delta
        for s in I:
            white=0
            for f in forts:
                if not f&s:white|=f
            if s.bit_count()<delta:
                assert any(s|b in I for b in bits(white))
                stats['small_extensions']+=1
            if s not in M:continue
            for c in components(a,white):
                nbr=0
                for b in bits(c):nbr|=a[b.bit_length()-1]
                r=(nbr&~c).bit_count()
                assert 2<=r<=s.bit_count()
                assert min(a[b.bit_length()-1].bit_count() for b in bits(c))<=r+1
                stats['residuals']+=1
    print('atlas:',dict(stats))

def glue(a,b,ra,rb):
    n=len(a); m=len(b)
    mapping=[ra if v==rb else n+v-(v>rb) for v in range(m)]
    e=[(i,x.bit_length()-1) for i in range(n) for x in bits(a[i]) if x.bit_length()-1>i]
    e += [(mapping[i],mapping[x.bit_length()-1]) for i in range(m) for x in bits(b[i]) if x.bit_length()-1>i]
    def emb(s):return sum(1<<mapping[x.bit_length()-1] for x in bits(s))
    return adjacency(n+m-1,e),emb

def sums():
    import networkx as nx
    gs=[adjacency(len(g),g.edges()) for g in nx.graph_atlas_g() if 2<=len(g)<=5 and nx.is_connected(g)]
    R=[[rooted(a,r) for r in range(len(a))] for a in gs]; stats=Counter()
    for i,a in enumerate(gs):
        for j,b in enumerate(gs[:i+1]):
            for ra,rb in product(range(len(a)),range(len(b))):
                ab,emb=glue(a,b,ra,rb); pa,qa,fa,ma=R[i][ra]; pb,qb,fb,mb=R[j][rb]
                M={s|emb(t)|(1<<ra) for s,t in product(ma['QF'],mb['QF'])}
                for s,t in product(pa,pb):
                    qs,fs,qt,ft=s in qa,s in fa,t in qb,t in fb
                    if not((qs or ft) and (qt or fs)) or (qs and fs and qt and ft):continue
                    fam_s=('P' if ft else 'Q')+('' if qt else 'F')
                    fam_t=('P' if fs else 'Q')+('' if qs else 'F')
                    if s in ma[fam_s] and t in mb[fam_t]:M.add(s|emb(t))
                I=all_irred(ab,connected_forts(ab)); expected=maximal(I,(1<<len(ab))-1)
                assert M==expected,(i,j,ra,rb,M^expected)
                stats['rooted_pairs']+=1;stats['maximal_sets']+=len(M)
    print('sums:',dict(stats))

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--atlas',action='store_true');parser.add_argument('--sums',action='store_true');args=parser.parse_args()
    gadget()
    if args.atlas:atlas()
    if args.sums:sums()
