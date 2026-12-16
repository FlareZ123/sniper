#!/usr/bin/env python3
"""Exact homothetic-triangle split realization of the PTT tree hypergraph."""
from fractions import Fraction as F


def construct(d,M=3):
    assert d>=2 and M>=3
    resources={}
    queries={}
    expected={}
    colors={}
    # Represent a triangle by (lower x, lower y, upper x+y).
    def go(w,a,b,c,color):
        L=b-a
        resources[w]=(a,c-a,b)
        colors[w]=color
        if len(w)==d-1:
            q=('path',w)
            queries[q]=(a+L/4,F(0),a+L/2)
            expected[q]={w[:i] for i in range(len(w)+1)}
            return
        l=L/(32*d)
        amax=a+3*L/4+2*(d-1)*l
        cc=c+L/4
        rho=l/64
        q=('sib',w)
        queries[q]=(a+5*L/8,cc-amax-rho,cc+rho)
        expected[q]={w+(i,) for i in range(d)}
        palette=[j for j in range(3) if j!=color]
        for i in range(d):
            aa=a+3*L/4+2*i*l
            go(w+(i,),aa,aa+l,cc,palette[i%2])
    go((),F(0),F(1),F(-M),0)
    return resources,queries,expected,colors


def slack(u,v):
    return min(u[2],v[2])-max(u[0],v[0])-max(u[1],v[1])


def audit(d, literal=True):
    resources,queries,expected,colors=construct(d)
    n=(d**d-1)//(d-1)
    assert len(resources)==len(queries)==n
    assert all(x<1 and y<-1 and b>0 for x,y,b in resources.values())
    assert all(b>x+y for x,y,b in queries.values())
    # Clear all denominators, which have a common multiple because all
    # interval lengths are powers of the same integer reciprocal.
    from math import lcm
    D=lcm(*(x.denominator for t in list(resources.values())+list(queries.values()) for x in t))
    R={w:tuple(int(x*D) for x in t) for w,t in resources.items()}
    Q={q:tuple(int(x*D) for x in t) for q,t in queries.items()}
    cross=0; rowpairs=0
    for q,t in Q.items():
        e=expected[q]
        assert len(e)==d
        for w in e:
            assert slack(t,R[w])>0
        if literal:
            actual=set()
            for w,u in R.items():
                s=slack(u,t)
                assert s!=0,('tangent',q,w)
                if s>0: actual.add(w)
            assert actual==e,(q,actual,e)
            cross+=len(R)
        cs={colors[w] for w in e}
        assert len(cs)>=2
        row_color=next(iter({0,1,2}-cs),0)
        assert cs|{row_color}=={0,1,2}
    if literal:
        qlist=list(Q.values())
        for i,u in enumerate(qlist):
            for v in qlist[:i]:
                assert slack(u,v)<0
                rowpairs+=1
    assert set(colors.values())=={0,1,2}
    assert n-1>=d
    binary=0
    if d<=3:
        ix={w:i for i,w in enumerate(R)}
        masks=[sum(1<<ix[w] for w in e) for e in expected.values()]
        for c in range(1<<n):
            assert any(c&e in (0,e) for e in masks)
        binary=1<<n
    print(f'd={d} resources={n} rows={n} cross_edges={d*n} cross_pair_checks={cross} row_pair_checks={rowpairs} binary={binary}: PASS',flush=True)


if __name__=='__main__':
    import sys
    dmax=int(sys.argv[1]) if len(sys.argv)>1 else 6
    for d in range(2,dmax+1):
        audit(d,literal=d<=5)
