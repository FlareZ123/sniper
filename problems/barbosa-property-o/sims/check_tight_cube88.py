"""Exact small certificates for the tight stable-sort cube argument."""
from collections import Counter
from itertools import permutations, product
from fractions import Fraction

S0=(0,1,2,3)
PATTERNS = [('0124','0101'),('0125','1011'),('0126','1001'),('0135','1010'),('0146','0100'),('0234','1001'),('0235','0101'),('0236','1010'),('0346','1000'),('1234','1101'),('1235','0100'),('1236','1011'),('1346','1001')]
CUBES=[(tuple(map(int,s)),tuple(map(int,b))) for s,b in PATTERNS]
EDGES=[S0]+[tuple(v for v,b in zip(s,p) if b==0)+tuple(v for v,b in zip(s,p) if b==1) for s,p in CUBES]

def desc(order, edge):
    return sum(order[a]>order[b] for a,b in zip(edge,edge[1:]))

def local_certificate():
    assert len(set(map(frozenset,EDGES)))==14
    assert [desc(range(7),e) for e in EDGES]==[0]+[1]*13
    hist=Counter()
    for bits in product(range(2),repeat=7):
        L=sorted(range(7),key=lambda v:(bits[v],v))
        rank={v:i for i,v in enumerate(L)}
        hits=sum(desc(rank,e)==0 for e in EDGES)
        assert hits>=1
        hist[hits]+=1
    assert hist=={1:112,2:16}
    print('local histogram',hist,'degrees',Counter(v for e in EDGES for v in e))

def pair_certificate():
    # Fix the first edge (0,1,2,3); the second ends at 0. Relabel its new vertices
    # in order of appearance, giving exactly 18,9,1 representatives.
    for n in (5,6,7):
        counts=[]
        orders=list(permutations(range(n)))
        for q in permutations(range(1,n),3):
            if tuple(v for v in q if v>=4)!=tuple(range(4,n)): continue
            f=q+(0,)
            count=sum((desc(p,(0,1,2,3))<=1)!=(desc(p,f)<=1) for p in orders)
            counts.append((count,f))
        assert len(counts)=={5:18,6:9,7:1}[n]
        print('n',n,'histogram',sorted(Counter(c for c,f in counts).items()),'min',min(counts),'ratio',Fraction(min(counts)[0],len(orders)))
        assert 15*min(counts)[0]>=7*len(orders)

if __name__=='__main__':
    local_certificate(); pair_certificate()
