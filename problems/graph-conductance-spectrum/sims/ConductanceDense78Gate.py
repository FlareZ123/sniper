from math import comb
from functools import lru_cache

@lru_cache(None)
def absnum(a,cap,d,c):
    r,b=divmod(a,cap)
    return sum(comb(r,i)*sum(abs(c+(2*i-r)*cap+s*b+t*d) for s in [-1,1] for t in [-1,1]) for i in range(r+1)),2**(r+2)

def gate(n,L,q,d,M):
    k,odd=divmod(n,2);u=n-2*q-odd
    if odd:
        B=min((L-1)*q,L*u)+L+min(u,L)
        c=n-1-L;d=L if u else 0
    else:
        B=min((L-1)*q,u*d);c=0
    if M<max(q,L) or 2*M>2*L*q+B or 2*M>L*n or (not odd and not u and d):
        return False
    a=min((L-1)*q,2*L*q+B-2*M); num,den=absnum(a,L-1,d,c)
    return den*(2*(k*k-(5-odd)*k+1)+9*q-M)<=5*num
