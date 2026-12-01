#!/usr/bin/env python3
"""Exact checks of the all-index high-degree bands and solid third coefficient."""
import itertools, math
import sympy as S
x,y=S.symbols('x y')
def rising(a,n): return S.prod(a+j for j in range(n))
def P(n): return S.Integer(1) if n==0 else S.expand(sum(math.comb(n-1,d)*n**d*rising(y,n-d)*x**(n-d) for d in range(n)))
def Q(n): return sum(math.factorial(n)//math.factorial(d)*(n+1)**d*x**(n-d) for d in range(n+1))
def C(r,N,d): return sum((-1)**k*math.comb(r,k)*S.Rational(N**(d-k),math.factorial(d-k)) for k in range(min(r,d)+1))
def top_checks():
    ps=[P(n).subs(y,1) for n in range(13)]
    qs=[Q(n) for n in range(13)]
    checked=0
    for r in range(2,5):
        sets=list(itertools.combinations(range(6),r))
        for I,J in zip(sets,sets[::-1]):
            N=sum(I)+sum(J);a=I[0]+J[0]
            B=S.Matrix(r,r,lambda i,j:math.factorial(I[i]+J[j]));delta=B.det()
            dp=S.Poly(S.Matrix(r,r,lambda i,j:ps[I[i]+J[j]]).det(method='domain-ge'),x)
            dq=S.Poly(S.Matrix(r,r,lambda i,j:qs[I[i]+J[j]]).det(method='domain-ge'),x)
            for d in range(a+1):
                assert dp.nth(N-d)==C(r,N,d)*delta>=0
                assert dq.nth(N-d)==S.Rational((N+r)**d,math.factorial(d))*delta>=0
            b=min(I[1]+J[0],I[0]+J[1])
            for d in range(a+1,b+1):
                corr=B[1:,1:].det()*sum(S.Rational(math.factorial(a)*(h-a)*a**(h-1),math.factorial(h))*C(r-1,N-a,d-h) for h in range(a+1,d+1))
                assert dp.nth(N-d)==C(r,N,d)*delta+corr>=0
            d=a+1
            corr_q=B[1:,1:].det()*S.Rational(math.factorial(a)*(a+1)**d,math.factorial(d))
            assert dq.nth(N-d)==S.Rational((N+r)**d,math.factorial(d))*delta-corr_q>=0
            assert delta*math.comb(a+r,r-1)>=math.factorial(a)*B[1:,1:].det()
            checked+=1
    print('PASS arbitrary-index top bands:',checked,'minors per sequence')
def solid_formula(m,s,y):
    eta=y+s;N=m*(m+s-1)
    p1=m/(eta-1);p2=m*(eta+m-1)/(eta*(eta-1)*(eta-2))
    p11=(m*p1+p2)/(eta-1)
    T=s*p1;TT=s*s*p11-s*p2
    C=m-2*(y-1)*p1+(y-1)*(y-2)*p2
    return S.cancel(N*N-y*(2*N-1)*T+y*y*TT-2*y*C)
def solid_checks():
    m,s,M,U=S.symbols('m s M U')
    eta=y+s
    R=S.cancel(solid_formula(m,s,y)*eta*(eta-1)*(eta-2)/m)
    p=S.Poly(R.subs({m:M+2,s:U+2}).expand(),M,U,y)
    assert all(c>=0 for c in p.coeffs())
    assert S.cancel(solid_formula(m,0,y)-m*(m-1)*(m*(m-1)-2))==0
    assert S.cancel(solid_formula(m,1,y)-m*(m-1)*((m*m-m-2)*y+(m*m-m+3))/(y+1))==0
    count=0
    for m in range(2,5):
        for s in range(5):
            z=S.symbols('z');entries=[]
            for i in range(m):
                row=[]
                for j in range(m):
                    n=s+i+j
                    row.append(sum(math.comb(n-1,d)*n**d*rising(y,n-d)*z**d for d in range(min(2,n-1)+1)) if n else S.Integer(1))
                entries.append(row)
            coeff=S.Poly(S.Matrix(entries).det(method='domain-ge'),z).nth(2)
            I=S.prod(math.factorial(j)*rising(y,s+j) for j in range(m))
            expected=S.cancel(I*solid_formula(m,s,y)/2)
            assert S.expand(coeff-expected)==0,(m,s)
            assert all(c>=0 for c in S.Poly(expected,y).coeffs())
            count+=1
    print('PASS solid top-third formula:',count,'minors; shifted numerator:',len(p.terms()),'nonnegative monomials')
if __name__=='__main__': top_checks();solid_checks()
