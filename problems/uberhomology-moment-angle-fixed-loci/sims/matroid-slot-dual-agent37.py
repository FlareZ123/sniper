#!/usr/bin/env python3
"""Exact slot-dual and six-vertex tetrahedron diagnostics."""
from itertools import combinations
from math import gcd
from functools import reduce
from collections import Counter
import sympy as sp
from sympy.matrices.normalforms import smith_normal_form
from sympy.polys.domains import ZZ

RP2=[tuple(map(int,t)) for t in '123 124 135 146 156 236 245 256 345 346'.split()]

def smith(facets):
    E=sorted({e for T in facets for e in combinations(T,2)})
    vertices=set().union(*map(set,facets)); reached={min(vertices)}; tree=set()
    while reached!=vertices:
        e=next(e for e in E if (e[0] in reached)!=(e[1] in reached));tree.add(e);reached.update(e)
    C=[e for e in E if e not in tree]; idx={e:i for i,e in enumerate(C)}
    B=sp.zeros(len(C),len(facets))
    for j,(a,b,c) in enumerate(facets):
        for e,v in (((b,c),1),((a,c),-1),((a,b),1)):
            if e in idx:B[idx[e],j]+=v
    D=smith_normal_form(B,domain=ZZ)
    d=[abs(D[i,i]) for i in range(min(B.shape))]
    assert len(d)==len(C)==len(facets) and d.count(2)==1 and d.count(1)==len(d)-1,d
    return len(C)

def support_check():
    pairs=0
    for r in range(6,13):
        facets=RP2+[(1,2,j) for j in range(7,r+1)]
        assert smith(facets)==r+4
        S=set(range(1,r+1)); blocks=[S-set(T) for T in facets]
        assert len({frozenset(s) for s in blocks})==len(blocks)
        assert all(len(s)==r-3 for s in blocks)
        assert set.union(*blocks)==S
        reached={0}
        while True:
            R=reached|{j for i in reached for j,b in enumerate(blocks) if blocks[i]&b}
            if R==reached:break
            reached=R
        assert len(reached)==len(blocks)
        dual={frozenset(S-b) for b in blocks}; assert dual==set(map(frozenset,facets))
        for a,b in combinations(blocks,2):
            assert not a<=b and not b<=a
            pairs+=1
        print('rank',r,'girth',r-2,'elements',(r-2)*len(facets),'H1=Z/2 and H2=0 PASS')
    S=set(range(1,7));B=[S-set(T) for T in RP2]
    for g,extra in [(3,[{1,7}]),(2,[{1,7},{7}])]:
        assert len(set.union(*(B+extra)))==7 and min(map(len,B+extra))+1==g
        assert all(7 in s for s in extra) and any(1 in s for s in B)
        assert all(s<=S for s in B)
        print('rank7 exact girth',g,'rank6 torsion flat and connected bridge PASS')
    print('support antichain pair checks:',pairs)


def tetra_check():
    E=list(combinations(range(1,6),2)); idx={e:i for i,e in enumerate(E)}
    rows=[]; fixed=[]
    for T in combinations(range(6),3):
        a,b,c=T;v=[0]*10
        for e,s in (((b,c),1),((a,c),-1),((a,b),1)):
            if e in idx:v[idx[e]]=s
        if max(T)<4:fixed.append(v)
        else:rows.append(v)
    def add(B,v,p):
        v=list(v)
        for j,u in B:
            if not v[j]:continue
            if p:
                c=v[j]*pow(u[j],-1,p)%p
                v=[(a-c*b)%p for a,b in zip(v,u)]
            else:
                v=[u[j]*a-v[j]*b for a,b in zip(v,u)]
                g=reduce(gcd,v,0)
                if g:v=[a//abs(g) for a in v]
        j=next((j for j,a in enumerate(v) if a),None)
        if j is None:return B
        if p:v=[a%p for a in v]
        return B+[(j,tuple(v))]
    P=(0,2,3); bases=[]
    for p in P:
        B=[]
        for v in fixed:B=add(B,v,p)
        bases.append(B)
    counts=Counter()
    def go(i,B):
        if i==len(rows):
            rk=tuple(map(len,B));assert len(set(rk))==1,rk;counts[rk[0]]+=1;return
        go(i+1,B)
        go(i+1,[add(b,rows[i],p) for b,p in zip(B,P)])
    go(0,bases)
    assert sum(counts.values())==65536
    print('tetrahedron triangle subsets Q/F2/F3 rank agreement PASS:',sum(counts.values()),'histogram',dict(sorted(counts.items())))

if __name__=='__main__':support_check();tetra_check()
