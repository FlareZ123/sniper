#!/usr/bin/env python3
"""Finite certificates and random-access perfect affine tiling of Z/MZ.
M is far too large to enumerate; the proof uses the mixed-factor hole switch.
Every owner query returns an affine copy a+dH (mod M), with d != 0.
"""
from math import gcd, isqrt, prod
from itertools import product
from random import Random

H = (0,2,3,4,7,11,12,14)
# 57 prime one-hole certificates, (p,b): b+H is a transversal
# for the subgroup of order (p-1)/8 in F_p^*.
PB = ((73,32),(89,37),(113,92),(137,103),(193,3),(241,33),
      (257,115),(281,102),(337,23),(401,161),(409,126),(433,393),
      (449,179),(457,261),(569,198),(577,373),(601,270),(641,249),
      (673,74),(769,277),(809,120),(857,732),(881,802),(929,333),
      (937,68),(953,512),(977,151),(1009,428),(1033,320),(1049,209),
      (1097,94),(1129,356),(1153,273),(1193,327),(1201,69),(1217,49),
      (1249,43),(1289,594),(1297,758),(1321,10),(1361,400),(1409,133),
      (1433,440),(1481,28),(1489,225),(1601,1340),(1609,775),(1657,352),
      (1697,465),(1721,15),(1753,7),(1777,304),(1801,15),(1873,169),
      (1889,76),(1913,164),(1993,566))
