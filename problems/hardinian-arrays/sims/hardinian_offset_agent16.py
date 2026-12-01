#!/usr/bin/env python3
"""Exact polynomial constants and integer endpoint counts for fixed-defect rectangles.
Requires SymPy. Run from this directory alongside hardinian_agent16_check.py.
"""
import itertools as it
import math
import sympy as sp
from functools import lru_cache

@lru_cache(None)
def power_sum(k, q):
    z=sp.Symbol('z')
    f=1/(1-z)
    for _ in range(k):
        f=sp.cancel(z*sp.diff(f,z))
    return f.subs(z,q)

def binp(x,j):
    return sp.sympify(sp.prod(x-i for i in range(j)))/math.factorial(j)

def fixed_constant(r):
    """Return pi**floor(r/2) C_{r,D} as an exact polynomial in D."""
    D=sp.Symbol('D'); R=r*(r-1)//2; deg=r+R
    results=[sp.S(0)]*(deg+1)
    for s in range(r+1):
        d=r-s
        a=sp.symbols('a:'+str(s)); b=sp.symbols('b:'+str(d))
        v=sp.symbols('v:'+str(d)); g=sp.symbols('g:'+str(r))
        diag=[ [(-1)**j*binp(x,j) for j in range(r)] for x in a]
        U=sp.Matrix(diag+[[binp(x,j) for j in range(r)] for x in b]).det(method='domain-ge')
        L=sp.Matrix(diag+[[sum(binp(x-1,e)*binp(x+j-e-1,j-e) for e in range(j+1)) for j in range(r)] for x in v]).det(method='domain-ge')
        subst={a[i]:s-1-i+sum(g[i:s]) for i in range(s)}
        subst.update({b[i]:i+sum(g[s:s+i+1]) for i in range(d)})
        P=sp.Poly(sp.expand((U*L).subs(subst,simultaneous=True)),*(g+v))
        Q=0
        qs=[sp.Rational(1,4)**(i+1) for i in range(s)]+[sp.Rational(1,2)**(d-i) for i in range(d)]
        for mon,c in P.terms():
            Q+=c*sp.prod(power_sum(mon[i],qs[i]) for i in range(r))*sp.prod(v[i]**mon[r+i] for i in range(d))
        Q=sp.expand(Q*sp.Rational(4)**(-s*(s-1)//2)*sp.Rational(2)**(-d*(d-1)//2)*2**d)
        qfun=(lambda *x: Q.subs(dict(zip(v,x)))) if d else lambda:Q
        for i in range(deg+1):
            results[i]+=sum(qfun(*map(sp.Integer,x)) for x in it.combinations(range(1,i+1),d))
    I=sp.prod(sp.gamma(1+sp.Rational(j,2))/sp.gamma(sp.Rational(3,2)) for j in range(1,r+1))/math.factorial(r)
    fac=sp.simplify(sp.pi**(r//2)*I**2*sp.Rational(4)**(-2*r))
    pol=sp.interpolate([(i,sp.simplify(x*fac)) for i,x in enumerate(results)],D).expand()
    assert pol.is_polynomial(D) and sp.degree(pol,D)==deg
    assert all(c.is_Rational for c in sp.Poly(pol,D).all_coeffs())
    return sp.factor(pol)

def exact_count(r,k,D):
    """Use endpoint rows and Pfaffian minor summation, not individual start subsets."""
    N=k-2; M=N+D
    def C(n,j):return math.comb(n,j) if 0<=j<=n else 0
    def forms(rows):
        n=len(rows); sums=list(map(sum,rows)); pre=[]
        for p in rows:
            a=0;l=[]
            for x in p:
                l.append(2*a+x-sums[len(pre)])
                a+=x
            pre.append(l)
        K=[[0]*n for _ in range(n)]
        for i in range(n):
            for j in range(i+1,n):
                K[i][j]=sum(x*y for x,y in zip(pre[i],rows[j]));K[j][i]=-K[i][j]
        # dummy column (odd-order minor sum)
        for i in range(n):K[i].append(sums[i])
        K.append([-x for x in sums]+[0])
        def pf(I):
            if not I:return 1
            return sum((-1)**(j+1)*K[I[0]][I[j]]*pf(I[1:j]+I[j+1:]) for j in range(1,len(I)))
        return lambda I:pf(tuple(I)+((n,) if len(I)%2 else ()))
    U=forms([[C(N-a,j) for j in range(N+1)] for a in range(N+1)]+[[C(N-b,j-b) for j in range(N+1)] for b in range(N+1)])
    L=forms([[C(N-a,j) for j in range(M+1)] for a in range(N+1)]+[[C(N+1,j-v+1) for j in range(M+1)] for v in range(1,D+1)])
    H=0
    for s in range(min(r,N+1)+1):
        d=r-s
        if d>D:continue
        for a in it.combinations(range(N+1),s):
            a=a[::-1]
            lo=sum(L(a+tuple(N+v for v in vs)) for vs in it.combinations(range(1,D+1),d))
            up=sum(U(a+tuple(N+1+b for b in bs)) for e in range(min(r-s,N+1-s)+1) for bs in it.combinations(range(N+1),e))
            H+=lo*up
    return H

def main():
    from hardinian_agent16_check import row_counts
    c=0
    for k in range(2,7):
        for r in range(5):
            vals=row_counts(k,r,k+5)
            for D in range(6):
                x=exact_count(r,k,D)
                assert x==vals[k+D],(k,r,D,x,vals[k+D]);c+=1
    print('Exact row-DP comparisons:',c,flush=True)
    for r in (1,2,3):
        P=fixed_constant(r)
        print('r=',r,'constant*pi**floor(r/2)=',P,flush=True)
        for D in (0,1,3,7):
            k=80
            H=exact_count(r,k,D); R=r*(r-1)//2
            C=float(P.subs('D',D))/math.pi**(r//2)
            print('r,k,D,ratio',r,k,D,(H*int(k**R))/(4**(r*k))/C,flush=True)
if __name__=='__main__':main()
