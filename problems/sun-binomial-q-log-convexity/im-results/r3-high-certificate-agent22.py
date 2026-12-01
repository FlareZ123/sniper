"""Exact all-index algebra certificate for upper interior R^(3) coefficients.
Run without Python -O; SymPy exact rational arithmetic and Sturm counts.
"""
import sympy as S
n,s,z,u,a,r,x,y,t=S.symbols('n s z u a r x y t')
k,l=(s+z)/2,(s-z)/2
def ev(p):
    p=S.Poly(p,z)
    assert all(j%2==0 for (j,),c in p.terms())
    return S.Poly(sum(c*u**(j//2) for (j,),c in p.terms()),u)
def shifted(expr):
    num,den=S.fraction(S.cancel(expr.subs({n:a+r,s:2*a+r}).subs({a:x+1,r:y+1})))
    return S.Poly(num,x,y),S.Poly(den,x,y)
def coeff_positive(p):
    return all(c>=0 for c in p.coeffs()) and p.nth(0,0)>0
def weighted_positive(p):
    assert p.nth(0,0)>0
    tested=[]
    for d in sorted({2*i+j for (i,j),c in p.terms()}):
        f=S.Poly(sum(c*t**i for (i,j),c in p.terms() if 2*i+j==d),t)
        if all(c>=0 for c in f.coeffs()):
            continue
        v=min(j for (j,),c in f.terms())
        g=S.Poly(f.as_expr()/t**v,t)
        assert g.nth(0)>0 and g.count_roots(0,S.oo)==0, (d,g)
        tested.append(d)
        print('weight',d,'Sturm:',g.as_expr())
    return tested
m=3
X,Y=k*(n+l),l*(n+k)
P=ev(n**m*(((n+k)*(n+k+1))**m+((n+l)*(n+l+1))**m)-2*(n+1)**m*((n+k)*(n+l))**m)
D,V=ev(z*(X**m-Y**m)),ev(X**m+Y**m)
H=D-V
G=S.Poly(D.as_expr()*(u+2)-3*u*V.as_expr(),u)
assert G.nth(0)==0
c=S.cancel(P.nth(0)/H.nth(0))
Q=S.Poly(S.cancel(P.as_expr()-c*H.as_expr()),u)
assert Q.nth(0)==0
A,B,C=(Q.nth(i) for i in (1,2,3))
for label,expr in [('A',A),('-C',-C),('A+(B+C*s^2)*(3*s-2)',A+(B+C*s*s)*(3*s-2))]:
    num,den=S.fraction(S.cancel(expr.subs(n,s+1+y).subs(s,x+1)))
    assert coeff_positive(S.Poly(num,x,y)) and coeff_positive(S.Poly(den,x,y))
    print('low',label,'passed')
Qmid=S.Poly(Q.as_expr().subs(s,n),u)
for expr in [Qmid.nth(1),-Qmid.nth(3),Qmid.eval(n*n)-n**6*(n+1)**3]:
    pp=S.Poly(S.cancel(expr).subs(n,x+1),x)
    assert all(v>=0 for v in pp.coeffs()) and pp.nth(0)>0
print('middle passed')
e=S.cancel(Q.nth(1)/G.nth(1))
T=S.Poly(S.cancel(Q.as_expr()-e*G.as_expr()),u)
assert T.degree()==4 and T.nth(0)==T.nth(1)==0
T2,T3,T4=(T.nth(i) for i in (2,3,4))
for label,expr in [('Bernstein 0',T2),('Bernstein 1',T2+T3*r*r/2),('Bernstein 2',T2+T3*r*r+T4*r**4)]:
    num,den=shifted(expr)
    assert coeff_positive(num) and coeff_positive(den)
    print(label,'terms',len(num.terms()),len(den.terms()))
Bstar=(4*n*n*a*(2*n+1)/(n+a-1))**3-(n*(n+a)*(n+a+1))**3-(c+e*r*(r+2))*(2*n*a)**3*(r+1)
M4=r*(r+1)*(r+2)*(3*r*r+6*r-4)/15
M6=r*(r+1)*(r+2)*(3*r**4+12*r**3-24*r+16)/21
M8=r*(r+1)*(r+2)*(5*r**6+30*r**5+20*r**4-120*r**3-16*r**2+288*r-192)/45
for power,M in [(4,M4),(6,M6),(8,M8)]:
    assert S.expand(M-M.subs(r,r-2)-2*r**power)==0
    assert M.subs(r,0)==0 and M.subs(r,1)==2
E=Bstar+(T2*M4+T3*M6+T4*M8)/2
num,den=shifted(E)
assert coeff_positive(den)
print('boundary terms',len(num.terms()),len(den.terms()))
print('weighted groups checked by Sturm',weighted_positive(num))
print('All exponent-three certificates passed.')
