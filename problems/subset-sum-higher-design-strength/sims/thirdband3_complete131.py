#!/usr/bin/env python3
"""Exact small-prime remainder + diagnostics for the third-band zero direction.
Standard library only.  The unbounded proof is the companion manuscript;
no large-order scan or statistical test is used for its analytic tail.
"""
from fractions import Fraction
from functools import lru_cache
from itertools import product
from math import comb, gcd, isqrt
from random import Random


def prime(p):
    return p >= 2 and all(p % d for d in range(2, isqrt(p) + 1))


def smooth(h, p):
    for ell in range(3, p, 2):
        while h % ell == 0:
            h //= ell
    return h == 1


def U(p, z):
    return sum(z - i + 1 for i in range(1, z + 1) if i % p)


def interval(length, residue, mod):
    return 0 if residue >= length else 1 + (length - 1 - residue) // mod


def raw(p, k, D, J, w):
    return sum(interval(k-i+1, (J-i*w) % D, D)
               for i in range(1, k+1) if i % p)


def short3(p, r, J, w):
    return raw(p, r, 3, J, w)


def finite_inside_outside():
    counts = [0] * 5
    survivors, outside = [], []
    for p in range(5, 32, 2):
        if not prime(p):
            continue
        for r in range(1, p+1):
            k = 3*p+r
            A, B, C, T = (U(p,z) for z in (k-p,k-2*p,r,k))
            # m>=9, (m-3)C <= 3B+6T/(gm), g>=1.
            maxm = 3 + (3*B+2*T//3)//C
            for g in (1,p):
                for h in range(3,maxm//g+1,6):
                    m = g*h
                    if 2*k > p*m-3 or not smooth(h,p):
                        continue
                    M6 = g*(6*A-3*(m-1)*B+m*(m-3)*C)
                    if M6 > 6*T:
                        continue
                    if M6 == 0 and g == 1:
                        outside.append((p,r,h))
                    for D in range(3,min(k,h+1),2):
                        if h % D:
                            continue
                        counts[0] += 1
                        low = sum((k-i+1)//D for i in range(1,k+1) if i%p)
                        high = sum((k-i+D)//D for i in range(1,k+1) if i%p)
                        q = 3
                        residues = {w%3 for w in range(2,D)}
                        while h % q == 0:
                            for typ in (0,1):
                                if typ == 0 and h % (q*D):
                                    continue
                                if typ == 1 and (D % 3 or h % (q*D//3)):
                                    continue
                                counts[1] += 1
                                profiles = []
                                for J0 in range(3):
                                    cw = [C]*3 if typ == 0 else [short3(p,r,J0,w) for w in range(3)]
                                    es = [M6+2*g*q*c for c in cw]
                                    if all(6*low <= es[w] <= 6*high and es[w]%6==0 for w in residues):
                                        profiles.append((J0,es))
                                if not profiles:
                                    continue
                                counts[2] += 1
                                for J in range(D):
                                    es = next((x for j0,x in profiles if J%3==j0),None)
                                    if es is None:
                                        continue
                                    counts[3] += 1
                                    if all(6*raw(p,k,D,J,w)==es[w%3] for w in range(2,D)):
                                        counts[4] += 1
                                        survivors.append((p,r,h,g,D,q,typ,J,es[2]))
                            q *= 3
    assert counts == [5142,9511,33,337,6], counts
    expected = [(13,5,33,1,3,3,1,J,1866) for J in range(3)] + [
        (17,1,507,1,3,3,1,J,2646 if J==2 else 2640) for J in range(3)]
    assert survivors == expected, survivors
    for p,r,h,g,D,q,typ,J,es2 in survivors:
        k=3*p+r
        ell = 11 if h==33 else 13
        assert (h//D)%ell==0 and typ==1 and q==3
        upper=sum((k-i+D)//D for i in range(ell,k+1,ell) if i%p)
        assert 6*upper<es2
    assert outside == [(7,4,9),(11,5,21),(13,8,9),(19,12,9),(31,20,9)], outside
    tested=0
    for p,r,h in outside:
        k=3*p+r
        for mods in [(h,)]+([(3,3)] if h==9 else []):
            els=list(product(*(range(d) for d in mods)))
            zero=els[0]
            def mul(i,x): return tuple(i*v%d for v,d in zip(x,mods))
            def add(x,y): return tuple((a+b)%d for a,b,d in zip(x,y,mods))
            H3={mul(3,x) for x in els}; q=h//len(H3)
            for b in els[1:]:
                B={mul(i,b) for i in range(h)}
                BH3={add(x,y) for x in B for y in H3}
                for t in els:
                    if t in BH3:
                        continue
                    tested+=1
                    def fails(w):
                        S=sum(add(mul(i,w),mul(j,b))==t
                              for i in range(1,k+1) if i%p for j in range(k-i+1))
                        C=sum(add(add(mul(i,w),mul(j,b)),mul(-1,t)) in H3
                              for i in range(1,r+1) if i%p for j in range(r-i+1))
                        return 3*S != q*C
                    assert any(fails(w) for w in els if w!=zero and w!=b), (p,r,mods,b,t)
    assert tested==324, tested
    print('finite remainder: direction/image/interval/targets/B-survivors =',counts,
          '; six excluded by coset; outside profiles =',tested,'; PASS')


def divisors(n):
    return [d for d in range(1,n+1) if n%d==0]


def mobius(n):
    z=1
    for p in range(2,isqrt(n)+1):
        if n%p==0:
            n//=p;z=-z
            if n%p==0:
                return 0
    return -z if n>1 else z


def poly_div(a,b):
    """Integer polynomial division by monic b, lists low to high."""
    a=a[:];q=[0]*max(0,(len(a)-len(b)+1))
    for i in range(len(a)-1,len(b)-2,-1):
        t=a[i];j=i-len(b)+1;q[j]=t
        for l,v in enumerate(b):a[j+l]-=t*v
    return q,a[:len(b)-1]


@lru_cache(None)
def cyclo(n):
    z=[-1]+[0]*(n-1)+[1]
    for d in divisors(n)[:-1]:
        z,r=poly_div(z,cyclo(d));assert not any(r)
    return z


def vector(e,a,K,J):
    f=e*a
    ds=[(d,mobius(d)*(a//d)) for d in divisors(a) if gcd(d,e)==1 and mobius(d)]
    return [sum(weight*interval(K-i+1,(J-i*w)%(f//d),f//d)
                for i in range(a,K+1,a) if gcd(i//a,e)==1
                for d,weight in ds) for w in range(e)]


def diagnose_vectors():
    rng=Random(131)
    checked=0
    for e in (3,5,7,9,11,13,25,27):
        for a in (3,5,7,9,15,21):
            f=e*a;Phi=cyclo(f)
            units=[c for c in range(1,e) if gcd(c,e)==1]
            for _ in range(24):
                K=rng.randrange(1,min(2*f+2,91));J=rng.randrange(f);c=rng.choice(units)
                v=vector(e,a,K,J)
                assert max(v)-min(v)<=K*len(divisors(a))
                if a==3:assert max(v)-min(v)<=4*(K//3)
                # Direct supporting roots minus the claimed Fourier vector,
                # both represented in Z[x]/Phi_f(x), not floating point.
                coeff=[0]*f
                for i in range(1,K+1):
                    for t in range(1,f):
                        if gcd(t,f)==1 and t*i%f==a*c%f:
                            for j in range(K-i+1):coeff[t*(j-J)%f]+=1
                for w,z in enumerate(v):coeff[(-a*c*w)%f]-=z
                _,rem=poly_div(coeff,Phi)
                assert not any(rem),(e,a,K,J,c)
                checked+=1
    print('higher-order quotient vector:',checked,'exact cyclotomic checks PASS')


def projected_q():
    rng=Random(132);checked=0
    for D in (9,15,21,27,45,63,75,81,105,135,189):
        p=next(p for p in range(37,100) if prime(p) and D%p)
        for e in divisors(D):
            for _ in range(8):
                r=rng.randrange(1,p);k=3*p+r;J=rng.randrange(D)
                Q=[sum(interval(k-s*p+1,(J-s*p*w)%D,D) for s in (1,2,3)) for w in range(D)]
                q=[sum(Q[w::e]) for w in range(e)]
                v=[]
                for w in range(e):
                    v.append(sum((c:=gcd(s,D//e))*interval(k-s*p+1,(J-s*p*w)%(c*e),c*e) for s in (1,2,3)))
                assert q==v and max(v)-min(v)<=5
                if e==D:assert max(v)-min(v)<=3
                checked+=1
    print('singular-row projection:',checked,'exact checks PASS')


def C(n,k):return comb(n,k) if 0<=k<=n else 0

def triangles(e,z,J):
    return [sum(interval(z-i+1,(J-i*w)%e,e) for i in range(1,z+1) if gcd(i,e)==1) for w in range(e)]


def check_weighted():
    rng=Random(133);checked=0
    for e in (3,5,7,9,15,21,25,27,45):
        for _ in range(80):
            L=rng.randrange(1,8);t=rng.randrange(e);J=rng.randrange(e);M=2*L+1+2*rng.randrange(10)
            P=triangles(e,t,J);V=triangles(e,e-2-t,e-1-J)
            R=triangles(e,e*L+t,J)
            constant=sum(gcd(i,e)==1 for i in range(1,e))*L*(L+1)//2
            assert R==[constant+(L+1)*x-L*y for x,y in zip(P,V)]
            W=[0]*e
            for s in range(L+1):
                for w,z in enumerate(triangles(e,e*(L-s)+t,J)):
                    W[w]+=(-1)**s*C(M,s)*z
            want=[(-1)**L*(C(M-2,L)*x+C(M-2,L-1)*y) for x,y in zip(P,V)]
            assert len({x-y for x,y in zip(W,want)})==1
            checked+=1
    print('weighted short-triangle:',checked,'exact checks PASS')


def order3_table():
    checked=0
    for M in range(9,102,2):
        for L in range(3,(M-1)//2+1):
            X=M-L-2;Y=X+1;Bstar=C(M-3,L);sgn=(-1)**L
            table=[[-Fraction(3*L,X),Fraction(L*(3*L-2*M+1),X*Y)],
                   [Fraction(M-3*L-2,X),-Fraction(3*L,X)],
                   [Fraction(2*M-3*L-4,X),Fraction(M-3*L-2,X)]]
            for t in range(3):
                k=3*L+t
                for i0 in (1,2):
                    # Literal unit-residue row lengths at every layer.
                    c=sum((-1)**s*C(M,s)*sum(k-3*s-i+1 for i in range(i0,k-3*s+1,3)) for s in range(L+1))
                    assert Fraction(c,sgn*Bstar)==table[t][i0-1]
                    checked+=1
                assert sum(table[t])!=0
    print('order-three rational coefficients:',checked,'exact checks PASS')


def check_margins():
    from math import factorial
    assert 2**20*111**14>20*5**20*factorial(20)
    assert 111**2>43*96 and 111**3>3*7680
    for N in range(37,1000):
        assert 17*N*N-459*N+54>0
        assert 2*N**3>8*N*N+27*N
        assert 5*N-18>162
        assert N-6>27
        assert (N-2)*(N-3)*(N-4)>248*N
        assert N*N-6*N+5>6*N
    print('strict scalar margins PASS')


if __name__=='__main__':
    finite_inside_outside()
    diagnose_vectors()
    projected_q()
    check_weighted()
    order3_table()
    check_margins()
