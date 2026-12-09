"""Exact rational polynomial checks for the Sun Franel proof and rising-binomial partial theorem."""
import sympy as S
n,s,z,u,h,x = S.symbols('n s z u h x')
k,l=(s+z)/2,(s-z)/2
def even(expr):
    p=S.Poly(expr,z)
    assert all(j%2==0 for (j,),c in p.terms())
    return S.expand(sum(c*u**(j//2) for (j,),c in p.terms()))
def positive_shift(expr, offset, gap=0):
    a,b=S.fraction(S.cancel(expr.subs(n,s+gap+h).subs(s,offset+x)))
    aa,bb=S.Poly(a,x,h),S.Poly(b,x,h)
    assert all(c>=0 for c in aa.coeffs()) and aa.eval({x:0,h:0})>0, expr
    assert all(c>=0 for c in bb.coeffs()) and bb.eval({x:0,h:0})>0, expr
    return len(aa.terms()),len(bb.terms())
def residue(P,H):
    c=S.cancel(P.subs(u,0)/H.subs(u,0))
    r=S.Poly(S.cancel(P-c*H),u)
    assert r.nth(0)==0
    return [S.factor(r.nth(j)) for j in range(1,r.degree()+1)]
N=n+1
X,Y=k*(N-l),l*(N-k)
P=even(N**3*(((N-k)*(N-1-k))**3+((N-l)*(N-1-l))**3)-2*n**3*((N-k)*(N-l))**3)
H=even(z*(X**3-Y**3)-(X**3+Y**3))
A,B,C=residue(P,H)
L=even(z*(X**3-Y**3)*(z*z+2)-3*z*z*(X**3+Y**3))
assert S.Poly(L,u).nth(0)==0
L=S.Poly(S.cancel(L/u),u)
assert L.degree()==3
L0,L1,L2,L3=[L.nth(j) for j in range(4)]
for label,expr in [('F -B',-B),('F L1',L1),('F L3',L3),('F AL1-BL0',A*L1-B*L0),('F CL1-BL2',C*L1-B*L2)]:
    print(label, positive_shift(expr,16))
def choose_polynomial(v,j):
    return S.prod(v-i for i in range(j))/S.factorial(j)
for d in range(1,16):
    p=S.Poly(sum(choose_polynomial(n-1,j)**3*choose_polynomial(n+1,d-j)**3-choose_polynomial(n,j)**3*choose_polynomial(n,d-j)**3 for j in range(d+1)),n)
    pp=S.Poly(p.as_expr().subs(n,max(9,d)+h),h)
    assert all(c>=0 for c in pp.all_coeffs()) and pp.nth(0)>0
    print('F small',d,pp.degree(),pp.nth(0))
for m in [2,3]:
    X,Y=k*(n+l),l*(n+k)
    P=even(n**m*(((n+k)*(n+k+1))**m+((n+l)*(n+l+1))**m)-2*(n+1)**m*((n+k)*(n+l))**m)
    H=even(z*(X**m-Y**m)-(X**m+Y**m))
    r=residue(P,H)
    if m==2:
        A,B=r
        for label,expr in [('R2 A',A),('R2 B',B)]: print(label,positive_shift(expr,1,1))
    else:
        A,B,C=r
        for label,expr in [('R3 A',A),('R3 -C',-C),('R3 bound',A+(B+C*s*s)*(3*s-2))]: print(label,positive_shift(expr,1,1))
print('All exact sign certificates passed.')
