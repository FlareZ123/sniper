"""Exact Taylor-coefficient replay for the secondary Gaussian layer.
Requires SymPy; no floating point. The global localization and IFT are in the manuscript.
"""
import sympy as S
h,k,a=S.symbols("h k a")
x=1-h*h
rho=1-2*h*h+k*h**3
def tr(p,n=7):
    return S.series(p,h,0,n).removeO().expand()
q=tr(1/(1+h*h*S.sqrt((2-h*h)*(2-k*h))),6)-a*h**4
y=tr(q*x*x)
z=tr(rho*q*q*x**3)
A=[]; B=[]; C=[]
for u,v,w in [(1,x,x),(x,1,y),(y,x,z)]:
    A.append(tr(u*u-v*w))
    B.append(tr(-u**3+v*w*(2*u+(v+w)/2)))
    C.append(tr(S.Rational(7,12)*u**4-v*w*(2*u*u+u*(v+w)+(v*v+w*w)/6+v*w/4),4))
H0=tr(A[1]**2-A[0]*A[2])
H1=tr(2*A[1]*B[1]-A[0]*B[2]-A[2]*B[0]+3*x*A[0]*A[2],6)
H2=tr(B[1]**2+2*A[1]*C[1]-A[0]*C[2]-A[2]*C[0]-B[0]*B[2]+3*x*(A[0]*B[2]+A[2]*B[0])-S.Rational(9,2)*x*x*A[0]*A[2],3)
assert S.expand(H0-4*a*h**6)==0
assert S.expand(H1-(4*a+36-k*k/4)*h**4+(k**3+216*k)*h**5/16)==0
assert H2==48*h*h
P=tr((1+z)*(1+x)-(x+y)**2,5)
M=tr((1-z)*(1-x)-(x-y)**2)
assert S.expand(P-2*k*h**3-30*h**4)==0
assert S.expand(M-k*h**5-(15-4*a)*h**6)==0
s=S.symbols("s")
K=4*a+(4*a+36-k*k/4)*s+48*s*s+12*s**3
assert S.expand(K-s*S.diff(K,s)-4*a+48*s*s+24*s**3)==0
assert S.Rational(270,96)==S.Rational(45,16)
assert 12*S.Rational(45,16)**2==S.Rational(6075,64)
print("PASS: H0,H1,H2,D+,D-, cubic elimination and critical-ray constants")
