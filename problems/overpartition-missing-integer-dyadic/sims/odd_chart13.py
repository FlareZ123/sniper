#!/usr/bin/env python3
"""Exact diagnostics for the odd-ray dyadic determinant-product filtration.

No floating-point operations. Finite tests support, but do not prove, the
unbounded chart, stabilization and eight-window elimination theorems.
"""
from collections import Counter
from functools import lru_cache
from math import gcd, isqrt
import argparse

@lru_cache(maxsize=None)
def divs(n):
    ds=[]
    for a in range(1,isqrt(n)+1):
        if n%a==0:
            ds.append(a)
            if a*a!=n: ds.append(n//a)
    return tuple(ds)

def val2(n):
    assert n != 0
    n=abs(n)
    return (n & -n).bit_length()-1

def rad_gt(a,b):
    """sqrt(2)*a > b, with both a and b signed integers."""
    if a>=0:
        if b<0: return True
        return 2*a*a>b*b
    if b>=0: return False
    return 2*a*a<b*b

def in_cone(x,y,s,t):
    return x>2*y>0 and x%2==1 and rad_gt(s-y,x+2*t) and rad_gt(s+y,x-2*t)

def unit(m):
    R=1<<m
    return (isqrt(2*R*R-1)-1)//2

def direct(m):
    R=1<<m
    z=isqrt(2*R*R-1)
    return sum(1 for u in range(1,(z-1)//2+1)
               for a in divs(R*R-2*u*u) if a%2 and a+2*u<=z)

def chart(m):
    R=1<<m
    out=Counter()
    xmax=isqrt(isqrt(8*R*R-1))
    for x in range(3,xmax+1,2):
        for y in range(1,(x+1)//2):
            if gcd(x,y)!=1: continue
            A=x*x-2*y*y
            if A*A>=2*R*R: continue
            t0=(R*pow(2*y,-1,x))%x
            B=3*R//x+1
            for t in range(t0+((-B-t0+x-1)//x)*x,B+1,x):
                s=(R-2*y*t)//x
                if not in_cone(x,y,s,t): continue
                assert x*s+2*y*t==R and t and s%2==0
                q=1+val2(y)+val2(t)
                assert 1<=q<m
                assert val2(s)==q
                out[(m-q,1 if t>0 else -1)]+=1
    return out

def tuples(r,sig):
    H=1<<r
    for Q in range(1,H if sig==1 else 3*H,2):
        P=H-sig*Q
        if P<=0 or P*P<=2*Q*Q: continue
        for x in divs(P):
            c=P//x
            for a in divs(Q):
                b=Q//a
                yield x,c,a,b

def alloc(r,q,sig):
    assert r>=1 and q>=1
    count=0
    for x,c,a,b in tuples(r,sig):
        s=c<<q
        accepted=[]
        for i in range(q):
            y=a<<i
            if 2*y>=x: break
            t=sig*(b<<(q-1-i))
            assert x*s+2*y*t==1<<(r+q)
            if in_cone(x,y,s,t):
                accepted.append(i)
        # The entire allocation set is an integer interval.
        assert not accepted or accepted==list(range(accepted[0],accepted[-1]+1))
        count+=len(accepted)
    return count

def stable(r,sig):
    count=0
    for x,c,a,b in tuples(r,sig):
        i=0
        while (2*a<<i)<x:
            if b*b < (2*c*c << (2*i)): count+=1
            i+=1
    return count

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-m',type=int,default=10)
    ap.add_argument('--stable-r',type=int,default=8)
    args=ap.parse_args()
    layer_cases=0; literal_total=0
    for m in range(1,args.max_m+1):
        observed=chart(m)
        expected=Counter()
        for r in range(1,m):
            for sig in [1,-1]:
                expected[(r,sig)]=alloc(r,m-r,sig)
                layer_cases+=1
        assert observed==expected,(m,observed,expected)
        C=direct(m)
        assert C==unit(m)+sum(observed.values()),(m,C,unit(m),observed)
        literal_total+=sum(observed.values())
    stable_cases=0
    for r in range(1,args.stable_r+1):
        for q in (3*r+7,3*r+8,5*r+13):
            for sig in [1,-1]:
                assert stable(r,sig)==alloc(r,q,sig),(r,q,sig)
                stable_cases+=1
    # An entire growing block, not just individual fixed layers, is removed
    # using the same cutoff for every term of the eight-window.
    block_cases=0
    for h in range(1,args.stable_r+1):
        m=4*h+7
        total=sum(alloc(r,m+j-r,sig) for j in range(8)
                  for r in range(1,h+1) for sig in [1,-1])
        assert total==8*sum(stable(r,sig) for r in range(1,h+1) for sig in [1,-1])
        block_cases+=1
    for m in range(1,100):
        bit=lambda j:isqrt(2<<(2*j))%2
        assert unit(m)%2==(1+bit(m-1)+bit(m))%2
        assert sum(unit(m+j) for j in range(8))%2==(bit(m-1)+bit(m+7))%2
    print(f'PASS: {args.max_m} direct chamber counts, {layer_cases} exact signed layers, '
          f'{literal_total} literal nonunit tuples; {stable_cases} stabilized layers, '
          f'{block_cases} full growing-block cancellations, 99 unit/window identities')

if __name__=='__main__': main()
