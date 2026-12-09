#!/usr/bin/env python3
"""Exact local Smith-valuation probe checks (finite truncated polynomial rings)."""
from itertools import product, permutations, combinations
from functools import lru_cache
from random import Random
from fractions import Fraction

class Ring:
    def __init__(self,p,k):
        self.p=p; self.k=k; self.q=p**k
        self.digits=[tuple(a//p**j%p for j in range(k)) for a in range(self.q)]
        self.add=[[sum((a+b)%p*p**i for i,(a,b) in enumerate(zip(x,y))) for y in self.digits] for x in self.digits]
        self.mul=[[sum(sum(x[j]*y[i-j] for j in range(i+1))%p*p**i for i in range(k)) for y in self.digits] for x in self.digits]
        self.neg=[sum((-a)%p*p**i for i,a in enumerate(x)) for x in self.digits]
        self.val=[next((i for i,a in enumerate(x) if a),k) for x in self.digits]
    def sum(self,l):
        a=0
        for b in l:a=self.add[a][b]
        return a
    def power(self,e):return self.p**e if e<self.k else 0

@lru_cache(None)
def ring(p,k):return Ring(p,k)
@lru_cache(None)
def perms(n):
    return [(s,sum(s[i]>s[j] for i in range(n) for j in range(i+1,n))%2) for s in permutations(range(n))]

def det(M,R):
    d=0
    for s,odd in perms(len(M)):
        t=1
        for i,j in enumerate(s):t=R.mul[t][M[i][j]]
        d=R.add[d][R.neg[t] if odd else t]
    return d

def one(R,e,U,V):
    n=len(e);r=len(V)
    W=[[R.sum(R.mul[U[i][t]][V[t][j]] for t in range(r)) for j in range(n)] for i in range(n)]
    for i in range(n):W[i][i]=R.add[W[i][i]][R.power(e[i])]
    d=det(W,R); s=min(R.k,sum(e[:max(n-r,0)])); assert R.val[d]>=s
    if 0<r<n and e[n-r]>0 and s<R.k:
        # Leading coefficient is the sum of maximal-valuation minor products.
        t=e[n-r];H={i for i in range(n) if e[i]>t};E={i for i in range(n) if e[i]==t}
        S=ring(R.p,1); z=0
        for J in combinations(sorted(E),r-len(H)):
            I=sorted(H|set(J)); a=det([[U[i][j]%R.p for j in range(r)] for i in I],S)
            b=det([[V[i][j]%R.p for j in I] for i in range(r)],S)
            z=(z+a*b)%R.p
        assert R.digits[d][s]==z, (e,U,V,d,z,s)
    return R.val[d]==s

def exhaustive():
    R=ring(3,2); count=0; report=[]
    for e in [(a,b) for a in range(3) for b in range(a,3)]:
        s=min(R.k,e[0]); succ=0
        for u0,u1,v0,v1 in product(range(R.q),repeat=4):
            succ+=one(R,e,[[u0],[u1]],[[v0,v1]]);count+=1
        assert Fraction(succ,R.q**4)>=Fraction(1,16)
        report.append((e,s,succ,R.q**4))
    return count,report

def randomized():
    rng=Random(8302043);count=0
    for p,k in [(3,2),(3,3),(5,2),(7,2)]:
        R=ring(p,k)
        for n in range(2,6):
            for r in range(1,n):
                for _ in range(75):
                    e=sorted(rng.randrange(k+1) for i in range(n))
                    U=[[rng.randrange(R.q) for j in range(r)] for i in range(n)]
                    V=[[rng.randrange(R.q) for j in range(n)] for i in range(r)]
                    one(R,e,U,V);count+=1
    return count

def decode():
    rng=Random(8304);count=0
    for n in range(1,16):
        for k in range(2,14):
            for _ in range(100):
                e=sorted(rng.randrange(k+1) for i in range(n))
                s=[min(k,sum(e[:max(n-r,0)])) for r in range(min(k-1,n)+1)]
                if s[0]<k:
                    assert s[-1]==0
                    reconstructed=[s[i-1]-s[i] for i in range(1,len(s))]
                    assert [x for x in reconstructed if x]==list(reversed([x for x in e if x]))
                count+=1
    return count

if __name__=='__main__':
    n,report=exhaustive();print('exhaustive local ring probes:',n,'PASS',report)
    print('random exact local ring probes:',randomized(),'PASS')
    print('Smith-profile decoding identities:',decode(),'PASS')
