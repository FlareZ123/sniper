"""Exact positive-coefficient certificates for A73's Fourier-Fejer gate."""
import sympy as S
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ

def general():
    R,x,y,z=ring('x,y,z',ZZ)
    b=y+1; X=7*b+x; u=X-3; p=z+2; q=b+1; a=p-1
    T=a+b; W=X*T; D=u+p; E=u*T; F=D*(b*u+a*q)
    I=W*D-b*D-W; J=W*q*D-b*q*D-W*u
    C=q*D-q-u; V=q*D-2*u; cd=D-2
    Ad=W*T*D**2*(W-b)*(F+E)
    An=I*(b*D*(W-b)+a*W)*(F+E)-((W-2*b)*b*F*D**2+(W-b*D)**2*(F+E))*(W-b)
    Zn=cd*(W*(F+E)-b*E*D)*T*(W-b)-An
    Ld=I*cd*C
    Ln=W*D*cd*C+X*D*I*C+a*q*D*I*cd
    Hd=J*C*u*V
    Hn=W*q*D*C*u*V+b*q*D*J*u*V+2*p*q*q*D*J*C
    K=2*b-1
    part1=3*X**2*a*b*(q*D)**2*Hd*Ad*Ld**2*cd
    part2=3*X**2*K*Ln*(Ad*Ld-An*Ln)*C**2*Hn*cd
    part3=20*b*(4*b*b-1)*(2*D*Ad*Ld**2-Zn*Ln**2*cd)*C**2*Hn
    P=part1+part2+part3
    assert len(P)==9923 and min(P.values())==3
    assert P[(0,0,0)]==9362716877980667215872
    print("X>=7b: PASS",len(P),min(P.values()),P[(0,0,0)])

def six():
    u,p=S.symbols('u p',positive=True)
    X=u+3;t=1/(X*p);w=1/(u+p);v=u/(2*(u+p));h=1/p
    eta=S.factor(1/(h/w+(1-h)/v))
    U=S.factor((1-2*t)*t/(1+eta)+(w-t)**2)
    delta=S.factor((1-2*w)*(w-t*eta/(1+eta)))
    Q=S.factor((1-t-w)*(h+(1-h)*w/(1-t)))
    A=S.factor(Q-X*U);Z=S.factor(delta-A)
    ci=1/(1-2*w);co=1/(1-2*v);c=1/(1-w-v)
    L=1/(1-t-w)+X*ci+(p-1)*c
    H=1/(1-t-v)+c+4*p/u*co
    M=S.factor(L-c*c*(p-1)/H)
    expr=S.factor(1-A*M-(Z*M/2-A*ci))
    n,d=expr.as_numer_denom()
    y=S.Symbol('y',nonnegative=True)
    nums=[S.Poly(poly.subs({u:3,p:3+y},simultaneous=True),y) for poly in (n,d)]
    assert [len(poly.coeffs()) for poly in nums]==[11,12]
    assert all(min(poly.coeffs())>0 for poly in nums)
    assert [poly.TC() for poly in nums]==[13265731584,92119845888]
    print("X=6,b=1: PASS",[(len(poly.coeffs()),poly.TC()) for poly in nums])

if __name__=="__main__":
    general()
    six()
