"""Complete common-boundary spectral classification at ten tetrahedra.
Uses a necessary-candidate superset, then proves every survivor a ball by shelling.
Usage: python check_common_boundary10_agent148.py balls9.txt facet10.tsv
"""
from collections import Counter,defaultdict
from itertools import combinations as C, permutations,product
from functools import lru_cache
import contextlib,io,sys
from hodge8_agent148 import combined,bits
from geometry8_agent148 import boundary,degree_signature,graded,facets,det,groupkey
from check_common_boundary_agent148 import boundary_iso,A,B,witness

G=[
 [facets('1234 0135 1345 0246 2346 0156 0256 2356 1456 3456'),facets('0135 1235 0345 0246 1246 0346 1256 2356 1456 3456')],
 [facets('0158 2346 0578 2367 3467 1568 2378 3478 4678 5678'),facets('0158 2367 3467 0568 2348 1578 2378 3478 4678 5678')],
 [facets('1357 2467 0178 2458 4568 1378 2478 3578 4678 5678'),facets('2456 0178 1378 1357 2458 4568 2478 3578 4678 5678')]
]
P=[(2,1,0),(2,-1,0),(-2,2,3),(1,-2,1),(-2,0,0),(-1,-3,-1),(-2,1,-2),(1,3,-2),(1,0,3)]
X=G[2][0]
Y=facets('0157 0158 0578 1358 2458 2467 2478 4568 4678 5678')

def relabel(ts,m):return {tuple(sorted(m[v] for v in t)) for t in ts}

def shelling(ts):
    n=len(ts)
    @lru_cache(None)
    def go(mask):
        if mask.bit_count()==1:return [next(i for i in range(n) if mask>>i&1)]
        for i in range(n):
            if not mask>>i&1:continue
            s=set(ts[i]);inter={frozenset(s&set(ts[j])) for j in range(n) if j!=i and mask>>j&1}
            maximal={f for f in inter if not any(f<g for g in inter)}
            if not 1<=len(maximal)<=3 or any(len(f)!=3 for f in maximal):continue
            h=go(mask^(1<<i))
            if h is not None:return h+[i]
    h=go((1<<n)-1);assert h is not None
    # Independently check attachments are full proper unions of exposed triangles.
    old=[]
    for i in h:
        t=set(ts[i]);inter={frozenset(t&set(u)) for u in old}
        mx={f for f in inter if not any(f<g for g in inter)}
        if old:
            assert 1<=len(mx)<=3 and all(len(f)==3 for f in mx)
            assert all(tuple(sorted(f)) in boundary(old) for f in mx)
        old.append(ts[i])
    return h

def geometry_second():
    D={t:det(P,t) for t in C(range(9),4)};assert min(map(abs,D.values()))==2
    h={f for f in C(range(9),3) if len({det(P,(*f,v))>0 for v in range(9) if v not in f})==1}
    assert h==boundary(X)==boundary(Y) and len(h)==14 and set().union(*map(set,h))==set(range(9))
    cs=[]
    for U in C(range(9),5):
        z=[(-1)**i*D[U[:i]+U[i+1:]] for i in range(5)]
        cs.append(({v for v,x in zip(U,z) if x>0},{v for v,x in zip(U,z) if x<0}))
    vol=sum(abs(det(P,(*f,0))) for f in h if 0 not in f);assert vol==256
    for ts in (X,Y):
        assert sum(abs(D[t]) for t in ts)==vol
        assert not any((p<=a and q<=b) or(q<=a and p<=b) for a,b in C(map(set,ts),2) for p,q in cs)
    assert graded(X)==graded(Y) and graded(X)[0]==(9,25,27,10)
    assert relabel(G[2][1],{0:3,3:0,4:4,6:6,1:1,2:2,5:7,8:8,7:5})==set(Y)
    assert sorted(Counter(v for t in X for v in t).values())!=sorted(Counter(v for t in Y for v in t).values())
    print('PASS second generic all-extreme common-point pair',flush=True)

def verify_groups():
    for i,(a,b) in enumerate(G):
        assert boundary_iso(boundary(a),boundary(b))
        assert (graded(a)==graded(b))==(i>0)
        print('shellings',i+1,shelling(a),shelling(b),flush=True)
    assert relabel(G[1][0],{0:7,1:8,2:3,4:1,5:5,3:2,6:4,7:6,8:0})==set(A)
    assert relabel(G[1][1],{0:8,1:5,2:3,4:1,5:7,3:2,6:0,7:6,8:4})==set(B)
    witness();geometry_second()

def census(ballpath,facetpath):
    S=[]
    for line in open(ballpath):
        n,*ts=map(int,line.split())
        if len(ts)==10:S.append((n,tuple(bits(t) for t in ts)))
    for line in open(facetpath):
        n,t,*ts=map(int,line.split())
        if t==10:S.append((n,tuple(bits(t) for t in ts)))
    assert len(S)==70289 and Counter(n for n,_ in S)=={7:31,8:679,9:3848,10:11436,11:20851,12:22442,13:11002}
    buckets=defaultdict(list)
    for n,ts in S:buckets[n,tuple(degree_signature(boundary(ts)))].append(ts)
    assert len(buckets)==1498 and sum(len(g)>1 for g in buckets.values())==1383
    out=[];raw=0
    for i,g in enumerate(buckets.values()):
        if len(g)<2:continue
        with contextlib.redirect_stdout(io.StringIO()):h=combined(g)
        raw+=len(h)
        for group in h:
            for a,b in C(group,2):
                if boundary_iso(boundary(a),boundary(b)):out.append([a,b])
        if i%100==0:print('bucket',i,'raw groups',raw,'common-boundary pairs',len(out),flush=True)
    assert raw==7 and len(out)==3 and groupkey(out)==groupkey(G)
    print('PASS: 70289 necessary candidates at t=10; exactly three common-boundary pairs',flush=True)

if __name__=='__main__':
    verify_groups()
    if len(sys.argv)==3:census(*sys.argv[1:])
