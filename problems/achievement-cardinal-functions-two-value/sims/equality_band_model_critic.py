"""Exact local countermodel for the k=3d two-coordinate argument.

This is a finite integer-lattice array of arbitrary residual tiles, NOT a
positive subset-sum sequence. Each tile is the convolution with the two
formal independent binary atoms. For every integer d>=2, replication of
three row types d times and one weight-3d tile per packing box gives all the
local strict-gap, low-saturation, and pure-transport count restrictions.
"""
from collections import Counter
from itertools import product
import sys

# (coordinate, (majority_i, majority_j, minority_i, minority_j))
CYCLE = [
    ((0,0),(0,0,0,1)), ((1,0),(1,1,0,2)),
    ((1,-1),(0,0,1,2)), ((2,-1),(1,0,1,2)),
    ((2,0),(0,1,0,2)), ((3,0),(1,0,0,1)),
    ((3,1),(1,1,0,1)), ((2,1),(0,0,0,2)),
    ((2,2),(1,1,1,2)), ((1,2),(0,1,1,2)),
    ((1,1),(1,0,0,2)), ((0,1),(0,1,0,1)),
]
PACK = [(3,-2),(1,-3),(4,0),(-1,-2),(-2,0),(-1,2),(3,2),(1,3)]

def box(o):
    return {(o[0]+u,o[1]+v) for u,v in product(range(2),repeat=2)}

def bit(s,r,i):
    return s[i] ^ (r==s[2+i])

def root(p,s,r):
    return tuple(p[i]-bit(s,r,i) for i in range(2))

def verify(d):
    assert d>=2
    k=3*d; K=4*d
    H=dict(CYCLE)
    assert len(H)==12
    roots=[sorted({root(p,s,r) for p,s in CYCLE}) for r in range(3)]
    supports=[]
    for r in range(3):
        c=Counter(z for o in roots[r] for z in box(o))
        assert max(c.values())==1
        supports.append(set(c))
    for r,s in [(0,1),(0,2),(1,2)]:
        assert supports[r]&supports[s]==set(H)
    low=set.union(*supports)-set(H)
    used=set(); assignments=[]
    for o in PACK:
        B=box(o)
        assert not B&used and not B&set(H)
        allowed=[r for r in range(3) if not B&supports[r]]
        assert allowed
        assignments.append((o,allowed[0]))
        used|=B
    assert low<=used
    # Literal row-specific tile multiplicity arrays, one row (r,0) per type
    # receives any large tiles assigned to that type. No two large tiles meet.
    F={(r,j):Counter(z for o in roots[r] for z in box(o))
       for r in range(3) for j in range(d)}
    for o,r in assignments:
        for z in box(o): F[r,0][z]+=k
    universe=set.union(*(set(c) for c in F.values()))
    for z in universe:
        cs=[c[z] for c in F.values()]
        assert set(cs)<={0,1,k}
        assert sum(cs) in {k,K}
        assert (sum(c>0 for c in cs)>=d+2)==(z in H)
        if z in H: assert cs==[1]*(3*d)
        elif z in low: assert cs.count(1)==d and cs.count(k)==1
        else: assert cs.count(k)==1 and cs.count(1)==0
    # Every singleton row's unique root and every possible common pure flip.
    checks=0
    for p,s in CYCLE:
        for r in range(3):
            o=root(p,s,r)
            assert o in roots[r]
            for flips in product(range(2),repeat=2):
                delta=tuple((1-2*bit(s,r,i))*flips[i] for i in range(2))
                z=tuple(p[i]+delta[i] for i in range(2))
                agreeing=[(t,j) for t in range(3) for j in range(d)
                          if all(not flips[i] or bit(s,t,i)==bit(s,r,i) for i in range(2))]
                assert z in box(o)
                assert all(F[row][z]==1 for row in agreeing)
                assert len(agreeing)<d+1 or z in H
                if len(agreeing)>=2:
                    assert sum(c[z]>0 for c in F.values())>=min(len(agreeing)+1,3*d)
                checks+=1
        # All majority toggles are exactly the alternating cycle edges.
        for i in range(2):
            z=list(p); z[i]+=1-2*s[i]; z=tuple(z)
            assert z in H and H[z][i]==1-s[i] and H[z][2+i]==s[2+i]
            for r in range(3):
                assert bit(H[z],r,i)==1-bit(s,r,i)
                if r!=s[2+i]:
                    assert bit(H[z],r,1-i)==bit(s,r,1-i)
                    assert root(p,s,r)==root(z,H[z],r)
        for i in range(2):
            z=list(p); z[i]+=1-2*s[i]; z=tuple(z)
            assert z==CYCLE[(CYCLE.index((p,s))+(1 if CYCLE.index((p,s))%2==i else -1))%12][0]
    # The origin exhibits a cross-sign change: i goes from 0 to 1 and j
    # changes from majority 0 to majority 1, so the two toggles do not commute.
    assert H[0,0][:2]==(0,0) and H[1,0][:2]==(1,1)
    print(f'd={d} k={k} K={K}: high={len(H)}, group-only={len(low)}, packing-only={len(used-low)}, pure checks={checks}; PASS')
    return roots,assignments

if __name__=='__main__':
    for d in (map(int,sys.argv[1:]) if len(sys.argv)>1 else (2,3,4,10)):
        roots,assignments=verify(d)
    print('roots:',roots)
    print('packing:',assignments)
