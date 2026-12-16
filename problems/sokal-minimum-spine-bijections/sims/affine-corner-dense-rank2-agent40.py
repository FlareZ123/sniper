import itertools as it
import sympy as s
from math import comb

a,z,c,x=s.symbols('a z c x')
n=6
B=s.Matrix([[comb(i,j)*z**(i-j) if j<=i else 0 for j in range(n)] for i in range(n)])
D=s.zeros(n); G=s.zeros(n); E=s.zeros(n); E[0,0]=1
for i in range(n-1):
    D[i,i+1]=1; G[i+1,i]=i+1+c
R=s.eye(n)
for i in range(1,n): R+=a**i*G**i
Q=(D*B*R).applyfunc(s.expand)
Q2=(Q*Q).applyfunc(s.expand)
V=(Q2*G-(1+c)*E*Q).applyfunc(s.expand)
U=(Q*G-(1+c)*E).applyfunc(s.expand)
def two(v,w):
    return v[0]*w[1]-v[1]*w[0]
expected=[
 a**3*(c**4+7*c**3+17*c**2+17*c+6)+a**2*z*(6*c**3+30*c**2+48*c+24)+a*z**2*(7*c**2+26*c+24)+z**3*(2*c+8),
 a**2*(c**3+7*c**2+13*c+7)+a*z*(4*c**2+20*c+16)+z**2*(4*c+8),
 a*(c**2+3*c+2)+z*(2*c+2),
 a*(2*c+4)+z*(4-2*c),s.Integer(1),s.Integer(0)]
border=[
 a**3*(c**3+4*c**2+5*c+2)+a**2*z*(3*c**2+9*c+6)+a*z**2*(2*c**2+8*c+6)+z**3*(2*c+2),
 a**2*(c**2+3*c+2)+a*z*(3*c+6)+z**2*(3-c),
 a*(c+1)+z*(1-c),s.Integer(0)]
for (j,k),p in zip(it.combinations(range(4),2),expected):
    assert s.expand(two(V[:,j],Q2[:,k])+two(Q2[:,j],V[:,k])-p)==0
for j,p in enumerate(border):
    assert s.expand(two(U[:,0],Q2[:,j])+two(Q[:,0],V[:,j])-p)==0
for p in expected+border:
    for coef in s.Poly(p,a,z).coeffs():
        u=s.symbols('u')
        assert (all(v>=0 for v in s.Poly(coef,c).coeffs()) or
                all(v>=0 for v in s.Poly(coef.subs(c,1-u),u).coeffs()))
print('PASS: 10 symbolic dense-rank-two identities and signs on 0<=c<=1')
for t in range(1,6):
    for i in range(5):
        P=s.prod(x+h*z for h in range(1,t))
        y=x; p=s.Integer(1)
        for h in range(t):
            p*=y+z; y+=z
        fprev=s.prod(x+h*z for h in range(1,t))
        W=p*y**i-x**(i+1)*fprev
        rhs=P*sum(comb(i+1,k)*x**(i+1-k)*(t*z)**k for k in range(1,i+2))
        assert s.expand(W-rhs)==0
print('PASS: 25 a=0 full-output identities')
