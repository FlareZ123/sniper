"""Exact algebraic replay for global Toeplitz-five strict convexity."""
import sympy as S
a,b,D,p,x,y,z,q,rho=S.symbols("a b D p x y z q rho", real=True)
# p_a=p+D, p_b=p, and p'_u=-u*p_u-p_u².
dprime=-a*(p+D)-(p+D)**2+b*p+p**2
assert S.expand(dprime+a*D+D**2-p*(b-a-2*D))==0
r0=4-(8+2*x)*D+2*D**2
assert S.expand(r0.subs(D,(1-x)/2)-(S.Rational(1,2)+2*x+3*x*x/2))==0
r2=(3*y+z)**2/4-z*(y-z)/2-(y-z)**2/4
assert S.expand(r2-(2*y*y+3*y*z/2+z*z/2))==0
assert S.expand((x+D)**2-x*D-D**2-(x*x+x*D))==0
# At zero, p_u has constant -u/2 after cancellation of 1/t.
assert S.expand(-2+2*(-x/2+S.Rational(1,2))+(1+x))==0
assert S.expand(-2*y-x/2-z/2+y+(y+(x+z)/2))==0
assert S.expand(3*x/2-x+S.Rational(1,2)+y/2-(x+1+y)/2)==0
# Strict-convexity numerator algebra: the positive factor reproduces F.
R0,R1,R2,E,B=S.symbols("R0 R1 R2 E B")
W=(1/R1-1)/E
expr=S.expand(E**2*R1**2*(W+B)*(W-B))
assert S.expand(expr.subs(B**2,(1-R0)*(1-R2))-((1-R1)**2-E**2*R1**2*(1-R0)*(1-R2)))==0
# Geometric-mean curvature identity in logarithmic derivatives.
f,g,fp,gp,fpp,gpp=S.symbols("f g fp gp fpp gpp")
B2=(fpp*g+2*fp*gp+f*gpp)/(2*f*g)-(fp*g+f*gp)**2/(4*f*f*g*g)
assert S.factor(B2-((fpp/f+gpp/g)/2-(fp/f-gp/g)**2/4))==0
print("PASS: Riccati, all three strict curvature bounds, endpoint derivatives, determinant and geometric-mean identities")
