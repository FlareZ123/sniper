#!/usr/bin/env python3
"""Exact uniform Scherbak gap-(3,3) algebraic certificates."""
import sympy as sp

b,q,t,l,x,u,v,z=sp.symbols('b q t l x u v z')
R=(b-1)/(q+2); S=b/(q+1); T=(b+2)/(q-1); U=(b+3)/(q-2)
coeff=[b*(b-1)*(b+2)*(b+3),2*b*(b+3)*(q*b+2),
       3*q*q*b*b+3*q*q*b+2*q*q-3*q*b*b+13*q*b+6*q+2*b*b-6*b+4,
       2*(q-1)*(q+2)*(q*b+q-b+1),(q-2)*(q-1)*(q+1)*(q+2)]
K=sum(c*t**(4-i) for i,c in enumerate(coeff))
cross=(3+2*S*t+R*S*t*t)*(1+U*t+T*U*t*t)-(6+5*U*t+4*T*U*t*t)*(1+S*t+R*S*t*t)
assert sp.cancel(cross+3*K/((q-2)*(q-1)*(q+1)*(q+2)))==0
print("Exact weighted-block quartic identity PASS",flush=True)

def positive(poly):
    assert poly.TC()>0 and all(c>0 for c in poly.coeffs())
    return len(poly.terms())
def schur(desc,shift,expected):
    c=[sp.Poly(p.subs(shift),u,v) for p in desc]
    for n in range(4,0,-1):
        a,d=c[0],c[-1]
        counts=(positive(a-d),positive(a+d))
        assert counts==expected[4-n]
        print("Schur degree",n,"margin counts",counts,flush=True)
        c=[a*c[i]-d*c[n-i] for i in range(n)]
    positive(c[0])

# t radius (q+3)/(b-3), all b>=4, q>=4.
schur([c*(q+3)**(4-i)*(b-3)**i for i,c in enumerate(coeff)],
      {b:u+4,q:v+4},[(24,25),(80,80),(283,286),(1074,1074)])
A,B,C,D,E=coeff
for p,expected in zip(coeff+[B*C-A*D,B*C*D-A*D**2-B**2*E],[5,8,9,8,5,24,49]):
    assert positive(sp.Poly(p.subs({b:u+4,q:v+4}),u,v))==expected
print("Exact Hurwitz margins PASS",flush=True)

# l radius >4, all b>=19,q>=16, from the weighted quadratics.
F=(l-3)*(q+1)*(q+2)*x*x+(l-2)*b*(q+2)*x+(l-1)*b*(b-1)
G=(l-6)*(q-1)*(q-2)*x*x+(l-5)*(b+3)*(q-1)*x+(l-4)*(b+2)*(b+3)
assert sp.cancel(F/((q+1)*(q+2))-((l-3)*x*x+(l-2)*S*x+(l-1)*R*S))==0
assert sp.cancel(G/((q-1)*(q-2))-((l-6)*x*x+(l-5)*U*x+(l-4)*T*U))==0
L=sp.Poly(sp.resultant(F,G,x),l)
assert L.degree()==4
schur([c*4**i for i,c in enumerate(reversed(L.all_coeffs()))],
      {b:u+19,q:v+16},[(25,25),(81,81),(289,289),(1089,1089)])

# All ambient degrees for small first indices.
count=0
for a in range(1,16):
    bb=a+3;d=bb+q
    den=[sp.Integer(1)];num=[sp.Integer(0)]
    for m in range(1,bb+1):
        den.append(sp.expand((d-m)*den[-1]))
        num.append(sp.expand(m*(den[m-1]+t*num[m-1])))
    quotient,rem=sp.div(den[bb],den[a],q)
    assert rem==0
    A0=sp.Poly(num[bb]-quotient*num[a],t)
    res=sp.Poly(sp.resultant(A0,sp.Poly(K.subs(b,bb),t),t).as_expr().subs(q,z+4),z)
    assert res.degree()==4*a+8 and all(c>0 for c in res.all_coeffs())
    count+=len(res.all_coeffs())
    print("first index",a,"shifted resultant degree",res.degree(),"all coefficients positive",flush=True)
assert count==615
print("PASS: exact gap-(3,3) certificates",flush=True)
