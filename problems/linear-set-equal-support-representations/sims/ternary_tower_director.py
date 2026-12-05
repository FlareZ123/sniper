from itertools import product
from random import Random

def matrix(k,signs):
    n=3**k
    shifts=set()
    for i,sgn in enumerate(signs):
        d=3**i
        shifts.update(range(sgn*d,n,3*d))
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

def check(k,subsets):
    mats=[matrix(k,s) for s in product((1,2),repeat=k)]; n=3**k
    assert len({tuple(map(tuple,a)) for a in mats})==2**k
    for a in mats:
        assert all(a[i][j]+a[j][i]==int(i!=j) for i in range(n) for j in range(n))
    count=0
    for S in subsets:
        vals=[det([[a[i][j] for j in S] for i in S]) for a in mats]
        assert len(set(vals))==1,(k,S,vals)
        count+=1
    print(f'k={k}, n={n}: {count} subsets, {len(mats)} orientations, PASS')

if __name__=='__main__':
    for k in (1,2):
        n=3**k
        check(k,([i for i in range(n) if mask>>i&1] for mask in range(1<<n)))
    rng=Random(20261205); n=27
    check(3,[list(range(n))]+[sorted(rng.sample(range(n),rng.randrange(n+1))) for _ in range(256)])
