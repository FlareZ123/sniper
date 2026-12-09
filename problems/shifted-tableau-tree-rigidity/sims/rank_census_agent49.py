#!/usr/bin/env python3
"""Exact finite diagnostics for the modular shifted-census reconstruction.
All computations use integer/Fraction arithmetic and the standard library.
The manuscript's proof has no finite cutoff assumption.
"""
from collections import defaultdict
from fractions import Fraction
from functools import lru_cache
from math import factorial
from shifted_tree_agent49 import up, parts


def ordinary(s,n,p=None):
    d={s:1}
    for _ in range(n):
        e=defaultdict(int)
        for v,a in d.items():
            for w in up(v):e[w]+=a
        d={w:a%p for w,a in e.items() if a%p} if p else dict(e)
    return d


def jump_terms(s,p):
    """Signed terms of X_p = D_p + e_p wedge + B_p wedge."""
    q=s
    while q:
        b=q&-q;q-=b;t=b<<p
        if not s&t:
            sign=(-1)**((s & (t-b)).bit_count()-1)
            yield s^b^t,sign
    b=1<<(p-1)
    if not s&b:yield s|b,(-1)**((s&(b-1)).bit_count())
    for i in range(1,(p-1)//2+1):
        b=1<<(i-1);c=1<<(p-i-1)
        if not s&(b|c):
            yield s|b|c,2*(-1)**(i+(s&(b-1)).bit_count()+(s&(c-1)).bit_count())


def prime_power_test():
    count=0
    for p in (3,5,7,11,13,17):
        for s in range(1<<min(5,p)):
            d=ordinary(s,p,p)
            e=defaultdict(int)
            for t,a in jump_terms(s,p):e[t]+=a
            e={t:a%p for t,a in e.items() if a%p}
            assert d==e,(p,s,d,e)
            count+=1
    print('coefficientwise U^p = X_p mod p PASS',count)


@lru_cache(None)
def eo(s,p,m):
    if m==0:return (1-s.bit_count()%2,s.bit_count()%2)
    e=o=0
    for t,b in jump_terms(s,p):
        x,y=eo(t,p,m-1);e+=b*x;o+=b*y
    return e,o


def mul(a,b,M):
    return tuple(sum(a[i]*b[j-i] for i in range(j+1)) for j in range(M+1))


def div(a,b,M):
    q=[]
    assert b[0]
    for j in range(M+1):
        q.append((a[j]-sum(q[i]*b[j-i] for i in range(j)))/b[0])
    return tuple(q)


def power(a,r,M):
    b=(Fraction(1),)+(Fraction(0),)*M
    for _ in range(r):b=mul(a,b,M)
    return b


def series(s,p,M):
    a=[eo(s,p,m) for m in range(M+1)]
    return tuple(tuple(Fraction(v[i],factorial(m)) for m,v in enumerate(a)) for i in (0,1))


def factor_test():
    count=0
    for p,M in ((5,8),(7,8),(11,6),(13,5),(17,4)):
        A,A_h=series(0,p,M)
        A_b,A_a=series(1,p,M)
        A_K,_=series(3,p,M)
        K=div(A_K,A,M)
        assert K[:3]==(1,0,5),(p,K[:3])
        for s in range(1<<min(6,(p-1)//2)):
            l=s.bit_count();r=l//2
            e,o=series(s,p,M);z=power(K,r,M)
            assert (e,o)==(mul(A_b if l%2 else A,z,M),mul(A_a if l%2 else A_h,z,M)),(p,s,e,o)
            assert sum(eo(s,p,1))==(-1)**((p-1)//2)+l%2
            count+=1
        eo.cache_clear()
    print('integer prime-jump factorization, K=1+5t^2+... PASS',count)


def min_steps_test():
    count=0
    for s in range(1<<6):
        ps=parts(s);l=len(ps);wanted={l+j:j*(j+1)//2+sum(max(0,j+i-a) for i,a in enumerate(ps,1)) for j in range(4)}
        d={s};got={l:0}
        for k in range(1,max(wanted.values())+1):
            d={w for v in d for w in up(v)}
            for w in d:got.setdefault(w.bit_count(),k)
        assert all(got[t]==k for t,k in wanted.items()),(s,got,wanted)
        count+=len(wanted)
    print('minimum row-extension distances PASS',count)


if __name__=='__main__':
    prime_power_test()
    factor_test()
    min_steps_test()
