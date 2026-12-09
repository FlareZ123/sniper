"""Verify exact order certificates and new disjoint exponent progressions.
No external libraries. Do not run with -O. All pow calls are modular.
"""
from math import gcd,lcm

def prime_factors(n):
    p=2
    while p*p<=n:
        if n%p==0:
            yield p
            while n%p==0:n//=p
        p+=1
    if n>1:yield n

def order_check(a,N,h):
    assert gcd(a,N)==1 and N>1 and h>0
    assert pow(a,h,N)==1
    assert all(pow(a,h//p,N)!=1 for p in prime_factors(h))

# a, k, exact ord_B, exact ord_(|q*d|), quotient t0, exact quotient period
old=[(55,132),(145,320),(621,920),(70,1120)]
rows=[
    (3,-64,191,32,5921,12224),
    (-3,85,17,256,8449,17408),
    (9,-10,359,6,6103,17232),
    (81,-115,387,3740,9652941,115790400),
    (6561,10,30742971,82010,9449759700096891,16539275699217600),
    (43046721,-1,28459176089473,2,211430362421893374723,2450148369108478357120),
]
prior=old[:]
for a,k,b,h,t,P in rows:
    q=a-1;B=1+a*q*k;d=k*(a*k-1);Q=abs(q);D=abs(q*d)
    assert gcd(a,k)==1 and gcd(abs(B),Q*D)==1
    order_check(a,abs(B),b);order_check(a,D,h)
    n=(pow(a,h,Q*D)-1)//D
    assert gcd(n,Q)==gcd(b,h)==1
    m=(t-1)//h
    assert t==1+h*m and 1<t<=P and t%2==1 and t%b==0
    assert (n*m-(1 if q*d>0 else -1))%Q==0
    assert P==h*lcm(Q,b)
    M=abs(q*q*B*d)
    target=1+q*d*(1+q*(k-1))
    assert pow(a,t-1,M)==target%M
    assert pow(a,P,M)==1
    order_check(a,M,P)
    s=0;z=abs(a)
    while z>1:
        assert z%3==0
        z//=3;s+=1
    v,T=s*t,s*P
    assert all((v-v0)%gcd(T,T0)!=0 for v0,T0 in prior)
    prior.append((v,T))
    print('a,k',a,k,'B',B,'orders',b,h,'v,T',v,T)
print('six exact minimal periods and pairwise-disjoint progressions PASS')
