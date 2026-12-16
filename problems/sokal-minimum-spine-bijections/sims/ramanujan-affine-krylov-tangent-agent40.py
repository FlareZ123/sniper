"""Exact symbolic identities for the two-sided and fixed-first-tangent obstructions."""
import sympy as s
from math import comb
from itertools import permutations
a,z,x=s.symbols('a z x');N=7
T=s.Matrix(N,N,lambda i,j:comb(i+1,j)*z**(i+1-j) if j<=i+1 else 0)
R=s.Matrix(N,N,lambda i,j:a**(i-j)*s.factorial(i+1)/s.factorial(j+1) if i>=j else 0)
G=s.zeros(N);S=s.zeros(N);E=s.zeros(N);E[0,0]=1
for i in range(1,N):G[i,i-1]=i+1;S[i,i-1]=1
Q=T*R;A=G/2
h=s.symbols('h3:7');H=s.zeros(N)
for i in range(2,N):H[i,i-2]=1 if i==2 else h[i-3]
Q1=Q*A-A*Q;Q2=Q*H-H*Q-A*Q1
def coeffdet(M,I,J,d):
    ans=0;r=len(I)
    for p in permutations(range(r)):
        sign=(-1)**sum(p[i]>p[j] for i in range(r) for j in range(i+1,r))
        v=[s.Integer(1)]+[0]*d
        for i,j in zip(I,[J[k] for k in p]):
            v=[sum(v[k]*M[l-k][i,j] for k in range(l+1)) for l in range(d+1)]
        ans+=sign*v[d]
    return s.expand(ans)
M=[Q,Q1,Q2]
assert s.expand(coeffdet(M,[1,2],[0,1],2)-(h[0]-2)*(6*a*a+4*a*z+z*z))==0
assert coeffdet(M,[1,2],[1,2],2)==2-h[0]
p=coeffdet(M,[1,2,3],[0,1,2],2).subs(h[0],2)
assert s.expand(p-((12*h[1]-40)*a*a*z*z+(6*h[1]-22)*a*z**3+(h[1]-4)*z**4))==0
assert coeffdet(M,[2,3],[2,3],2).subs({a:0,z:0,h[0]:2})==s.Rational(13,4)-h[1]
al=s.symbols('al1:7');be=s.symbols('be2:7')
AA=s.zeros(N);BB=s.zeros(N)
for i in range(1,N):AA[i,i-1]=al[i-1];BB[i,i-1]=1 if i==1 else be[i-2]
assert s.expand((Q*BB-BB*Q)[3,0].subs(z,0)/a**3)==60-24*be[1]
assert s.expand(coeffdet([T,T*BB-AA*T-E],[0,1,2,3],[0,1,2,4],1)-(be[1]-3)*z*z)==0
L=s.Matrix(N,N,lambda i,j:comb(i,j)*z**(i-j) if j<=i else 0)
assert s.expand(coeffdet([L,L*BB-S*L],[1,2,3],[0,1,2],1)-(be[1]-3)*z*z)==0
print('PASS: seven exact obstruction identities')
