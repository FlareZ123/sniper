"""Exact integer thresholds and explicit diameter-two domination-six witness."""
from math import comb
from itertools import combinations
from functools import reduce
from operator import or_

def h(k,j):
    return 2*k-3-2*j if j<=k-4 else 2 if j==k-3 else 1

def lower(t):
    k=t-1
    d=3*k-4
    while not all((d+1-k)*comb(d-1,j)>=h(k,j)*comb(d+k-1,j)
                  for j in range(k-1)):
        d+=1
    return d,d+k,d+k+1

for t in range(5,31):
    print(t,*lower(t))
assert [lower(t) for t in (5,6,7,8,9,10,15,20,25,30)]==[
    (8,12,13),(12,17,18),(16,22,23),(20,27,28),(25,33,34),
    (30,39,40),(64,78,79),(107,126,127),(160,184,185),(223,252,253)]
N=[34016,524876,55298,133170,147784,360457,20499,696833,99856,74114,
   788737,13324,198724,281216,270420,421,267040,528536,615456,394370]
n=len(N)
assert all(0<=N[i]<(1<<n) and not (N[i]>>i&1) for i in range(n))
assert all((N[i]>>j&1)==(N[j]>>i&1) for i,j in combinations(range(n),2))
m=min((N[i]&N[j]).bit_count() for i,j in combinations(range(n),2) if not N[i]>>j&1)
max5=max(reduce(or_,(N[i] for i in s),0).bit_count() for s in combinations(range(n),5))
assert m==1 and max5==19
assert reduce(or_,(N[i] for i in [0,1,2,3,5,9]),0)==(1<<n)-1
print("n20 q",n-m,"gamma_t",6,"maximum five-set neighborhood union",max5,"PASS")
