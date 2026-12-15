"""Exact auxiliary checks for A140 two-quotient theorem (not a scalar search)."""
from fractions import Fraction as R

def coeff(j,e,a):
    s=e*j; C=4*e-2*s; L=2*s-e
    T=R(8*L-C,s); Z1=R(L,6)+R(23*a,18*s)
    J1=R(3*C*s*(2*s+41*e)+a*(50*s+26*e),18*s)
    K1=T*Z1+6*C-R(16*a,s)-R(L*a,3*s*s)
    assert K1==-6*s+17*e+R(2*e*e,s)+R((19*s-45*e)*a,3*s*s)
    A=82-37*j-2*j*j; B=-18*j**3+51*j*j+6*j
    U=26+50*j; V=19*j-45
    assert 18*j*J1==6*j*e*e*A+a*U
    assert 3*e*j*j*K1==e*e*B+a*V
    assert 6*j*A*V-B*U==24*j*(28*j**3-240*j*j+738*j-929)

def poly(j): return 28*j**3-240*j*j+738*j-929
assert [poly(j) for j in range(1,5)]==[-403,-189,-119,-25]
for t in range(501):
    assert poly(t+5)==261+438*t+180*t*t+28*t**3
for j in range(1,101):
    for e in (1,2,7):
        for a in (1,17,100,10000): coeff(j,e,a)
for r in (103,201,998):
    for ell in (1,5,21):
        for e,j,a in ((1,1,1),(3,2,7),(4,9,13)):
            s=e*j; F=s*(r-ell)+a; Q=R(r*r-F,ell)
            if Q<=0: continue
            C=4*e-2*s; L=2*s-e; A1=C*r+L*ell-2*a; N=8*r-ell-2*s
            X=R(r,s*ell); Z=R(ell,1)/X; z=R(F,r*r)
            K=R(A1*N,1)/Q-8*C*ell
            assert Q*K==8*C*F+(8*L-C)*r*ell-(2*C*s+16*a)*r-L*ell*ell+(2*a-2*L*s)*ell+4*a*s
            T=R(8*L-C,s)
            expr=(T*Z+(6*C-R(16*a,s)-R(L,s*s)*Z)/X-R(8*C,s)/X**2+R(8*C*a,s*s*ell)/X**2+R(2*a-2*L*s,s*s)/X**2+R(4*a,s*ell)/X**2)/(1-z)
            assert K==expr
# Uniform bounds use these strict rational margins.
assert (R(3700)+449+13)/R(99,100)<5000
assert R(17,10)*(R(13,4)+9*R(44,100))<13
assert R(13,10**6)+R(5000,10**12)<1
assert R(5000,10**6)<R(1,3)
assert R(4000,10**6)<R(1,18)
assert R(1,9)-R(19,3*200)==R(143,1800)
assert R(143,1800)>R(1,30)*R(201,200)
assert 13-R(7,6)*100<=-100
assert -6+R(4,3)*100>=100
assert 10**6*8*R(201,200)<9*10**6
assert 10**6*R(201,200)<2*10**6
assert 10**6*R(101,100)<2*10**6
assert 600**9>(88*9*10**6)**2*(2*10**6)
assert 12000**5>88*200*(101*10**6)**2
print("PASS: exact quotient expansions, coefficient determinant and all listed rational margins")
