import sympy as sp

s,ell,m,gamma = sp.symbols('s ell m gamma')
E=sp.Matrix([1,0,0])
vec=lambda p,n: sp.Matrix(sp.symbols(f'{p}0:{n}'))
v2=vec('v',3); v3=vec('w',3); c=vec('c',3); d=vec('d',3); h=vec('h',3)
g1,g2,g3,g4,g5=sp.symbols('g1:6'); S3=sp.Matrix([[0,g1,g2],[g1,g3,g4],[g2,g4,g5]])
a,b,f=sp.symbols('a b f'); A=sp.Matrix([[0,0,0],[0,a,b],[0,b,f]])
t=sp.symbols('t0:5'); S21=sp.Matrix([[0,t[0],t[1]],[t[0],t[2],t[3]],[t[1],t[3],t[4]]])
p=sp.symbols('p0:6'); S20=sp.Matrix([[p[0],p[1],p[2]],[p[1],p[3],p[4]],[p[2],p[4],p[5]]])
S2=S20+s*S21+s**2*A
k3=ell*E*s**2+v2*s+v3; k2=c*s**2+d*s+h
f8=sp.Poly(sp.trace(S3.adjugate()*S2)+(k3.T*S2*k3)[0]+2*(k3.T*S3*k2)[0],s)
assert f8.nth(6)==0 and f8.nth(5)==0
assert sp.expand(f8.nth(4)-((v2.T*A*v2)[0]+2*ell*(E.T*S21*v2)[0]+ell**2*(E.T*S20*E)[0]+2*ell*(E.T*S3*c)[0]))==0
f8e=sp.Poly(f8.as_expr().subs({ell:0,v2[0]:m,v2[1]:0,v2[2]:0}),s)
assert sp.expand(f8e.nth(3)-2*m*(E.T*S3*c)[0])==0
L0=sp.Matrix([[0,0],list(sp.symbols('l0:2')),list(sp.symbols('l2:4'))])
J0=sp.Matrix([[0,*sp.symbols('j0:2')],[0,*sp.symbols('j2:4')]])
Lb=sp.Matrix(3,2,sp.symbols('u0:6')); Jb=sp.Matrix(2,3,sp.symbols('z0:6'))
Binv=sp.Matrix(2,2,sp.symbols('B0:4'))
L=Lb+s*L0; J=Jb+s*J0
bdep=sp.Poly(-(k3.T*L*Binv*J*k3)[0],s)
assert bdep.degree()<=4
u=v2.T*L0+ell*E.T*Lb; z=J0*v2+ell*Jb*E
assert sp.expand(bdep.nth(4)+(u*Binv*z)[0])==0
opts=[(r,m,j,t) for r in range(2,10) for m in range(1,10//r+1) for j in range(1,m+1) for t in range(j+1) if t==j or j<m]
def pats(d,j,t,lo=0):
    if (d,j,t)==(0,0,0): yield ()
    for i in range(lo,len(opts)):
        r,m,jj,tt=opts[i]
        if r*m<=d and r*jj<=j and r*tt<=t:
            for tail in pats(d-r*m,j-r*jj,t-r*tt,i): yield ((r,m,jj,tt),)+tail
assert not list(pats(9,6,2))
assert list(pats(9,6,0))==[((3,3,2,0),)]
opts=[(r,m,j,t) for r in range(2,10) for m in range(1,10//r+1) for j in range(m+1) for t in range(j+1) if (t==j or j<m) and not (r==2 and m==1 and t>0)]
assert not list(pats(9,5,2))
assert not list(pats(9,5,0))
print('PASS: homogeneous f8 coefficients, inverse-evaluation factorization, orbit exclusions')
