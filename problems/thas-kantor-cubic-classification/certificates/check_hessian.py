"""Reproduce the six-coefficient Hessian identity and small-field rank lemma.
Python 3 + SymPy. The theorem itself is analytic and covers all q=3^h.
"""
import sympy as s
from itertools import product
x,y,z,u,v,w=s.symbols('x y z u v w')
X=s.Matrix([x,y,z]); U=s.Matrix([u,v,w])
K=s.Matrix([[0,-z,y],[z,0,-x],[-y,x,0]])
a,b,c,e,f,g=s.symbols('a b c e f g')
coefs=(a,b,c,e,f,g)
H=a*x*x*y*y+b*x*x*z*z+c*y*y*z*z+e*x*x*y*z+f*x*y*y*z+g*x*y*z*z
B=s.Matrix([[-c,-g,-f],[-g,-b,-e],[-f,-e,-a]])
def zero(t):
    return s.Poly(s.expand(t),x,y,z,u,v,w,*coefs,modulus=3).is_zero
HH=s.hessian(H,X)
assert all(zero(t) for t in HH-K.T*B*K)
assert zero((U.T*HH*U)[0]-(X.T*HH.subs(dict(zip(X,U)),simultaneous=True)*X)[0])
def rank(mat):
    a=[[int(t)%3 for t in row] for row in mat]; r=0
    for j in range(len(a[0])):
        p=next((k for k in range(r,len(a)) if a[k][j]),None)
        if p is None: continue
        a[r],a[p]=a[p],a[r]
        inv=pow(a[r][j],-1,3)
        a[r]=[t*inv%3 for t in a[r]]
        for k in range(len(a)):
            if k!=r: a[k]=[(aa-a[k][j]*bb)%3 for aa,bb in zip(a[k],a[r])]
        r+=1
        if r==len(a): break
    return r
points=list(product(range(3),repeat=3))
kmats=[K.subs(dict(zip(X,p))) for p in points]
for co in product(range(3),repeat=6):
    M=B.subs(dict(zip(coefs,co)))
    assert (rank(M.tolist())<=1)==all(rank((N.T*M*N).tolist())<=1 for N in kmats)
for cc in [1,2]:
    possible=[]
    for aa,bb,dd,ee,ff,gg in product(range(3),repeat=6):
        if all((-cc*xx*xx*yy*yy+aa*xx*xx+bb*yy*yy+dd*zz*zz+
                ee*xx*yy+ff*xx*zz+gg*yy*zz-cc)%3==0
               for xx,yy,zz in points if xx or yy):
            possible.append((aa,bb,dd,ee,ff,gg))
    assert possible==[(cc,cc,0,0,0,0)]
print('PASS: symbolic Hessian/polarization; 729 B matrices; both q=3 quadratic shifts')
