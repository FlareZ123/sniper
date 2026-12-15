"""Sharp common-boundary Hodge-isospectral 3-balls. Standard library only.
Usage: python check_common_boundary_agent148.py balls9.txt facet9.tsv
The first input comes from spheres9_agent148.cpp; second from facet_census65.cpp 9 9.
"""
from collections import Counter
from itertools import combinations as C, permutations, product
import sys
from hodge8_agent148 import combined, bits
from geometry8_agent148 import boundary, degree_signature, graded, det, facets

A=facets('1234 0126 0236 0146 1246 2346 0456 0567 0458 0578')
B=facets('1234 0126 0236 0146 1246 2346 0467 4567 0478 4578')
P=[(-1,-2,-5),(3,-4,-3),(2,-5,-3),(1,-5,-2),(3,4,0),(0,5,0),(-5,-1,-1),(-5,2,-2),(0,5,-1)]

def boundary_iso(a,b):
    if degree_signature(a)!=degree_signature(b):return False
    def blocks(F):
        d=Counter(v for e in {e for f in F for e in C(f,2)} for v in e)
        return [tuple(sorted(v for v,x in d.items() if x==k)) for k in sorted(set(d.values()))]
    aa,bb=blocks(a),blocks(b);src=sum(aa,())
    for pp in product(*(permutations(x) for x in bb)):
        m=dict(zip(src,sum(pp,())))
        if {tuple(sorted(m[v] for v in f)) for f in a}==b:return True
    return False

def witness():
    Ds={t:det(P,t) for t in C(range(9),4)}
    assert len(Ds)==126 and min(map(abs,Ds.values()))==2
    h=set()
    for f in C(range(9),3):
        vals=[det(P,(*f,v)) for v in range(9) if v not in f]
        if min(vals)>0 or max(vals)<0:h.add(f)
    assert h==boundary(A)==boundary(B)==set(facets('012 014 023 036 048 067 078 123 134 346 456 458 567 578'))
    assert set().union(*map(set,h))==set(range(9))
    cir=[]
    for U in C(range(9),5):
        z=[(-1)**i*Ds[U[:i]+U[i+1:]] for i in range(5)]
        assert min(z)<0<max(z)
        cir.append((frozenset(v for v,x in zip(U,z) if x>0),frozenset(v for v,x in zip(U,z) if x<0)))
    vol=sum(abs(det(P,(*f,0))) for f in h if 0 not in f)
    assert vol==574
    for ts in (A,B):
        assert sum(abs(Ds[t]) for t in ts)==vol
        for a,b in C(map(frozenset,ts),2):
            assert not any((p<=a and q<=b) or (q<=a and p<=b) for p,q in cir)
    assert graded(A)==graded(B) and graded(A)[0]==(9,25,27,10)
    ds=[sorted(Counter(v for t in T for v in t).values()) for T in (A,B)]
    assert ds==[[2,2,3,4,4,5,6,7,7],[2,2,3,4,4,5,5,7,8]]
    a,b=set(A)-set(B),set(B)-set(A)
    assert len(a)==len(b)==4 and boundary(a)==boundary(b)
    assert set.intersection(*map(set,a))=={0,5} and set.intersection(*map(set,b))=={4,7}
    assert set.union(*map(set,a))==set.union(*map(set,b))=={0,4,5,6,7,8}
    assert {tuple(sorted(set(t)-{0,5})) for t in a}=={(4,6),(6,7),(7,8),(4,8)}
    assert {tuple(sorted(set(t)-{4,7})) for t in b}=={(0,6),(5,6),(5,8),(0,8)}
    print('PASS: identical generic convex nine-point set, all extreme; equal signed Gram spectra; nonisomorphic; single 4-4 flip',flush=True)

def lower(ballpath,facetpath):
    small=[];large=[]
    for line in open(ballpath):
        n,*ts=map(int,line.split())
        if len(ts)<=9:small.append(tuple(bits(t) for t in ts))
    for line in open(facetpath):
        n,t,*ts=map(int,line.split());assert n>=9 and t==len(ts)<=9
        large.append(tuple(bits(t) for t in ts))
    assert len(small)==780 and Counter(map(len,small))=={1:1,2:1,3:2,4:6,5:17,6:43,7:99,8:211,9:400}
    assert len(large)==12339 and Counter(map(len,large))=={6:24,7:221,8:1589,9:10505}
    g=combined(small+large)
    assert len(g)==15 and all(len(h)==2 for h in g)
    assert all(not boundary_iso(boundary(a),boundary(b)) for a,b in g)
    print('PASS: 13119 necessary candidates through nine tetrahedra, 15 combined spectral collisions, zero isomorphic-boundary pairs',flush=True)

if __name__=='__main__':
    witness()
    if len(sys.argv)==3:lower(*sys.argv[1:])
