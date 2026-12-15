#!/usr/bin/env python3
"""Finite certificates and toy replay for the bounded-error MSTD theorem.

The full CRT period is intentionally not enumerated: the manuscript proves
its tiling by the product/hole-transport induction. No external packages.
"""
from itertools import product
from math import gcd, isqrt, prod

H = (0, 2, 3, 4, 7, 11, 12, 14)
# (prime, shift); one-hole packing of F_p by affine copies of H.
CERT = (
    (73,32),(89,37),(113,92),(137,103),(193,3),(241,33),
    (257,115),(281,102),(337,23),(401,161),(409,126),(433,393),
    (449,179),(457,261),(569,198),(577,373),(601,270),(641,249),
    (673,74),(769,277),(809,120),(857,732),(881,802),(929,333),
    (937,68),(953,512),(977,151),(1009,428),(1033,320),(1049,209),
    (1097,94),(1129,356),(1153,273),(1193,327),(1201,69),(1217,49),
    (1249,43),(1289,594),(1297,758),(1321,10),(1361,400),(1409,133),
    (1433,440),(1481,28),(1489,225),(1601,1340),(1609,775),(1657,352),
    (1697,465),(1721,15),(1753,7),(1777,304),(1801,15),(1873,169),
    (1889,76),(1913,164),
)

def check_finite():
    assert len({a+b for a in H for b in H}) == 26
    assert len({a-b for a in H for b in H}) == 25
    assert sum(H) == 53 and len(set(x%16 for x in H)) == 8
    ps = [p for p,a in CERT]
    assert len(ps) == len(set(ps)) == 56
    assert all(p%8 == 1 and all(p%d for d in range(2,isqrt(p)+1)) for p in ps)
    assert all(gcd(p,q)==1 for i,p in enumerate([16]+ps) for q in ([16]+ps)[i+1:])
    count=0
    for p,a in CERT:
        G=[g for g in range(1,p) if pow(g,(p-1)//8,p)==1]
        residues=[g*(a+h)%p for g in G for h in H]
        assert len(G)==(p-1)//8
        assert sorted(residues)==list(range(1,p)), (p,a)
        count += len(residues)
    slots=[(n,j) for n in range(16) for j in range((3*n)%8)]
    assert len(slots)==56
    active=[sum((x-n)%16 in H for n,j in slots) for x in range(16)]
    assert active==[33,33,25,25,25,33,25,25]*2
    assert all(m%8==1 and m<56 for m in active)
    assert 26**18 > 2*25**18+4*8**18+2
    B=16*prod(ps)
    assert B%8==0
    print('PASS: 56 distinct prime one-hole certificates,',count,'nonzero residues; 16-layer incidence; strong absorber inequality')
    print('CRT period has',len(str(B)),'decimal digits')

# Generic toy versions test the exact hole-transport induction independently.
# For manageable enumeration use t=2 and odd moduli; any missing singleton
# can be tiled by pairs. These tests are not a proof of the giant CRT period.
def check_partition(universe, tiles, holes):
    seen=set()
    for t in tiles:
        assert len(t)==2 and not (set(t)&seen)
        seen.update(t)
    assert seen==set(universe)-set(holes)

def universe(ps):
    return list(product(*(range(p) for p in ps)))

def one_hole(ps, h):
    if len(ps)==1:
        a=[(x,) for x in range(ps[0]) if x!=h[0]]
        return [tuple(a[i:i+2]) for i in range(0,len(a),2)]
    ans=[]
    for y in range(ps[-1]):
        ans.extend(tuple(x+(y,) for x in t) for t in one_hole(ps[:-1],h[:-1]))
    a=[h[:-1]+(y,) for y in range(ps[-1]) if y!=h[-1]]
    ans.extend(tuple(a[i:i+2]) for i in range(0,len(a),2))
    return ans

def relocate(ps, tiles, holes, x, p):
    assert x in holes
    ans=[tuple(z+(0,) for z in t) for t in tiles]
    a=[x+(y,) for y in range(p) if y!=1]
    ans.extend(tuple(a[i:i+2]) for i in range(0,len(a),2))
    for y in range(1,p):
        h=(0,)*len(ps) if y==1 else x
        ans.extend(tuple(z+(y,) for z in t) for t in one_hole(ps,h))
    newholes={z+(0,) for z in holes if z!=x}|{(0,)*len(ps)+(1,)}
    check_partition(universe(ps+[p]),ans,newholes)
    return ans,newholes

def check_transport():
    ps=[5,7]
    U=universe(ps)
    tiles=one_hole(ps,(0,0))
    holes={(0,0)}|set(tiles.pop())
    old=sorted(holes)
    check_partition(U,tiles,holes)
    for p,x in zip([3,5,7],old):
        x=x+(0,)*(len(ps)-2)
        tiles,holes=relocate(ps,tiles,holes,x,p)
        ps.append(p)
    assert holes=={tuple(int(i==j) for i in range(5)) for j in (2,3,4)}
    print('PASS: singleton hole relocation and three-corner product induction (toy sizes)')

if __name__=='__main__':
    check_finite()
    check_transport()
