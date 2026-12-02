#!/usr/bin/env python3
"""Exact all-parameter double-hook sign certificate; finite DP supplemental."""
from collections import defaultdict
from math import comb
import sympy as s
n,a,b,u,X=s.symbols('n a b u X')
N,A,B,y=s.symbols('N A B y', nonnegative=True)
p,q=s.symbols('p q')
P={0:p,1:q}
for j in (2,3):
    m=n-j+1
    P[j]=s.cancel(((2*m+3)*u*P[j-1]-(m+3)*P[j-2])/(m*(u*u+4)))
def F(j):
    m=n-j
    return s.cancel(((m*(m+1)*u*u+(m+3)*(m*m+2*m+4))*P[j]-u*m*(m+1)*(u*u+4)*P[j+1])/((m+3)*(m+4)))
T={j:F(j)-P[j] for j in range(3)}
E1=T[0]-u*T[1]
E2=T[0]+P[2]-(u*u-1)*T[2]
E12=E2-u*T[1]+u*u*T[2]
J=p-u*q+P[2]
C=(b-1)*(b-2)/2+(a-b)*(b-1)
S=F(0)+(a-1)*E1+(b-1)*(E2-J)+C*(E12-J)
H=2*(n+3)*(n+4)*(u*u+4)
num=s.Poly(s.cancel(H*S),p,q)
D=s.expand(num.coeff_monomial(p)).subs(u*u,X)
K=s.cancel(-num.coeff_monomial(q)/u).expand().subs(u*u,X)
assert s.cancel(H*S-D.subs(X,u*u)*p+u*K.subs(X,u*u)*q)==0
assert s.degree(D,X)==s.degree(K,X)==2
V=4*n*D*D.subs(n,n+1)-X*(((2*n+3)*D.subs(n,n+1)-(n+3)*K.subs(n,n+1))*K-n*D*D.subs(n,n+1))
v=s.cancel(V/((X+4)*(n+3)*(n+4)))
assert s.degree(v,X)==3

def transform(f,cap):
    f=s.Poly(f,X); deg=f.degree()
    z=sum(c*(cap*y)**i*(1+y)**(deg-i) for (i,),c in f.terms())
    return s.Poly(s.expand(z.subs({n:N+3,a:A+B+1,b:B+1},simultaneous=True)),N,A,B,y)

def check(z,d):
    assert min(z.coeffs())>0
    assert all(z.coeff_monomial(y**i)>0 for i in range(d+1))
    print('positive coefficient count:',len(z.terms()))
check(transform(D,n*n/3),2)
check(transform(K,n*(n+1)/3),2)
W=A*(B+1)+(B*B+5*B)/2
squares=s.Rational(4,9)*N**7*(N-W/2)**2*y**2*(1+y)+s.Rational(14,9)*N**6*(N-A)**2*y**3+s.Rational(25,9)*N**6*(N-B)**2*y**3
check(s.Poly(transform(v,n*n/3).as_expr()-squares,N,A,B,y),3)
for m,cap in [(n-1,n*n/3),(n,n*(n+1)/3)]:
    fourth=(m*(m-1)/2)**2-m*(m-1)*(m-2)*(m-3)/6
    assert min(s.Poly(s.expand((cap**2-fourth).subs(n,N+3)),N).coeffs())>0

g=n*(n-1)*(n+3*a+1)/6+(b-1)*(n-1)*(n-2)+C*(n-1)*(n-2)/2
assert s.expand(g.subs(n,n+1)-g-n*(n+2*a+1)/2-(2*(b-1)+C)*(n-1))==0

def R(m):
    return sum((-1)**k*comb(m,2*k)*(comb(2*k,k)//(k+1))*u**(m-2*k) for k in range(m//2+1))

def direct(m):
    dp={(0,0,0,0,0):1}
    for i in range(1,m+1):
        nxt=defaultdict(int)
        for (height,k,h,e1,e2),count in dp.items():
            for dh in (-1,0,1):
                nh=height+dh
                if 0<=nh<=m-i:
                    nxt[nh,k+(dh==1),h+(nh>0),int(nh>0) if i==1 else e1,int(nh>0) if i==2 else e2]+=count
        dp=nxt
    return s.expand(sum(count*(-1)**k*(1+h+(a-1)*e1*h+(b-1)*e2*(h-e1)+C*e1*e2*(h-1))*u**(m-2*k) for (height,k,h,e1,e2),count in dp.items()))
for m in range(3,31):
    z=direct(m)
    assert s.expand(H.subs(n,m)*z-D.subs({n:m,X:u*u})*R(m)+u*K.subs({n:m,X:u*u})*R(m-1))==0,m
    assert s.expand(-z.coeff(u,m-2)-g.subs(n,m))==0,m
print('PASS: all symbolic double-hook signs, root bounds, and 28 direct symbolic-a,b path DPs')
