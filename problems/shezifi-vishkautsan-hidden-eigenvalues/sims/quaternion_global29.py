import sympy as sp
from random import Random
from itertools import product

def cross_mat(w):
    a,b,c = w
    return sp.Matrix([[0,c,-b],[-c,0,a],[b,-a,0]])

def cof(W):
    return sp.Matrix.hstack(W[:,1].cross(W[:,2]),W[:,2].cross(W[:,0]),W[:,0].cross(W[:,1]))

def gram_pencil(S,W,t,s):
    I=sp.eye(3)
    L=S-t*I
    H=W.T*W
    G=W*W.T
    T=sp.trace(H)
    tr=sp.trace(L)
    E2=(tr**2-sp.trace(L*L))/2
    theta=W.det()
    R=L.det()-sp.trace(L*G)-2*theta
    J=W.T*L*L*W-T*H+H*H+cof(W).T*L*W+W.T*L*cof(W)
    a0=sp.trace(L*L)-2*T
    c10=(E2-T)**2-2*tr*R-4*(sp.trace(L*L*G)+2*tr*theta)
    return (s**3+a0*s**2+c10*s+R**2)*I+4*s*(s*H+J)

def full_complex_det(S,W,t,r,Q):
    # columns of Q are oriented unit imaginary frame e,f,g.
    w,u,v=[W*Q[:,i] for i in range(3)]
    A=S+sp.I*cross_mat(w)
    B=cross_mat(u)+sp.I*cross_mat(v)
    D=A-(t+sp.I*r)*sp.eye(3)
    return sp.expand(D.row_join(B).col_join((-B.conjugate()).row_join(D.conjugate())).det())

def check():
    rng=Random(29)
    frames=[sp.eye(3),sp.Matrix([[0,1,0],[0,0,1],[1,0,0]]),sp.Matrix([[0,0,1],[1,0,0],[0,1,0]]),sp.Matrix([[sp.Rational(3,5),-sp.Rational(4,5),0],[sp.Rational(4,5),sp.Rational(3,5),0],[0,0,1]]),sp.Matrix([[sp.Rational(1,9),-sp.Rational(8,9),sp.Rational(4,9)],[sp.Rational(4,9),sp.Rational(4,9),sp.Rational(7,9)],[-sp.Rational(8,9),sp.Rational(1,9),sp.Rational(4,9)]])]
    for Q in frames:
        assert Q.T*Q==sp.eye(3) and Q.det()==1, (Q,Q.det())
    total=0
    for _ in range(12):
        A=sp.Matrix(3,3,[rng.randint(-3,3) for _ in range(9)])
        S=A+A.T
        W=sp.Matrix(3,3,[rng.randint(-2,2) for _ in range(9)])
        for Q in frames:
            t,r=[rng.randint(-3,3) for _ in range(2)]
            e=Q[:,0]
            for sign in (-1,1):
                X=sign*W
                actual=full_complex_det(S,X,t,r,Q)
                pred=(e.T*gram_pencil(S,X,t,r*r)*e)[0]
                assert actual==pred, (S,X,t,r,Q,actual,pred)
                total+=1
    print('Exact complex determinant regression cases:',total)
    s=sp.symbols('s')
    S=sp.diag(-1,2,4)
    W=sp.Matrix([[1,2,0],[0,1,1],[1,0,2]])
    det=sp.expand(gram_pencil(S,W,0,s).det())
    print('Witness pencil determinant:',det)
    print('factorization:',sp.factor(det))
    print('gcd derivative:',sp.gcd(det,sp.diff(det,s)))
if __name__=='__main__': check()

def cyclic_polynomial(S,W):
    z,q=sp.symbols('z q')
    v=sp.Matrix([1-z*z,sp.I*(1+z*z),2*z])
    E=sp.Matrix([-z-q,sp.I*(z-q),1-z*q])
    b=W*v
    c=(S*W+cof(W))*v
    F=sp.expand((1+z*q)*b.cross(c).dot(S*c)-sp.I*b.cross(c).dot(c.cross(W*E)))
    f=sp.expand(F.subs(q,0)); g=sp.expand(F.coeff(q))
    assert sp.expand(F-f-q*g)==0
    return f,g

if __name__=='__main__':
    S=sp.diag(-1,2,4)
    W=sp.Matrix([[1,2,0],[0,1,1],[1,0,2]])
    for X in (W,-W):
        f,g=cyclic_polynomial(S,X)
        z=sp.symbols('z')
        print('f:',f)
        print('g:',g)
        print('cyclic degrees/gcd:',sp.degree(f,z),sp.degree(g,z),sp.gcd(f,g))
        print('resultant:',sp.resultant(f,g,z))
