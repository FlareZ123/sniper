from random import Random
from math import ceil

def rank(vs):
    piv={}
    for v in vs:
        while v:
            k=v.bit_length()-1
            if k not in piv:
                piv[k]=v;break
            v^=piv[k]
    return len(piv)

def Q(x):return x.bit_count()//2%2
def pol(x,y):return (x&y).bit_count()%2

def sample(n,rng):
    m=n//2-1
    V=[x for x in range(1<<(n-1)) if x.bit_count()%2==0]
    a,b=3,6
    basis=[a,b]
    while len(basis)<m-2:
        c=rng.choice(V)
        if rank(basis+[c])>len(basis):basis.append(c)
    B=[0,a,b,a^b]+basis[2:]
    assert len(B)==m and rank(B)==m-2
    s=len(basis)-rank([sum(pol(v,w)<<j for j,w in enumerate(basis)) for v in basis])
    R=2*m-len(basis)-s
    D=m+3
    assert R>=6 and R%2==0
    low=ceil((1<<(D-R//2-2))/n)
    counts=[0]*4
    for x in V:
        bad=[j for j,y in enumerate(B) if (n//4-(x^y).bit_count()//2)%2==0]
        if len(bad)==1:
            j=bad[0]
            assert j<4
            if (x^B[j]).bit_count()!=n//2:counts[j]+=1
    assert all(c>=low for c in counts),(n,R,low,counts)
    return R,low,counts
rng=Random(30122026)
for n in (12,16,20):
    samples=[sample(n,rng) for _ in range(10 if n<20 else 4)]
    print(n,len(samples),'minimum counts',min(min(x[2]) for x in samples),'ranks',sorted(set(x[0] for x in samples)),flush=True)
