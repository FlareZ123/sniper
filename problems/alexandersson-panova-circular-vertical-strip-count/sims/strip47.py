from collections import Counter
from math import comb, gcd
from itertools import product

def comps(n, k):
    if k == 1:
        yield (n,)
    else:
        for x in range(n+1):
            for rest in comps(n-x,k-1):
                yield (x,)+rest

def bridge(n,h):
    out=Counter()
    for x in comps(n,n):
        a=[0]
        for v in x[:-1]:
            a.append(a[-1]+v-1)
        m=min(a); R=max(a)-m
        if R>h: continue
        j=sum(v>0 for v in x)
        topflat=sum(x[i]==1 and a[i]==max(a) for i in range(n))
        out[j]+=h-R
        out[j-topflat]+=1
    return out

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def formula(n,h,j):
    return j*C(n,j)**2+2*C(n,j)*C(n-1,j)-C(2*n,2*j)+(h-n+1)*C(n,j)*C(n-1,j-1)

for n in range(1,9):
    for h in range(n-1,n+3):
        got=bridge(n,h)
        assert all(got[j]==formula(n,h,j) for j in range(n+1)), (n,h,got)
    print(n, sum(bridge(n,n-1)[j]*2**j for j in range(n+1)))

for n in range(1,6):
    h=n-1; orbits=set()
    for a in product(range(h+1),repeat=n):
        if any(a[i]>a[(i+1)%n]+1 for i in range(n)):continue
        c=[i for i in range(n) if a[i]<h and a[i]<=a[(i+1)%n]]
        for mask in range(1<<len(c)):
            marks={c[j] for j in range(len(c)) if mask>>j&1}
            obj=tuple((a[i],i in marks) for i in range(n))
            orbits.add(min(obj[i:]+obj[:i] for i in range(n)))
    by_mark=Counter(sum(b for _,b in o) for o in orbits)
    total=Counter()
    for s in range(n):
        g=gcd(n,s); m=n//g
        for j in range(g+1):
            for k in range(j+1):total[m*k]+=formula(g,h,j)*C(j,k)
    assert all(total[k]==n*by_mark[k] for k in range(n+1))
    print('orbits',n,dict(sorted(by_mark.items())))
