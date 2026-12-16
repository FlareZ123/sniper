"""Exact finite certificate for A6's connected three-root poset (SymPy)."""
import sympy as s
from math import comb

t = s.symbols("t")

def power_sum(m):
    return s.Poly((s.bernoulli(m+1,t+1)-s.bernoulli(m+1,1))/(m+1),t,domain=s.QQ)

def shift_minus_one(f):
    a=f.all_coeffs()[::-1]
    return s.Poly.from_list([sum(a[j]*comb(j,i)*(-1)**(j-i)
        for j in range(i,len(a))) for i in range(len(a))][::-1],t,domain=s.QQ)

def transform(f,L):
    a=s.Poly(1,t,domain=s.QQ)
    d=f
    out=s.Poly(0,t,domain=s.QQ)
    for r in range(f.degree()+1):
        out+=a*d
        if r==f.degree():
            break
        a*=s.Poly((r+1-t)/s.Integer(L+2+r),t,domain=s.QQ)
        d=d-shift_minus_one(d)
    return out

def variations_unit(f):
    a=f.all_coeffs()[::-1]
    n=f.degree()
    b=[sum(a[j]*comb(n-j,i-j) for j in range(i+1)) for i in range(n+1)]
    signs=[s.sign(x) for x in b if x]
    return sum(x!=y for x,y in zip(signs,signs[1:]))

f=s.Poly(1,t,domain=s.QQ)
for m in (4,5,9):
    p=power_sum(m)
    assert p.eval(0)==0 and p.eval(-1)==0
    assert p-shift_minus_one(p)==s.Poly(t**m,t,domain=s.QQ)
    f*=p
L=1000
g=transform(f,L)
assert g.degree()==21
for T in range(1,8):
    h=sum(comb(j+L-1,L)*f.eval(j) for j in range(1,T+1))
    assert h==comb(T+L,L+1)*g.eval(T)
points=[0,s.Rational(19,100),s.Rational(53,100),s.Rational(62,100),1]
signs=[s.sign(g.eval(x)) for x in points]
assert signs==[-1,1,-1,1,1]
assert variations_unit(g)==3
print("PASS: L=1000, 1022 elements, negative linear coefficient, exactly three simple interior roots")
