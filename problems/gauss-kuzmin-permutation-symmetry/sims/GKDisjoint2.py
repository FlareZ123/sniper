"""Exact polynomial checks for the disjoint-endpoint slice theorem.
Python 3 + SymPy. All tests are polynomial identities, not sampled values.
"""
import sympy as S
from itertools import combinations

a,b,c,d,k = S.symbols('a b c d k')
v = (a,b,c,d)
def den(a,b,c,d):
    q = a*b*c*d+a*b+a*d+c*d+1
    return (q+b*c*d+b+d)*(q+a*b*c+a+c)
O = S.expand(den(*v)-den(b,a,d,c))
X = S.expand(den(*v)-den(b,d,a,c))

def eq(x,y):
    assert S.expand(x-y)==0

def top(f,variables):
    p = S.Poly(f,*variables)
    return S.expand(sum(t*S.prod(x**j for x,j in zip(variables,I))
                        for I,t in p.terms() if sum(I)==p.total_degree()))

for f in (O,X):
    assert all(S.degree(f,t)==2 for t in v)
    eq(top(f.subs(a,k),(b,c,d)),k*b*b*c*c*d*d)
    A,B,C=S.Poly(f.subs(a,k),b).all_coeffs()
    D=S.expand(B*B-4*A*C)
    if f==O:
        eq(D.subs(c,0),d*d*k**3*(4*d*k+4*d+5*k+8))
        eq(S.resultant(A.subs(d,-1),C.subs(d,-1),c),
           3*k*k*(k*k*(k-1)**2+k*k-k+1))
        eq(A.subs(c,0),-d*k*k)
        eq(A.subs(d,0),-c*c+(k*k-k-1)*c)
        expected=[-(a-b)*(a*b+1),-a*c*(a-c),a*d*(a+d-1)-1]
    else:
        u,vv,w,z,y=S.Poly(D.subs(c,0),d).all_coeffs()
        eq(u,(4*k+1)*(k+1)**2)
        eq(8*u*u*z-4*u*vv*w+vv**3,32*k*(k+1)**5*(4*k*k+k-6))
        eq(S.resultant(A.subs(d,0),C.subs(d,0),c),
           -2*k**3*(k+1)*(k**3+2*k*k+2*k+3))
        eq(S.resultant(A.subs(c,0),C.subs(c,0),d),
           k**3*(k+1)**3*(k*k-2))
        expected=[a*b*(b-a+2)+b+1,a*c*(c-a-2)-a-1,a*d*(a+d-1)-1]
    for t,lc in zip((b,c,d),expected):
        free=[z for z in v if z not in (a,t)]
        eq(S.Poly(f,*free).coeff_monomial(free[0]**2*free[1]**2),lc)

print('All disjoint slice identities passed; SymPy',S.__version__)
