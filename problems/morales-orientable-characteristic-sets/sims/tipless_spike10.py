"""Exact independent finite certificate for the ten-element spike.
Run python3 tipless_spike10.py, no dependencies."""
from itertools import combinations, permutations
from functools import reduce
from operator import xor

SIGNS = "0000000+++----+0+-+-00+++----+0+-+-000000+-+-00-+-+000000---++++-0-+-+0+++-+0+-++--+-0--++++++-++-+++--+-+--+++0-+-+0-++++---00+++----+0+-+-0---+-+-+--++--+++------+--0+--++-0+++---0+-+-0+----+++000000-+-+00+-+-000000+-+-0+----+++00+-+-0+----+++0000000"

def mul(a,b):
    c = 0
    while b:
        if b&1:
            c ^= a
        b >>= 1
        a <<= 1
        if a&8:
            a ^= 11
    return c

cols = []
for i,v in enumerate((2,3,4,5,1)):
    a = tuple(int(j==i or i==4) for j in range(4))+(0,)
    cols.extend((a,a[:4]+(v,)))

def determinant(indices):
    d=0
    for p in permutations(range(5)):
        t=1
        for i,j in enumerate(p):
            t=mul(t,cols[indices[j]][i])
        d ^= t
    return d

bs=list(combinations(range(10),5))
assert len(bs)==len(SIGNS)==252
sgn=dict(zip(bs,map({"0":0,"+":1,"-":-1}.__getitem__,SIGNS)))
for b in bs:
    legs=len(set(i//2 for i in b))
    mask=sum(1<<(i//2) for i in b if i%2)
    predicted=legs==4 or legs==5 and mask not in (0,15,19,28)
    assert bool(determinant(b))==predicted==bool(sgn[b]), b
assert sum(bool(v) for v in sgn.values())==188
assert SIGNS.count("+")==95 and SIGNS.count("-")==93

def chi(x,a,b):
    return sgn[tuple(sorted((*x,a,b)))]

count=0
for x in combinations(range(10),3):
    for a,b,c,d in combinations(sorted(set(range(10))-set(x)),4):
        ts=(chi(x,a,b)*chi(x,c,d),-chi(x,a,c)*chi(x,b,d),chi(x,a,d)*chi(x,b,c))
        assert set(ts)=={0} or {-1,1}<=set(ts), (x,a,b,c,d,ts)
        count+=1
assert count==4200
assert [m for m in range(32) if reduce(xor,(v for i,v in enumerate((2,3,4,5,1)) if m>>i&1),0)==0]==[0,15,19,28]
print("PASS: 252 exact determinants, 188 bases, 4200 three-term sign relations; zero masks verified")
