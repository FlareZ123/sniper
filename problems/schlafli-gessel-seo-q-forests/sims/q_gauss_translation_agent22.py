#!/usr/bin/env python3
"""Exact q-Gauss identity and signed translation coefficient diagnostics.

All determinant checks use independent normal Newton products and sparse integer
Laurent polynomials, not the factorized positivity proof. No dependencies.
"""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, permutations, product
from math import comb


def conv(p, q, b):
    z = [F(0)] * (b + 1)
    for i, a in enumerate(p):
        for j, c in enumerate(q[: b + 1 - i]):
            z[i + j] += a * c
    return z


def scalar_factorization(q, a, v, t, b, N):
    """The sign-reversed scalar normal symbol, exact rational specialization."""
    D = [F(1)]
    for l in range(1, b + 1):
        D.append(D[-1] * (q**l - 1))
    G = [F(1)]
    for j in range(N):
        G = conv(G, [F(1), t*t*(q**j - 1)], b)
    lhs = [F(0)] * (b + 1)
    av = F(1)
    for l in range(b + 1):
        Grel = [F(1)]
        for j in range(l, N):
            Grel = conv(Grel, [F(1), t*t*(q**j - 1)], b)
        for j in range(b + 1 - l):
            lhs[l + j] += av * Grel[j] / D[l]
        av *= (a + t*q**l) * (v + t*q**l)
    # RHS as polynomial in x=z/(1-z*t^2), before G_N.
    h = [t**(2*l)/D[l] for l in range(b+1)]
    L = [q**comb(l,2)*(t*a)**l/D[l] for l in range(b+1)]
    H = [(a*v)**l/D[l] for l in range(b+1)]
    R = [q**comb(l,2)*(t*v)**l/D[l] for l in range(b+1)]
    rhsx = conv(conv(conv(h,L,b),H,b),R,b)
    rhsz = [F(0)] * (b + 1)
    rhsz[0] = rhsx[0]
    for l in range(1,b+1):
        for j in range(b+1-l):
            rhsz[l+j] += rhsx[l]*comb(l+j-1,j)*t**(2*j)
    assert conv(rhsz,G,b) == lhs, (q,a,v,t,b,N)
    return b+1


def addto(dest, source, scalar=1, qe=0, te=0):
    for (q,t), w in source.items():
        dest[q+qe,t+te] += scalar*w


def mul(p,q):
    z=defaultdict(int)
    for (i,j),a in p.items():
        for (k,l),c in q.items():
            z[i+k,j+l] += a*c
    return {k:v for k,v in z.items() if v}


ONE={(0,0):1}


@lru_cache(None)
def normal_entry(a,c,l):
    """D_l times coefficient before cutoff factors, after t -> -t."""
    if abs(a-c)>l:
        return {}
    states={a:ONE}
    for lower in (True,False):
        for j in range(l):
            out=defaultdict(lambda:defaultdict(int))
            for i,p in states.items():
                addto(out[i],p,qe=i)
                addto(out[i],p,qe=j,te=1)
                if lower:
                    addto(out[i-1],p,qe=2*i-1)
                    addto(out[i-1],p,qe=i-1,te=1)
                else:
                    addto(out[i+1],p)
            states=out
    return dict(states.get(c,{}))


@lru_cache(None)
def qbin(n,k):
    if k==0 or k==n:
        return ONE
    z=defaultdict(int)
    addto(z,qbin(n-1,k))
    addto(z,qbin(n-1,k-1),qe=n-k)
    return dict(z)


@lru_cache(None)
def degree_factor(b,N,lengths):
    """D_b/prod D_l times [z^(b-sum l)] prod G_N/G_l, including t power."""
    L=sum(lengths)
    g=b-L
    out=ONE
    rem=L
    for l in lengths:
        out=mul(out,qbin(rem,l))
        rem-=l
    for j in range(L+1,b+1):
        out=mul(out,{(j,0):1,(0,0):-1})
    # G_N/G_l = prod_{j=l}^{N-1}(1+z*t^2*(q^j-1)).
    coeffs=[ONE]+[{} for _ in range(g)]
    for l in lengths:
        for j in range(l,N):
            if not j:
                continue
            for i in range(g,0,-1):
                x=defaultdict(int,coeffs[i])
                addto(x,mul(coeffs[i-1],{(j,2):1,(0,2):-1}))
                coeffs[i]={k:v for k,v in x.items() if v}
    return mul(out,coeffs[g])


