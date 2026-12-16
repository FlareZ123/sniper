"""Exact distance certificate for the last two mixed 2/3 prefixes."""
from itertools import product, combinations

CASES = [
    ([2,2,2,3,3],
     [4,5,3,0,1,2,3,0,1,2,3,4,2,4,5,3,0,1,1,2,0,4,5,6],
     [3,4,6,1,3,0,0,1,2,2,4,3,2,5,1,0,2,4,4,3,5,5,0,1]),
    ([2,2,2,2,3],
     [0,3,1,0,4,1,2,3,5,2,3,1,0,4,5,0],
     [3,1,2,0,0,3,4,2,4,2,3,1,1,4,0,3]),
]

for a, t1, t2 in CASES:
    D=sum(v-1 for v in a)
    code=[(*x,(-sum(x))%a[-1]) for x in product(*(range(v) for v in a[:-1]))]
    assert len(code)==len(t1)==len(t2)
    for l,t in enumerate((t1,t2),1):
        assert min(t)>=0 and max(t)<1+2**(l-1)*D
        code=[(*x,c) for x,c in zip(code,t)]
        distance=min(sum(u!=v for u,v in zip(x,y)) for x,y in combinations(code,2))
        assert distance>=l+2
        print(a, 'tail', l, 'size',len(code),'min distance',distance,'labels',max(t)+1)
    assert 1+4*D>=len(code)
