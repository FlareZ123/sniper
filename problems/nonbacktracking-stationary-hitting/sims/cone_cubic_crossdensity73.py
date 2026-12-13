"""Exact positive coefficients for X < 21 min(b,X-b), f=3.
See q1-cone-cubic-crossdensity-agent73.md for the signed spectral inequality.
"""
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ

for complementary in (False,True):
    R,x,y,z=ring('x,y,z',ZZ)
    if complementary:
        m=y+3;X=21*m+x;b=X-m
    else:
        b=y+1;X=21*b+x
    f=3;u=X-1-f;p=z+2;q=b+1;a=p-1;T=a+b;W=X*T;D=u+p;E=u*T;F=D*(b*u+a*q)
    I=W*D-b*D-W;J=W*q*D-b*q*D-W*u;C=q*D-q-u;V=q*D-2*u;ci=D-2
    Ad=W*T*D**2*(W-b)*(F+E)
    An=I*(b*D*(W-b)+a*W)*(F+E)-((W-2*b)*b*F*D**2+(W-b*D)**2*(F+E))*(W-b)
    Zn=ci*(W*(F+E)-b*E*D)*T*(W-b)-An
    Ld=I*ci*C;Ln=W*D*ci*C+X*D*I*C+a*q*D*I*ci
    Hd=J*C*u*V;Hn=W*q*D*C*u*V+b*q*D*J*u*V+2*p*q*q*D*J*C
    first=(40*X-156)*Ln*(Ad*Ld-An*Ln)*ci*C**2*Hn
    middle=a*(q*D)**2*Hd*Ad*Ld**2*ci
    last=17*X*(Zn*Ln**2*ci-f*D*Ad*Ld**2)*C**2*Hn
    if complementary:
        P=b*(first-last)+(40*X-156*m)*m*middle
        expected=(10601,6,8016192115219509983680830210352985386858837212835009606972380635808000)
    else:
        P=first+(40*X-156*b)*middle-last
        expected=(8776,6,698910065520612007692352069143168)
    got=(len(P),min(P.values()),P.get((0,0,0)))
    assert got==expected,got
    assert min(P.values())>0
    print('complementary',complementary,'terms,min,constant',got)
