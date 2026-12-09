"""Exact identities for the Toeplitz-five singular PSD face and admissibility."""
import sympy as S
x,y,z,e,d,b,rho,q,c=S.symbols("x y z e d b rho q c")
P=(1+z)*(1+x)-(x+y)**2
M=(1-z)*(1-x)-(x-y)**2
H=x**3-2*x*y+x*y*y+(1-x*x)*z
assert S.expand((1-x)*P-(1+x)*M-2*H)==0
assert S.expand(x*H-(x*x-y)**2+(1-x*x)*(y*y-x*z))==0
params={x:1-e,y:1-e*(1+d),z:1-e*d*d}
assert S.expand(M.subs(params,simultaneous=True))==0
assert S.expand(P.subs(params,simultaneous=True)+2*e*(d+1)*(d+2*e-3))==0
Q=y/x**2; R=x*z/y**2
w0=1/Q-1;w1=((x+1+y)/Q+x)/2
f0=1-x*x;f1=x*x*(1+x)
g0=1-R;g1=R*(y+(x+z)/2)
assert S.factor(w0*w0-f0*g0-x*H/y**2)==0
C1=2*w0*w1-f0*g1-f1*g0
poly=(d**4+2*d**3+3*d**2-2*d+2)*e**2+(-5*d*d+8*d-7)*e+2*(d-1)*(d-3)
assert S.factor(C1.subs(params,simultaneous=True)+e*(1-e)*(2-e)*poly/(2*(1-e*(1+d))**2))==0
N=d**6-4*d**5+d**4+5*d**3-2*d*d-d+1
assert S.factor(poly.subs(e,1/d**2)-2*N/d**4)==0
assert S.expand(N-(d*d-d-1)*(d**4-3*d**3-d*d+d-2)+2*d+1)==0
assert S.expand(M.subs({y:q*x*x,z:rho*q*q*x**3},simultaneous=True)-(1-x-x*x+2*x**3*q-(x+rho*(1-x))*x**3*q*q))==0
q0=1/(1+b); R0=1-b*b/(1-x*x)
assert S.factor(M.subs({y:q0*x*x,z:R0*q0*q0*x**3},simultaneous=True)-(b+1-x*x)*(1-x*x-b*(2*x*x-1))/((1+b)**2*(1+x)))==0
Rmin=x*x*(4*x*x-3)/(2*x*x-1)**2
Qmin=(2*x*x-1)/(x*x)
assert S.factor(Rmin*Qmin*Qmin*x**3-(4*x**3-3*x))==0
assert S.series(Rmin.subs(x,1-e),e,0,4).removeO()==1-2*e-15*e**2-80*e**3
assert S.series(Qmin.subs(x,1-e),e,0,4).removeO()==1-2*e-3*e**2-4*e**3
print("PASS: core/reflection identity, singular-face slope, polynomial decomposition, exact PSD admissibility and Taylor coefficients")
