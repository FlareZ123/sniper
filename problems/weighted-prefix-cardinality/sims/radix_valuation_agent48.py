"""Exact arithmetic diagnostics for Agent 48's radix and valuation note."""
from itertools import product
from math import comb
from fractions import Fraction

def greedy(W, s=2, r=2):
    a=[1]
    crossings=[]
    for k,target in enumerate(W,1):
        if not any(a):
            if target: return False,crossings
            continue
        L=next(j for j,x in enumerate(a) if x)
        a=[(a[j] if j<len(a) else 0)+(s-1)*(a[j-1] if j else 0) for j in range(len(a)+1)]
        rem=target
        for j in range(len(a)-1,-1,-1):
            take=min(a[j],rem//r**j)
            a[j]-=take
            rem-=take*r**j
        if rem: return False,crossings
        if any(a):
            newL=next(j for j,x in enumerate(a) if x)
            if r==2 and s==2:
                assert newL in (L,L+1)
                if newL>L:
                    assert target % 2**(L+1)==2**L
                    crossings.append((k,L))
    return True,crossings

def val2(x): return (x & -x).bit_length()-1

if __name__=="__main__":
    W=(2,1,0,0,50,4,4)
    assert not greedy(W)[0]
    # Check polynomial identity by integer coefficient arithmetic in q.
    import sympy as sp
    q=sp.symbols('q'); p=1-q
    S=p+q**2+p*q**4+6*p**3*q**2+p**2*q**4+p**2*q**5
    assert sp.expand(1-S-p*q*((1-2*q)**3+q**5))==0
    count=0
    for s in range(2,5):
        for r in range(2,s+1):
            M=1+(s-1)*r
            for W in product(*(range(0,min(M**k,12)+1,r) for k in range(1,5))):
                if sum(Fraction(w,M**k) for k,w in enumerate(W,1))<=1:
                    assert greedy(W,s,r)[0]
                    count+=1
    val_count=0
    for W in product(range(8),repeat=5):
        if sum(Fraction(w,3**k) for k,w in enumerate(W,1))>1: continue
        vals=[val2(w) for w in W if w]
        h=0
        while h in vals: h+=1
        if all(vals.count(j)==1 for j in range(h)):
            assert greedy(W)[0]
            val_count+=1
    print("PASS exact obstruction polynomial, generalized all-multiple profiles:",count,
          "valuation-criterion profiles:",val_count)