def perm_sign(p):
    return -1 if sum(p[i]>p[j] for i in range(len(p)) for j in range(i+1,len(p)))%2 else 1


def divide_binomial(poly,h):
    """Exact Laurent polynomial division by 1+t*q^(-h)."""
    rem=defaultdict(int,poly)
    quotient=defaultdict(int)
    for d in range(max((j for i,j in rem), default=0),0,-1):
        terms=[(i,w) for (i,j),w in rem.items() if j==d and w]
        for i,w in terms:
            quotient[i+h,d-1]+=w
            rem[i,d]-=w
            rem[i+h,d-1]-=w
    assert not any(rem.values()), (h,dict(rem))
    return {k:v for k,v in quotient.items() if v}


def signed_polynomial(A,C,b,N):
    """D_b q^kappa X^-E R_b(X) with X^-1 replaced by -t."""
    m=len(A)
    out=defaultdict(int)
    for perm in permutations(range(m)):
        v=[C[i] for i in perm]
        lengths_min=[abs(a-c) for a,c in zip(A,v)]
        for lengths in product(*(range(d,b+1) for d in lengths_min)):
            if sum(lengths)>b:
                continue
            coeff=degree_factor(b,N,lengths)
            if not coeff:
                continue
            for a,c,l in zip(A,v,lengths):
                coeff=mul(coeff,normal_entry(a,c,l))
            addto(out,coeff,perm_sign(perm))
    out={k:v for k,v in out.items() if v}
    for a,c in zip(A,C):
        for h in range(c+1,a+1):
            out=divide_binomial(out,h)
    return out


def check(A,C,b,N):
    delta=sum(abs(a-c) for a,c in zip(A,C))
    kappa=sum(max(0,a*a-c*c) for a,c in zip(A,C))
    p=signed_polynomial(A,C,b,N)
    if delta>b:
        assert not p
        return 0
    E=2*b-delta
    # The proof's shape-uniform shift clears negative path exponents.
    M=b*b
    by_t=defaultdict(dict)
    for (q,t),w in p.items():
        assert 0<=t<=E
        ex=q+M-kappa
        assert ex>=0,(A,C,b,N,ex)
        by_t[t][ex]=w
    tested=0
    for coeff in by_t.values():
        rpoly=[0]*(max(coeff)+1)
        for q,w in coeff.items():
            for i in range(q+1):
                rpoly[i]+=w*comb(q,i)
        assert min(rpoly)>=0,(A,C,b,N,rpoly)
        tested+=len(rpoly)
    return tested


def main():
    ns=0
    for q in (F(2),F(3,2),F(3),F(2,3)):
        for a,v,t in ((F(2),F(3),F(1,5)),(F(1,3),F(4),F(-2,3)),(F(-1,2),F(5,2),F(1,7))):
            for b in (1,2,4,7):
                for N in (b,b+2):
                    ns+=scalar_factorization(q,a,v,t,b,N)
    print('scalar normal-symbol coefficients:',ns,flush=True)
    tests=nc=0
    for m in (1,2,3):
        lists=list(combinations(range(4),m))
        for A,C in product(lists,repeat=2):
            for b in range(1,5):
                for N in (b,b+1):
                    nc+=check(A,C,b,N)
                    tests+=1
    # Selected gapped and mixed-direction cases, higher degree.
    for A,C in [((0,3),(1,2)),((0,4),(2,3)),((2,6),(0,7)),((1,4,7),(0,5,6)),((0,2,4),(1,3,5)),((0,2,4),(0,2,4))]:
        for b in (5,6):
            for N in (b,b+2):
                nc+=check(A,C,b,N)
                tests+=1
    print('normalized minors:',tests,'; exact shifted r-coefficients:',nc,'; PASS',flush=True)


if __name__=='__main__':
    main()
