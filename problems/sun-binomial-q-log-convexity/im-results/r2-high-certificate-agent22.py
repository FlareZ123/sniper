"""Exact certificates for all high-degree R^(2) coefficients and middle R^(3).
Run without Python -O. Requires SymPy. No finite sampling establishes the theorem.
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
def positive_weighted_groups(p):
    assert p.nth(0,0)>0
    roots_checked=0
    for d in sorted({2*i+j for (i,j),c in p.terms()}):
        f=S.Poly(sum(c*t**i for (i,j),c in p.terms() if 2*i+j==d),t)
        if all(c>=0 for c in f.coeffs()):
            continue
        v=min(j for (j,),c in f.terms())
        g=S.Poly(f.as_expr()/t**v,t)
        assert g.nth(0)>0 and g.count_roots(0,S.oo)==0, (d,g)
        roots_checked+=1
        print('weight',d,'Sturm:',g.as_expr())
    return roots_checked
for m in (2,3):
    X,Y=k*(n+l),l*(n+k)
    P=ev(n**m*(((n+k)*(n+k+1))**m+((n+l)*(n+l+1))**m)-2*(n+1)**m*((n+k)*(n+l))**m)
    D,V=ev(z*(X**m-Y**m)),ev(X**m+Y**m)
    H=D-V
    G=S.Poly(D.as_expr()*(u+2)-3*u*V.as_expr(),u)
    assert G.nth(0)==0
    c=S.cancel(P.nth(0)/H.nth(0))
    Q=S.Poly(S.cancel(P.as_expr()-c*H.as_expr()),u)
    assert Q.nth(0)==0
    Qmid=S.Poly(Q.as_expr().subs(s,n),u)
    assert Qmid.nth(0)==0
    def pos_n(expr):
        p=S.Poly(S.cancel(expr).subs(n,x+1),x)
        assert all(co>=0 for co in p.coeffs()) and p.nth(0)>0
    pos_n(Qmid.nth(1))
    if m==2:
        pos_n(Qmid.nth(2))
    else:
        pos_n(-Qmid.nth(3))
    pos_n(Qmid.eval(n*n)-n**(2*m)*(n+1)**m)
    print('middle m=',m,'passed')
    if m==3:
        continue
    e=S.cancel(Q.nth(1)/G.nth(1))
    R=S.Poly(S.cancel(Q.as_expr()-e*G.as_expr()),u)
    assert R.degree()==3 and R.nth(0)==R.nth(1)==0
    for j in (2,3):
        num,den=shifted(R.nth(j))
        assert coeff_positive(num) and coeff_positive(den)
        print('residue',j,'terms',len(num.terms()),len(den.terms()))
    B=(4*n*n*a*(2*n+1)/(n+a-1))**2-(n*(n+a)*(n+a+1))**2-(c+e*r*(r+2))*(2*n*a)**2*(r+1)
    M4=r*(r+1)*(r+2)*(3*r*r+6*r-4)/15
    M6=r*(r+1)*(r+2)*(3*r**4+12*r**3-24*r+16)/21
    for power,M in [(4,M4),(6,M6)]:
        assert S.expand(M-M.subs(r,r-2)-2*r**power)==0
        assert M.subs(r,0)==0 and M.subs(r,1)==2
    E=B+(R.nth(2)*M4+R.nth(3)*M6)/2
    num,den=shifted(E)
    assert coeff_positive(den)
    print('boundary numerator/denominator terms',len(num.terms()),len(den.terms()))
    print('weighted groups checked by Sturm',positive_weighted_groups(num))
print('All high-degree exponent-two and middle-degree exponent-three certificates passed.')
