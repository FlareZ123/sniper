#!/usr/bin/env python3
"""Exact two-wedge recursion and homothetic-triangle intersection diagnostic."""
from bisect import bisect_right, insort
from math import comb


def construct(d):
    p, q = [], []
    def go(a, b, x, y, s, w):
        if a == 0 or b == 0:
            q.append((w, x, y, 'A' if a == 0 else 'B'))
            return
        p.append((w, x, y))
        assert s % 20 == 0
        go(a-1, b, x+6*s//5, y-s, s//100, w+'A')
        go(a, b-1, x-s//4, y+s, s//100, w+'B')
    go(d, d, 0, 0, 20*100**(2*d), '')
    shift = (max(4*x+3*y for _, x, y in p)+3)//4
    p = [(w, x-shift, y) for w,x,y in p]
    q = [(w, x-shift, y,t) for w,x,y,t in q]
    M = 1+max(abs(v) for row in p+q for v in row[1:3])
    U = 10000*M
    # Triangle u is X>=u[0],Y>=u[1],-X-Y>=u[2]. Scale=-sum(u).
    res = {w:(2*x,2*y,-U+2*x+y) for w,x,y in p}
    queries = []
    for w,x,y,t in q:
        if t=='A':
            a,b=2*x,2*(x+y)
            v=(a-U,b-a,-b)
        else:
            a,b=-U+2*x+y,-U+2*x+3*y
            v=(-b,b-a,a-U)
        expected = {w[:i] for i,c in enumerate(w) if c==t}
        queries.append((t,a,b,v,expected))
    assert len(res)==comb(2*d,d)-1 and len(queries)==comb(2*d,d)
    assert len(set(res.values()))==len(res)
    assert all(U<=-sum(u) and 1000*(-sum(u))<=1001*U for u in res.values())
    assert all(-sum(v)==U for _,_,_,v,_ in queries)
    assert len({v for _,_,_,v,_ in queries})==len(queries)
    return res,queries,U


def audit(d):
    res,queries,U=construct(d)
    edges=[]
    literal_checks=0
    for t,i,j in [('A',0,2),('B',2,0)]:
        # Compare actual triangle inequalities with exact two-coordinate dominance.
        pts=sorted((u[i],u[i]+u[1],w) for w,u in res.items())
        active=[]; z=0
        lo_i=min(u[i] for u in res.values())
        hi_j=max(u[j] for u in res.values())
        for _,a,b,v,expected in sorted((q for q in queries if q[0]==t),key=lambda q:q[1]):
            assert v[i]<lo_i and v[j]>hi_j and -v[1]-v[j]==a and -v[j]==b
            while z<len(pts) and pts[z][0]<=a:
                insort(active,(pts[z][1],pts[z][2])); z+=1
            actual={w for _,w in active[:bisect_right(active,(b,'Z'*100))]}
            assert actual==expected and len(actual)==d
            assert all(sum(max(x,y) for x,y in zip(res[w],v))<0 for w in actual)
            if d<=5:
                literal={w for w,u in res.items() if sum(max(x,y) for x,y in zip(u,v))<=0}
                assert literal==actual
                literal_checks+=len(res)
            assert len({len(w)%3 for w in actual})>=2
            edges.append(actual)
    assert len(edges)==len(queries)
    exhaustive=0
    if d<=3:
        ix={w:i for i,w in enumerate(res)}
        masks=[sum(1<<ix[w] for w in e) for e in edges]
        for coloring in range(1<<len(res)):
            assert any(coloring&m in (0,m) for m in masks)
        exhaustive=1<<len(res)
    print(f'd={d} resources={len(res)} queries={len(queries)} incidences={d*len(queries)} literal_pairs={literal_checks} binary={exhaustive}: PASS')
    return len(res),len(queries)


if __name__=='__main__':
    import sys
    for d in range(2,int(sys.argv[1]) + 1 if len(sys.argv)>1 else 9):
        audit(d)
