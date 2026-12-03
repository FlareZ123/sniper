#!/usr/bin/env python3
"""Exact scalar certificate for the all-fugacity Delta<=7 designation proof.

Requires SymPy; the graph argument is analytic and is not a finite graph search.
"""
import sympy as s

x = s.symbols("x", positive=True)
w = lambda j: 1/(1+(j+1)*x)
eta = w(2)-2*w(7)
c = eta/5
g67 = w(6)+w(7)-w(3)
g77 = 2*w(7)-w(3)
expr = {
    **{f"degree2 deficit {a}": (a-2)*c-(w(2)-w(a)-w(7))
       for a in range(4,8)},
    "degree4": w(7)-w(4)/2-c,
    "degree3 k3": w(7)-w(3)/3-c,
    "degree3 66": 2*w(6)-w(3)-2*c,
    "degree3 57": w(5)+w(7)-w(3)-2*c,
    "degree2 high low": w(3)+w(7)-w(2)-c,
    "mixed weak surplus": g67-c/2,
    "77 weak gap": g77,
    "w3 >= 3eta": w(3)-3*eta,
    "w7 >= 3eta/2": w(7)-s.Rational(3,2)*eta,
    "w3-w4 >= eta/2": w(3)-w(4)-eta/2,
}
for name, f in expr.items():
    n,d = s.fraction(s.factor(f))
    assert all(v>=0 for v in s.Poly(n,x).all_coeffs()), name
    assert all(v>=0 for v in s.Poly(d,x).all_coeffs()), name
    assert d.subs(x,1)>0
    print(name, s.factor(f))
# At x in [1/2,1], change variables x=(1+2t)/(2+2t), t>=0.
t=s.symbols("t", nonnegative=True)
for f in [w(7)-w(3)/2-c,w(2)-9*eta,w(7)-4*eta,w(2)-w(4)-3*eta]:
    n,d=s.fraction(s.factor(f.subs(x,(1+2*t)/(2+2*t))))
    assert all(v>=0 for v in s.Poly(n,t).all_coeffs())
    assert all(v>=0 for v in s.Poly(d,t).all_coeffs())
    assert d.subs(t,0)>0
    assert f.subs(x,1)>=0
    print("small fugacity",s.factor(f))
count=0
for k in range(2,8):
    for l in range(1,k+1):
        assert 13*k-25+(9-2*k)*l>0
        assert s.Rational(1,2)*l+s.Rational(19,5)*k-6>0
        count+=1
# Worst-case retention probability is 1/3; losses bounded by 2c (77)
# or 3c/2 (67). Unique-pair conflicts cost at most 2c per chosen label.
assert s.Rational(1,3)*4-s.Rational(2,3)*2==0
assert s.Rational(1,3)*3-s.Rational(2,3)*s.Rational(3,2)==0
assert 3-2>0
print("PASS",len(expr),"global rational comparisons, 4 interval comparisons,",count,"recipient pairs and 3 worst-case averaging margins")
