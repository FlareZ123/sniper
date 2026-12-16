import sympy as sp
import random
# convention K(w)_{23}=w1, etc.
def K(w):
    a,b,c=w
    return sp.Matrix([[0,c,-b],[-c,0,a],[b,-a,0]])
def T0(S,W,t,s):
    L=S-t*sp.eye(3);T=W*W.T;l=sp.trace(L);N=sp.trace(T);E=(l*l-sp.trace(L*L))/2;theta=W.det();cof=W.cofactor_matrix()
    P=L.det()-sp.trace(L*T)-2*theta
    C0=sp.trace(L*L*T)+2*l*theta
    H=W.T*(N*sp.eye(3)-L*L-T)*W-(cof.T*L*W+W.T*L*cof)
    p0=s**3+(sp.trace(L*L)-2*N)*s*s+((E-N)**2-2*l*P-4*C0)*s+P*P
    return p0*sp.eye(3)+4*s*(s*W.T*W-H)
rng=random.Random(91032)
for i in range(50):
    S=sp.Matrix(3,3,[rng.randint(-3,3) for _ in range(9)]);S=S+S.T
    W=sp.Matrix(3,3,[rng.randint(-3,3) for _ in range(9)])
    # oriented orthonormal rational frames, cyclic unit bases and a
    # rational non-axis basis; no floating point arithmetic.
    F=sp.Matrix([[sp.Rational(3,5),-sp.Rational(4,5),0],[sp.Rational(4,5),sp.Rational(3,5),0],[0,0,1]]) if i%2 else sp.eye(3)
    k=i%3;e,f,g=[F[:,(k+j)%3] for j in range(3)]
    w,u,v=[W*z for z in [e,f,g]];r=rng.randint(1,4);t=rng.randint(-4,4);s=r*r
    A=S+sp.I*K(w);B=K(u+sp.I*v);D=A-(t+sp.I*r)*sp.eye(3)
    X=D.row_join(B).col_join((-B.conjugate()).row_join(D.conjugate()))
    val=(e.T*T0(S,W,t,s)*e)[0]
    actual=X.det(method='domain-ge')
    assert sp.simplify(actual-val)==0,(i,actual,val)
    assert val>=0
print('50 exact complex determinant versus direction-matrix tests PASS')
