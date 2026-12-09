#!/usr/bin/env python3
"""Independent exact fixed-width moment recurrence, no polynomial coefficient expansion."""
from fractions import Fraction as F
from itertools import permutations
from math import factorial

# R has constant term zero and R(1)>0. Store d-1 seed moments.
class Moments:
    def __init__(self, r):
        self.r = r
        self.d = len(r)
        self.n = 0
        self.c = sum(r)
        self.bound = self.c
        self.seed = [F(1,j+1) for j in range(self.d-1)]
    def values(self, m):
        a = self.seed.copy()
        d = self.d
        for j in range(m-d+2):
            a.append((self.bound-sum((j+(self.n+1)*i)*self.r[i-1]*a[j+i-1]
                                    for i in range(1,d)))/((j+(self.n+1)*d)*self.r[-1]))
        return a
    def step(self):
        a = self.values(2*self.d-2)
        self.seed = [sum(self.r[i-1]*a[j+i] for i in range(1,self.d+1)) for j in range(self.d-1)]
        self.n += 1
        self.bound *= self.c

def pairs(K):
    P = Moments([8,-2,-4,1]) # z(4-z)(2-z^2)
    Q = Moments([2,1]) # t(2+t)
    prev = None
    for k in range(1,K+1):
        a = P.values(7)
        b = Q.values(1)
        # all entries scaled by 4^k
        full = 2*k*(4*a[2]-a[3])+k*(2*b[0]+b[1])
        # (4-z)(2-z)^2 = 16-20z+8z^2-z^3
        mixed = 8*(2*a[2]-a[3])+4*k*b[1]
        if k>1:
            mixed += 8*(k-1)*(16*prev[4]-20*prev[5]+8*prev[6]-prev[7])
        yield k,full,mixed
        prev = a
        P.step(); Q.step()

def brute(p,q):
    m=p+q; n=2*p+4*q
    # core A then B, A-leaves of B-core, B-leaves of A-core
    A=set(range(m))|set(range(2*m,2*m+q)); B=set(range(m,2*m))|set(range(2*m+q,n))
    adj=[set() for _ in range(n)]
    edges=[(a,b) for a in range(m) for b in range(m,2*m)]
    edges += [(m+p+i,2*m+i) for i in range(q)]
    edges += [(p+i,2*m+q+i) for i in range(q)]
    for a,b in edges: adj[a].add(b); adj[b].add(a)
    count=0
    for perm in permutations(range(n)):
        seen=set(); active=0
        for v in perm:
            if adj[v]<=seen:
                if v in B: break
                active+=1
            seen.add(v)
        else: count+=2**active
    return F(count,factorial(n))

if __name__=='__main__':
    first=None
    for k,full,mixed in pairs(1050):
        if k<=2:
            assert full/4**k==brute(0,k)
            assert mixed/4**k==brute(2,k-1)
        assert (mixed>full) if k<=1043 else (mixed<full)
        if mixed<full and first is None: first=k
        if k in (1,2,100,500,1000,1040,1043,1044,1048,1049,1050) or k==first or k==((first or 0)+1):
            ratio=mixed/full
            floor=ratio.numerator*10**12//ratio.denominator
            print(k, 'sign', (mixed>full)-(mixed<full), 'ratio enclosure', floor, floor+1, '/10^12', flush=True)
    assert first==1044
    assert brute(0,1)==F(7,6)
    print('first strict counterexample in p=2 subfamily:',first)
    print('literal four-vertex comparison: matching product 1, P4 product 49/36')
