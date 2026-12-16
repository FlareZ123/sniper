"""Positive-coefficient certificate for 2(1/L'-A)>Z-f*ci/L'^2, b=1."""
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ

for one in (False,True):
    R,x,y,z=ring('x,y,z',ZZ)
    f=y+2
    if one:u=1;p=z+3
    else:u=x+2;p=u+z
    X=u+f+1;b=1;q=2;a=p-1;T=p;W=X*T;D=u+p;E=u*T;F=D*(u+2*a)
    I=W*D-D-W;J=W*q*D-q*D-W*u;C=q*D-q-u;V=q*D-2*u;ci=D-2
    Ad=W*T*D**2*(W-1)*(F+E)
    An=I*(D*(W-1)+a*W)*(F+E)-((W-2)*F*D**2+(W-D)**2*(F+E))*(W-1)
    Zn=ci*(W*(F+E)-E*D)*T*(W-1)-An
    Ln=W*D*ci*C+X*D*I*C+a*q*D*I*ci
    Hn=W*q*D*C*u*V+q*D*J*u*V+2*p*q*q*D*J*C
    Mn=Ln*Hn-a*(q*D)**2*J*u*V*I*ci
    Md=I*ci*C*Hn
    P=2*Mn*Md*Ad-(2*An+Zn)*Mn**2+f*D*Md*I*C*Hn*Ad
    expected=(254,326051947495607500800,4096) if one else (4151,12280522817480425472,3072)
    assert (len(P),P.get((0,0,0)),min(P.values()))==expected
    assert min(P.values())>0
    print('u=1' if one else 'u>=2',expected,'PASS')
