#!/usr/bin/env python3
"""Exact witnesses and independent small-order checks for rational cyclic filters.
No external dependencies. All vectors and polynomial arithmetic are integer.
"""
from itertools import product, combinations
from math import gcd, lcm, isqrt
from fractions import Fraction
import argparse


def prime_powers(n):
    out = []
    p = 2
    while p*p <= n:
        if n % p == 0:
            q = 1
            while n % p == 0:
                n //= p
                q *= p
            out.append((p, q))
        p += 1
    if n > 1:
        out.append((n, n))
    return out


def phi(n):
    return n if n == 1 else prod(q-q//p for p, q in prime_powers(n))


def prod(xs):
    z = 1
    for x in xs:
        z *= x
    return z


def mul(a, b):
    c = [0]*(len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i+j] += x*y
    return c


def geom(p, q, flip=False):
    a = [0]*(q-q//p+1)
    for j in range(p):
        a[j*(q//p)] = (-1)**j if flip else 1
    return a


def base_product(powers, mask=0):
    a = [1]
    for i, (p, q) in enumerate(powers):
        a = mul(a, geom(p, q, (mask >> i)&1))
    return a


def nonflat(a):
    return min(a) >= 0 and len(set(x for x in a if x)) >= 2


def optimal(n, full=True):
    assert n >= 2
    pp = prime_powers(n)
    if not full:
        p = pp[0][0]
        return mul(geom(p, p), [1, 1]), [p]
    if n == 2:
        return [1, 2, 1], [2]
    if pp[0] != (2, 2):
        a = base_product(pp)
        return (a if nonflat(a) else mul(a, [1, 2])), [q for p, q in pp]
    pp = pp[1:]
    a = base_product(pp)
    for mask in range(1, 1 << len(pp)):
        b = base_product(pp, mask)
        if nonflat(b):
            return b, [q*(2 if (mask >> i)&1 else 1) for i, (p, q) in enumerate(pp)]
    b = mul(a, [1, 1])
    return (b if nonflat(b) else mul(b, [1, 2])), [2]+[q for p, q in pp]


def ramanujan(d, j):
    # Prime-power Ramanujan sums, then multiplicativity. Exact over Z.
    a = 1
    for p, q in prime_powers(d):
        if j % q == 0:
            a *= q-q//p
        elif j % (q//p) == 0:
            a *= -q//p
        else:
            return 0
    return a


def witness(n, a, ds, full=True):
    assert nonflat(a) and all(n%d == 0 and d>1 for d in ds)
    M = 1+sum(phi(d) for d in ds)
    y = [M+sum(ramanujan(d,j) for d in ds) for j in range(n)]
    assert min(y)>0 and nonflat(y)
    z = [sum(x*y[(j-i)%n] for i,x in enumerate(a)) for j in range(n)]
    assert len(set(z)) == 1 and z[0] == M*sum(a)
    period = next(d for d in range(1,n+1) if n%d==0 and all(y[j]==y[(j+d)%n] for j in range(n)))
    assert period == lcm(*ds) and (not full or period == n)
    return y


# Independent small-order exact lower-bound search. Generate cyclotomics
# via t^d-1 divided by all proper divisor factors (not the classification).
def divisors(n):
    return [d for d in range(1,n+1) if n%d==0]


def divexact(a,b):
    a = a[:]
    r = [0]*(len(a)-len(b)+1)
    for i in range(len(r)-1,-1,-1):
        assert a[i+len(b)-1]%b[-1]==0
        r[i] = a[i+len(b)-1]//b[-1]
        for j, x in enumerate(b):
            a[i+j] -= r[i]*x
    assert not any(a)
    return r


CYC = {1:[-1,1]}

def cyc(d):
    if d not in CYC:
        a = [-1]+[0]*(d-1)+[1]
        for q in divisors(d)[:-1]:
            a = divexact(a,cyc(q))
        CYC[d] = a
    return CYC[d]


def possible_linear(a):
    # Normalize h(t)=u+t: the leading coefficient of a is +1, so a
    # nonnegative product forces the t-coefficient of h to be >0.
    # h constant is handled separately. Nonnegative u*a[i]+a[i-1]
    # gives an exact closed interval in Q. F>0 excludes only finitely many
    # u unless all coefficient affine functions are identical or zero.
    aa = a+[0]
    bb = [0]+a
    lo = Fraction(0)
    hi = None
    for x,y in zip(aa,bb):
        if x>0: lo=max(lo,Fraction(-y,x))
        elif x<0:
            b=Fraction(-y,x)
            hi=b if hi is None else min(hi,b)
        elif y<0: return False
    if hi is not None and hi<lo:return False
    if hi==lo:return nonflat([lo*x+y for x,y in zip(aa,bb)])
    # The last coefficient is 1, so F=0 exactly when every coefficient
    # is either 0 or 1. Three distinct u suffice to escape that condition
    # if any affine coefficient has nonzero slope (a[0]=1).
    vals=[lo+1,lo+2,lo+3] if hi is None else [lo+(hi-lo)*i/4 for i in (1,2,3)]
    return any(nonflat([u*x+y for x,y in zip(aa,bb)]) for u in vals)


def independent_lower(n, threshold, full=True):
    ds=divisors(n)[1:]
    budget=threshold-1
    nodes=0
    def rec(k, a, L):
        nonlocal nodes
        nodes+=1
        if (L==n if full else L>1):
            slack=budget-(len(a)-1)
            assert slack<=1, (n,threshold,a,L,slack)
            assert not nonflat(a), (n,threshold,a,L)
            assert slack==0 or not possible_linear(a), (n,threshold,a,L)
        for i in range(k,len(ds)):
            d=ds[i]
            if len(a)-1+phi(d)<=budget:
                rec(i+1,mul(a,cyc(d)),lcm(L,d))
    rec(0,[1],1)
    return nodes


def main():
    p=argparse.ArgumentParser()
    p.add_argument('--max-n',type=int,default=300)
    p.add_argument('--lower-n',type=int,default=200)
    args=p.parse_args()
    cnt=nodes=0
    kinds={}
    for n in range(2,args.max_n+1):
        for full in (False,True):
            a,ds=optimal(n,full)
            witness(n,a,ds,full)
            cnt+=1
            if n<=args.lower_n:
                nodes+=independent_lower(n,len(a)-1,full)
            if full and len(a)-1<=(n-2)//2:
                kinds[n]=len(a)-1
    print('PASS integer witnesses',cnt,'independent divisor-product nodes',nodes)
    print('admissible full-period examples',list(kinds.items())[:40])
    for n in (12,15,18,30,36,45,60,90,105,126,210,315,420,630,1155):
        a,ds=optimal(n)
        witness(n,a,ds)
        print(n,len(a)-1,ds,a if len(a)<=22 else (len(a),max(a)))

if __name__=='__main__':main()
