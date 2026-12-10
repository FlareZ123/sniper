#!/usr/bin/env python3
"""Exact integer-word certificates for three-row skew diagrams with top singleton.
No external libraries. Run: python3 SingletonOuterRow31.py [max_width]
Word maps store multiplicities, not expanded lists. Shape is (a,a,r)/(a-1,a-q,0).
"""
from collections import Counter
from itertools import combinations_with_replacement
from math import comb, factorial
import sys


def ceildiv(x, y):
    return (x + y - 1) // y


def word_product(left, right):
    out = Counter()
    for w, c in left.items():
        for v, d in right.items():
            out[tuple(sorted(w + v))] += c * d
    return +out


def mono(w, c=1):
    return Counter({tuple(sorted(w)): c}) if c else Counter()


def affine(A, d, e):
    assert d >= 0 and 0 <= e <= A*d
    q, r = divmod(e, A)
    return mono((A,), q) + mono((r,), bool(r)) + mono((0,), d-q-bool(r))


def quadratic(A, x, y, z):
    q, r = divmod(z, A)
    k = q + bool(r)
    rem = y-z-k
    assert rem >= 0
    return (mono((1,A), q) + mono((1,r), bool(r))
            + word_product(mono((0,)), affine(A, x-k, rem)))


# Small non-full cases: a, overlap, middle row length -> cap, bracket words.
SMALL = {
    (2,1,1): (2,{(1,2):1,(0,2):2}),
    (2,1,2): (1,{(1,1):2,(0,1):1,(0,0):2}),
    (3,1,1): (2,{(1,2):1,(0,2):4,(0,1):1}),
    (3,1,2): (2,{(1,2,2):1,(0,2,2):2,(0,0,0):7,(0,0,1):1,(0,0,2):5}),
    (3,1,3): (2,{(1,2):1,(0,2):2,(0,0):8}),
    (3,2,2): (2,{(2,2):3,(0,2):10,(0,0):3}),
    (3,2,3): (2,{(2,2):3,(0,2):7,(0,1):1,(0,0):10}),
}


def certificate(a, o, q):
    """Return (cap, common shift word, bracket certificate)."""
    r = a+o-q
    assert 1 <= o <= min(q,r) <= max(q,r) <= a
    m,M = min(q,r),max(q,r)
    s,N = m-o,a+o+1
    E,C = comb(N,r),comb(N,o-1)
    G = tuple(sorted(tuple(range(M))+tuple(range(1,o))))
    if m == a:
        A=max(a,2)
        assert a*(E-C)==2*C
        R=word_product(mono((a,)),affine(A,C,E-C))
    elif a <= 3:
        A,small=SMALL[a,o,q]
        R=Counter(small)
    else:
        A=a-1
        K=a+3 if o==1 else ceildiv(N*(N-1),a+1)
        b0=comb(N-2,o-1)
        x=K*b0-C*(a+1)
        R=quadratic(A,x,C*(a-1),2*C)
        for j in range(s):
            b,bp=comb(N-2,o-1+j),comb(N-2,o+j)
            l,u=o+j,a-1-j
            assert l*bp==(u+1)*b
            R=word_product(R,mono((u,)))+word_product(
                mono((0,0)+tuple(range(o,l)),K),affine(A,bp-b,b))
        bs=comb(N-2,m-1)
        R+=word_product(mono((0,)+tuple(range(o,m))),affine(A,E*q-K*bs,E))
    assert all(c>0 and len(w)==s+2 and all(0<=i<=A for i in w) for w,c in R.items())
    assert all(0<=i<=A for i in G)
    return A,G,R


def padd(p,q):
    return tuple((p[i] if i<len(p) else 0)+(q[i] if i<len(q) else 0) for i in range(max(len(p),len(q))))


def pscale(p,c):
    return tuple(c*x for x in p)


def pmul(p,q):
    res=[0]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q):
            res[i+j]+=x*y
    return tuple(res)


def wpoly(w):
    p=(1,)
    for i in w:
        p=pmul(p,(i,1))
    return p


def wsum(R):
    p=(0,)
    for w,c in R.items():
        p=padd(p,pscale(wpoly(w),c))
    return p


def literal_det(a,o,q):
    """N! times determinant, computed independently as six permutations."""
    from itertools import permutations
    from fractions import Fraction
    r=a+o-q; N=a+o+1
    la=(a,a,r); mu=(a-1,a-q,0)
    ans=(0,)*(N+1)
    for p in permutations(range(3)):
        sign=(-1)**sum(p[i]>p[j] for i in range(3) for j in range(i+1,3))
        fac=factorial(N)*sign
        word=[]
        for i,j in enumerate(p):
            k=la[i]-mu[j]-i+j
            if k<0:
                break
            fac=Fraction(fac,factorial(k))
            word.extend(range(i-j,la[i]-mu[j]))
        else:
            assert len(word)==N and fac.denominator==1
            ans=padd(ans,pscale(wpoly(word),int(fac)))
    return ans


def literal_count(a,o,q,t):
    """Independent weak row/column filling count, at a small positive integer t."""
    r=a+o-q
    total=0
    for u in combinations_with_replacement(range(1,t+1),q):
        # Top singleton choices are 1,...,u[-1]. Middle/lower overlap is
        # middle prefix of length o with lower suffix of length o.
        for v in combinations_with_replacement(range(1,t+1),r):
            if all(u[i]<=v[r-o+i] for i in range(o)):
                total+=u[-1]
    return total


def main(max_width):
    cases=direct=terms=0
    for a in range(1,max_width+1):
        for o in range(1,a+1):
            for q in range(o,a+1):
                A,G,R=certificate(a,o,q)
                cert=pmul(wpoly(G),wsum(R))
                want=literal_det(a,o,q)
                assert cert==want,(a,o,q,cert,want)
                if a<=6:
                    for t in (1,2,3):
                        assert sum(c*t**i for i,c in enumerate(cert))==factorial(a+o+1)*literal_count(a,o,q,t)
                        direct+=1
                cases+=1; terms+=len(R)
    print(f'PASS {cases} exact determinant/word identities, {direct} direct filling counts, {terms} compressed bracket terms; widths 1..{max_width}.')


if __name__=='__main__':
    main(int(sys.argv[1]) if len(sys.argv)>1 else 24)
