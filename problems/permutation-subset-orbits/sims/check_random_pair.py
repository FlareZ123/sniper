from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations
from functools import lru_cache
from math import gcd,lcm,factorial,prod,comb

@lru_cache(None)
def partitions(n,lo=1):
    if n==0:return ((),)
    return tuple((d,)+p for d in range(lo,n+1) for p in partitions(n-d,d))
@lru_cache(None)
def z(p):return prod(d**a*factorial(a) for d,a in Counter(p).items())
@lru_cache(None)
def power(p,m):return tuple(sorted(l//gcd(l,m) for l in p for _ in range(gcd(l,m))))

def direct(A,n):
    w=defaultdict(F)
    for p in partitions(n):w[tuple(power(p,m) for m in A)]+=F(1,z(p))
    return sum((v*v for v in w.values()),F(0))

def block_polynomial(A,j,N):
    M=lcm(*A)
    D=[d for d in range(1,M+1) if M%d==0 and gcd(j,M//d)==1]
    result=[F(0)]*(N+1)
    for b in range(N//j+1):
        w=defaultdict(F)
        for p in partitions(b):
            if any(d not in D for d in p):continue
            original=tuple(j*d for d in p)
            w[tuple(power(original,m) for m in A)]+=F(1,z(original))
        result[j*b]=sum((v*v for v in w.values()),F(0))
    return result

def product(A,N):
    out=[F(1)]+[F(0)]*N
    for j in range(1,N+1):
        f=block_polynomial(A,j,N)
        nz=[(t,x) for t,x in enumerate(f) if x]
        out=[sum((x*out[n-t] for t,x in nz if t<=n),F(0)) for n in range(N+1)]
    return out

K=24; count=0
for s in range(1,5):
    for A in combinations(range(1,5),s):
        q=product(A,K)
        for n in range(K+1):
            assert q[n]==direct(A,n),(A,n)
            lc=sum((q[r]/(n-r)**2 for r in range((n+1)//2)),F(0)) if n else F(0)
            assert q[n]>=lc
            count+=1
        print(A, 'n^2 q(24)=',float(K*K*q[K]),'partial mass=',float(sum(q)))
print('exact joint product and long cycle tests:',count)

def fixedcounts(a,b,k):
    return [0]+[z(power(a,u)) if power(a,u)==power(b,u) else 0 for u in range(1,k+1)]
def fixedsub(Fs,k):
    c=[0]*(k+1); p=[1]+[0]*k
    for j in range(1,k+1):
        v=Fs[j]-sum(d*c[d] for d in range(1,j) if j%d==0)
        assert v>=0 and v%j==0
        c[j]=v//j
        p=[sum(p[t-j*i]*comb(c[j],i) for i in range(min(c[j],t//j)+1)) for t in range(k+1)]
    return p
count=0
for r in range(9):
    for a in partitions(r):
        for b in partitions(r):
            for L in range(40,52):
                f=fixedcounts(a+(L,),b+(L,),4)
                pred=[0]+[(L//gcd(L,u))**gcd(L,u)*factorial(gcd(L,u))*z(power(a,u)) if power(a,u)==power(b,u) else 0 for u in range(1,5)]
                assert f==pred
                assert fixedsub(f,4)==fixedsub(pred,4)
                count+=1
print('conditional long cycle checks:',count)
