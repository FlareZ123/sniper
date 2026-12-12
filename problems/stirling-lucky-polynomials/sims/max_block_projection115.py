#!/usr/bin/env python3
"""Exact scalar and structural diagnostics for the maximal-closed-block bound."""
from collections import Counter
from fractions import Fraction
from itertools import permutations, product
from math import comb, factorial
import random
from timing_classes115 import carries, moves, count, large_layouts


def terminal_orders(starts, ends, lengths):
    """All positive-even matchings with the prescribed length multiset."""
    return [s for s in permutations(starts)
            if all(b>a and (b-a)%2==0 for a,b in zip(s,ends))
            and Counter(b-a for a,b in zip(s,ends))==Counter(lengths)]


def general_cap(t,B,K,E,P=1):
    q=B+K-E
    return P*sum(comb(E,k)*comb(q,K-k)*min(
        Fraction(factorial(K)*factorial(t-K),factorial(k)*2**(q-K+k)),
        Fraction(factorial(B)*factorial(t-B),factorial(E-k)*2**(K-k)))
        for k in range(max(0,K-q,E-B),min(E,K)+1))


def refined_e4_B3_K3(t,starts):
    """Starts are in exterior chronological order; two cases of the proof."""
    if starts[0] == min(starts):
        # If the first terminal start is odd and it is the only odd
        # terminal event, the terminal root-pair contributes an extra
        # factor 2 to the already smaller even-parity count.
        return Fraction(101,8)*factorial(t-3)
    if starts[0] == max(starts):
        return Fraction(9,2)*factorial(t-3)
    return 0


def pure_blocks(c):
    q=carries(c);out=[];a=None
    for j,h in enumerate(q):
        if h>0 and a is None:a=j
        if h==0 and a is not None:
            out.append((a,j));a=None
    return out


def adjusted(c):
    q=carries(c)
    return [v-int(j<len(c) and c[j]==2 or j<len(c) and c[j]==1 and v%2)
            for j,v in enumerate(q)]


def comb_block(s):return (2,2)+(0,2)*(s-2)+(0,0)


def terminal(gaps):
    c=(2,2)
    for i,g in enumerate(gaps):
        c+=(0,2)*g
        if i+1<len(gaps):c+=(2,)
    return c


def sample_word(c,rng):
    # Reject flat-start large events, so the complete word has exactly one
    # large event per initial upstep. Also reject internal terminal large
    # events; the desired maximal-block condition is then automatic.
    n=len(c);orig=c;w=[];H=[];nq=carries(c)[n-1];E=nq-1
    blocks=pure_blocks(c);cut=blocks[-1][0]
    while any(c):
        R=adjusted(c);opts=[]
        for d,j,u in moves(c):
            if d>=2:
                s=j+d%2;b=j+d
                if R[s] != (R[s-1] if s else 0)+1:continue
                if j>=cut and b<=n:continue
            opts.append((d,j,u))
        if not opts:return None
        d,j,c=rng.choice(opts);w.append(d)
        if d>=2:H.append(j)
    return tuple(w),tuple(H)


def check():
    # Distinct fixed starts, exterior endpoints of alternating parity:
    # the complete length multiset determines the E<=3 order uniquely.
    from itertools import combinations
    tests=0
    for E in (1,2,3):
        ends=tuple(range(15+E,15,-1))
        for starts in combinations(range(15),E):
            groups=Counter()
            for ss in permutations(starts):
                ds=tuple(b-a for a,b in zip(ss,ends))
                if all(d>0 and d%2==0 for d in ds):groups[tuple(sorted(ds))]+=1
            assert all(v==1 for v in groups.values()),(E,starts,groups)
            tests+=len(groups)
    print('terminal uniqueness groups',tests,flush=True)
    assert general_cap(15,3,3,3)==Fraction(55,4)*factorial(12)
    print('base scalar normalized bounds')
    for K in range(4,10):
        r=general_cap(15,3,K,3)/factorial(12)
        assert r<=13
        print(K,r,flush=True)
    p=lambda K:1+18*K+36*K*(K-1)+8*K*(K-1)*(K-2)
    assert p(10)==9181 and p(10)<13*2**10
    for K in range(10,1000):assert p(K+1)<=2*p(K)
    rng=random.Random(1154046);checked=0;all_layouts=0;max_ratio=Fraction(0);first_types=Counter()
    for trial in range(600):
        q=rng.randrange(1,5)
        sizes=[rng.randrange(2,5) for _ in range(q)]
        c=tuple(x for s in sizes for x in comb_block(s))+terminal([rng.randrange(3) for _ in range(3)])
        # sprinkle independent 20 blocks only before the terminal block
        if trial%3==0:c=(2,0)*rng.randrange(4)+c
        z=sample_word(c,rng)
        if z is None:continue
        w,H=z;t=sum(c)//2;B=sum(d>=2 and d%2==0 for d in w);K=sum(d>=3 and d%2 for d in w)
        if B!=3 or K!=q:continue
        n=len(c);blocks=pure_blocks(c);a=blocks[-1][0];R=adjusted(c)
        starts=[j for j in range(a,n+1) if R[j]>(R[j-1] if j else 0)]
        assert len(starts)==3
        lengths=Counter(d-d%2 for d in w if d>=2)
        for s in sizes:lengths[2*s-2]-=1
        assert min(lengths.values(),default=0)>=0
        M=list(lengths.elements());assert len(M)==3
        P=terminal_orders(starts,(n+3,n+2,n+1),M)
        assert len(P)==1
        U=P[0];first_types[tuple(sorted(starts).index(s) for s in U)]+=1
        cap=general_cap(t,B,K,3)
        if K==3:cap=min(cap,refined_e4_B3_K3(t,U))
        # Check all normalized large layouts, not only the sampled one.
        large=tuple(d for d in w if d>=2)
        for Q in large_layouts(c,large):
            astart=tuple(j+d%2 for j,d in zip(Q,large) if j>=a)
            assert astart==U,(c,w,Q,U)
            for aa,bb in blocks[:-1]:
                if bb-aa+1<=3:continue # 20 block (two coordinates)
                hits=[(j,d) for j,d in zip(Q,large) if aa<=j<bb]
                assert len(hits)==1
                j,d=hits[0];assert j+d%2==aa+1 and d-d%2==bb-aa-1
            all_layouts+=1
        # The new exact timing DP, rather than a history census.
        actual=count(c,w)
        assert actual<=cap,(c,w,actual,cap)
        if t>=15 and K>=3:assert cap<=factorial(t-2),(t,K,cap)
        max_ratio=max(max_ratio,Fraction(actual,factorial(t-2)))
        checked+=1
    print('sampled common words',checked,'layouts',all_layouts,'terminal orders',dict(first_types),'max actual/target',max_ratio,flush=True)
    print('PASS',flush=True)

if __name__=='__main__':check()
