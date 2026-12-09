"""Exact coefficient tests for fixed-total common-prefix formula."""
from fractions import Fraction as F
from functools import lru_cache
from math import prod, comb
from itertools import combinations
from fixed_total_dual_agent2 import gb, qi
@lru_cache(None)
def fac(n,q):return prod(qi(i,q) for i in range(1,n+1))
@lru_cache(None)
def even(d,q):return prod(qi(2*i,q) for i in range(1,d+1))
@lru_cache(None)
def odd(d,q):return prod(qi(2*i-1,q) for i in range(1,d+1))
@lru_cache(None)
def W(n,d,h,q):
    if h>d:return F(0)
    return q**(d*d-h*h)*fac(n+d-2*h,q)/fac(n-d,q)/even(d-h,q)
@lru_cache(None)
def B(n,h,j,q):
    return W(n,h,0,q)*gb(h,j,1/q)-sum(W(n,h,k,q)*B(n,k,j,q) for k in range(h))
def P(n,h,j,q):
    if h==0:return F(j==0)
    if not 1<=j<=h:return F(0)
    return sum((-1)**k*q**(k*(k+j+1))*gb(h-1,k,q*q)*gb(h-1-k,j-1,q)*gb(n+h-k,2*h,q) for k in range(h-j+1))
def hc(t,xs):
    c=[F(1)]+[F(0)]*t
    for x in xs:
        for k in range(1,t+1):c[k]+=x*c[k-1]
    return c[t]
def positive(n,h,j,q):
    if h==0:return F(j==0)
    if not 1<=j<=h:return F(0)
    ans=F(0)
    for J in combinations(range(h-1),j-1):
        missing={2*i+3+sum(t>i for t in J) for i in range(h-1) if i not in J}
        ans+=q**(sum(h-2-i for i in J)-(j-1)*(j-2)//2)*hc(n-h,[q**e for e in range(2*h+1) if e not in missing])
    return ans
if __name__=='__main__':
    c=0
    for q in map(F,(2,3,F(3,2),F(5,4))):
        for n in range(19):
            for h in range(n+1):
                for j in range(h+1):
                    factor=q**(h*h-j*(h-j))*odd(h,q)
                    assert B(n,h,j,q)==factor*P(n,h,j,q),(q,n,h,j)
                    if n<=10:assert P(n,h,j,q)==positive(n,h,j,q),(q,n,h,j)
                    c+=1
    print('triangular recurrence vs generating formula',c)
    print('positive subset expansion checked through n=10 at all four q')
    from math import factorial as f
    @lru_cache(None)
    def W1(n,d,h):
        return F(f(n+d-2*h),f(n-d)*2**(d-h)*f(d-h)) if h<=d else F(0)
    @lru_cache(None)
    def B1(n,h,j):
        return W1(n,h,0)*comb(h,j)-sum(W1(n,h,k)*B1(n,k,j) for k in range(h))
    c=0
    for n in range(31):
        for h in range(n+1):
            for j in range(h+1):
                x=(int(j==0) if h==0 else (prod(2*i-1 for i in range(1,h+1))*comb(h-1,j-1)*comb(n+j,h+j) if j>=1 else 0))
                assert x==B1(n,h,j),(n,h,j)
                c+=1
    print('classical limit',c)
