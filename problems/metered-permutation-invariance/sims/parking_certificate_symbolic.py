"""Exact polynomial certificate for meters 2 and 3.
Offsets 0,1,... count downwards from the right boundary. -1 is invisible.
"""
from collections import Counter
from functools import lru_cache
from itertools import product


def states(t,L):
    for q in product(range(-1,L),repeat=t):
        hi=[x for x in q if x>=0]
        if len(set(hi))==len(hi):
            yield q


def add(a,b):
    d=max(len(a),len(b))
    return tuple((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0)
                 for i in range(d))


def scale(a,c):
    return tuple(c*x for x in a)


def mul1(a,c):
    # multiply by z+c
    return tuple(x+c*y for x,y in zip((0,)+a,a+(0,)))


def certificate(t,k,N):
    assert N>=(t+k)*t
    @lru_cache(None)
    def go(q,i):
        L=(i+1)*t
        if i==0:
            r=0
            while r in q:r+=1
            return (1,),(r,)
        assert N>=L
        Lnext=L-t
        tail=tuple(x if 0<=x<Lnext else -1 for x in q[1:])
        A,B=go(tail+(-1,),i-1)
        A=mul1(A,N-L);B=mul1(B,N-L)
        d=Counter()
        for p in range(L):
            v=p
            while v>=0 and v in q:v-=1
            if v<0:continue
            v=v if v<Lnext else -1
            d[tail+(v,)]+=1
        for q2,c in d.items():
            a,b=go(q2,i-1);A=add(A,scale(a,c));B=add(B,scale(b,c))
        return A,B
    def check(A,B):
        upper=add(mul1(B,N-t),scale(A,-t))
        lower=add(mul1(B,N-t+1),scale(A,-t))
        assert all(x<=0 for x in upper),(t,'upper',A,B,upper)
        assert all(x>=0 for x in lower),(t,'lower',A,B,lower)
    cnt=0
    for q in states(t,(k+1)*t):
        check(*go(q,k));cnt+=1
    for m in range(t,t+k):
        check(*go((-1,)*t,m))
    print('meter',t,'horizon',k,'n >=',N,'initial patterns',cnt,
          'prefix polynomials',k,'cache',go.cache_info(),flush=True)

if __name__=='__main__':
    certificate(2,7,18)
    certificate(3,11,42)
