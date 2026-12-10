"""Exact deadline splits and tail-budgeted carries for weighted profiles.
A profile is dict[(a,b)] = multiplicity, a,b nonnegative, a+b>=1.
The routines are exact arithmetic, not UD recognition.
"""
from collections import Counter
from math import comb
from fractions import Fraction
from itertools import combinations
import random

def normalized(C):
    C=Counter({(a,b):n for (a,b),n in C.items() if n})
    assert C and all(a>=0 and b>=0 and a+b>=1 and n>0 for (a,b),n in C.items())
    assert sum(n for (a,b),n in C.items() if a==0)<=1
    return C

def weights(C):
    W=Counter()
    for (a,b),n in C.items():W[a+b]+=n*2**a
    return W

def deficit(C):
    """Integer coefficients of Q(p)=1-sum n p^a (1-p)^b."""
    K=max(a+b for a,b in C);q=[0]*(K+1);q[0]=1
    for (a,b),n in C.items():
        for j in range(b+1):q[a+j]-=n*(-1)**j*comb(b,j)
    return q

def sign(q):
    return next((1 if x>0 else -1 for x in q if x),0)

def tail(C,j,S):
    def g(r,s):
        if s<0:return 0
        if not r:return 3**s
        return sum(comb(v+r-1,r-1)*3**(s-v) for v in range(s+1))
    return g(j,S)-sum(n*(g(j-a,S-b) if a<j else 2**(a-j)*g(0,S-b-a+j)) for (a,b),n in C.items())

def latest_split(C,d,deadlines):
    """Deadlines nondecreasing; output sorted chosen B's.
    Caller supplies all deadlines at which cumulative splits are required."""
    C=normalized(C);pool=sorted(b for (a,b),n in C.items() if a==d for _ in range(n))
    assert deadlines==sorted(deadlines)
    chosen=[]
    for t in reversed(deadlines):
        ids=[i for i,b in enumerate(pool) if b<=t]
        assert ids,'deadline infeasible'
        chosen.append(pool.pop(ids[-1]))
    P=C.copy()
    for b in chosen:
        P[d,b]-=1;P[d-1,b+1]+=2
    P=normalized(P)
    assert weights(P)==weights(C)
    return P,sorted(chosen)

def earliest_carry(C,d):
    """Largest prefix counts of rank-d carries under H_(d+1) budget.
    Requires all H_d coefficients nonnegative; check separately.
    """
    C=normalized(C)
    assert max(a for a,b in C)==d
    P=C.copy();used=0;chosen=Counter()
    for b in sorted(b for (a,b),n in C.items() if a==d and b>=1):
        cap=C[d,b]//2
        # Depth k=d+b; H_(d+1) at degree b-1.
        stock=sum(tail(C,d,s) for s in range(b))
        assert stock>=used
        n=min(cap,stock-used)
        if n:
            P[d,b]-=2*n;P[d+1,b-1]+=n
            chosen[b]+=n;used+=n
    P=normalized(P)
    assert weights(P)==weights(C)
    return P,chosen

def greedy_feasible(C):
    W=weights(C);free=[1]
    for k in range(1,max(W)+1):
        F=[0]*(k+1)
        for j,n in enumerate(free):F[j]+=n;F[j+1]+=n
        t=W[k]
        for j in range(k,-1,-1):
            n=min(F[j],t//2**j);F[j]-=n;t-=n*2**j
        if t:return False
        free=F
    return True

def demo():
    # An artificial profile, not a literal code (six identical types at
    # length 3 exceed literal capacity); it exhibits the sharp equality case.
    C={(0,2):1,(2,1):6}
    P,S=latest_split(C,2,[1])
    R,T=earliest_carry(P,2)
    assert deficit(C)==[0,2,-7,6]
    assert deficit(P)==[0,0,-2,3]
    assert deficit(R)==[0,0,0,0]
    assert all(tail(P,2,s)>=0 for s in range(10))
    assert all(tail(R,3,s)>=0 for s in range(10))
    assert greedy_feasible(R)
    print('equality example',C,'splits',S,'carries',dict(T),'final',dict(R))

def self_test():
    rng=random.Random(92655)
    count=0
    for _ in range(600):
        pool=sorted(rng.randrange(1,10) for _ in range(rng.randrange(1,11)))
        n=rng.randrange(1,len(pool)+1)
        feasible=sorted(rng.sample(range(len(pool)),n))
        deadlines=sorted(pool[i]+rng.randrange(4) for i in feasible)
        C=Counter((3,b) for b in pool);C[0,2]=1
        P,chosen=latest_split(C,3,deadlines)
        for ids in combinations(range(len(pool)),n):
            v=[pool[i] for i in ids]
            if all(x<=t for x,t in zip(v,deadlines)):
                assert all(x<=y for x,y in zip(v,chosen))
                count+=1
    print('latest split dominance comparisons',count)
    count=0
    for _ in range(600):
        caps=[rng.randrange(5) for i in range(6)]
        stock=sorted(rng.randrange(12) for i in range(6))
        G=[];used=0
        for c,h in zip(caps,stock):
            used=min(h,used+c);G.append(used)
        def rec(i,u):
            nonlocal count
            if i==len(caps):count+=1;return
            for v in range(u,min(stock[i],u+caps[i])+1):
                assert v<=G[i]
                rec(i+1,v)
        rec(0,0)
    print('earliest carry prefix schedules',count)
    demo()

if __name__=='__main__':self_test()
