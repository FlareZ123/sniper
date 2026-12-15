#!/usr/bin/env python3
"""Exact standard-library certificate for the order-24 eight-server theorem.
See ../im-results/order24-eight-global-agent145.md. The repair recursion is
imported from the independent order-24 seven-server certificate. No graph
census, external optimizer, numerical LP, or floating-point comparison.
"""
from itertools import combinations, combinations_with_replacement
from dual24_agent145 import C, Q, miss, cost, lower, advance


def verify_sampling():
    # (minimum degree, lower pair codegree, red size, blue size, weights, score)
    rows = [
        (4,3,1,1,Q(1,18),Q(1,9),Q(19,24)),
        (5,3,1,2,Q(1,16),Q(1,4),Q(149,160)),
        (6,3,3,3,Q(1,3),Q(1,3),Q(17,30)),
        (7,4,1,2,Q(1,16),Q(1,8),Q(349,420)),
        (8,4,2,2,Q(1,12),Q(1,6),Q(53,56)),
        (9,4,3,3,Q(1,4),Q(1,4),Q(79,84)),
        (10,5,1,1,Q(1,21),Q(1,21),Q(181,189)),
        (11,5,3,3,Q(1,4),Q(1,4),Q(247,264)),
    ]
    for d,l,r,s,a,b,expected in rows:
        m=24-r-s
        def ex(k):
            v=(23-d)*miss(d,k,l)
            if r+s<d:v+=(d-r-s)*miss(d-1,k,l)
            return v
        z=a*ex(r)+b*ex(s)
        assert z==expected and z<1, (d,l,z)
        for x in range(m+1):
            for y in range(m+1):
                if cost(24,8,r,s,x,y,d,l,4)>8-r-s:
                    assert a*x+b*y>=1,(d,l,r,s,x,y)
        print('sampling',d,l,r,s,z)
    assert cost(24,8,1,1,11,11,12,4,4)<=6
    # l=2 and l=3 structural branches.
    assert all(cost(24,8,1,1,x,y,3,2,4)<=6
               for x in range(12) for y in range(12-x))
    assert [(x,y) for x in range(9) for y in range(9-x)
            if cost(24,8,1,2,x,y,7,3,4)>5]==[(5,3)]
    # l=4, d=10/11: h>=2 permits a two-blue-seed common-neighborhood sample;
    # an ordinary dominating triple also suffices (both statements proved in note).
    for d in (10,11):
        assert cost(24,8,0,2,22,3,d,4,4)<=6
        assert cost(24,8,1,3,20,0,d,4,4)<=4
    print('PASS sampling and seed repair bounds')


def mask(xs):return sum(1<<x for x in xs)

def s9_certificate():
    # A largest E block B has four points; identify its complement T with [5].
    # Each other block has a distinct T pair; its B labels form a subset <=2.
    edges=list(combinations(range(5),2))
    edge_vertices=[mask(e) for e in edges]
    def vertices(m):
        z=0
        for i,v in enumerate(edge_vertices):
            if m>>i&1:z|=v
        return z
    covers=[m for m in range(1,1<<10) if vertices(m)==31
            and all(vertices(m^(1<<i))!=31 for i in range(10) if m>>i&1)]
    triples=[mask(ii) for ii in combinations(range(10),3) if vertices(mask(ii))==31]
    assert len(covers)==35 and len(triples)==30
    def admissible(cs):
        return (all(sum(bool(c>>i&1) for c in cs)<=2 for i in range(10))
                and all(not all(t&c for c in cs) for t in triples))
    # Every actual label is an edge cover and contains an inclusion-minimal
    # edge cover. Sorting the four labels only relabels the points of B.
    minimal=[cs for cs in combinations_with_replacement(covers,4) if admissible(cs)]
    assert len(minimal)==30
    allvalid=set(minimal);todo=list(minimal)
    while todo:
        cs=todo.pop()
        for j in range(4):
            for i in range(10):
                if cs[j]>>i&1 or sum(bool(c>>i&1) for c in cs)>=2:continue
                cc=list(cs);cc[j]|=1<<i;cc=tuple(sorted(cc))
                if cc in allvalid or not admissible(cc):continue
                allvalid.add(cc);todo.append(cc)
    assert len(allvalid)==40
    full=(1<<9)-1;B=full^31
    p2=[mask(xs) for xs in combinations(range(9),2)]
    s3=[mask(xs) for xs in combinations(range(9),3)]
    s4=[mask(xs) for xs in combinations(range(9),4)]
    checked=0
    for cs in allvalid:
        blocks=[B]+[edge_vertices[i]|sum(1<<(5+j) for j,c in enumerate(cs) if c>>i&1)
                    for i in range(10)]
        assert all(z.bit_count()<=4 for z in blocks)
        assert all(any(z&p==p for z in blocks) for p in p2)
        assert all((u|v|w)!=full for u,v,w in combinations(blocks,3))
        # If a blue four-set completes S together with two E blocks, it
        # cannot equal any actual open-nonneighbor block of a vertex in R.
        blue=[x for x in s4 if any((x|u|v)==full for u,v in combinations(blocks,2))
              and any(not y&x and all(y&z!=y for z in blocks) for y in s3)]
        hit=[sum(1<<i for i,x in enumerate(blue) if x&p) for p in p2]
        for i,j,k in combinations_with_replacement(range(len(p2)),3):
            assert hit[i]&hit[j]&hit[k],(cs,p2[i],p2[j],p2[k])
            checked+=1
    assert checked==40*C(38,3)
    print('PASS s=9:',len(minimal),'minimal families,',len(allvalid),'extensions,',checked,'pair-trace triples')


def s10_certificate():
    # Verify the elementary counts for 3 P-pair traces and blue four-sets.
    p2=[mask(xs) for xs in combinations(range(10),2)]
    s4=[mask(xs) for xs in combinations(range(10),4)]
    for ps in combinations_with_replacement(p2,3):
        U=ps[0]|ps[1]|ps[2];u=U.bit_count()
        good=[z for z in s4 if all(z&p for p in ps)]
        if u==6:assert len(good)==44
        elif len(good)<=60:assert len(good)==60 and u==5
        else:assert len(good)>=70
    # For 10 E blocks of size 4, every point occurs 4 times. A good blue
    # four-set differs from every block; each block meets its 6-complement.
    # The maximum sum of binomial(k,3), k in [1,4], sum k=24, is 17.
    vals=[]
    for n1 in range(11):
        for n2 in range(11-n1):
            for n3 in range(11-n1-n2):
                n4=10-n1-n2-n3
                if n1+2*n2+3*n3+4*n4==24:vals.append(n3+4*n4)
    assert max(vals)==17<C(6,3)
    print('PASS s=10 color-set and incidence counts')


def verify():
    verify_sampling()
    s9_certificate()
    s10_certificate()
    print('PASS order-24 triple-common eight-server theorem')

if __name__=='__main__':verify()
