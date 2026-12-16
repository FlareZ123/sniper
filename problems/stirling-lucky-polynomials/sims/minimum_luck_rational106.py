#!/usr/bin/env python3
"""Exact greedy-block minimum-luck state enumeration, not history counts."""
from collections import defaultdict
from math import comb
import argparse


def histogram(N):
    # At (u,d,r,k) the word ends in a complete down-run. r is the unused
    # capacity of the current greedy block; actual height is u-d >= r.
    layer = [defaultdict(int) for _ in range(N+1)]
    layer[0][(0,0,0)] = 1  # key = down total, residual, greedy blocks
    result = [[0]*(N+1) for _ in range(N+1)]
    for u in range(N+1):
        for (d,r,k), count in layer[u].items():
            assert 0 <= r <= u-d
            if u == d:
                result[u][k] += count
            for U in range(u+1,N+1):
                for D in range(d+1,U+1):
                    e = D-d
                    if e % 2 == 0 and e <= r:
                        key = (D,r-e,k)
                    else:
                        key = (D,U-D,k+1)
                    layer[U][key] += count
        layer[u].clear()
    for n,row in enumerate(result):
        assert sum(row) == comb(2*n,n)//(n+1), (n,row)
    return result


def symbolic(maxk):
    import sympy as S
    z,x,y,l,b = S.symbols('z x y l b')
    def ev(F,X,Y):
        return F.subs({x:X,y:Y}, simultaneous=True)
    def step(F):
        a = z*z/(1-y)
        c = 1-y+y*x*x/(x*x-a)
        be = y*a*(1/(1-a)-1/(x*x-a))
        bo = y*a*(1/(1-a)-x/(x*x-a))
        cp,cm = (be+bo/b)/2,(be-bo/b)/2
        Fzz = S.cancel(ev(F,z,z))
        T = S.cancel(z*l*l/(l*l-z*z)*ev(F,l,l)
                    +z*l/(2*(l-z))*ev(F,z,l)
                    -z*l/(2*(l+z))*ev(F,-z,l)
                    -z*z/(l-z)*Fzz)
        pair = S.cancel(cp*T.subs(l,b)+cm*T.subs(l,-b))
        num,den = S.fraction(pair)
        def even_eval(p):
            terms = S.Poly(p,b).terms()
            assert all(i[0]%2 == 0 for i,c in terms)
            return sum(c*a**(i[0]//2) for i,c in terms)
        pair = S.cancel(even_eval(num)/even_eval(den))
        G0 = 1-y+y/(1-a)
        return S.cancel((c*T.subs(l,x)+pair+z*z*G0/(1-z)*Fzz)/(1-x))
    F = S.Integer(1)
    for k in range(1,maxk+1):
        # Last head: d >= r+p+1, skip none. This is automatic greedy trigger.
        G = S.cancel(z/(1-z)*ev(F,z,z))
        yield k,z,G
        if k<maxk:
            F = step(F)


def main():
    p=argparse.ArgumentParser();p.add_argument('--n',type=int,default=16)
    p.add_argument('--symbolic',type=int,default=4)
    a=p.parse_args();rows=histogram(a.n)
    for n in range(1,a.n+1):print(n,rows[n][1:n+1])
    if a.n>=16:
        assert rows[16][1:17] == [1,2582,88601,728745,2733834,5925636,8370687,8078930,5557242,2689992,929852,215579,33033,2835,120,1]
    fib0,fib1=0,1
    for n in range(1,a.n+1):
        fib0,fib1=fib1,fib0+fib1
        assert rows[n][1]==1
        if n>=2:assert rows[n][2]==fib0+fib1-2
    if a.symbolic:
        import sympy as S
        for k,z,G in symbolic(a.symbolic):
            print('G',k,S.factor(G),flush=True)
            num,den=S.fraction(G);num=S.Poly(num,z);den=S.Poly(den,z)
            coeff=[];d0=den.nth(0);assert d0!=0
            for n in range(a.n+1):
                v=(num.nth(n)-sum(den.nth(i)*coeff[n-i] for i in range(1,min(n,den.degree())+1)))/d0
                assert v==rows[n][k],(n,k,v,rows[n][k]);coeff.append(v)
    print('PASS exact run DP / Catalan totals / symbolic coefficient comparisons')


if __name__=='__main__':main()
