#!/usr/bin/env python3
"""Exact certificates for trace reduction, two-step PG(2,53), compression."""
from itertools import combinations
from fractions import Fraction
from math import comb


def pg_orbit(p,c,a,w,marks):
    v=p*p+p+1
    x=(1,0,0); orbit=[]; seen=set()
    for i in range(v):
        assert x not in seen; seen.add(x); orbit.append(x)
        u,y,z=x; q=(c*z%p,u,(y+a*z)%p)
        inv=pow(next(e for e in q if e),-1,p)
        x=tuple(e*inv%p for e in q)
    assert x==orbit[0]
    D=[i for i,x in enumerate(orbit) if x[2]==0]
    assert len(D)==p+1 and D[:w]==marks
    assert sorted((i-j)%v for i in D for j in D if i!=j)==list(range(1,v))


def hypergraph(w,triples,target):
    pairs=set(combinations(range(w),2)); H=[]
    for t in triples:
        t=tuple(sorted(t)); e=set(combinations(t,2))
        assert e<=pairs; pairs-=e; H.append(t)
    H+=sorted(pairs)
    assert sum(len(e)-1 for e in H)==target
    assert all(len(set(e)&set(f))<=1 for e,f in combinations(H,2))
    return len(H)


def twostep():
    p=53; v=p*p+p+1; r=p+1; t=148; w=11
    pg_orbit(p,1,2,w,[0,1,17,43,48,70,78,114,252,333,468])
    h=hypergraph(w,[(0,1,2),(0,3,4)],p)
    assert h==51 and v+(h+1)*v+2==151741
    Q=lambda j:-8+8*j-j*(j-1)
    P=lambda j:6*j-j*(j-1)
    assert all(Q(j)<=12*(j>=2) for j in range(p+2))
    assert all(P(j)<=12*(j>=1) for j in range(p+2))
    vals=[-8*(v-2*(r-1))+8*r*t-4*(t-j)-t*(t-1)+12*(j>=1)-Q(j)-12*w*t
          for j in range(p)]
    assert min(vals)==4
    print('PG(2,53) two-step explicit left-linear order 151741; >=1 zero label')


def scores(k,w):
    D=comb(k,w)
    return [0,0]+[(D**256//(D-comb(k-j,w))**256).bit_length()-1 for j in range(2,k+1)]


def existential():
    # AG(2,53): exact Agent16 probability certificate, compressed gadgets.
    p=53; v=p*p; b=p*(p+1); r=p+1; w=11
    h=hypergraph(w,[(0,1,2),(0,3,4),(0,5,6)],p-1)
    assert h==49 and v+(h+1)*b+2==145911
    f=scores(p,w); pol=[(-1276,1536,-260),(-664,771,-107)]
    assert all(A+B*j+C*j*j<=4*f[j] for A,B,C in pol for j in range(p+1))
    upper=sum(Fraction(2)**(comb(v,t).bit_length()-max(A*b+B*r*t+C*t*(t+r-1) for A,B,C in pol)//1024)
              for t in range(98,195))
    assert upper<Fraction(1,16)
    print('AG(2,53) existential unrestricted order 145911; bound <1/16')
    # PG(2,53): 25 triangles plus the 3 pairs of a deleted STS(13) triangle.
    v=b=p*p+p+1; w=13; t=141
    tris=sorted({tuple(sorted((x+i)%13 for x in base))
                 for base in [(0,1,4),(0,2,7)] for i in range(13)})
    assert len(tris)==26
    h=hypergraph(w,tris[1:],p)
    assert h==28 and v+(h+1)*b+2==85892
    f=scores(p+1,w);A,B,C=-35243,35242,-5782
    assert all(A+B*j+C*j*(j-1)<=256*f[j] for j in range(p+2))
    exp=(A*b+B*r*t+C*t*(t-1))//65536
    assert exp==813 and comb(v,t).bit_length()==806
    print('PG(2,53) existential left-linear order 85892; bound <1/128')


def nonmonotone_example():
    # 13-point PG(2,3) with one unmarked point per line and 3 pair edges.
    lines=[(9,10,11,12),(2,5,8,9),(1,4,7,9),(6,7,8,12),(2,4,6,11),
           (1,5,6,10),(3,4,5,12),(2,3,7,10),(1,3,8,11),(0,1,2,12),
           (0,5,7,11),(0,4,8,10),(0,3,6,9)]
    unmarked=[9,2,1,6,4,5,3,7,8,12,11,10,0]
    assert sorted(unmarked)==list(range(13))
    assert all(u in L for L,u in zip(lines,unmarked))
    assert sorted(e for L in lines for e in combinations(L,2))==list(combinations(range(13),2))
    # Toggles with two temporary removals. Each satisfies exact scalar guards.
    word=[0,10,5,2,4,0,1,7,3,6,8,5,12,0,9,11,5]
    T=set()
    for x in word:
        small=T-{x}; large=small|{x}
        for L,u in zip(lines,unmarked):
            if x not in L:continue
            def S(X):return len(X.intersection(L))-2*(u in X)
            assert S(small)>=0 and S(large)<=2
        T.symmetric_difference_update({x})
    assert T==set(range(13))
    print('PG(2,3) 67-element example: nonmonotone linear winner, no monotone point order')


if __name__=='__main__':
    twostep(); existential(); nonmonotone_example()
