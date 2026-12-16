#!/usr/bin/env python3
"""Independent exact harmonic-rate certificates for Sun's Franel and beta conjectures.
Requires SymPy. All signs are proved by QQ polynomial coefficient expansions, not sampling.
"""
import sympy as S
from sympy.polys.rings import ring
from sympy.polys.domains import QQ
from math import factorial
n,s,z,u,h = S.symbols('n s z u h')
N=n+1;k=(s+z)/2;l=(s-z)/2
R,x0,h0=ring('x,h',QQ)

def even(p):
    p=S.Poly(p,z)
    assert all(i%2==0 for (i,),c in p.terms())
    return S.Poly.from_dict({(i//2,):c for (i,),c in p.terms()},u).as_expr().expand()

def raw(case):
    if case=='F':
        P=N**3*(((N-k)*(n-k))**3+((N-l)*(n-l))**3)-2*n**3*((N-k)*(N-l))**3
        b=(l*(N-k))**3;d=(k*(N-l))**3
        scale=s*N*(2*N-s)**3/S.Integer(512)
    elif case=='B':
        bm=lambda j:(N-j)**2*(n-j)**2
        am=lambda j:n*(N-j)**2*(n+j)
        cm=lambda j:n*N*(n+j)*(n+j+1)
        P=bm(k)*cm(l)+bm(l)*cm(k)-2*am(k)*am(l)
        b=l**3*(N-k)**2*(n+k);d=k**3*(N-l)**2*(n+l)
        scale=n*s*(2*n+s)*(2*N-s)**2
    else:
        bm=lambda j:n*N*((n-j)*(N-j))**3
        am=lambda j:n**2*N*(N-j)**3*(2*n-j)*(2*n-1-j)
        cm=lambda j:n**2*N**2*S.prod(2*n-j+i for i in [-1,0,1,2])
        P=bm(k)*cm(l)+bm(l)*cm(k)-2*am(k)*am(l)
        b=l**2*(2*n-1-l)*(N-k)**3;d=k**2*(2*n-1-k)*(N-l)**3
        scale=n**3*N**2*(4*n-s-2)*(2*N-s)**3
    P=even(P); H=even(z*(d-b)-d-b)
    Q=S.Poly(S.expand(-H.subs(u,0)*P+P.subs(u,0)*H),u)
    assert Q.nth(0)==0 and Q.degree()==(5 if case=='R' else 3)
    return [S.cancel(Q.nth(i)/scale) for i in range(1,6)]

def evaluate(p,n0,s0):
    return sum(R(c)*n0**i*s0**j for (i,j),c in S.Poly(p,n,s,domain=QQ).terms())

def positive(p,label):
    assert p and all(c>=0 for c in p.values()) and p.get((0,0),0)>0,label
    print(label,'terms',len(p),'constant',p.get((0,0)),flush=True)

def large(case):
    s0=x0+(15 if case=='F' else 8); n0=s0+h0+int(case=='R')
    A,B,C,E,F=[evaluate(v,n0,s0) for v in raw(case)]
    a=s0+1;b=2*n0+3-s0
    if case=='F':
        d=n0+2;p=a*b-d
        # M=p/d; multiply the comparator L by 32*d^6.
        t=6*p**2-45*p*d+40*d**2
        r1=A*t*d+3*B*p**2*(p-4*d)
        r3=C*p**2*t-B*(20*p**2-45*p*d+12*d**2)*d**2
        for label,v in [('minusB',-B),('r1',r1),('r3',r3)]:positive(v,case+' '+label)
    else:
        c=4*n0-3-s0 if case=='R' else 2*n0+s0-1
        d=(2 if case=='R' else 3)*b*c+(3 if case=='R' else 2)*a*c-a*b
        p=5*a*b*c-d
        # M=p/d; multiply the comparator L by 16*d^5.
        t=p**2-6*p*d+4*d**2
        L1=5*p**2*t*d;L2=(10*p**2-15*p*d+2*d**2)*d**3;L3=d**5
        r1=A*5*t*d+B*p**2*(3*p-10*d)
        r3=C*L1-B*L2
        for label,v in [('minusB',-B),('r1',r1),('r3',r3)]:positive(v,case+' '+label)
        if case=='R':
            positive(r3+(E*L1-B*L3)*s0**2,'R r3 endpoint')
            positive(F,'R F')
        else: assert E==F==0

def bp(v,j):
    return S.prod(v-i for i in range(j))*S.Rational(1,factorial(j))

def coeffdiff(f,v,j):
    return sum(f(v-1,k)*f(v+1,j-k)-f(v,k)*f(v,j-k) for k in range(j+1))

def poly_positive(p,label):
    P=S.Poly(p,h,domain=QQ)
    assert P.eval(0)>0 and all(c>=0 for c in P.all_coeffs()), label
    print(label,'degree',P.degree(),'constant',P.eval(0),flush=True)

def small():
    f=lambda v,j:bp(v,j)**3
    assert S.expand(coeffdiff(f,n,1)-6*n)==0
    assert S.expand(coeffdiff(f,n,2)-3*n*(n-1)*(n**2-9*n+6)/4)==0
    assert coeffdiff(f,S.Integer(4),4)==-600
    for j in range(3,15):poly_positive(coeffdiff(f,h+max(j,5 if j==4 else j),j),f'F degree {j}')
    b=lambda v,j:bp(v,j)**2*bp(v+j,j)
    for j in range(1,8):poly_positive(coeffdiff(b,h+j,j),f'B degree {j}')
    # Reversed beta coefficients divided by binom(2v,v).
    r=lambda v,j:bp(v,j)**2*S.prod((v-i)/(2*v-i) for i in range(j))
    for j in range(8):
        v=h+j+1
        f=S.cancel(v*(2*v+1)/((v+1)*(2*v-1))*sum(r(v-1,k)*r(v+1,j-k) for k in range(j+1))-sum(r(v,k)*r(v,j-k) for k in range(j+1)))
        num,den=S.fraction(f)
        if S.Poly(den,h).LC()<0:num,den=-num,-den
        poly_positive(num,f'R degree {j} numerator');poly_positive(den,f'R degree {j} denominator')
    q=S.symbols('q'); B=lambda j:sum(S.binomial(j,k)**2*S.binomial(j+k,k)*q**k for k in range(j+1))
    assert S.expand(S.det(S.Matrix([[B(i+j) for j in range(3)] for i in range(3)]))-4*q**2*(q**4+36*q**3+36*q**2+136*q-9))==0

if __name__=='__main__':
    for case in ['F','B','R']:large(case)
    small()
    print('All independent harmonic-rate and boundary certificates passed.')
