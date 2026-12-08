"""Exact diagnostics for q=8 and H=4 parity classification; Python 3, stdlib.
All-parameter result is analytic, not inferred from these finite checks.
"""
from functools import lru_cache
from itertools import product
from math import comb, gcd


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


@lru_cache(None)
def divisors(n):
    return tuple(d for d in range(1, n+1) if n % d == 0)


@lru_cache(None)
def mu(n):
    return 1 if n == 1 else -sum(mu(d) for d in divisors(n)[:-1])


@lru_cache(None)
def ram(d, r):
    return sum(a*mu(d//a) for a in divisors(gcd(d, r)))


@lru_cache(None)
def delta(q, s, m, l):
    def coef(a, b):
        return sum((-1)**j*C(a*m, j)*C(m+l-b*j-1, l-b*j)
                   for j in range(min(a*m, l//b)+1))
    return coef(1, q)-coef(s, q//s)


@lru_cache(None)
def low(a, m, t):
    if t < 0:
        return 0
    return sum((-1)**j*C(m, j)*C(m+t-a*j-1, t-a*j)
               for j in range(min(m,t//a)+1))


@lru_cache(None)
def B(a, m, t):
    return sum(C(m,j)*low(a,2*m,t-j) for j in range(min(m,t)+1))


def words(q,n,k):
    if n == 0:
        if k == 0:
            yield ()
        return
    for d in range(max(0,k-(n-1)*(q-1)),min(q-1,k)+1):
        for w in words(q,n-1,k-d):
            yield (d,)+w


def literal(q,n,k):
    s=[0]*n
    z=[0]*n
    for w in words(q,n,k):
        s[sum(i*d for i,d in enumerate(w))%n]+=1
        rots={w[i:]+w[:i] for i in range(n)}
        if w==min(rots):
            co=n//len(rots)
            for r in range(0,n,co):
                z[r]+=1
    return z,s


def main():
    count=0
    for q in (4,8,12):
        for n in range(1,10):
            for k in range(n+1):
                z,s=literal(q,n,k)
                for r in range(n):
                    rhs=sum(ram(d,r)*delta(q,gcd(d,q),n//d,k//d)
                            for d in divisors(gcd(n,k)))
                    assert n*(z[r]-s[r])==rhs,(q,n,k,r,z,s,rhs)
                    count+=1
    print('literal necklace/multiset checks',count)
    count=0
    for m in range(2,201):
        for a in range(1,(m-2)//2+1):
            assert 2*C(3*m,a)<=C(2*m,2*a),(m,a)
            count+=1
        for v in range(3,m+1):
            assert C(7*m,v)<=C(6*m,2*v-2),(m,v)
            count+=1
    print('binomial comparison checks',count)
    count=0
    for a in range(2,11):
        for m in range(a,61):
            for j in range(a,m+1):
                b=B(a,m,j-a)
                assert delta(4*a,2,2*m,2*j)>=4*m*b
                d4=abs(delta(4*a,4,m,j))
                assert d4<=4*m*b
                if j>a:
                    assert 7*d4<=10*m*b,(a,m,j,d4,b)
                if a==2 and j>=3:
                    assert 3*d4<=4*m*b,(a,m,j,d4,b)
                count+=1
    print('pair and overlap-four bound checks',count)
    count=0
    for q in (8,12,16,20,24,28,32,36):
        for n in range(2,201,2):
            for k in range(q,n+1,2):
                g=gcd(n,k); H=gcd(q,g)
                if q!=8 and H!=4:
                    continue
                if H==1:
                    continue
                ds=[(d,delta(q,gcd(d,q),n//d,k//d))
                    for d in divisors(g) if gcd(d,q)>1]
                for t in divisors(g):
                    diff=sum(ram(d,t)*x for d,x in ds)
                    if k==q:
                        assert diff==n*(g*(t==g)-1),(q,n,k,t,diff)
                    else:
                        assert diff*((-1)**t)>0,(q,n,k,t,diff)
                    count+=1
    print('parity profile checks',count)


if __name__=='__main__':
    main()
