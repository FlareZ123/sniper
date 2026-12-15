from fractions import Fraction as F
from functools import lru_cache
from random import Random

def moments(vals,J=6):
    @lru_cache(None)
    def go(mask):
        w=sum(x for i,x in enumerate(vals) if mask>>i&1)
        if mask&(mask-1)==0:return tuple(w**j for j in range(J+1))
        p=[0]*(J+1); sub=(mask-1)&mask
        while sub:
            a,b=go(sub),go(mask^sub)
            for i in range(J+1):
                for j in range(J+1-i):p[i+j]+=a[i]*b[j]
            sub=(sub-1)&mask
        return tuple(sum(p[j]*w**(i-j) for j in range(i+1)) for i in range(J+1))
    return go((1<<len(vals))-1)

def check(v):
    d=len(v); a=moments(v);p={j:sum(x**j for x in v) for j in range(2,7)}
    assert a[1::2]==(0,0,0)
    assert F(a[2],a[0])==F((2*d-1)*p[2],6)
    assert F(a[4],a[0])==F((4*d*d-1)*(7*p[2]**2-2*p[4]),360)
    assert F(a[6],a[0])==F((2*d-1)*(2*d+1)*(2*d+3)*(24*p[6]-90*p[4]*p[2]+8*p[3]**2+93*p[2]**3),45360)

rng=Random(1707)
for d in range(2,9):
    for _ in range(15):
        v=[rng.randrange(-5,6) for _ in range(d-1)];v.append(-sum(v));check(v)
print('PASS 105 arbitrary balanced multisets d=2..8')
