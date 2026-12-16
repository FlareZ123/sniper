import sympy as sp

a,b,c,d,e,f,x,y,z=sp.symbols('a b c d e f x y z')
S=sp.Matrix([[a,b,c],[b,d,e],[c,e,f]])
k=sp.Matrix([x,y,z]); cross=lambda k:sp.Matrix([[0,-k[2],k[1]],[k[2],0,-k[0]],[-k[1],k[0],0]])
assert all(sp.expand(t)==0 for t in (S+cross(k)).adjugate()-S.adjugate()-k*k.T+cross(S*k))
a0,a1,a2=sp.symbols('a0 a1 a2'); W=sp.Matrix([[-a0,a1,0],[-a0,0,a2]])
n=sp.Matrix([a1*a2,a0*a2,a0*a1]); J=sp.Matrix([[0,1],[-1,0]])
assert all(sp.expand(t)==0 for t in W*cross(k)*W.T+(n.T*k)[0]*J)
V,g0,g1,h0,h1,h2,v0,v1,r=sp.symbols('V g0 g1 h0 h1 h2 v0 v1 r'); g=sp.Matrix([g0,g1]);v=sp.Matrix([v0,v1]);H=sp.Matrix([[h0,h1],[h1,h2]])
D=sp.BlockMatrix([[sp.zeros(1,1),(V*g-v).T],[V*g+v,V*H+r*J]]).as_explicit();Q=(g.T*H.adjugate()*g)[0];d0=(g.T*J.adjugate()*v)[0]
assert sp.expand(D.det()+V*(V**2*Q-(v.T*H.adjugate()*v)[0]+2*r*d0))==0
M=V*H+r*J
assert sp.expand(sp.det(sp.Matrix.hstack(g,M*J*g))+V*Q)==0
s,B0,B1,B2,C0,C1,C2,R0,R1,R2=sp.symbols('s B0 B1 B2 C0 C1 C2 R0 R1 R2')
B=[B0,B1,B2]; C=[C0,C1,C2]
for deg in [1,2]:
    R=R0+R1*s+(R2*s*s if deg==2 else 0)
    ns=[R+ci for ci in C]
    for i,j,kidx in [(0,1,2),(0,2,1)]:
        num=sp.expand(ns[kidx]*((s+B[i])*ns[j]-(s+B[j])*ns[i]))
        assert sp.Poly(num,s).degree()<=2*deg
u=sp.symbols('u'); bp=sp.Matrix([B0,B1,B2]); nn=sp.Matrix([(1+u*B1)*(1+u*B2),(1+u*B0)*(1+u*B2),(1+u*B0)*(1+u*B1)])
assert all(sp.expand(t)==0 for t in nn.diff(u).subs(u,0)-(sum(bp)*sp.ones(3,1)-bp))
print('PASS: adjugate, projected skew, adapted determinant, kernel-degree and blow-up identities')
