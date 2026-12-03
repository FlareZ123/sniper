"""Exact degree-six Fourier coefficient differences (standard library only)."""
from itertools import combinations
from math import prod
PLANES={tuple(sorted((a,b,c,a^b^c))) for a,b,c in combinations(range(32),3)}
assert len(PLANES)==1240
def multiplicities(f,rank):
    S=range(32) if rank==176 else [s for s in range(1,32) if not 0x5000a>>s&1]
    shift=10 if rank==176 else 9
    return [(sum(1-2*(((f>>s)&1)^((p&s).bit_count()&1)) for s in S)+shift)//4 for p in range(32)]
def ff(d,k):
    return prod(d-i for i in range(k)) if d>=k else 0
SIZES=(3,3,2)
TOT=[sum(s for j,s in enumerate(SIZES) if mask>>j&1) for mask in range(8)]
def groups(ds):
    a=[1]+[0]*7
    for d in ds:
        b=[0]*8
        for mask in range(8):
            t=mask
            while True:
                b[mask]+=a[mask^t]*ff(d,TOT[t])
                if not t:break
                t=(t-1)&mask
        a=b
    return 128*a[7]
def count(f,rank):
    d=[2*x for x in multiplicities(f,rank)]
    assert sum(d)==rank
    total=0
    for P in PLANES:
        if not all(d[p] for p in P):continue
        e=d.copy()
        for p in P:e[p]-=1
        total+=16*prod(d[p] for p in P)*groups(e)
    return total
for rank,F,G,expected in [(144,0x2a6a80c0,0xea6a40c0,(5884381829277941760,5884381481385590784)),
                            (176,0x4eeeb000,0x66682228,(59957177890866462720,59957176499297058816))]:
    a,b=count(F,rank),count(G,rank)
    assert (a,b)==expected
    print(rank,a,b,a-b)
