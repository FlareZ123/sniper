#!/usr/bin/env python3
"""Exact reciprocal-polynomial unit-circle root census for signed exponents."""
import sympy as sp

q, y = sp.symbols("q y")

def R(q, z):
    return q*(q-z)*(1-z)**2 + z*(1-q)**2*(1-q*z)

def resonance_polynomial(j):
    expr = -R(q,q**j)/(q**2*(q-1)**3) if j>=2 else q**(-3*j-1)*R(q,q**j)/(q-1)**3
    return sp.Poly(sp.cancel(expr), q, domain="ZZ")

def unitcount(f):
    odd=f.degree()%2
    if odd:
        f=sp.exquo(f,sp.Poly(q+1,q))
    assert f.eval(1)!=0 and f.eval(-1)!=0
    m=f.degree()//2
    assert f.all_coeffs()==f.all_coeffs()[::-1]
    S=[sp.Poly(2,y),sp.Poly(y,y)]
    for j in range(2,m+1):
        S.append(sp.Poly(y,y)*S[-1]-S[-2])
    P=sp.Poly(f.nth(m),y)
    for j in range(1,m+1):
        P+=f.nth(m+j)*S[j]
    return odd+2*P.count_roots(-2,2),P

def main():
    for j in list(range(2,31))+list(range(-1,-31,-1)):
        f=resonance_polynomial(j)
        u,P=unitcount(f)
        expect=j if j>0 else -j-2*(j%2==0)
        assert f.degree()==(3*j-4 if j>0 else -3*j-2)
        assert u==expect,(j,u,expect)
        assert sp.gcd(P,P.diff()).degree()==0
        print(j,"degree",f.degree(),"unit",u,"inside",(f.degree()-u)//2)
    print("PASS 59 signed indices; exact Sturm and square-free checks")

if __name__=="__main__":
    main()
