#!/usr/bin/env python3
"""Exact finite certificate for the coefficient-three fourth-duration lower bound.
The 10-bit core is F={0,1,2}, Z={3,4}, G petals in {5,6,7};
8,9 are padding. A source profile (r,m) lower-bounds its intersection
with the core by mask m and gives its full rank r. Only integer operations.
"""
from itertools import combinations
from functools import lru_cache
from collections import Counter

N=10
F=7
Z=24
C=(1<<N)-1
TABLE={
    8:{224:[0],97:[0],35:[0],240:[32,64,128],113:[32,64,8],
       51:[0],23:[0],248:[8,32,64],121:[8,32,64],59:[8,32,64],
       31:[0],225:[32,64,128]},
    24:{224:[0],97:[0],35:[0],232:[32,64,128],105:[32,64,128],
        43:[0],15:[0],225:[32,64,128]},
}

def bits(x): return x.bit_count()
def submasks_of_rank(x,k):
    return [sum(1<<j for j in c) for c in combinations([i for i in range(N) if x>>i&1],k)]

D0=[d for d in range(1<<N) if bits(d)<=4 and bits(F^d)<=4]
Dmask=sum(1<<d for d in D0)
# Project any cube centre to the core: this only increases its ball intersection
# with core-supported witnesses. All 2^10 possible projected centres are used.
r1=[0]+submasks_of_rank(C,1)
r2=r1+submasks_of_rank(C,2)
B1=sorted({sum(1<<(c^d) for d in r1 if (Dmask>>(c^d))&1) for c in range(1<<N)})
B2=sorted({sum(1<<(c^d) for d in r2 if (Dmask>>(c^d))&1) for c in range(1<<N)})

@lru_cache(None)
def mask(r,m,j,slack=0):
    # slack=0: survive through T. slack=1: safe two-control template.
    return sum(1<<d for d in D0 if (not slack or bits(d)<=3)
               and r+bits(d)-2*bits(m&d)<=j+3-slack)

@lru_cache(None)
def three(W):
    # Find a fixed preparation omission d and >=3 final omission patterns l.
    # Deleting d,l must still leave >=2 points outside any union of r2,r1 balls.
    small=set()
    b1s={x&W for x in B1}
    for b in B2:
        R=W&~b
        if R.bit_count()>N+4: continue # r1 ball has <=N+1 core points
        for x in b1s:
            U=R&~x
            if U.bit_count()<=3: small.add(U)
    assert all(x.bit_count()>=2 for x in small), 'two balls leave <=1 point'
    unsafe=0
    for x in small:
        if x.bit_count()==2: unsafe|=x
    avail=W&~unsafe
    for d in D0:
        if not (avail>>d&1): continue
        L=[l for l in D0 if avail>>l&1 and all((x&~((1<<d)|(1<<l))).bit_count()>=2 for x in small)]
        if len(L)>=3:
            # Directly check the returned choices against every small residual.
            assert all((W>>l)&1 for l in L[:3])
            assert all((x&~((1<<d)|(1<<l))).bit_count()>=2 for x in small for l in L[:3])
            return d,tuple(L[:3])
    raise AssertionError('no three-control endgame')

def canonical_cases(missing):
    cases={225} # new round-two rank four: F marker + three petals
    for z in [0,8,16,24]:
        if z==missing or (missing==24 and z==16): continue
        for a in range(4):
            G=((1<<a)-1)|z|(((1<<(3-a))-1)<<5)
            if G!=F: cases.add(G)
    return cases


def main():
    counts=Counter()
    minw=10000
    for missing,table in sorted(TABLE.items()):
        assert set(table)==canonical_cases(missing)
        initial=[(3+bits(z),z) for z in [0,8,16,24] if z!=missing]
        round2=[(4,f) for f in [1,2,4]]
        for G,markers in sorted(table.items()):
            assert markers==[0] or len(set(markers))==3
            for m in markers:
                assert not (m&F)
                assert m==0 or bits(m)==1
                assert m&Z==0 or m==missing
                # Fresh rank-four marker or rank-four q4 family legal at t3.
                assert 1+2*(bits(F)-bits(m&F))>2
                assert 1+2*(bits(G)-bits(m&G))>bits(G)-2
            P=initial+round2+[(4,m) for m in markers]
            Q=list(set(P+[(4,0)]))
            base=sum(1<<d for d in D0 if bits(G^d)<=5)
            baseL=sum(1<<d for d in D0 if bits(d)<=3 and bits(F^d)<=3 and bits(G^d)<=4)
            for H in P:
                for J in Q:
                    for K in Q:
                        W=base&mask(*H,3)&mask(*J,4)&mask(*K,5)
                        L=baseL&mask(*H,3,1)&mask(*J,4,1)&mask(*K,5,1)
                        minw=min(minw,W.bit_count())
                        if L.bit_count()>=3 and all((W&~b).bit_count()>=2 for b in B1):
                            counts['two']+=1
                        else:
                            d,ls=three(W)
                            assert W>>d&1 and len(ls)==3
                            counts['three']+=1
    assert sum(counts.values())==11873
    assert counts['two']==10189 and counts['three']==1684
    print('canonical G cases:',sum(map(len,TABLE.values())))
    print('terminal profiles:',dict(counts),'total',sum(counts.values()))
    print('minimum witness count:',minw)
    print('distinct three-control masks:',three.cache_info().currsize)
    print('PASS: all profile histories have certified adaptive endgames')

if __name__=='__main__': main()
