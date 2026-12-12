#!/usr/bin/env python3
"""Exact diagnostics for the level-resolved hom interaction theorem (A83).

No numerical floating-point or third-party packages. Randomized arithmetic
checks are diagnostics, not the general proof. Two small literal group
enumerations and bounded finite profile subgroup calculations are exhaustive.
"""
from fractions import Fraction
from itertools import product
from math import prod, factorial
from random import Random

def vp(x, p):
    x = Fraction(x)
    if not x:
        return float("inf")
    def v(n):
        n = abs(n); k = 0
        while n % p == 0:
            n //= p; k += 1
        return k
    return v(x.numerator)-v(x.denominator)

def parts(xs):
    if not xs:
        yield ()
        return
    x, *rest = xs
    for pi in parts(rest):
        yield ((x,),)+pi
        for i in range(len(pi)):
            yield pi[:i]+((x,)+pi[i],)+pi[i+1:]

def divisors(level):
    return product(*(range(a+1) for a in level))

def phi_vec(qs, a):
    return prod((q-1)*q**(j-1) for q,j in zip(qs,a) if j)

def interaction(h, a):
    t = tuple(i for i,j in enumerate(a) if j)
    out = Fraction(1)
    for mask in product((0,1), repeat=len(t)):
        b = list(a)
        for i,bit in zip(t,mask):
            b[i] -= 1-bit
        out *= Fraction(h[tuple(b)])**((-1)**(len(t)-sum(mask)))
    return out

def cumulant(c, a):
    t = tuple(i for i,j in enumerate(a) if j)
    z = 0
    for pi in parts(t):
        z += (-1)**(len(pi)-1)*factorial(len(pi)-1)*prod(
            c[tuple(j if i in b else 0 for i,j in enumerate(a))] for b in pi)
    return z

def bridge_checks():
    rng = Random(831212)
    count = 0
    for p,qs in [(2,(3,5,7)), (3,(7,13,19)), (5,(11,31,41))]:
        for _ in range(25):
            caps = tuple(rng.randint(1,3) for q in qs)
            c = {a:rng.randrange(100) for a in divisors(caps)}
            c[(0,)*len(qs)] = 1
            h = {a:sum(phi_vec(qs,b)*c[b] for b in divisors(a))
                 for a in divisors(caps)}
            for a in divisors(caps):
                t = [i for i,j in enumerate(a) if j]
                if not t:
                    continue
                x = prod(qs[i]-1 for i in t)
                qpow = prod(qs[i]**(a[i]-1) for i in t)
                residual = (interaction(h,a)-1)/x-qpow*cumulant(c,a)
                assert vp(residual,p) >= min(vp(qs[i]-1,p) for i in t)
                count += 1
    return count

def scalar_checks():
    count = 0
    for p,qs in [(2,(3,5,7,11)), (3,(7,13,19,31)), (5,(11,31,41,61))]:
        for n in range(2,len(qs)+1):
            ps = qs[:n]
            for a in product((1,2), repeat=n):
                for b in (1,2,3):
                    l = 1+p**b
                    h = {z:1+l*(prod(q**i for q,i in zip(ps,z))-1)
                         for z in divisors(a)}
                    r = interaction(h,a)
                    assert vp(r-1,p) == sum(vp(q-1,p) for q in ps)+b
                    count += 1
    return count

def edge_checks():
    count = 0
    for n in range(2,7):
        edges = [(i,i+1) for i in range(n-1)]
        for s in (2,3,7,13):
            c = {a:s**sum(a[i] or a[j] for i,j in edges)
                 for a in product((0,1), repeat=n)}
            assert cumulant(c,(1,)*n) == (s*(1-s))**(n-1)
            count += 1
    return count

def cyclic_scalar_literal(m, n, z, qs, caps):
    # C_m semidirect C_n; z is the multiplier of the complement generator.
    def mul(x,y):
        return ((x[0]+pow(z,x[1],m)*y[0])%m,(x[1]+y[1])%n)
    def power(x,k):
        y = (0,0)
        while k:
            if k&1: y = mul(y,x)
            x = mul(x,x); k //= 2
        return y
    h = {}
    for a in divisors(caps):
        d = prod(q**j for q,j in zip(qs,a))
        h[a] = sum(power((v,t),d)==(0,0)
                   for v in range(m) for t in range(n))
    return h

def literal_checks():
    # A two-level source-only tree; 3 acts on C49 with order 3.
    z = next(x for x in range(2,49) if pow(x,3,49)==1 and x%7!=1)
    h = cyclic_scalar_literal(49,9,z,(7,3),(2,2))
    assert vp(interaction(h,(2,2))-1,2)==2
    # A nonalternating pair {3,5}, repeated level at 3; 271=1 mod45, 3 mod4.
    z = next(x for x in range(2,271) if pow(x,45,271)==1
             and pow(x,15,271)!=1 and pow(x,9,271)!=1)
    h = cyclic_scalar_literal(271,45,z,(3,5),(2,1))
    assert all(v==1+271*(3**a*5**b-1) for (a,b),v in h.items())
    assert vp(interaction(h,(2,1))-1,2)==4
    return 2

def wreath_h(q,a,j):
    # h_j for C_{q^{a-1}} wr C_q; top exponent q^a.
    if j == 0: return 1
    if j >= a: return q**(q*(a-1)+1)
    return q**(q*j)+(q-1)*q**((a-1)*(q-1)+j-1)

def wreath_literal(q,a):
    mod = q**(a-1)
    zero = (0,)*q
    def mul(x,y):
        v,t=x; w,u=y
        return (tuple((v[i]+w[(i-t)%q])%mod for i in range(q)),(t+u)%q)
    def power(x,k):
        y = (zero,0)
        while k:
            if k&1: y=mul(y,x)
            x=mul(x,x); k//=2
        return y
    elems = [(v,t) for v in product(range(mod),repeat=q) for t in range(q)]
    for j in range(a+1):
        assert sum(power(x,q**j)==(zero,0) for x in elems)==wreath_h(q,a,j)
    return len(elems)

def cyclic_subgroup(x,m):
    out={1}; y=x%m
    while y not in out:
        out.add(y); y=y*x%m
    return out

def subgroup_profiles(gens,m,E):
    seen={(1,)*E}; todo=[(1,)*E]
    while todo:
        a=todo.pop()
        for g in gens:
            b=tuple(x*y%m for x,y in zip(a,g))
            if b not in seen:
                seen.add(b); todo.append(b)
    return seen

def cap_checks():
    count=0
    for q in (3,7,11,17):
        for m in (8,16,32):
            a=v_p2(q-1)
            U={x for x in range(1,m,2) if (x-1)%min(m,2**a)==0}
            C=cyclic_subgroup(q,m)
            for E in (1,2,3):
                gens=[tuple(q%m if i==j else 1 for i in range(E))
                      for j in range(E)]
                for b in range(2,E+1):
                    gens.append(tuple(wreath_h(q,b,j)*pow(wreath_h(q,b,j-1),-1,m)%m
                                      for j in range(1,E+1)))
                seen=subgroup_profiles(gens,m,E)
                expected={p for p in product(U,repeat=E) if prod(p)%m in C}
                assert seen==expected
                count+=1
    return count

def v_p2(x):
    return int(vp(x,2))

if __name__=="__main__":
    print("bridge checks:",bridge_checks())
    print("shared scalar depth checks:",scalar_checks())
    print("edge log checks:",edge_checks())
    print("literal scalar groups:",literal_checks())
    print("literal wreath elements:",wreath_literal(3,2)+wreath_literal(3,3))
    print("exhaustive finite capped spectra:",cap_checks())
    print("PASS")
