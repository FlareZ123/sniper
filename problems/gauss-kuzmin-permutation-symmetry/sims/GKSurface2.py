"""Exact polynomial checks for the affine-dimension-growth argument.
Run with Python 3 and SymPy (tested with the installed version).
No finite numerical census or irreducibility heuristic is used.
"""
import sympy as S

a, b, c, d, h, k = S.symbols('a b c d h k')

def den(a,b,c,d):
    q = a*b*c*d + a*b + a*d + c*d + 1
    return (q+b*c*d+b+d)*(q+a*b*c+a+c)

F = S.expand(den(a,b,c,d)-den(a,c,d,b))
O = S.expand(den(a,b,c,d)-den(b,a,d,c))
X = S.expand(den(a,b,c,d)-den(b,d,a,c))

def eq(x,y):
    assert S.expand(x-y) == 0

def top(f, variables):
    p = S.Poly(f,*variables)
    return S.expand(sum(v*S.prod(x**j for x,j in zip(variables,I))
                        for I,v in p.terms() if sum(I)==p.total_degree()))

def coefficients(f,x):
    p=S.Poly(f,x)
    assert p.degree()==2
    return [p.nth(i) for i in [2,1,0]]

def test_slice(f,x,y,z,lc,degree,expected_top,vars):
    A,B,C=coefficients(f,x)
    u2,u1,u0=coefficients(A,y)
    w2,w1,w0=coefficients(C,y)
    R=(u2*w0-u0*w2)**2-(u2*w1-u1*w2)*(u1*w0-u0*w1)
    eq(R,S.resultant(A,C,y))
    p=S.Poly(R,z)
    assert p.degree()==degree
    eq(p.LC(),lc)
    eq(top(f,vars),expected_top)
    return A,B,C

A,B,C=test_slice(F.subs(b,d+h),a,c,d,-2*h,13,
                 a*c*d**2*((h-2)*a*c+2*d*(a+c-d)),[a,c,d])
eq((B**2-4*A*C).subs(d,0),c**2*((c+3-h**2)**2+4*h*(c+1+2*h-h**2)))
q=(c+3-h**2)**2+4*h*(c+1+2*h-h**2)
eq(S.discriminant(q,c),-16*h*(h-2))
q=S.expand((B**2-4*A*C).subs({c:2,h:2}))
eq(q.subs(d,-1),0);eq(S.diff(q,d).subs(d,-1),16)

A,B,C=test_slice(F.subs(a,k),b,c,d,k*(k+1)*(2*k-1)*(2*k+3),8,
                 b*c*d*((k*k+k)*b*c-(2*k+1)*b*d+(-k*k+k+1)*c*d),[b,c,d])
eq((B**2-4*A*C).subs(d,0),c*c*(4*k*k*(k+1)**2*(c+2)+1))

A,B,C=test_slice(F.subs(c,k),a,b,d,-(k+1)*(k**3-k*k-1)*(k**3-2*k*k-k+1),8,
                 a*b*d*k*(a*b*k+(2-k)*a*d-2*b*d),[a,b,d])
eq((B**2-4*A*C).subs(d,0),k*k*((b*b-2*b-k-1)**2+4*k+8))

lead=a*b*c*d*(a*b*c-a*b*d-a*c*d+b*c*d)
for G,probe,value in [(O,{c:1,d:2},102),(X,{c:1,d:1},88)]:
    A,B,C=coefficients(G,a)
    eq(S.resultant(A.subs(probe),C.subs(probe),b),value)
    eq(top(G,[a,b,c,d]),lead)
    if G==O:
        eq((B**2-4*A*C).subs(d,0),b**3*c*c*(4*b*c+5*b+4*c+8))
    else:
        eq((B**2-4*A*C).subs({c:0,d:-1}),-8*b**3+12*b*b-4*b+1)
print('All exact polynomial checks passed; SymPy',S.__version__)
