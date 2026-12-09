import sympy as sp

a,b,c,d,e,f,x,y,z=sp.symbols('a b c d e f x y z')
S=sp.Matrix([[a,b,c],[b,d,e],[c,e,f]])
k=sp.Matrix([x,y,z]); K=sp.Matrix([[0,-z,y],[z,0,-x],[-y,x,0]])
assert sp.expand((S+K).det()-S.det()-(k.T*S*k)[0])==0

l0,l1=sp.symbols('l0 l1'); l2=-l0-l1
G=sp.Matrix([[0,l2,l1],[l2,0,l0],[l1,l0,0]])
assert sp.expand(G.det()-2*l0*l1*l2)==0
u0,u1,u2=sp.symbols('u0 u1 u2'); u=sp.Matrix([u0,u1,u2])
assert sp.expand((u.T*G*u)[0]-2*(l0*u1*u2+l1*u2*u0+l2*u0*u1))==0
w=sp.Matrix([1/u0,1/u1,1/u2])
assert sp.simplify((w.T*G*w)[0]-2*(l0*u0+l1*u1+l2*u2)/(u0*u1*u2))==0

s,gamma,lam=sp.symbols('s gamma lam')
a0,b0,b1,c0,c1,d0,d1,d2,e0,e1,e2,f0,f1,f2=sp.symbols('a0 b0 b1 c0 c1 d0 d1 d2 e0 e1 e2 f0 f1 f2')
Sm=sp.Matrix([[a0+gamma*s,b0+b1*s,c0+c1*s],[b0+b1*s,d0+d1*s+d2*s*s,e0+e1*s+e2*s*s],[c0+c1*s,e0+e1*s+e2*s*s,f0+f1*s+f2*s*s]])
kcoeff=sp.symbols('r0:9')
R=sp.Matrix([lam*s**3+sum(kcoeff[i]*s**i for i in range(3)),sum(kcoeff[i+3]*s**i for i in range(3)),sum(kcoeff[i+6]*s**i for i in range(3))])
p=sp.Poly(Sm.det()+(R.T*Sm*R)[0],s)
assert p.degree()==7 and sp.expand(p.nth(7)-lam**2*gamma)==0

opts=[(r,m,j) for r in range(2,10) for m in range(1,10//r+1) for j in range(1,m+1)]
def patterns(d,j,lo=0):
    if (d,j)==(0,0):
        yield ()
    for i in range(lo,len(opts)):
        r,m,t=opts[i]
        if r*m<=d and r*t<=j:
            for tail in patterns(d-r*m,j-r*t,i):
                yield ((r,m,t),)+tail
p8=list(patterns(8,7)); p9=list(patterns(9,7))
assert not p8
assert set(tuple(sorted(x)) for x in p9)=={tuple(sorted(x)) for x in [((2,2,1),(5,1,1)),((2,2,1),(2,1,1),(3,1,1)),((2,3,2),(3,1,1))]}
print('PASS: determinant identity, split contraction, s^7 leading term, orbit patterns', p9)
