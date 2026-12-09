#!/usr/bin/env python3
"""Exact symbolic arbitrary-height rank-three kernel certificate (SymPy)."""
import sympy as sp

x,c,u,v,t,L,M=sp.symbols("x c u v t L M")
p2=sp.Matrix([1,x+c+1,x*x+(2*c+3)*(x+c+1)])
p3=sp.Matrix([x-2*c-5,x*x-(c+3)*x-(c+1)*(c+3),
              x**3-(c+1)*(c+3)*(x+c+1)])
def col(q):
    return sp.Matrix([x*x-(2*q+2*c-1)*x+(q+c)*(q+c-2),
                      x*x*(x-q-c),x**4])

def T(poly):
    return sp.cancel((poly-sp.diff(poly,x)-c*(poly-poly.subs(x,0))/x)/x)

for vec in (p2,p3):
    assert sp.expand(T(vec[2])-vec[1])==0
    assert sp.expand(T(vec[1])-vec[0])==0

for name,cols,divide,degree,count in (
    ("K23",(p2,p3,col(L)),False,6,84),
    ("K2",(p2,col(L),col(M)),True,4,75),
    ("combined",((c+3)*p2+p3,col(L),col(M)),True,5,120),
):
    determinant=sp.Matrix.hstack(*cols).det()
    if divide:
        quotient,remainder=sp.div(sp.Poly(determinant,M),sp.Poly(M-L,M))
        assert remainder.is_zero
        determinant=quotient.as_expr()
    p=sp.Poly(determinant.subs({L:4+u,M:5+u+v}),c,x,u,v)
    assert p.degree(c)==degree
    q=sp.Poly(sum(co*t**m[0]*(1+t)**(degree-m[0])*
                  x**m[1]*u**m[2]*v**m[3] for m,co in p.terms()),t,x,u,v)
    assert len(q.terms())==count
    assert min(q.coeffs())==1 and all(co>0 for co in q.coeffs())
    print(name, "c-degree",degree,"positive coefficients",count)
print("PASS: symbolic rank-three kernels on the full intercept interval")
