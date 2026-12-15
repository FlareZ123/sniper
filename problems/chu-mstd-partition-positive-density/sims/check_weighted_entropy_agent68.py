"""Exact arithmetic and finite boundary checks for multiscale pairing."""
from fractions import Fraction as F
from itertools import product

K=2**22
assert 10304*256<=K
assert 2576*128<K
assert 160*4+4==644 and 160*8+8==1288
assert 3*2400+2*120==2*3720 and 3720<=4000

def scale(p):
    x=K/(p*p)
    return (x.numerator+x.denominator-1)//x.denominator

mask=(0x6e004325ec,0xb2801211da)
def allowed(side,t,M,kind):
    j=t//M
    if j>=40:
        return True
    is_first=bool(mask[side]>>j&1)
    return is_first if kind==1 else not is_first

def pair(a,b):
    assert a>=b>0
    ma,mb=scale(a),scale(b)
    if mb<40*ma:
        assert a<9*b
        return [(a,mb,1),(b,mb,2)]
    return [(a,ma,1),(b,mb,2)]

# Availability need only be tested at each boundary, since all
# allowed sets are constant between consecutive boundary offsets.
def test(cluster):
    w=sum(p for p,M,kind in cluster)
    boundaries=sorted({j*M for p,M,kind in cluster for j in range(41)})
    for side,t in product(range(2),boundaries):
        a=sum(p for p,M,kind in cluster if allowed(side,t,M,kind))
        assert a>0
        q=[w*p/a if allowed(side,t,M,kind) else F(0)
           for p,M,kind in cluster]
        assert sum(q)==w
        assert all(qi>=p for qi,(p,M,kind) in zip(q,cluster) if qi)
        assert all(M>=scale(p) for p,M,kind in cluster)
    return 2*len(boundaries)

vals=sorted({F(1,j) for j in (2,3,4,5,7,10,16,32,100,257,1000,10000)},reverse=True)
checks=pairs=triples=0
for a in vals:
    for b in vals:
        if b>a or a+b>1: continue
        cl=pair(a,b)
        checks+=test(cl);pairs+=1
        # The constant charge is an upper bound on the rational
        # pre-log estimates in each case.
        ma,mb=scale(a),scale(b)
        if mb<40*ma:
            assert 80*mb*3*(a+b)<=2400*(K+1)/b
        else:
            assert 80*ma*4*a*a/b+80*mb*2*b<=480*(K+1)/b
        for c in vals:
            if c>b or a+b+c>1: continue
            checks+=test(cl+[(c,scale(c),2)]);triples+=1
            assert F(3,2)*2400*(K+1)/b+120*(K+1)/c<=3720*(K+1)/c
print(f"PASS: {pairs} pairs, {triples} triples, {checks} exact template-boundary checks")
