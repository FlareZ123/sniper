"""Exact sign certificate for the class-complement Schur margin (A123).

Requires SymPy; no LP solver, graph enumeration, floating-point, or inputs.
The multiplier below was discovered numerically; all decisions here are
exact coefficient checks over ZZ or QQ.
"""
from sympy import symbols, Poly, expand, ZZ, QQ
from sympy.polys.rings import ring

t,w,v,h=symbols("t w v h")
z=h*v+(1-h)*w
a=1-t-w
R=h*v+(1-h)*w*(w+v)
constraint=expand(h*w*z-t*R)
DL=t*(1-t)*(z+w*v)
DN=w*((t-h*w)*(1-t)*(z+w*v)-t*(1-h)*w*(z+w*v)
      +t*h*(1-2*t)*v*(1-t))
BL=t*a*(1-2*w)*z
BN=t*(1-2*w)*z+h*a*z+t*(1-h)*a*(1-2*w)
P=expand(DL*BL-DN*BN)

# Case w<=v: t=t0/(1+T), t0=h*w*z/R; clear R^5(1+T)^5.
T=symbols("T")
p=Poly(P,t)
assert p.degree()==5
S=Poly(0,T)
for (i,),co in p.terms():
    S+=Poly(expand(co*(h*w*z)**i*R**(5-i)),T)*Poly((1+T)**(5-i),T)
r,X,Y,H=ring("X,Y,H",ZZ)
def order_poly(poly):
    # w=X/D, v=(X+Y)/D, h=H/(1+H), D=3(1+X+Y).
    p=Poly(poly,w,v,h)
    dxy=max(i+j for (i,j,k),c in p.terms())
    dh=p.degree(h)
    D=3*(1+X+Y)
    out=r.zero
    for (i,j,k),c in p.terms():
        out+=int(c)*X**i*(X+Y)**j*D**(dxy-i-j)*H**k*(1+H)**(dh-k)
    return out
counts=[]
for i in range(6):
    poly=order_poly(S.nth(i))
    assert poly and all(c>=0 for c in poly.values())
    counts.append(len(poly))
    if i==0:
        assert poly.get((16,0,2),0)==192
print("w<=v coefficient counts:",counts)

# Case w>v: t=A/D, v=(A+B)/D, w=(A+B+C)/D,
# h=H/(1+H), D=3(1+A+B+C). Let P' and F' be cleared
# numerator and cleared feasibility constraint, respectively.
r,A,B,C,H=ring("A,B,C,H",QQ)
def simplex_poly(poly):
    p=Poly(poly,t,w,v,h)
    deg=max(i+j+k for (i,j,k,l),c in p.terms())
    dh=p.degree(h)
    D=3*(1+A+B+C)
    out=r.zero
    for (i,j,k,l),c in p.terms():
        out+=QQ(int(c))*A**i*(A+B+C)**j*(A+B)**k*D**(deg-i-j-k)*H**l*(1+H)**(dh-l)
    return out,(deg,dh)
P1,dp=simplex_poly(P)
F1,df=simplex_poly(constraint)
assert dp==(8,4) and df==(3,2)
# Q' with nonnegative coefficients. P'-F'Q' has nonnegative coefficients.
terms=[
(0,0,3,1,"147/16"),(0,0,4,1,"18"),(0,0,5,1,"9"),
(0,1,2,1,"279/16"),(0,1,3,1,"5704177/99000"),(0,1,4,1,"109129/2784"),
(0,2,1,1,"309/16"),(0,2,2,1,"2512823/33000"),(0,2,3,1,"33229/464"),
(0,3,0,1,"15/2"),(0,3,1,1,"4586239/99000"),(0,3,2,1,"46465/696"),
(0,4,0,1,"1001761/74250"),(0,4,1,1,"3653/116"),(0,5,0,1,"1045/174"),
(1,0,1,1,"54"),(1,0,1,2,"27"),(1,0,2,1,"90"),
(1,0,3,1,"3074461/39600"),(1,0,4,1,"10973/348"),
(1,1,0,1,"27"),(1,1,0,2,"27"),(1,1,1,1,"1347/8"),
(1,1,2,1,"16643371/66000"),(1,1,3,1,"1589401/12528"),
(1,2,0,1,"141/2"),(1,2,1,1,"4015049/16500"),(1,2,2,1,"130385/696"),
(1,3,0,1,"5235853/74250"),(1,3,1,1,"7063/58"),(1,4,0,1,"5131/174"),
(2,0,1,1,"108"),(2,0,1,2,"36"),(2,0,2,1,"1835939/13200"),
(2,0,3,1,"9721/174"),(2,1,0,1,"81"),(2,1,0,2,"54"),
(2,1,1,1,"7703413/33000"),(2,1,2,1,"168365/1044"),
(2,2,0,1,"526048/4125"),(2,2,1,1,"487817/3132"),(2,3,0,1,"2901/58"),
(3,0,0,1,"18"),(3,0,0,2,"18"),(3,0,1,1,"84"),(3,0,1,2,"27"),
(3,0,2,1,"127/3"),(3,1,0,1,"63"),(3,1,0,2,"965029/16500"),
(3,1,1,1,"126757/1566"),(3,2,0,1,"77/2"),(3,2,0,2,"46201/18792"),
(4,0,0,1,"12"),(4,0,0,2,"12"),(4,0,1,1,"136/9"),(4,0,1,2,"80/9"),
(4,1,0,1,"14"),(4,1,0,2,"51245/2349"),(5,0,0,1,"2"),(5,0,0,2,"2"),
]
Q=r.zero
for i,j,k,l,c in terms:
    n,d=map(int,(c+"/1").split("/")[:2])
    Q+=QQ(n,d)*A**i*B**j*C**k*H**l
assert len(Q)==60 and all(c>0 for c in Q.values())
E=P1-F1*Q
assert all(c>=0 for c in E.values())
assert E.get((0,0,4,2),0)==81
print("w>v terms: P', F', Q', P'-F'Q':",len(P1),len(F1),len(Q),len(E))
print("PASS: strict scalar margin throughout both feasible domains")
