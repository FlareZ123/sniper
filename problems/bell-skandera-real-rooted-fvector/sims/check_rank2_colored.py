"""Exact small-degree completion of the all-degree colored rank-two theorem."""
from functools import lru_cache
import sys

def moments(n,r):
    q,s=divmod(n,r)
    return (r-s)*q*q+s*(q+1)**2,(r-s)*q**3+s*(q+1)**3

def T2(n,r):
    p2,_=moments(n,r)
    return (n*n-p2)//2

def T3(n,r):
    p2,p3=moments(n,r)
    return (n**3-3*n*p2+2*p3)//6

@lru_cache(None)
def second_cap(d,s):
    q=(2*s+d)//(2*d)
    T=17719*d//10000+1 if d>=9 else d
    # Shifted-square trace, and variance from one root in (0,1).
    p2=max(T+2*q*s-d*q*q,(d-1+(s-1)**2+d-2)//(d-1))
    for m in set([max(1,q-1),max(1,q),q+1]):
        # For other d-1 roots, product |alpha-m|^2 >= m^-2.
        z=d-1;lo=0;hi=z
        while lo<hi:
            mid=(lo+hi)//2
            if mid**z*m*m>=z**z:hi=mid
            else:lo=mid+1
        p2=max(p2,2*m*s-d*m*m+(m-1)**2+lo)
    return min((s*s-p2)//2,T2(s,d))

def cubic_exclude(d,a,b,s):
    z=(d-1)*s*s-2*a*d
    assert z>=0
    x=3*d*d*b-(d-2)*(3*a*s*d-s**3*(d-1))
    return x>0 and x*x*(d-1)>(d-2)**2*z**3

def scan(d):
    T=17719*d//10000+1 if d>=5 else d
    count=0
    for n in range(d,3*d*d):
        L=T2(n,d);K=T3(n,d);m=n-n//d
        for t in range(m):
            a=L+t;b=K+T2(t,d-1)+1;count+=1
            s=max(n+1,T)
            while a>second_cap(d,s):s+=1
            if not cubic_exclude(d,a,b,s):
                raise AssertionError((d,n,t,a,b,s))
    return count

if __name__=='__main__':
    start=int(sys.argv[1]) if len(sys.argv)>1 else 3
    end=int(sys.argv[2]) if len(sys.argv)>2 else 29
    total=0
    for d in range(start,end+1):
        count=scan(d);total+=count;print(d,count,flush=True)
    print('PASS',total,flush=True)
