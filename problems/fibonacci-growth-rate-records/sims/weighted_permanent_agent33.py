"""Exact weighted Fibonacci anti-diagonal permanent recursion (U),(L)."""
from bisect import bisect_right
from fractions import Fraction
from functools import lru_cache
from itertools import permutations
from math import log, prod

F=[0,1]
for _ in range(50):
    F.append(F[-1]+F[-2])

@lru_cache(None)
def per(k,ws):
    if k==0:
        return Fraction(1)
    j=bisect_right(F,2*k)-1
    w=list(ws[:j+1])
    if k<4:
        W={F[i]:w[i] for i in range(2,j+1)}
        return sum((prod(W.get(i+p[i-1],0) for i in range(1,k+1))
                    for p in permutations(range(1,k+1))), Fraction(0))
    f,g,h,i,e=F[j],F[j-1],F[j-2],F[j-3],F[j-4]
    if k>=g:
        t=f-k-1
        w[j-3]+=w[j-1]**2/w[j]
        return w[j]**(k-t)*per(t,tuple(w))
    a=k-h
    b=i-a-1
    assert b>=0 and a>=b+1
    w[j-3]+=w[j-1]**2/w[j]
    w[j-4]+=w[j-2]**2/w[j-1]
    return w[j-1]**(g-2*a-1)*w[j]**(2*a-i+1)*per(a,tuple(w))

def brute(k,ws):
    W={F[i]:ws[i] for i in range(2,len(F))}
    # Independent row-by-row subset recursion, positive rational weights.
    @lru_cache(None)
    def rec(mask):
        i=mask.bit_count()+1
        if i>k:
            return Fraction(1)
        return sum((W.get(i+j,0)*rec(mask|1<<(j-1))
                    for j in range(1,k+1)
                    if not mask>>(j-1)&1 and i+j in W),Fraction(0))
    return rec(0)

def state_sequence(n):
    A=B=C=Fraction(1)
    ans=[(A,B,C)]
    for _ in range(n):
        A,B,C=C,1+B*B/A,1+C*C/B
        ans.append((A,B,C))
    return ans

if __name__=="__main__":
    from random import Random
    rng=Random(33)
    W=(Fraction(1),)*len(F)
    known=[1,1,1,1,2,1,2,4,2,1,4,4,20,4,5,1,20,24,8,96,200,24,4,25,1,3,200,48,288,48,64,2304,1600,10800,288,432,8,675,650,1,26,9,10400,1600,576,2304,23040,576,2560,1024,368640,516096,128000,2240000,5832000]
    for k,v in enumerate(known):
        assert per(k,W)==v,(k,per(k,W),v)
    for k in range(1,21):
        for _ in range(3):
            ws=tuple(Fraction(rng.randrange(1,8),rng.randrange(1,8)) for _ in F)
            assert per(k,ws)==brute(k,ws),(k,ws)
    states=state_sequence(6)
    A,B,C=states[5]
    assert A<2 and C<2 and B>1000
    es=[1+A/B**2 for A,B,C in states]
    for j in range(3,18):
        x=prod(es[i-1]**(F[j-2*i]-1) for i in range(1,(j-3)//2+1))
        assert x==per(F[j]-1,W),(j,x,per(F[j]-1,W))
    print("PASS OEIS prefix, 60 random rational weighted brute checks, exact endpoint identities, state separation")
