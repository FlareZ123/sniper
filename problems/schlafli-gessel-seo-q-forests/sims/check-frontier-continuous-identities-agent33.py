# Exact polynomial checks for the cancellation-free frontier replay.
import sympy as s
p,R,L=s.symbols('p R L'); a=[None]+[1+(R-p)*p**i for i in range(4)]
e12=a[1]+a[2];e22=a[1]*a[2];e13=e12+a[3];e23=e22+e12*a[3];e33=e22*a[3];e14=e13+a[4];e24=e23+e13*a[4];e34=e33+e23*a[4];e44=e33*a[4]
A={i:s.prod(L+p**(5-i)*a[j] for j in range(1,i)) for i in range(2,6)}
a1=e12-2*p*a[1];a0=p**2*(e22-p**2*a[1]**2)
b2=e13-p*e12-p**2*a[1];b1=p*e23-p**3*e22-p**4*a[1]*e12;b0=p**2*e33-p**6*a[1]*e22
d3=e14-2*p**2*e12;d2=e24-p**4*(e12**2+2*e22);d1=e34-2*p**6*e12*e22;d0=e44-p**8*e22**2
ar=a1*L+a0;br=b2*L**2+b1*L+b0;dr=d3*L**3+d2*L**2+d1*L+d0
for k,v in [('ar',ar-(A[3]-A[2]**2)/p**2),('br',br-(A[4]-A[2]*A[3])/p),('dr',dr-(A[5]-A[3]**2)),('det4',a1*d3-b2**2+(1-p)**4)]:
 assert s.expand(v)==0,k
print('shifted formulas checked')
A2p=A[2]-R*p**4;A3p=A[3]-R*p**4*A[2];A4p=A[4]-R*p**4*A[2]**2
j3=e13-2*p*e12+p**2*a[1]
j2=p*e23+p**3*(a[1]*e13-e12**2-2*e22)-R*p**4*j3
j1=p**2*e33+p**4*a[1]*e23-2*p**5*e12*e22-R*p**3*(p**2*e23-2*p**4*e22-2*p**5*a[1]*e12+3*p**6*a[1]**2)
jc=p**5*a[1]*e33-p**7*e22**2-R*p**3*(p**3*e33-2*p**7*a[1]*e22+p**9*a[1]**3)
j0=((j3*L+j2)*L+j1)*L+jc
assert s.expand(j0-(A2p*A4p-A3p**2)/p)==0
print('unshifted formulas checked')
C6=s.prod(1+(R-p)*p**j+L*p for j in range(5));u=p**5*(A[5]-A[2]*A[4]);v=p*(C6-p**5*A[3]*A[4]);nv=s.Poly(s.expand(ar*v-br*u),L)
p2=p**2;p3=p**3;p4=p**4;p5=p**5;p6=p**6
uc=[p5*(e44-p6*a[1]*e33),p5*(e34-p3*e33-p5*a[1]*e23),p5*(e24-p2*e23-p4*a[1]*e13),p5*(e14-p*e13-p3*a[1])]
a5=1+(R-p)*p4;e15=e14+a5;e25=e24+e14*a5;e35=e34+e24*a5;e45=e44+e34*a5;e55=e44*a5
vc=[p*(e55-p5*p4*e22*p3*e33),p*(p*e45-p5*(p2*e12*p3*e33+p4*e22*p2*e23)),p*(p2*e35-p5*(p3*e33+p4*e12*e23+p5*e22*e13)),p*(p3*e25-p5*(p2*e23+p3*e12*e13+p4*e22)),p*(p4*e15-p5*(p*e13+p2*e12))]
assert s.expand(sum(c*L**i for i,c in enumerate(uc))-u)==0
assert s.expand(sum(c*L**i for i,c in enumerate(vc))-v)==0
assert s.expand(nv.nth(5)+p5*(1-p)**4*(p+2))==0
print('cross identities checked')
