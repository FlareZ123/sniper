"""Exact small checks of nested bad-prefix continuation and rational surrogates.
Python stdlib; algebraic checks, not a proof of asymptotic bounds.
"""
from fractions import Fraction as F
from itertools import product
from math import factorial, prod


def fall(a, k):
    return prod(a - h for h in range(k))


def coefficients(E, L):
    out = [F(1)] + [F(0)]*L
    def rec(pos, used, size, w):
        if size:
            out[size] += w
        if size == L:
            return
        for j in range(pos, len(E)):
            e, q = E[j]
            if not used.intersection(e):
                rec(j+1, used.union(e), size+1, w*q)
    rec(0,set(),0,F(1))
    return out


def test(n,k,E,stop):
    # Each entry: probability, tilted product, used vertices, first stop time.
    paths = [[(F(1),F(1),frozenset(),None)]]
    def c(u):
        return F(n*fall(k*(n-u),k),fall(k*n,k))
    for i in range(n):
        nxt=[]
        for probability,P,used,sigma in paths[-1]:
            available=[(e,w) for e,w in E if not used.intersection(e)]
            W=sum((w for _,w in available),F(0))
            if W==0:
                # Preserve a zero-product cemetery state; no positive continuation.
                nxt.append((probability,F(0),used,sigma if sigma is not None else i))
                continue
            for e,w in available:
                more=used.union(e)
                sig=sigma if sigma is not None else (i+1 if stop(i+1,more) else None)
                nxt.append((probability*w/W,P*W/c(i),more,sig))
        paths.append(nxt)
    full=coefficients(E,n)
    R=[]
    for i in range(n+1):
        assert sum((p for p,_,_,_ in paths[i]),F(0))==1
        Ri=sum((p*P for p,P,_,_ in paths[i]),F(0))
        assert Ri==F(factorial(i))*full[i]/prod(c(h) for h in range(i))
        R.append(Ri)
    checks=0
    for i in range(n+1):
        L=n-i
        ref=[F(prod(c(i+h) for h in range(j)))/factorial(j) for j in range(L+1)]
        a=[F(0)]*(L+1)
        bad=[F(0)]*(L+1)
        for p,P,used,sigma in paths[i]:
            if not P:
                continue
            actual=coefficients([(e,w) for e,w in E if not used.intersection(e)],L)
            if sigma is None or sigma>i:
                e=[]
                for j in range(L+1):
                    e.append(actual[j]-sum((e[h]*ref[j-h] for h in range(j)),F(0)))
                    a[j]+=p*P*e[j]
            else:
                for j in range(L+1):
                    bad[j]+=p*P*actual[j]/ref[j]
        for j in range(L+1):
            future_bad=sum((p*P for p,P,used,sigma in paths[i+j] if sigma is not None and sigma<=i),F(0))
            all_bad=sum((p*P for p,P,used,sigma in paths[i+j] if sigma is not None),F(0))
            assert bad[j]==future_bad and 0<=future_bad<=all_bad
            w=F(i+j,n)
            good=sum((a[ell]*prod(n*w-i-h for h in range(ell))/prod(c(n*w-h) for h in range(1,ell+1)) for ell in range(j+1)),F(0))
            assert good+bad[j]==R[i+j]
            # Later terms of a finite rational surrogate vanish on earlier grid points.
            # Denominators c(nw-h) can be evaluated at negative integers as polynomials.
            extended=sum((a[ell]*prod(n*w-i-h for h in range(ell))/prod(c(n*w-h) for h in range(1,ell+1)) for ell in range(L+1)),F(0))
            assert extended==good
            checks+=1
    return checks


def main():
    cases=[]
    # Cyclic graph and literal triples, with positive nonuniform weights.
    n=4;k=2
    E=[(frozenset((i,n+j)),F(1+(2*i+j)%3,8)) for i,j in product(range(n),repeat=2) if (j-i)%n in (0,1,2)]
    cases.append((n,k,E))
    n=5;k=3;r=n//2
    E=[(frozenset((a+r,n+b+r,2*n-a-b+r)),F(1+(a-b)%3,10)) for a,b in product(range(-r,r+1),repeat=2) if -r<=-a-b<=r]
    cases.append((n,k,E))
    total=0
    for n,k,E in cases:
        for stop in (lambda i,U: i>=1 and 0 in U,lambda i,U: i>=2 and 1 in U and n+2 in U,lambda i,U: i==2 and 2 not in U):
            total+=test(n,k,E,stop)
    print('PASS: %d nested-prefix/continuation/rational-grid identities' % total)

if __name__=='__main__':
    main()
