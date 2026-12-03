from fractions import Fraction as F
from functools import lru_cache
from math import prod
@lru_cache(None)
def gb(n,k,q):
    if n<0 or k<0 or k>n:return F(0)
    if k==0 or k==n:return F(1)
    return gb(n-1,k,q)+q**(n-k)*gb(n-1,k-1,q)
def qi(n,q):return (q**n-1)/(q-1)
@lru_cache(None)
def H(u,n,q):
    if u<0 or n<0 or u<n or u>2*n:return F(0)
    if u==n:return F(1)
    return H(u-1,n-1,q)+(q**(2*n)-q**(u-1))*H(u-1,n,q)
@lru_cache(None)
def DH(u,n,l,q):
    if u<0:return F(0)
    if l==0:return H(u,n,q)
    return q**u*DH(u,n,l-1,q)+(q**(u-1)*(q**u-1)*DH(u-1,n,l-1,q) if u else 0)
def R(u,n,l,q):return gb(u,l,q)*DH(u-l,n-l,l,q)
def ratio(n,d,l,q):
    return q**(l*(n-l))*sum(q**(-j*(j+1)//2)*gb(d,j,1/q)*gb(n-j,l-j,q) for j in range(min(l,d)+1))
def old_ratio(n,d,l,q):
    u=n+d;s=n-d
    return sum(q**(l*(u-l)-j*(l+2*d)+(3*j*j-j)//2)*gb(s,l-j,q)*gb(d,j,q*q)*prod(1+q**h for h in range(1,j+1)) for j in range(max(0,l-s),min(l,d)+1))
def run():
    c=0
    for q in map(F,(2,3,F(3,2),F(5,4))):
        for n in range(21):
            for d in range(n+1):
                for l in range(n+1):
                    rat=ratio(n,d,l,q)
                    assert R(n+d,n,l,q)==H(n+d,n,q)*rat,(q,n,d,l)
                    assert old_ratio(n,d,l,q)==rat,(q,n,d,l)
                    c+=1
    print('independent D-recurrence and product ratio identities',c)
    c=0
    for q in map(F,(2,3,F(3,2),F(5,4))):
        for n in range(1,21):
            for u in range(n,2*n+1):
                assert H(u,n,q)==H(u-1,n-1,q)+(q-1)*q**(u-1)*qi(u-1,q)*H(u-2,n-1,q),(q,n,u)
                c+=1
    print('two-rise recurrence',c)
if __name__=='__main__':run()
