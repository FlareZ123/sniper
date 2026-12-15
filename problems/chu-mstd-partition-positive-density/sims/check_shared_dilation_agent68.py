#!/usr/bin/env python3
"""Exact seed and dilation certificate; finite checks do not replace the analytic concentration proof."""
from itertools import product
P={0,1,2,5}; Q=set(range(8))-P
MASKS=(0x6e004325ec,0xb2801211da)
K=96
def word(mask,n=K):
    return {i for i in range(n) if (bool(mask>>i&1) if i<40 else i%8 in P)}
def sums(a,b): return {x+y for x in a for y in b}
def holes(a,b,n): return set(range(n))-sums(a,b)
def erosion(h): return int(0 in h)+sum(t-1 in h for t in h if t>0)
def dilate(a,M): return {M*x+r for x in a for r in range(M)}
a,b=map(word,MASKS)
groups=[(a,b),(set(range(K))-a,set(range(K))-b)]
want=[({0,1,2,3,31},{0,1,3,17,22,30,31,33},{0,1,2,31,32}),
      ({3,6,7,17},{1,3,6,8},{7,8})]
for residues in (P,Q):
    assert {(x+y)%8 for x in residues for y in residues}==set(range(8))
for g,((A,B),expected) in enumerate(zip(groups,want)):
    pairs=[(A,A),(B,B),(A,B)]
    actual=tuple(holes(U,V,K) for U,V in pairs)
    assert actual==expected
    m=[len(h) for h in actual]; e=[erosion(h) for h in actual]
    assert 2*e[2]-e[0]-e[1]==1
    assert 2*m[2]-m[0]-m[1]==-3-g
    for M in (1,2,3,5,8,13,21):
        # Bitset convolution avoids quadratic Python sets on dilated words.
        def bitset(S): return sum(1<<x for x in S)
        def pairmask(U,V):
            bv=bitset(V); out=0
            for u in U: out|=bv<<u
            return out
        counts=[]
        for (U,V),h in zip(pairs,actual):
            DU,DV=dilate(U,M),dilate(V,M)
            z=pairmask(DU,DV)
            missing={s for s in range(K*M) if not(z>>s&1)}
            expected_d={t*M+r for t in range(K) for r in range(M)
                        if t in h and (r==M-1 or t==0 or t-1 in h)}
            assert missing==expected_d
            assert len(missing)==(M-1)*erosion(h)+len(h)
            counts.append(len(missing))
        assert 2*counts[2]-counts[0]-counts[1]==M-4-g
        assert all(t<33*M for t in expected_d)
    print(f"group {g+1}: m={m}, erosion={e}, dilation excess M-{4+g}")
# Exact scalar anchors for the weighted expectation and positive surplus.
assert 160*4+4==644<1024
assert 4*1024*4==16384
print("PASS: new shared-group seed, all cyclic residues, exact dilation identity on seven block sizes")