MODS = (16,)+tuple(p for p,b in PB)
M = prod(MODS)
CRT_COEFF = tuple((M//p)*pow(M//p,-1,p) for p in MODS)
SLOTS = tuple(n for n in range(16) for _ in range((3*n)%8))
J = tuple(tuple(i for i,n in enumerate(SLOTS) if (x-n)%16 in H)
          for x in range(16))
COS = tuple({pow((b+h)%p,(p-1)//8,p): (b+h)%p for h in H}
            for p,b in PB)
K4 = tuple(tuple(d for d in range(1,p) if pow(d,(p-1)//8,p)==1)[:4]
           for p,b in PB)


def crt(xs):
    return sum(x*c for x,c in zip(xs,CRT_COEFF)) % M


def local_tile(i,hole,x):
    """Affine (a,d) in prime factor i, with distinguished hole."""
    p,b=PB[i]
    u=(x-hole)%p
    assert u
    v=COS[i][pow(u,(p-1)//8,p)]
    d=u*pow(v,-1,p)%p
    return (hole+d*b)%p,d


def onehole_owner(ids, point, hole):
    """Tile in product of indexed prime factors, or None at the hole.
    Tile representation: (prime index, coordinate intercept, coordinate step).
    Other coordinates of the query point are unchanged.
    """
    for i,x,y in zip(ids,point,hole):
        if x!=y:
            a,d=local_tile(i,y,x)
            return i,a,d
    return None


def corner_owner(y, selected):
    """Owner in mixed-prime product minus selected unit-vector corners.
    selected is a tuple of distinct indices, size m=1 mod 8, m<=33.
    """
    m=len(selected)
    assert m%8==1 and 1<=m<=33
    base=tuple(i for i in range(len(PB)) if i not in selected)
    assert base
    p,b=PB[base[0]]
    # Start with exactly m holes: origin and (m-1)/8 whole omitted tiles
    # along the first base axis, all other base coordinates zero.
    X=[(0,)*len(base)]
    for d in K4[base[0]][:(m-1)//8]:
        X.extend((((d*(b+h))%p,)+(0,)*(len(base)-1)) for h in H)
    assert len(X)==m and len(set(X))==m
    # Undo the last hole-switch step until an owner is determined.
    for k in range(m-1,-1,-1):
        i=selected[k]
        ids=base+selected[:k]
        point=tuple(y[j] for j in ids)
        transfer=X[k]+(0,)*k
        z=y[i]
        if z==1:
            return onehole_owner(ids,point,(0,)*len(ids))
        if point==transfer:
            a,d=local_tile(i,1,z)
            return i,a,d
        if z!=0:
            return onehole_owner(ids,point,transfer)
        # z=0, point differs from transferred hole: previous partial tiling.
    point=tuple(y[j] for j in base)
    if point in X:
        return None
    return onehole_owner(base,point,(0,)*len(base))


def owner_tuple(xs):
    x,y=xs[0],xs[1:]
    nz=[i for i,z in enumerate(y) if z]
    if len(nz)==1 and y[nz[0]]==1 and nz[0] in J[x]:
        # Special-axis tile, assigned uniquely to this corner.
        a=(SLOTS[nz[0]],)+y
        d=(1,)+(0,)*len(PB)
    else:
        t=corner_owner(y,J[x])
        assert t is not None, (x,nz)
        i,b,c=t
        a=list(xs);a[i+1]=b
        d=[0]*len(xs);d[i+1]=c
    return crt(a),crt(d)


def owner(z):
    return owner_tuple(tuple(z%p for p in MODS))


def integer_owner(z):
    """Unique integer affine tile containing arbitrary integer z."""
    a,d=owner(z)
    assert d
    hs=[h for h in H if (z-a-d*h)%M==0]
    assert len(hs)==1
    a += ((z-a-d*hs[0])//M)*M
    return a,d


def verify():
    assert len(PB)==57 and len(set(p for p,b in PB))==57
    assert len(SLOTS)==56 and len(set(MODS))==58
    assert all(gcd(p,q)==1 for i,p in enumerate(MODS) for q in MODS[i+1:])
    for i,(p,b) in enumerate(PB):
        assert p>=73 and p%8==1
        assert all(p%d for d in range(2,isqrt(p)+1))
        e=(p-1)//8
        assert len(COS[i])==8 and 0 not in COS[i]
        # Actual exact one-hole partitions, not just character signatures.
        rows=[{d*(b+h)%p for h in H} for d in range(1,p) if pow(d,e,p)==1]
        assert len(rows)==e and all(len(r)==8 for r in rows)
        assert len(set.union(*rows))==sum(map(len,rows))==p-1
        assert 0 not in set.union(*rows)
        for hole in (0,1,p-1):
            for x in range(p):
                if x==hole:continue
                a,d=local_tile(i,hole,x)
                row={(a+d*h)%p for h in H}
                assert x in row and hole not in row and len(row)==8
                assert all(local_tile(i,hole,z)==(a,d) for z in row)
    assert sum(H)==53
    assert all(len(j) in (25,33) and len(j)%8==1 for j in J)
    assert all(len({(n+h)%16 for h in H})==8 for n in range(16))
    # Verify symbolic ownership on every corner, all special slices, origin,
    # and many ordinary/near-corner points.  This is not exhaustive over M.
    pts=[]
    for x in range(16):
        pts.append((x,)+(0,)*len(PB))
        for i in range(len(PB)):
            for z in [1,2,PB[i][0]-1]:
                y=[0]*len(PB);y[i]=z;pts.append((x,)+tuple(y))
    rng=Random(332026)
    for _ in range(1000):
        pts.append(tuple(rng.randrange(p) for p in MODS))
    for _ in range(1000):
        xs=[0]*len(MODS);xs[0]=rng.randrange(16)
        for i in rng.sample(range(1,len(MODS)),rng.randrange(1,5)):
            xs[i]=rng.randrange(MODS[i])
        pts.append(tuple(xs))
    for xs in pts:
        z=crt(xs);a,d=owner_tuple(xs)
        row={(a+d*h)%M for h in H}
        assert len(row)==8 and z in row and d
        assert all(owner(t)==(a,d) for t in row)
    for z in [0,1,-1,M-1,M,M+1,-M]+[rng.randrange(-M,M) for _ in range(100)]:
        a,d=integer_owner(z)
        row={a+d*h for h in H}
        assert z in row and len(row)==8
        assert all(integer_owner(t)==(a,d) for t in row)
    L=(28*M).bit_length();s=32*L
    # Bernoulli: (32/31)^32 > 2, hence (32/31)^s > 2^L > 28M.
    assert 32**32>2*31**32
    print('PASS: 57 prime one-hole partitions, 16-axis counts,',len(pts),
          'symbolic owner queries and all eight same-owner checks, integer lifts.')
    print('period M has',M.bit_length(),'bits; absorber exponent s=',s)

if __name__=='__main__':
    verify()
