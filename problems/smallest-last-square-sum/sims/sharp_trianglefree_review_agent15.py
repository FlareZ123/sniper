"""Independent arithmetic checks of Agent14 sharp triangle-free proof.
Reviewed exact manuscript blob 4c930d951f226752181d03ef4969c24895f09d7f.
Python 3 standard library. The all-order proof is analytic except for C5(3).
"""
from fractions import Fraction as F
from functools import lru_cache

for r in range(4,2000):
    h=F(0); p=r; k=None
    while h<F(1,8):
        if p%2==0:k=p//2
        p+=1
        if p>=r+2:h+=F(3,8*p)
    assert k is not None and 7*k<=6*r
    assert (r-k)**2>=F(r,4) or r==5
    if r<9:print('price',r,k)

@lru_cache(None)
def v(a):
    if not sum(a):return 0
    d=[a[(i-1)%5]+a[(i+1)%5] if a[i] else 99 for i in range(5)]
    m=min(d)
    return m*m+max(v(a[:i]+(a[i]-1,)+a[i+1:]) for i in range(5) if d[i]==m)

assert v((3,)*5)==173 and v.cache_info().currsize==182
print('C5(3)',v((3,)*5),'states',v.cache_info().currsize)

for d in range(5,400):
    n=2*(d+1); a=t=d+1;D=0
    while t>=2:D+=(a-1)**2+(a-2)**2;a-=1;t-=2
    if t==1:D+=2*(a-1)**2;a-=1
    D+=a*(2*a*a+1)//3
    k=d//2
    assert n*d*d-3*D==2*(k*(k-1) if d%2==0 else k*k-1)
print('1,996 harmonic thresholds, 395 crowns, 182 C5(3) states PASS')
