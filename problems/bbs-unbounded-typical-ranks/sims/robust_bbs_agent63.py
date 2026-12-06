"""Exact rational diagnostic for the dimension-free robust BBS completion.
Requires Python 3 and SymPy 1.14. Run without -O.
The analytic argument, not this finite diagnostic, establishes the theorem.
"""
import random
import sympy as s

def data(j):
    I,Z=s.eye(j),s.zeros(j)
    return s.Matrix(s.BlockMatrix([[Z,-I,Z,I],[Z,Z,I,-I],[I,I,Z,Z],[I,-I,-I,Z]]).as_explicit())

def coord(j):
    I,Z=s.eye(j),s.zeros(j)
    return s.BlockMatrix([[I,Z,Z,Z],[Z,Z,I,Z],[Z,I,Z,I],[Z,I,I,Z]]).as_explicit()

def kernels_and_complete(j,A):
    T=coord(j); B=A*T
    E=[T[i*j:(i+1)*j,:] for i in range(4)]
    F=[B[i*j:(i+1)*j,:] for i in range(4)]
    G=F[3]+2*E[3]
    L=[G.col_join(E[i]).col_join(F[i]) for i in range(3)]
    I,Z=s.eye(j),s.zeros(j)
    N=[Z.col_join(Z).col_join(I).col_join(I),I.col_join(-I).col_join(Z).col_join(Z),I.col_join(Z).col_join(-I).col_join(Z)]
    k=j//2
    C=[I[:,list(range(k))+list(range(2*k,j))],I[:,k:2*k],I[:,:k]+I[:,k:2*k]]
    assert all(l.rank()==3*j for l in L)
    P=[s.eye(4*j)-l.T*(l*l.T).inv()*l for l in L]
    S=[p*n*c for p,n,c in zip(P,N,C)]
    W=S[0].row_join(S[1]).row_join(S[2])
    q=3*j//2
    assert W.rank()==q and G*W==s.zeros(j,q)
    out=A.copy()
    for i in range(3):
        Y=E[i]*W; H=F[i]*W
        rows=[]
        for a in range(j):
            v,pars=Y.T.gauss_jordan_solve(-H[a,:].T)
            v=v.subs({t:0 for t in pars})
            rows.append(v.T)
        out[i*j:(i+1)*j,i*j:(i+1)*j]=s.Matrix.vstack(*rows)
    for a in range(3*j,4*j):out[a,a]=2
    assert out*T*W==s.zeros(4*j,q)
    assert out.rank()==4*j-q
    for a in range(4*j):
        for b in range(4*j):
            if not ((a//j==b//j<3) or (a==b and a>=3*j)):
                assert out[a,b]==A[a,b]

def arithmetic():
    l=s.Matrix([[0,1,1,0]]); u=s.eye(4)
    for G in [u[:2,:],u[2:,:],u[:2,:]+u[2:,:]]:
        X=l.col_join(G); H=X*X.T-s.Rational(9,25)*s.eye(3)
        assert all(H[:i,:i].det()>0 for i in range(1,4))
    N=s.Matrix([[0,1,s.Rational(1,2)],[0,0,s.Rational(1,2)],[0,0,-s.Rational(1,2)],[1,0,-s.Rational(1,2)]])
    H=N.T*N-s.eye(3)/4
    assert all(H[:i,:i].det()>0 for i in range(1,4))
    assert s.Rational(23,32)**2>s.Rational(1,2)
    assert s.Rational(10,27)<s.Rational(3,8)
    assert 3*s.Rational(6,32)**2 < (s.Rational(1,2)*(1-s.Rational(6,32)))**2

if __name__=='__main__':
    arithmetic()
    rng=random.Random(631206)
    count=0
    for j in range(1,4):
        A=data(j)
        for rep in range(3):
            B=A.copy()
            if rep:
                for a in range(4*j):
                    for b in range(4*j):
                        if not ((a//j==b//j<3) or (a==b and a>=3*j)):
                            B[a,b]+=s.Rational(rng.randint(-3,3),512*j)
                assert sum(x*x for x in B-A)<s.Rational(1,32)**2
            kernels_and_complete(j,B);count+=1
    print('PASS exact arithmetic bounds and',count,'rational completions, J=1..3')
