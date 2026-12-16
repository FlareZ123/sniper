#!/usr/bin/env python3
"""Exact diagnostics for the near-power rank-two theorem; no search premise."""
from math import comb, factorial
from random import Random

def v2(x):
    return (abs(x) & -abs(x)).bit_length()-1 if x else float('inf')

def per3(a,b,c,fac):
    # Six off-diagonal flows, paired by reversing their orientation.
    a,b,c=sorted((a,b,c))
    if c>a+b: return 0
    numerator=(fac[a]*fac[b]*fac[c])**2
    total=0
    for t in range((a+b+c)%2,a+b-c+1,2):
        x,y,z=(a+b-c-t)//2,(a+c-b-t)//2,(b+c-a-t)//2
        denom=fac[x]*fac[x+t]*fac[y]*fac[y+t]*fac[z]*fac[z+t]
        count,rem=divmod(numerator,denom)
        assert rem==0
        total+=(1 if t==0 else 2)*count
    return total

def small_exact():
    f=[factorial(i) for i in range(261)]
    census=0; orders=0
    for L in range(5,9):
        for a in range(2,L):
            if L<a+(a.bit_length()-1)+2: continue
            n=(1<<L)+a-2
            if n>260: continue
            target=n-2*(L-1)+v2(f[a]); best=float('inf')
            for i in range(n//3+1):
                for j in range(i,(n-i)//2+1):
                    k=n-i-j
                    best=min(best,v2(per3(i,j,k,f)))
                    census+=1
            assert best==target,(L,a,best,target)
            orders+=1
    return orders,census

def constructed(a,m):
    return sum(comb(a,r)*comb(m,r)*comb(m,a-r) for r in range(a+1))

def main():
    f=[factorial(i) for i in range(90)]
    rng=Random(23)
    for _ in range(300):
        m=rng.randrange(1,35); a=rng.randrange(1,2*m+1)
        assert per3(a,m,m,f)==f[m]**2*f[a]*constructed(a,m)
    checks=0
    for a in range(2,101):
        for extra in range(5):
            L=a+(a.bit_length()-1)+2+extra
            m=(1<<(L-1))-1
            assert v2(constructed(a,m))==a
            checks+=1
    orders,census=small_exact()
    print(f'PASS 300 independent six-flow identities; {checks} exact near-power construction valuations; {orders} exhaustive orders, {census} tripartite profiles')

if __name__=='__main__': main()
