#!/usr/bin/env python3
"""Exact supporting checks for the all-size Fibonacci record-law proof.

No floating arithmetic, external libraries, random certificate, or enormous
finite census is needed. The manuscript proves the unbounded induction.
"""
from bisect import bisect_right
from fractions import Fraction as Q
from functools import lru_cache
from random import Random
from math import prod

F = [0, 1]
for _ in range(32):
    F.append(F[-1] + F[-2])
R = [x - 1 for x in F]
ONE = tuple(Q(1) for _ in F)


def weights(items):
    w = list(ONE)
    for i, x in items:
        w[i] = Q(x)
    return tuple(w)


@lru_cache(None)
def per(n, w=ONE):
    if n == 0:
        return Q(1)
    if n == 1:
        return w[3]
    if n == 2:
        return w[4] ** 2
    if n == 3:
        return w[3] * w[5] ** 2
    s = bisect_right(F, 2*n) - 1
    f,g,h,i,e = F[s],F[s-1],F[s-2],F[s-3],F[s-4]
    assert s >= 6 and f <= 2*n < f+g
    a = list(w)
    a[s-3] += w[s-1]**2/w[s]
    if n >= g:
        t = f-n-1
        assert 0 <= t <= h-1 and t<n
        return w[s]**(n-t)*per(t,tuple(a))
    t = n-h
    assert (i+1)//2 <= t < i and t<n
    a[s-4] += w[s-2]**2/w[s-1]
    return w[s-1]**(g-2*t-1)*w[s]**(2*t-i+1)*per(t,tuple(a))


def brute(n, w):
    """Independent row-by-row subset recursion, not a fold algorithm."""
    entries = {f:w[i] for i,f in enumerate(F) if f>=2}
    choices = [[(j-1,entries[i+j]) for j in range(1,n+1) if i+j in entries]
               for i in range(1,n+1)]
    @lru_cache(None)
    def go(mask):
        if mask == (1<<n)-1:
            return Q(1)
        return sum((x*go(mask|(1<<j)) for j,x in choices[mask.bit_count()]
                    if not mask>>j&1),Q(0))
    return go(0)


def log_interval(x, N=100):
    x=Q(x)
    assert x>=1
    z=(x-1)/(x+1)
    p=z
    low=Q(0)
    for q in range(N):
        low += 2*p/(2*q+1)
        p *= z*z
    return low,low+2*p/((2*N+1)*(1-z*z))


def constants():
    es=[Q('0.694'),Q('0.224'),Q('0.077'),Q('0.0165'),Q('0.001')]
    for x,lo,hi in [(2,'0.693','0.694'),(Q(5,4),'0.223','0.224'),
                    (Q(27,25),'0.076','0.077'),(Q(247,243),'0.016','0.0165'),
                    (3,'1.098','1.099'),(Q(3,2),'0.405','0.406'),
                    (10,'2.302','2.303')]:
        l,u=log_interval(x)
        assert Q(lo)<l<=u<Q(hi),(x,lo,hi)
    A=B=C=Q(1)
    states=[(A,B,C)]
    for _ in range(6):
        A,B,C=C,1+B*B/A,1+C*C/B
        states.append((A,B,C))
    assert states[1]==(1,2,2)
    assert states[2]==(2,5,3)
    assert states[3]==(3,Q(27,2),Q(14,5))
    assert states[4]==(Q(14,5),Q(247,4),Q(1067,675))
    a,b,c=states[4]
    assert a/b**2<es[4]
    a,b,c=states[5]
    assert a<2 and c<2 and b>1000
    tail=Q(1,100000)
    assert Q(8,3*10**6)<tail
    gamma=Q('0.382')
    assert (3-2*gamma)**2<5 and gamma<1
    assert sum(es)+tail<Q('1.02')
    assert sum(e*gamma**(i+1) for i,e in enumerate(es))+gamma**6*tail<Q('0.303')
    # Exact rational margins used in the analytic proof.
    c=Q('0.303');D=Q('1.02')
    assert Q('0.223')*Q(8,5)-Q('0.319')==Q('0.0378')
    assert Q('0.0378')*(F[9]-1)>D
    assert Q('1.306')-Q('3.300')*gamma==Q('0.0454')
    assert Q('0.0454')*(F[10]-1)>D
    assert Q('0.223')+Q('0.390')-Q('0.709')*Q(5,8)==Q('0.169875')
    assert Q('0.169875')*(F[10]-1)+Q('0.390')>D
    assert 2*(Q('0.693')+Q('0.223'))-Q('1.099')-2*c==Q('0.127')
    assert 10*Q('0.127')>D
    assert 2*(Q('0.693')+Q('0.223')+Q('0.076'))-Q('1.099')-2*c==Q('0.279')
    assert 4*Q('0.279')>D
    assert 2*(Q('0.693')+Q('0.223')+Q('0.076')+Q('0.016'))-Q('0.694')-2*c==Q('0.716')
    assert 2*Q('0.716')>D
    assert Q('2.016')-Q(4,61)-c>D
    return states


def base():
    counts=[per(n) for n in range(R[13]+1)]
    assert all(x>0 and x.denominator==1 for x in counts)
    counts=[int(x) for x in counts]
    records=[]
    best=1
    for n in range(2,len(counts)):
        if counts[n]**best>counts[best]**n:
            records.append(n);best=n
    assert records==R[5:14],records
    for j in range(6,14):
        s=R[j-1]
        for n in range(s+1,R[j]):
            assert counts[n]**s<counts[s]**n,(j,n)
    return records


def weighted_checks(states):
    rng=Random(33)
    brute_count=0
    for n in range(1,23):
        for _ in range(4):
            w=weights((i,Q(rng.randint(1,7),rng.randint(1,7))) for i in range(3,12))
            assert per(n,w)==brute(n,w),(n,w)
            brute_count+=1
    dominant=adjacent=0
    for m in range(1,6):
        A,B,C=states[m]
        X=states[m-1][1]
        for l in range(3,12 if m<=3 else 9):
            tw=weights([(l+1,A),(l,B),(l-1,C)])
            sw=weights([(l+2,X),(l+1,A),(l,B)])
            T=per(R[l],tw)
            for n in range(R[l]+1):
                assert per(n,tw)<=T,(m,l,n)
                dominant+=1
            for n in range(R[l+1]+1):
                assert per(n,sw)<=X**(F[l-1]+1)*T,(m,l,n)
                adjacent+=1
    return brute_count,dominant,adjacent


if __name__=='__main__':
    states=constants()
    records=base()
    print('PASS exact logarithmic intervals, state bounds, rational margins')
    print('PASS all n<=232, strict records:',records)
    brute_count,dominant,adjacent=weighted_checks(states)
    print(f'PASS {brute_count} independent weighted brute checks, '
          f'{dominant} weighted endpoint and {adjacent} adjacent-scale diagnostics')
