#!/usr/bin/env python3
"""Independent exact census and upper-bound certificate for Lazorec's S_n problem.
No external packages. Analytic proof covers all n; this is a finite diagnostic.
"""
from math import comb, factorial, lcm
from itertools import permutations
from collections import Counter
from functools import lru_cache

@lru_cache(None)
def classes(n,lo=1):
    # Number of labelled permutations with all cycles at least lo,
    # grouped by lcm and parity. Choose the disjoint supports of cycles of lo.
    if n==0: return {(1,0):1}
    if lo>n: return {}
    out={}
    for r in range(n//lo+1):
        m=n-r*lo
        multiplicity,rem=divmod(factorial(n),factorial(m)*lo**r*factorial(r))
        assert rem==0
        for (d,p),c in classes(m,lo+1).items():
            key=(lcm(d,lo) if r else d,(p+r*(lo-1))%2)
            out[key]=out.get(key,0)+multiplicity*c
    return out

def sums(n):
    cs=classes(n)
    assert sum(cs.values())==factorial(n)
    return tuple(sum(d*c for (d,p),c in cs.items() if p==q) for q in (0,1))

def literal(n):
    a=b=0
    for p in permutations(range(n)):
        seen=set(); lengths=[]
        for i in range(n):
            if i in seen: continue
            j=i; k=0
            while j not in seen:
                seen.add(j); j=p[j]; k+=1
            lengths.append(k)
        if (n-len(lengths))%2: b+=lcm(*lengths)
        else: a+=lcm(*lengths)
    return a,b

def main():
    e=[1,1]; o=[0,0]
    for n in range(2,1001):
        e.append(e[-1]+(n-1)*o[-2]); o.append(o[-1]+(n-1)*e[-2])
    for n in range(1001):
        k=n//4; q=2**k
        assert e[n]%q==o[n]%q==0
        assert e[n]//q%2==((k+1)%2 if n%4<2 else 1)
        assert o[n]//q%2==(k%2 if n%4<2 else 1)
    assert 11**8<4096*4**8 and 9**4<2*8**4
    for n in range(88,92):
        assert 4*4096*9**n < n*8**n*2**(n//4+1)
    for n in range(8,88):
        # Count ordered lists of j positive lengths, divided by j!;
        # the cycle-product weight cancels each k in the cycle denominator.
        b=sum(factorial(n)//factorial(j)*comb(n-1,j-1) for j in range(1,n+1))
        assert 4*b < n*factorial(n)*2**(n//4+1)
    expected=[(7,6),(31,36),(211,260),(1411,1860),(12601,18732)]
    for n in range(2,61):
        a,b=sums(n); q=2**(n//4+1)
        assert b%(2*q)==(0 if n%8<2 else q)
        assert (b-2*o[n])%(2*q)==0
        if 3<=n<=7: assert (a,b)==expected[n-3]
        if n>=3: assert b%a!=0
        if n<=9: assert (a,b)==literal(n)
    print('PASS: 1001 normalized involution degrees; 80 closed-form finite bounds; 4 geometric bases; 59 exact cycle sums; 8 literal permutation censuses.')

if __name__=='__main__': main()
