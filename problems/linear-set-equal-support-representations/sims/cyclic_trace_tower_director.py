from itertools import product
from math import gcd, prod
from random import Random

def matrix(ratios,steps):
    n=prod(ratios); d=1; shifts=set()
    for b,s in zip(ratios,steps):
        shifts.update(range(s*d,n,b*d)); d*=b
    return [[int((j-i)%n in shifts) for j in range(n)] for i in range(n)]

def det(a):
    a=[r[:] for r in a]; n=len(a); prev=1; sign=1
    if not n:return 1
    for k in range(n-1):
        if a[k][k]==0:
            j=next((j for j in range(k+1,n) if a[j][k]),None)
            if j is None:return 0
            a[k],a[j]=a[j],a[k];sign=-sign
        p=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                x=a[i][j]*p-a[i][k]*a[k][j]
                assert x%prev==0
                a[i][j]=x//prev
            a[i][k]=0
        prev=p
    return sign*a[-1][-1]

def check(ratios,subsets):
    n=prod(ratios); b=ratios[0]
    choices=[[s for s in range(1,b) if gcd(s,b)==1]]+[[1,b-1] for b in ratios[1:]]
    mats=[matrix(ratios,s) for s in product(*choices)]
    assert len({tuple(map(tuple,a)) for a in mats})==len(mats)
    for a in mats:
        assert all(a[i][j]+a[j][i]<=1 for i in range(n) for j in range(n))
    count=0
    for S in subsets:
        vals=[det([[a[i][j] for j in S] for i in S]) for a in mats]
        assert len(set(vals))==1,(ratios,S,vals)
        count+=1
    print(f'{ratios}, n={n}: {count} subsets, {len(mats)} classes, PASS')

if __name__=='__main__':
    for ratios in ((3,), (5,), (3,3), (3,4), (4,3)):
        n=prod(ratios)
        check(ratios,([i for i in range(n) if mask>>i&1] for mask in range(1<<n)))
    rng=Random(20261205)
    for ratios in ((5,3),(5,4),(3,3,3),(3,4,3),(5,3,3)):
        n=prod(ratios)
        check(ratios,[list(range(n))]+[sorted(rng.sample(range(n),rng.randrange(n+1))) for _ in range(128)])
