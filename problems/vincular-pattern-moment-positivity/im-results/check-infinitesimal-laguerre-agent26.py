from fractions import Fraction as F
from functools import lru_cache
from itertools import permutations, combinations
from math import comb, factorial

def u(p,k):
    return factorial(p)*comb(p-1,k-1) if p>=k else 0

@lru_cache(None)
def B(n,s,k):
    a=[F((-1)**i*comb(n+s,n-i),factorial(i)) for i in range(n+1)]
    return sum(a[i]*a[j]*u(i+j+s,k) for i in range(n+1) for j in range(n+1))/F(factorial(n+s),factorial(n))

count=0
for n in range(25):
    for k in range(1,2*n+4):
        odd=B(n,1,k)-B(n,0,k)
        even=B(n+1,0,k)-B(n,1,k)
        assert odd>=0,(n,k,odd)
        if k>=2: assert even>=0,(n,k,even)
        else: assert even==-1,(n,even)
        count+=2
print('Laguerre derivative checks:',count,flush=True)

count=0
for m in range(1,4):
    for r in combinations(range(6),m):
        for c in combinations(range(6),m):
            for k in range(2,max(r)+max(c)+1):
                d=0
                for perm in permutations(range(m)):
                    sign=(-1)**sum(perm[i]>perm[j] for i in range(m) for j in range(i+1,m))
                    ns=[r[i]+c[perm[i]] for i in range(m)]
                    for i,p in enumerate(ns):
                        t=u(p,k)
                        for j,q in enumerate(ns):
                            if j!=i:t*=factorial(q)
                        d+=sign*t
                assert d>=0,(r,c,k,d)
                count+=1
print('Arbitrary-index minor derivative checks:',count,flush=True)

count=0
for n in range(1,8):
    sums=[[0]*n for _ in range(2)]
    for p in permutations(range(n)):
        for i in range(n-1):
            h=sum(v<min(p[i],p[i+1]) for v in p[:i])
            for j in range(1,h+1):
                sums[int(p[i]>p[i+1])][j]+=comb(h,j)
    for s in range(2):
        for j in range(1,n):
            assert sums[s][j]==F(u(n,j+2),(j+1)*(j+2)),(s,n,j,sums[s][j])
            count+=1
print('Permutation group count checks:',count,flush=True)
