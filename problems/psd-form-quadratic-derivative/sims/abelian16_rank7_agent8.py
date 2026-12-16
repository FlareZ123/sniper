#!/usr/bin/env python3
"""Exact inverse-closed Fourier-support exclusion, |G|=16, support size 7."""
from itertools import product, combinations, permutations
from fractions import Fraction as Q
D=10000
L=[D,9238,7071,3826,0,-3827,-7072,-9239,-D,-9239,-7072,-3827,0,3826,7071,9238]
# Prove the rational bounds for cos(k*pi/8) from the half-angle identities.
lo,hi=Q(1414213,10**6),Q(1414214,10**6)
assert lo*lo<2<hi*hi
for a,b,lo2,hi2 in [(9238,9239,(2+lo)/4,(2+hi)/4),
                     (7071,7072,Q(1,2),Q(1,2)),
                     (3826,3827,(2-hi)/4,(2-lo)/4)]:
    assert Q(a,D)**2<lo2<=hi2<Q(b,D)**2

# A bit j denotes character G[j] in lexicographic group order.
# (g-index, signed multiplicity) is an integer combination of
# inequalities +Re g(x)<=2 or -Re g(x)<=2.
certs={
 (16,):[
  (0xee1,[(1,-2),(3,3),(5,1),(7,2)]),(0xfe0,[(1,-1)]),
  (0x16d1,[(4,1),(5,9),(6,-4),(8,1)]),(0x17d0,[(1,-2),(6,-1),(8,1)]),
  (0x1ab1,[(2,-1),(4,1),(7,3)]),(0x2aa9,[(5,1),(6,2),(7,2),(8,-2)]),
  (0x2c69,[(3,1),(4,-2),(5,1),(6,4)]),(0x2d68,[(1,-1),(4,-2),(6,4),(7,-1)]),
  (0x3839,[(2,-1),(4,2),(6,1)]),(0x46c5,[(2,7),(4,-3),(8,1)]),
  (0x5455,[(8,1)])],
 (8,2):[
  (0xdc3,[(2,-1),(4,2),(6,1)]),(0x1553,[(1,1),(3,-1),(6,1),(8,1)]),
  (0x1653,[(5,-4),(6,4),(7,4),(8,1)]),(0x1cd1,[(1,1),(4,-3),(6,6),(9,1)]),
  (0x1cd2,[(5,-1),(6,1)]),(0x3133,[(8,1)]),
  (0x3471,[(4,-3),(6,7),(8,1)]),(0x4547,[(1,1),(4,2),(9,-1)]),
  (0x4cc5,[(1,1),(3,1),(6,1),(8,-1)]),(0x5455,[(1,1)]),
  (0x5456,[(1,1),(5,-2),(9,-1)])],
 (4,4):[
  (0xb0f,[(8,1)]),(0x111f,[(1,2),(2,1),(4,2),(8,1)]),
  (0x1a1b,[(1,2),(8,1),(10,-1)]),(0x309b,[(1,1),(4,1),(5,1)])],
 (4,2,2):[
  (0x70f,[(8,1)]),(0x111f,[(1,1),(2,1),(3,1),(4,2),(8,1)]),
  (0x1317,[(1,1),(2,1),(8,1),(11,-1)]),(0x3037,[(2,1),(4,2),(10,-1)]),
  (0x3133,[(2,1)]),(0x3135,[(1,1),(2,1),(9,1),(10,-1)]),
  (0x7071,[(1,1),(2,1),(8,-1),(11,1)])]
}
def add(a,b,m):return tuple((x+y)%k for x,y,k in zip(a,b,m))
def mul(a,r,m):return tuple(x*r%k for x,k in zip(a,m))
def group_auts(m,G):
    z=(0,)*len(m);maps=[]
    choices=[[a for a in G if mul(a,k,m)==z] for k in m]
    for imgs in product(*choices):
        im=[tuple(sum(x*a[j] for x,a in zip(g,imgs))%m[j] for j in range(len(m))) for g in G]
        if len(set(im))==16:maps.append(im)
    return maps
def phase(a,x,m):return sum(u*v*(16//k) for u,v,k in zip(a,x,m))%16
expected={(16,):(70,11,8,2),(8,2):(140,11,16,4),(4,4):(140,4,96,4),(4,2,2):(600,7,192,8)}
for m,rows in certs.items():
    G=list(product(*[range(k) for k in m]));idx={a:i for i,a in enumerate(G)}
    neg=[idx[mul(a,-1,m)] for a in G]
    supports=set()
    for I in combinations(range(16),7):
        if all(neg[i] in I for i in I):supports.add(sum(1<<i for i in I))
    auts=group_auts(m,G)
    trans=[a for a in G if mul(a,2,m)==G[0]]
    maps=[tuple(idx[add(a,t,m)] for a in im) for im in auts for t in trans]
    assert (len(supports),len(rows),len(auts),len(trans))==expected[m]
    covered=set();boundary=0
    for mask,cert in rows:
        I=[i for i in range(16) if mask>>i&1]
        assert mask in supports and not mask in covered
        orbit={sum(1<<mp[i] for i in I) for mp in maps}
        assert orbit<=supports and not orbit&covered
        covered|=orbit
        assert all(g and n for g,n in cert)
        # Exact integer lower bound on each signed cosine coefficient.
        C=[sum(abs(n)*L[(phase(G[i],G[g],m)+(8 if n<0 else 0))%16]
               for g,n in cert) for i in I]
        total=D*sum(abs(n) for g,n in cert)
        assert 3*min(C)>=total and 3*max(C)>total
        if 3*min(C)==total:boundary+=1
    assert covered==supports
    print(m,":",len(supports),"supports;",len(rows),"orbit certificates;",boundary,"boundary-only")

# The elementary abelian group is classified by choosing an affine basis.
# The seven-point support must affinely span F2^4, or a nonidentity
# group element acts by the same sign on every chosen character.
def rank(xs):
    b=[0]*4
    for v in xs:
        while v:
            k=v.bit_length()-1
            if b[k]:v^=b[k]
            else:b[k]=v;break
    return sum(bool(v) for v in b)
def normalize(S):
    out=set()
    for o in S:
        rem=[a^o for a in S if a!=o]
        for bs in permutations(rem,4):
            if rank(bs)!=4:continue
            mp={0:0}
            for i,b in enumerate(bs):mp.update({k^b:v^(1<<i) for k,v in list(mp.items())})
            out.add(tuple(sorted(mp[a^o] for a in S)))
    return out
base=(0,1,2,4,8)
universe={tuple(sorted(base+e)) for e in combinations([a for a in range(16) if a not in base],2)}
A=(0,1,2,3,4,5,8);B=(0,1,2,3,4,8,12)
OA,OB=normalize(A),normalize(B)
assert (len(OA),len(OB))==(30,25) and not OA&OB and OA|OB==universe
# A: y=8 flips only character 8; nonzero y in <1,2,4> and y+8
# imply weight(8)=2 and every 3D cut has weight 2. Fourier inversion
# then requires every character of F2^3, impossible for missing 6,7.
# B: each of the two three-character blocks has all three pair sums
# >=2, hence block weight >=3 and the common trivial weight must be zero.
print("(2,2,2,2): 55 affine-basis-normalized supports; 2 classes; exact analytic weight contradictions")
