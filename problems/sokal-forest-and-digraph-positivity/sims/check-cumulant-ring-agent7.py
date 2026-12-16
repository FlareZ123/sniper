#!/usr/bin/env python3
"""Exact proof certificate: Hermite trace identities and independent spot checks."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product, combinations
from math import comb, factorial, prod

def bc(n,k):
    return comb(n,k) if 0 <= k <= n else 0

@lru_cache(None)
def T(rs,m):
    acc=F(0)
    for ds in product(*(range(-r,r+1,2) for r in rs)):
        if sum(ds): continue
        ps=[0]
        for d in ds: ps.append(ps[-1]+d)
        for i in range(-min(ps),m-max(ps)):
            v=F(1)
            for r,d,p in zip(rs,ds,ps[1:]):
                a,b=(r-d)//2,(r+d)//2
                j=i+p
                if j<b: v=0; break
                v*=F(comb(j,b),factorial(a))
            acc+=v
    return acc

def coeffs(m):
    t=lambda *rs:T(rs,m)
    l4=t(4)
    l33=10*t(6)-t(3,3)/2
    assert l4==F(bc(m,3),2)
    assert l33==-l4
    return [t(6),56*t(8)-t(3,5),
            35*t(8)-t(4,4)/2+l4**2/2,
            2100*t(10)-35*t(3,7)-10*t(4,6)+t(3,3,4)+l4*l33,
            15400*t(12)-280*t(3,9)-50*t(6,6)+10*t(3,3,6)
                -t(3,3,3,3)/4+l33**2/2]

for m in range(14):
    L=bc(m,4)
    R=F(15,4)*bc(m,5)+F(5,2)*bc(m,6)
    assert coeffs(m)==[F(L,6),-L,F(7,12)*L+R,L-2*R,F(-3,4)*L+R]
print("Exact trace identities 0..13: PASS (polynomial degree bound 7).")

# Independent symbolic direct checks (requires sympy).
import sympy as s
x,u=s.symbols('x u')
def moments(c,N):
    a=[s.Integer(1)]
    for n in range(1,N+1):
        a.append(s.expand(x*sum(s.binomial(n-1,j-1)*c[j]*a[n-j]
                                for j in range(1,n+1))))
    return a
def det(a,I,J):
    return s.Poly(s.Matrix(len(I),len(J),lambda i,j:a[I[i]+J[j]]).det(method='domain-ge'),x)
def E(c):
    _,_,a,b,d,e,f=c[:7]
    return 2*a**3*f-12*a**2*b*e+7*a**2*d**2+12*a*b**2*d-9*b**4
c=[0]+[(u+j-1)**(j-1) for j in range(1,7)]
assert s.expand(E(c))==4*u**7+72*u**6+660*u**5+3306*u**4+8796*u**3+11908*u**2+7780*u+1945
J=s.Matrix([[1,1],[1,1+u]])
b=[s.expand((J**j)[0,0]) for j in range(6)]
a=moments([0]+b,6)
assert s.expand(det(a,range(4),range(4)).as_expr()-x**4*(12*x**2+24*u*x+32*u-7*u**2+2*u**3))==0
print("Sokal E and counterexample: PASS.")

def check(I,J,c):
    m=len(I); D=m*(m-1)//2; d=sum(I)+sum(J)-2*D
    v=s.symbols('v:'+str(m))
    V=s.Matrix(m,m,lambda i,j:v[i]**j).det()
    Ai=s.Matrix(m,m,lambda i,j:v[i]**I[j]).det()
    Aj=s.Matrix(m,m,lambda i,j:v[i]**J[j]).det()
    S=s.Poly(s.cancel(Ai*Aj/V**2),*v)
    W=sum(co for _,co in S.terms())
    B=sum(co*(m*sum(e*(e-1)//2 for e in exps)
              -sum(exps[i]*exps[j] for i in range(m) for j in range(i)))
          for exps,co in S.terms())
    P=prod(factorial(j) for j in range(m))
    c1,c2,c3,c4=c[1:5]
    top=P*c2**D*c1**d*W
    nxt=0
    if m>=3: nxt+=P*W*c1**d*c2**(D-3)*F(bc(m,3),2)*(c2*c4-c3**2)
    if d>=1 and m>=2: nxt+=P*c2**(D-1)*c1**(d-1)*F(d*D,m)*W*c3
    if d>=2: nxt+=P*c2**(D+1)*c1**(d-2)*B
    h=det(moments(c,max(I)+max(J)),I,J)
    assert h.nth(D+d)==top,(I,J,'top')
    if D+d>=1: assert h.nth(D+d-1)==nxt,(I,J,'next')
c=[0]+[(j+1)**(j-1) for j in range(1,11)]
count=0
for m in (1,2,3):
    for I,J in product(combinations(range(4),m),repeat=2):
        check(I,J,c);count+=1
print(count,'arbitrary-gap direct checks: PASS.')
