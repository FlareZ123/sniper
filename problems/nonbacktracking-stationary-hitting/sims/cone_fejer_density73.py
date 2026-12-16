"""Optimized Fourier-Fejer certificate X < (61/10) min(b,X-b)."""
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ

for comp in (False,True):
    for r in (range(3,13) if comp else range(1,11)):
        R,x,y,z=ring('x,y,z',ZZ)
        m=10*y+r;X=61*y+(61*r+9)//10+x;b=X-m if comp else m
        u=X-3;p=z+2;q=b+1;a=p-1;T=a+b;W=X*T;D=u+p;E=u*T;F=D*(b*u+a*q)
        I=W*D-b*D-W;J=W*q*D-b*q*D-W*u;C=q*D-q-u;V=q*D-2*u;ci=D-2
        Ad=W*T*D**2*(W-b)*(F+E)
        An=I*(b*D*(W-b)+a*W)*(F+E)-((W-2*b)*b*F*D**2+(W-b*D)**2*(F+E))*(W-b)
        Zn=ci*(W*(F+E)-b*E*D)*T*(W-b)-An
        Ld=I*ci*C;Ln=W*D*ci*C+X*D*I*C+a*q*D*I*ci
        Hd=J*C*u*V;Hn=W*q*D*C*u*V+b*q*D*J*u*V+2*p*q*q*D*J*C
        K=15*y+(3*r+1)//2-1
        assert 2*(K+1)-3*m==r%2
        factor=b if comp else 1
        part1=3*X**2*a*(m if comp else 1)*(K+1-m)*(q*D)**2*Hd*Ad*Ld**2*ci
        part2=factor*3*X**2*K*Ln*(Ad*Ld-An*Ln)*C**2*Hn*ci
        part3=factor*10*K*(K+1)*(K+2)*(2*D*Ad*Ld**2-Zn*Ln**2*ci)*C**2*Hn
        # 4*pi^2 < 1936/49; replace the old upper bound 40.
        P=1960*(part1+part2)+1936*part3
        expected=11992 if comp else (9923 if r==1 else 9931)
        assert len(P)==expected and min(P.values())>0 and P.get((0,0,0),0)>0
        print('complementary',comp,'residue',r,'terms',len(P),'constant',P[(0,0,0)],'minimum',min(P.values()),flush=True)
