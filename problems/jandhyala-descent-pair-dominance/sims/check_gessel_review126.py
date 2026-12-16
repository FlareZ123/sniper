"""Independent exact enumeration of A89's analytic upper bound.
Enumerate unordered multisets of excess cycle sizes and cluster sizes instead
of using the author's two coefficient recurrences. All comparisons are rational.
"""
from fractions import Fraction as R
from collections import Counter
from functools import lru_cache
from math import comb, factorial, prod
A, b = R(617,250), R(393,250)
K, gamma = (A/3)**2, A*A/12
N=23

def rising_partitions(total, q, lo=0):
    if q==0:
        if total==0: yield ()
        return
    for t in range(lo,total//q+1):
        for p in rising_partitions(total-t,q-1,t):
            yield (t,)+p

def pos_partitions(total, lo=1):
    if total==0:
        yield ()
    for t in range(lo,total+1):
        for p in pos_partitions(total-t,t):
            yield (t,)+p

@lru_cache(None)
def cycle_weight(q,s):
    return sum((R(1,prod((t+2)**c * factorial(c) for t,c in Counter(p).items()))
                for p in rising_partitions(s,q)),R(0))

@lru_cache(None)
def factor_max(q,s):
    # ratio l!^2/(m! n!), computed directly via factorials
    lo=max(23,2*q+s)
    hi=max(lo,4*q+2*s,(4*q*q+s-1)//s)
    return max(R(factorial(n-q-s)**2,factorial(n-2*q-s)*factorial(n))
               for n in range(lo,hi+1))

@lru_cache(None)
def placement(q,d):
    result=R(0)
    for i in range(q+1):
        endpoint=R(1) if i==0 else R(i+1,2)
        for p in pos_partitions(q-i):
            c=Counter(p)
            result+=endpoint*b**len(p)*prod(comb(d*k,j) for k,j in c.items())
    return result

def atan_partial(n,k):
    return sum(((-1)**j*R(1,(2*j+1)*n**(2*j+1)) for j in range(k)),R(0))
# 7 terms upper, 2 terms lower; Machin identity.
pi_up=4*(4*atan_partial(5,7)-atan_partial(239,2))
assert pi_up<R(355,113) and pi_up*pi_up/4<A and pi_up/2<b
assert (R(2)/A-R(1,3**22))**2>R(81,100)**2
assert A>=R(9,4) and A/9<=gamma and 3*A/20<=gamma and A/10<=gamma
assert K<1 and gamma<1
# elementary e upper bound: up through 1/5! plus geometric tail
assert sum((R(1,factorial(j)) for j in range(6)),R(0))+R(1,factorial(6))/(1-R(1,7))<R(11,4)
z=R(11,2)*A/23
def sumX(t):
    zt=z*t
    assert zt<1
    return sum((A*zt**k/(k+2) for k in range(30)),R(0))+A*zt**30/(32*(1-zt))
assert sumX(R(1))<R(11,5) and sumX(R(7,5))<4
x=R(11,5)
tail=x**8/(factorial(8)*(1-x/9))+R(11,4)**4/R(7,5)**31
assert tail<R(19702,1000000)

def upper(d,improved=False):
    generic_loss=1 if improved else 2
    pure_loss=4 if improved else 6
    identity=K*gamma**d
    pure=R(0)
    for q in range(1,8):
        av=A**q*K*gamma**max(0,d-generic_loss*q)/(2**q*factorial(q))
        cl=R(factorial(q)*factorial(N-2*q),2**q*factorial(N))*A**(2*q)*K*gamma**max(0,d-pure_loss*q)*placement(q,d)**2
        pure+=av if d==16 else min(av,cl)
    mixed=sum(A**(q+s)*factor_max(q,s)*cycle_weight(q,s)*
              (R(1) if q==1 and s>=21 else K*gamma**max(0,d-generic_loss*(q+s)))
              for q in range(1,8) for s in range(1,31))
    return identity+pure+mixed+tail

maxu=R(0); maxi=R(0)
for d in range(1,17):
    u=upper(d); v=upper(d,True)
    assert u<R(81,100)**2 and v<=u and v<R(87,100)*R(81,100)**2
    maxu=max(u,maxu);maxi=max(v,maxi)
    print(d, f'{float(u):.9f}', f'{float(v):.9f}')
print('largest original',float(maxu),'largest strengthened',float(maxi))
print('PASS: independent exact multiset arithmetic, 210 profiles, all 16 defect ranges.')
