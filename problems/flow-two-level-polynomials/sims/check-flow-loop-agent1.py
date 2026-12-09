#!/usr/bin/env python3
"""Exact checks for cyclic-support motif expansion. Standard library only."""
from collections import Counter
from itertools import combinations, product
from math import comb, factorial, prod


def components(n, edges, mask):
    p = list(range(n))
    def root(x):
        while p[x] != x:
            x = p[x]
        return x
    c = n
    for i, (u, v) in enumerate(edges):
        if mask >> i & 1:
            a, b = root(u), root(v)
            if a != b:
                p[a] = b
                c -= 1
    return c


def zeta(a, bits, sign=1):
    a = a[:]
    for i in range(bits):
        for m in range(1 << bits):
            if m >> i & 1:
                a[m] += sign * a[m ^ (1 << i)]
    return a


def local_checks():
    count = 0
    for n in range(1, 6):
        E = list(combinations(range(n), 2))
        t = len(E)
        cs = [components(n, E, m) for m in range(1 << t)]
        es = [m.bit_count() for m in range(1 << t)]
        for z in range(2, 7):
            # Independently use full subset transforms for both sides.
            lhs = zeta([z**e * (z-1)**c for e, c in zip(es, cs)], t, -1)
            F = zeta([(z-1)**(e-n+c) for e, c in zip(es, cs)], t, -1)
            rhs = zeta([z**e*f for e, f in zip(es, F)], t)
            for m, e in enumerate(es):
                assert lhs[m]*(z-1)**max(0,e-n) == rhs[m]*(z-1)**max(0,n-e)
                count += 1
    return count


def poly_mul(a,b,R):
    c = [0]*(R+1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b[:R-i+1]):
                c[i+j] += x*y
    return c


def binom_poly(n,R):
    return [(-1)**i * comb(n,i) if i<=n else 0 for i in range(R+1)]


def add_shift(out,a,shift,scale):
    for i,x in enumerate(a[:len(out)-shift]):
        out[i+shift] += scale*x


def partitions(n, max_parts, max_cross):
    """Integer partitions of n with a provable crossing-edge lower-bound prune."""
    def rec(rem, max_size, p, b):
        used=n-rem
        if b+used*rem>max_cross:
            return
        if not rem:
            yield p,b
        elif len(p)<max_parts:
            for a in range(min(max_size,rem),1-1,-1):
                yield from rec(rem-a,a,p+(a,),b+used*a)
    yield from rec(n,n,(),0)


def complete_exact(n,R):
    m=comb(n,2)
    # s <= 2(R-1)/(delta-2) for s>=2, directly from b>=s*delta/2.
    max_parts=max(1,2*(R-1)//(n-3))
    out=[0]*(R+1)
    cases=0
    for p,b in partitions(n,max_parts,R+max_parts-1):
        s=len(p)
        r=b-s+1
        if r>R:
            continue
        mult=factorial(n)//(prod(factorial(i) for i in p)*prod(factorial(i) for i in Counter(p).values()))
        a=binom_poly(m-b,R-r)
        for i in range(1,s):
            a=poly_mul(a,[1,-i],R-r)
        add_shift(out,a,r,(-1)**b*mult)
        cases+=1
    return out,cases


def complete_loop(n,R):
    # Expanded in terms of y^a times the forest binomial factor;
    # no formal negative exponents in the actual computation.
    d=n-1;m=comb(n,2);out=[0]*(R+1)
    T=comb(n,3); C=3*comb(n,4); D=6*comb(n,4); K=comb(n,4)
    for a in range(5):
        b=a*(d-1)
        add_shift(out,binom_poly(m-b,R-b),b,(-1)**(a*d)*comb(n,a))
        if a>=3:
            r=b-4
            p=poly_mul(binom_poly(m-b,R-r),[1,-2],R-r)
            add_shift(out,p,r,(-1)**(a*d)*T*comb(n-3,a-3))
        if a==4:
            for e,c,f in [(5,C,[1,-2]),(7,D,[1,-5,6]),(9,K,[1,-9,26,-24])]:
                r=b-e
                p=poly_mul(binom_poly(m-b,R-r),f,R-r)
                add_shift(out,p,r,(-1)**(a*d)*c)
    return out


def family_counts(V, adjacent):
    n=len(V); A=[set() for _ in V]
    for i,j in combinations(range(n),2):
        if adjacent(V[i],V[j]):
            A[i].add(j);A[j].add(i)
    T=D=C=K=0
    for i,j in combinations(range(n),2):
        s=A[i]&A[j]
        C+=comb(len(s),2)
        if j in A[i]:
            T+=len(s);D+=comb(len(s),2)
            K+=sum(b in A[a] for a,b in combinations(s,2))
    assert T%3==C%2==K%6==0
    return T//3,C//2,D,K//6


def formulas(q,k,kind):
    if kind=='kn':
        v=comb(q,k);d=comb(q-k,k);m=v*d//2
        T=comb(q,k)*comb(q-k,k)*comb(q-2*k,k)//6
        # Only i with q-2k+i >= 0 can occur; zero binom by convention.
        C=v*sum(comb(k,i)*comb(q-k,k-i)*comb(comb(q-2*k+i,k),2)
                for i in range(k) if q-2*k+i>=0)//4
        D=m*comb(comb(q-2*k,k),2)
        K=T*comb(q-3*k,k)//4 if q>=3*k else 0
    elif kind=='j':
        v=comb(q,k);d=k*(q-k);m=v*d//2
        T=m*(q-2)//3
        C=v*(d*comb(q-2,2)+6*comb(k,2)*comb(q-k,2))//4
        D=m*comb(q-2,2)
        K=comb(q,k-1)*comb(q-k+1,4)+comb(q,k+1)*comb(k+1,4)
    else:
        v=q**k;d=k*(q-1);m=v*d//2
        T=k*q**(k-1)*comb(q,3)
        C=v*(d*comb(q-2,2)+comb(k,2)*(q-1)**2)//4
        D=m*comb(q-2,2)
        K=k*q**(k-1)*comb(q,4)
    return T,C,D,K


def run():
    print('local identities',local_checks())
    nc=pc=0
    for n in (25,32,49,81,82,100):
        R=4*(n-2)
        actual,cases=complete_exact(n,R)
        predicted=complete_loop(n,R)
        assert actual==predicted,(n,next((i,x,y) for i,(x,y) in enumerate(zip(actual,predicted)) if x!=y))
        nc+=R+1;pc+=cases
    print('complete coefficients',nc,'partition size cases',pc)
    cases=0
    for q in range(3,9):
        for k in range(1,min(3,q)+1):
            if q>=2*k:
                V=list(map(frozenset,combinations(range(q),k)))
                assert family_counts(V,lambda a,b:not a&b)==formulas(q,k,'kn'),(q,k,'kn')
                cases+=1
            V=list(map(frozenset,combinations(range(q),k)))
            assert family_counts(V,lambda a,b:len(a-b)==1)==formulas(q,k,'j'),(q,k,'j')
            cases+=1
            if q<=6:
                V=list(product(range(q),repeat=k))
                assert family_counts(V,lambda a,b:sum(x!=y for x,y in zip(a,b))==1)==formulas(q,k,'cart'),(q,k,'cart')
                cases+=1
    print('family motif counts',cases)

if __name__=='__main__':
    run()
