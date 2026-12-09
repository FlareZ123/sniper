"""Compute the exact leading mixed cumulants and their lattice restrictions.
Requires numpy, sympy, Python 3.10+, C++17. No saved tensors are required.
Run python mak_cumulant_lattice_agent14.py [radius=144].
"""
import itertools as it
import math
import subprocess as sub
import tempfile
import sys
from pathlib import Path
import numpy as np
import sympy as sp
from sympy.matrices.normalforms import hermite_normal_form
from mak_moments_agent14 import main as moment_data, null, features
from mak_macro_shells_agent14 import shells, known_scores

def build(data):
    p,N,Q,b,K,V,A=data
    _,pv,kf=null(Q)
    J=N*K
    Q1=J.T*sp.Matrix(A[4][np.ix_(p,p)]-A[3][np.ix_(p,p)])*J
    L,pv1,lf=null(Q1)
    assert len(pv)==15 and len(pv1)==6 and L.cols==11
    Z=sp.Matrix.hstack(sp.eye(32)[:,list(pv)],K[:,list(pv1)],K*L)
    assert all(t.q==1 for t in Z) and abs(Z.det())==1
    X=np.zeros((51,33),dtype=np.int64)
    X[p,:32]=np.array(N*Z,dtype=np.int64);X[50,32]=1
    with tempfile.TemporaryDirectory() as td:
        def make(order,shape):
            exe=Path(td)/('c'+str(order));output=exe.with_suffix('.bin')
            source=Path(__file__).with_name('mak_cumulant'+str(order)+'_agent14.cpp')
            sub.run(['g++','-std=c++17','-O3',str(source),'-o',str(exe)],check=True)
            sub.run([str(exe),str(output)],check=True)
            return np.fromfile(output,dtype=np.int64).reshape(shape)
        T=make(3,(8,51,51,51))
        U=make(4,(37,)*4)
    # Independent literal direct checks at S4...S7.
    rng=np.random.default_rng(1407)
    for n in range(4,8):
        W=np.array([features(w) for w in it.permutations(range(n))]);nw=len(W)
        for _ in range(20):
            x=rng.integers(-2,3,51);z=list(map(int,W@x));total=sum(z)
            raw=30240*sum((nw*a-total)**3 for a in z)
            v=int(np.einsum('ijk,i,j,k->',T[n-4],x,x,x,optimize=True))
            assert raw==v*nw**4
        print('literal cumulant checks n',n,'ok')
    D=T[7]-3*T[6]+3*T[5]-T[4]
    D3=np.einsum('ijk,ia,jb,kc->abc',D,X,X,X,optimize=True)
    Y=X[list(range(12,48))+[50],:]
    D4=np.einsum('ijkl,ia,jb,kc,ld->abcd',U,Y,Y,Y,Y,optimize=True)
    assert max(abs(D3.ravel()))==7056 and max(abs(D4.ravel()))==5443200
    b0=np.array(Z.T*b,dtype=np.int64).ravel()
    G=np.array(Q[list(pv),list(pv)],dtype=np.int64)
    C=D3[:32,:32,:32];B=D3[:32,:32,32];a=D3[:32,32,32]
    assert not np.any(C[15:]) and not np.any(B[21:]) and not np.any(a[21:])
    assert not np.any(B[15:21,15:21]) and not np.any(B[:15,15:19])
    C4=D4[:32,:32,:32,:32];D=D4[:32,:32,:32,32]
    E=D4[:32,:32,32,32];a4=D4[:32,32,32,32]
    assert not np.any(C4[15:]) and not np.any(D[21:]) and not np.any(E[21:]) and not np.any(a4[21:])
    assert not np.any(D[15:21,15:21]) and not np.any(D[:15,:15,15:19])
    assert not np.any(E[:15,15:19])
    assert np.array_equal(E[15:21,15:21],np.diag([0,0,0,0,456192,456192]))
    assert list(b0[15:21])==[96,84,24,120,48,-72]
    assert not np.any(b0[21:])
    assert list(a[15:21])==[-1728,-1728,-1728,0,-1728,1728]
    assert list(a4[15:21])==[-1404000,-993600,315360,-1088640,-311040,777600]
    A0=sp.Matrix([list(map(int,2*b0[15:19]//8)),
                  list(map(int,3*a[15:19]//24)),
                  list(map(int,4*a4[15:19]//3456))])
    assert A0==sp.Matrix([[24,21,6,30],[-216,-216,-216,0],[-1625,-1150,365,-1260]])
    assert hermite_normal_form(A0)==sp.Matrix([[6,3,3],[0,216,0],[0,0,5]])
    print('unimodular 15+6+11 basis, exact tensor zero blocks, HNF index 6480 PASS')
    # Test the 13 established A17 formulas and reversal-complements.
    W=np.array([features(w)[:50] for n in (4,5) for w in it.permutations(range(n))])
    Wr=np.array([features(w[::-1])[:50] for n in (4,5) for w in it.permutations(range(n))])
    W0=sp.Matrix(W@X[:50,:32]);ridx=W0.T.rref()[1];assert len(ridx)==32
    inv=W0[list(ridx),:].inv()
    for name,score in known_scores(W,Wr):
        x=inv*sp.Matrix(score[list(ridx)]);assert all(t.q==1 for t in x)
        x0=np.r_[np.array(x,dtype=np.int64).ravel(),1]
        assert int(np.einsum('ijk,i,j,k->',D3,x0,x0,x0,optimize=True))==0
        assert int(np.einsum('ijkl,i,j,k,l->',D4,x0,x0,x0,x0,optimize=True))==0
    return G,b0,D3,D4,X

def compatibility(G,b,D3,D4):
    Y=slice(0,15);V=slice(19,21);M=32
    C=D3[Y,Y,Y];B=D3[Y,Y,M];a=D3[Y,M,M]
    F=D4[Y,Y,Y,Y];E=D4[Y,Y,Y,M];D=D4[Y,Y,M,M];c=D4[Y,M,M,M]
    c3v=D3[V,M,M];B3v=D3[Y,V,M]
    c4v=D4[V,M,M,M];D4v=D4[Y,V,M,M];E4v=D4[Y,Y,V,M]
    assert np.array_equal(D4[V,V,M,M],np.eye(2,dtype=int)*456192)
    P=list(it.product(range(2),repeat=2))
    res={p:[(a,b) for a in range(p[0],10,2) for b in range(p[1],10,2)] for p in P}
    def compat(y):
        y=np.asarray(y,dtype=np.int64);q=int(y@G@y)
        r1=-int(q+2*b[Y]@y)//8
        assert (q+2*b[Y]@y)%8==0 and r1%3==0
        u3=-int(3*a@y+3*y@B@y+np.einsum('ijk,i,j,k->',C,y,y,y,optimize=False))
        v3=-(3*c3v+6*y@B3v)
        assert u3%24==0 and np.all(v3%24==0)
        u3//=24;v3=v3//24
        if u3%math.gcd(216,*map(int,v3)):return 0
        u4=-int(4*c@y+6*y@D@y+4*np.einsum('ijk,i,j,k->',E,y,y,y,optimize=False)
                +np.einsum('ijkl,i,j,k,l->',F,y,y,y,y,optimize=False))
        v4=-(4*c4v+12*y@D4v+12*np.einsum('ijk,i,j->k',E4v,y,y,optimize=False))
        assert u4%3456==0 and np.all(v4%3456==0)
        u4//=3456;v4=v4//3456
        g=math.gcd(432,2*int(v3[0]),2*int(v3[1]))
        target=(r1//3)%2
        for p in P:
            pp=u3+int(v3[0])*p[0]+int(v3[1])*p[1]
            ss=[s for s in (0,1) if (pp-216*s)%g==0]
            if not ss:continue
            for x,z in res[p]:
                t=(u4+int(v4[0])*x+int(v4[1])*z-792*(x*x+z*z))%10
                if t%5==0 and (target-t//5)%2 in ss:return 2
        return 1
    return compat

def main():
    data=moment_data()
    G,b,D3,D4,X=build(data)
    radius=int(sys.argv[1]) if len(sys.argv)>1 else 144
    _,_,sols=shells(data[2],radius)
    compat=compatibility(G,b,D3,D4)
    expected={0:(1,1,1),24:(10,2,2),48:(100,34,34),72:(452,124,124),
              96:(2518,614,614),120:(10014,2184,2184),144:(30562,6656,6654)}
    for q,ys in sorted(sols.items()):
        if q%24:continue
        vals=[compat(y) for y in ys]
        row=(len(ys),sum(t>0 for t in vals),sum(t==2 for t in vals))
        if q in expected:assert row==expected[q],(q,row)
        print('shell',q,'directions, cubic-compatible, quartic-compatible:',row)
    print('PASS: leading cumulant lattice restrictions')
if __name__=='__main__':main()
