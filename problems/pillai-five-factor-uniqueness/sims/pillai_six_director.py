#!/usr/bin/env python3
"""Global Pillai classifications k=2,...,6. SymPy supplies factor proposals;
all primes in proposals above the trial bound are certified recursively by
Lucas/Pocklington. No probable-prime decision is accepted as evidence.
Requires Python 3 and sympy (tested 1.14.0). Run normally or with -O.
"""
from collections import Counter
from functools import lru_cache
from math import gcd, isqrt, prod
from time import monotonic
from sympy import factorint

TRIAL = 100_000

@lru_cache(None)
def trial_prime(n):
    if n < 2: return False
    if n % 2 == 0: return n == 2
    return all(n % d for d in range(3, isqrt(n)+1, 2))

@lru_cache(None)
def certified_prime(n):
    if n <= TRIAL: return trial_prime(n)
    factors = verified_factor(n-1)
    # Full n-1 factorization; separate witnesses for each prime divisor.
    # If composite input is incorrectly proposed as a prime, this fails.
    for q in factors:
        for a in range(2, n):
            if pow(a,n-1,n) == 1 and gcd(pow(a,(n-1)//q,n)-1,n) == 1:
                break
        else:
            raise ArithmeticError(('missing Lucas witness',n,q))
    return True

@lru_cache(None)
def verified_factor(n):
    if n < 1: raise ArithmeticError(('nonpositive factor input',n))
    fs = {int(p):int(e) for p,e in factorint(n).items()}
    if any(p < 2 or e < 1 for p,e in fs.items()) or prod(p**e for p,e in fs.items()) != n:
        raise ArithmeticError(('invalid product',n,fs))
    if not all(certified_prime(p) for p in fs):
        raise ArithmeticError(('uncertified factor',n,fs))
    return fs

def prime(n):
    if n <= TRIAL: return trial_prime(n)
    return verified_factor(n) == {n:1}

def divisors(fs):
    ds = [1]
    for p,e in fs.items():
        ds = [d*p**j for j in range(e+1) for d in ds]
    return ds

def tasks(k):
    counts = Counter(); records = []
    def dfs(A,B,r,prefix):
        counts[r] += 1
        m = prefix[-1]+1 if prefix else 2
        # All quotients even; for odd n, the quotient is 2 mod 8.
        step,res = (8,2) if prefix and prefix[0]>2 else (2,0)
        U = (B*2**r-1)//A; U -= (U-res)%step
        L = B*(2*m-1)**r//(A*m**r)+1; L += (res-L)%step
        if L>U: return
        if r==2:
            for c in range(L,U+1,step):
                D=4*B-c*A; K=4*B*B-D*(B+1)
                if D<=0: raise ArithmeticError('bound')
                if K>0: records.append((prefix,A,B,c,D,K))
            return
        cap=(r*2**(r-1)*B-1)//(2**r*B-U*A)
        for q in range(m,cap+1):
            if B*(2*q-1)**r>=U*A*q**r: break
            if B%q and gcd(A,2*q-1)==1 and trial_prime(q):
                dfs(A*q,B*(2*q-1),r-1,prefix+(q,))
    dfs(1,1,k,())
    return counts,records

def solve(k):
    counts,rs=tasks(k); hits=[]; pairs=integral=0
    for prefix,A,B,c,D,K in rs:
        for u in divisors(verified_factor(K)):
            if u*u>=K: continue
            pairs+=1; v=K//u
            x,rx=divmod(u+2*B,D); y,ry=divmod(v+2*B,D)
            if rx or ry or x<=prefix[-1]: continue
            integral+=1
            if not prime(x) or not prime(y): continue
            ps=prefix+(x,y); n=prod(ps)
            if not (len(ps)==k and all(ps[i]<ps[i+1] for i in range(k-1)) and prod(2*p-1 for p in ps)+1==c*n):
                raise ArithmeticError(('bad solution',ps,c))
            hits.append((n,ps,c))
    print(f'k={k} prefixes={[counts[r] for r in range(k,1,-1)]} tasks={len(rs)} max_K={max((r[-1] for r in rs),default=0)} pairs={pairs} integral={integral} hits={sorted(hits)}',flush=True)
    return sorted(hits)

def main():
    t=monotonic(); allhits=[]
    for k in range(2,7): allhits+=solve(k)
    expected=[(23492890653051,(3,37,43,42307,116341),26),
              (8193613126657808805087106,(2,13,151,34649,64783,929765438293),46)]
    if allhits!=expected: raise ArithmeticError(('unexpected classification',allhits))
    print('PASS: complete global classification k=2,...,6; certified factor cache',verified_factor.cache_info(),'; prime cache',certified_prime.cache_info(),'; seconds',round(monotonic()-t,3),flush=True)

if __name__=='__main__': main()
