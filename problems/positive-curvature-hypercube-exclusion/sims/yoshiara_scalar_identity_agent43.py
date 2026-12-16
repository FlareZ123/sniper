#!/usr/bin/env python3
"""Check the two universal determinant identities in the scalar-consistency proof.
Requires sympy; exact GF(2) polynomial arithmetic, no numerical tests.
"""
from sympy.polys.rings import ring
from sympy.polys.domains import GF
R,a,A,c,C,t,x,l,m=ring('a,A,c,C,t,x,l,m',GF(2))
b=a*c; B=A*C
P=1+a; PP=1+A;Q=1+b;QQ=1+B;S=1+c;SS=1+C;T=c*P;TT=C*PP;Rr=a*S;RR=A*SS;L=P*Q*S;LL=PP*QQ*SS
n0=P*t;n1=Q+Rr*t;N0=PP*l*t;N1=QQ+RR*l*t;d0=S+Q*x;D0=SS+QQ*l*x
# order [constant, U=mu*u, W=mu*w, Z=mu*u*w]
rows=[
 [Q+QQ*m,b+B,b+B, Q*B*m+QQ*b],
 [l*t*x*(S*l+SS*m),l*x*(c+C),l*t*(c+C),S*C*m+SS*c*l],
 [L*N0*D0+LL*l*m*n0*d0,L*N1*D0+LL*l*n1*d0,L*N0*TT+LL*l*n0*T,L*m*N1*TT+LL*l*n1*T]
]
E=P*(1+l*t)*(1+A*l*x)+PP*l*(1+t)*(1+a*x)

def det(cols):
 return sum(rows[0][i]*rows[1][j]*rows[2][k] for i,j,k in [(cols[0],cols[1],cols[2]),(cols[0],cols[2],cols[1]),(cols[1],cols[0],cols[2]),(cols[1],cols[2],cols[0]),(cols[2],cols[0],cols[1]),(cols[2],cols[1],cols[0])])

assert det((0,1,2)) == E*S*SS*Q*QQ*l*t*((b+B)*x*(S*l+SS*m)+(c+C)*(Q+QQ*m))
assert det((1,2,3)) == E*S*SS*Q*QQ*((c+C)*t*l*(b*QQ+B*Q*m)+(b+B)*(c*SS*l+C*S*m))
print("compact determinant identities PASS")
