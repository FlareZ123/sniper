"""Exact coefficient certificate for the two-degree complement diameter theorem.
Requires SymPy; no floating point arithmetic, external data, or graph search.
See ../im-results/q1-cone-diameter-agent117.md for the derivation.
"""
import sympy as S
from math import gcd, isqrt

def certify():
    x, y, t, r = S.symbols('x y t r', positive=True)
    z = r*x + (1-r)*y
    eta = x*y/z
    A = (1-2*t)*t/(1+eta)
    X, Y, T, R = S.symbols('X Y T R', nonnegative=True)
    counts = []
    for w in (x, y):
        for v in (x, y):
            c = 1/(1-w-v)
            g = 1/(1-t-w)
            C = (1-r)/(1-w-x) + r/(1-w-y)
            U = A + (w-t)*(v-t)
            E = (C*((1-2*t)/(1+eta) + (v-t)*(1-w-t)/t
                    - (1-t-v)*(w-t)/(1-t))
                 + g*U + (v-t)*(1-eta/w)
                 - (1-t-v)/(1-t)*(c*v+1) - (v-t)/t)
            den = t*(1-t)*(1-2*w)*(1-t-w)*(1-x-y)*z*(z+x*y)
            num_expr, den_expr = S.fraction(S.factor(E))
            assert S.Poly(den_expr-den, x, y, t, r).is_zero
            num = S.Poly(num_expr, x, y, t, r, domain=S.ZZ)
            terms = num.terms()
            a = max(ex+ey+et for (ex,ey,et,er), _ in terms)
            b = max(ey+et for (ex,ey,et,er), _ in terms)
            cc = max(et for (ex,ey,et,er), _ in terms)
            d = max(er for (ex,ey,et,er), _ in terms)
            P = S.Poly(0, X, Y, T, R, domain=S.ZZ)
            for (ex,ey,et,er), coef in terms:
                P += S.Poly(coef*(3+X)**(a-ex-ey-et)*(1+Y)**(b-ey-et)
                            *(1+T)**(cc-et)*R**er*(1+R)**(d-er),
                            X, Y, T, R, domain=S.ZZ)
            assert all(c > 0 for c in P.coeffs())
            assert P.coeff_monomial(Y) == 12
            assert P.coeff_monomial(T) == 12
            counts.append(len(P.terms()))
            print('w,v=',w,v,'terms=',len(terms),'powers=',(a,b,cc,d),
                  'positive coefficients=',len(P.terms()))
    assert counts == [803, 656, 882, 751]
    print('PASS: all four rational inequalities are strictly positive if Y>0 or T>0.')

def divisors(n):
    return [x for i in range(1,isqrt(n)+1) if n%i==0
            for x in ([i] if i*i==n else [i,n//i])]

def profiles(D):
    # A8 divisor gate, q1-two-degree-clique-agent8.md, section 5.
    for dH in range(1,D):
        delta = D-dH
        for g in divisors(delta):
            if g < 2: continue
            h = delta//g
            for j in range(1,g):
                c=dH+j*h+2; A=j*(g-j)*h+g-2*j
                for L in divisors(A*c):
                    s=c+L; k=s-D-1; l=s-dH-1
                    if k<3 or gcd(k+1,l+1)!=g: continue
                    a=(k+1)//g*j-1; b=(l+1)//g*(g-j)-1
                    if min(a,b)<1 or s*a%(a+b): continue
                    NH=s*a//(a+b); NL=s-NH; u=k-a; v=l-b
                    if min(u,v)<1 or NL<u+1 or NH<v+1 or NL<b or NH<a: continue
                    if NL*u%2 or NH*v%2: continue
                    yield s,k,l,NL,NH,a,b

def moore(p):
    s,k,l,NL,NH,a,b = p
    N=(NL,NH); n=((k-a,a),(b,l-b))
    f=[[N[j]-(i==j)-n[i][j] for j in range(2)] for i in range(2)]
    return all(N[j]-(i==j) <= f[i][j]+sum(
               f[i][r]*(f[r][j]-(i==j)) for r in range(2))
               for i in range(2) for j in range(2))

if __name__ == '__main__':
    certify()
    raw=list(profiles(21)); bad=[p for p in raw if not moore(p)]
    assert len(raw)==len(set(raw))==22
    assert set(bad)=={
        (126,104,119,18,108,90,15), (684,662,675,266,418,407,259),
        (112,90,103,28,84,69,23), (494,472,483,182,312,300,175),
        (252,230,237,182,70,65,169), (266,244,251,154,112,104,143)}
    print('D=21 raw:',len(raw),'typed Moore exclusions:',len(bad))
