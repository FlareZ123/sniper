#!/usr/bin/env python3
"""Independent regression for the Fejer and double-centering square sieve.
Integer identities are exact. Complex trace sums are diagnostics only;
neither this script nor the CI result proves the analytic bounds.
"""
from collections import Counter
from itertools import product
from math import gcd, lcm, sqrt, pi
from cmath import exp

def chi(z,p):
    z %= p
    if not z:
        return 0
    return 1 if pow(z,(p-1)//2,p)==1 else -1

def prime_root(p):
    for g in range(2,p):
        if len({pow(g,k,p) for k in range(p-1)})==p-1:
            return g
    raise AssertionError(p)

def order2(p):
    return next(d for d in range(1,p) if pow(2,d,p)==1)

def square_sign(z,lam,p):
    f=(z*z+1+lam*z)%p
    return chi(f,p)+int(f==0)

def fejer_checks():
    n=0
    for M,L in product(range(2,70),range(1,151)):
        c=Counter(i%M for i in range(1,L+1))
        b=L%M
        assert M*sum(v*v for v in c.values())-L*L==b*(M-b)
        assert 2*b*(M-b)<=2*L*M
        n+=1
    for H in range(1,100):
        L=2*H
        assert all(2*(L-abs(i))>=L for i in range(H))
        assert sum(2*(L-abs(i)) for i in range(1-L,L))==2*L*L
    return n

def centering_checks():
    n=0
    for p in (5,13,29,37,53,61,101):
        d=order2(p)
        assert d%4==0
        for a,t in product(range(d),(-1,1)):
            lam=pow(2,a+1,p)
            V=[[square_sign(2*x*(x*y+t),lam,p) for y in range(p)]
               for x in range(p)]
            row=list(map(sum,V))
            col=[sum(V[x][y] for x in range(p)) for y in range(p)]
            tot=sum(row)
            G=[[p*p*V[x][y]-p*row[x]-p*col[y]+tot for y in range(p)] for x in range(p)]
            assert row[0]==p
            assert all(sum(v)==0 for v in G)
            assert all(sum(G[x][y] for x in range(p))==0 for y in range(p))
            assert all(abs(v)<=4*p*p for row_g in G for v in row_g)
            if a%2:
                assert all(z==chi(lam*lam-4,p) for z in row[1:])
                assert all(max(0,abs(z)-4)**2<=9*p for z in col)
                # With the exact formula, large p gives a useful square witness.
                if p>=101:
                    assert all(2*G[x][y]>=p*p for x in range(1,p) for y in range(p) if V[x][y]==1)
            n+=p*p
    return n

def crt_checks():
    ps=(5,13,29,37,53,61,101,109,149,157,173,181,197)
    n=0
    for p,q in product(ps,repeat=2):
        if not p<q<2*p:
            continue
        d,e=order2(p),order2(q)
        D=lcm(d,e)
        assert gcd(p*q,D)==1
        counts=Counter((i*(D//d)+j*(D//e))%D for i in range(d) for j in range(e))
        assert len(counts)==D and set(counts.values())=={gcd(d,e)}
        # A nonzero local x/y frequency cannot become zero on the combined
        # cyclic e or r coordinate, even when exponent frequency is arbitrary.
        M=p*q*D
        assert all((u*(M//p)+v*(M//q)+k*(M//D))%M!=0
                   for u,v in ((1,1),(p-1,q-1),(1,q-1))
                   for k in range(D))
        assert all((u*q+v*p)%(p*q)!=0 for u,v in ((1,1),(p-1,q-1)))
        n+=1
    return n

def trace_checks():
    maximum=0.0
    n=0
    for p in (5,13,29,37,61,101):
        g=prime_root(p)
        units=[pow(g,k,p) for k in range(p-1)]
        logs={z:k for k,z in enumerate(units)}
        ap=[exp(2j*pi*i/p) for i in range(p)]
        mul=[exp(2j*pi*i/(p-1)) for i in range(p-1)]
        good=[z for z in units if (z*z+1)%p]
        inv={x:pow(x,-1,p) for x in units}
        modes=range(p-1) if p<=37 else (0,1,2,(p-1)//2,(p-1)//2+1,p-2)
        freqs=range(1,p) if p<=29 else (1,2,3,p//2,p-1)
        for k in modes:
            def psi(z):
                return mul[k*logs[z%p]%(p-1)]
            phi={z:chi(z*z+1,p)*psi(z*z+1)*psi(z).conjugate() for z in good}
            F=[sum(phi[z]*ap[w*z%p] for z in good) for w in range(p)]
            J=sum(psi(nu)*chi(nu+1,p) for nu in units)
            assert abs(J)<=sqrt(p)+1e-8
            for u,v,t in product(freqs,freqs,(-1,1)):
                c=v*pow(2,-1,p)%p
                T=sum(F[c*inv[x]*inv[x]%p]*ap[(u*x-v*t*inv[x])%p] for x in units)
                maximum=max(maximum,abs(T)/p)
                assert abs(T)<=9*p+1e-7
                n+=1
                if p<=13 and u==v==1:
                    # Compare the direct complete sum against the transformed
                    # sum, including exceptional z and the zero correction.
                    S=sum(psi(lam)*square_sign(2*x*(x*y+t),lam,p)*ap[(u*x+v*y)%p]
                          for x,y,lam in product(range(p),range(p),units))
                    extra=0j
                    for z in range(p):
                        if z in phi:
                            lam0=-(z*z+1)*inv[z]%p
                            weight=psi(lam0)
                        else:
                            weight=sum(psi(lam)*square_sign(z,lam,p) for lam in units)
                        extra+=weight*sum(ap[(u*x-v*t*inv[x]+c*z*inv[x]*inv[x])%p]
                                         for x in units)
                    assert abs(S-(J*T+extra))<1e-7
    return n,maximum

if __name__=="__main__":
    print("Fejer integer Parseval cases:",fejer_checks())
    print("Exact doubly centered entries:",centering_checks())
    print("Dyadic CRT pairs:",crt_checks())
    n,m=trace_checks()
    print("Numerical mixed trace sums:",n,"max |T|/p:",round(m,6))
    print("PASS (finite regressions, not a proof of Deligne/Weil estimates)")
