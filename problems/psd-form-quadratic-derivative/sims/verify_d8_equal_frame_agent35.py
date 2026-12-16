"""Exact equal-magnitude equality faces in the two residual D8 classes.
Requires numpy, sympy, and verify_twolevel_d8_agent35.py. No LP is used.
"""
from verify_twolevel_d8_agent35 import *
from itertools import combinations
from sympy import Matrix

CASES=[([0,15,86,89,166,169,240,255],2785960,(15,51,86)),([0,15,53,58,86,89,99,108,147,156,166,169,197,202,240,255],11184640,(15,53,86))]
WITNESSES={17:[(0,2,4),(0,3,5),(1,2,5),(1,3,4)],3:[(0,2,7),(0,3,6)],0:[(0,2,7),(0,3,6)]}

def gradbasis(B,X):
    X=np.asarray(X,dtype=np.int64);A=np.zeros((len(B),len(X),8),dtype=np.int64)
    for i,b in enumerate(B):
        for m,v in b.items():
            for j in set(m):
                n=list(m);n.remove(j)
                A[i,:,j]+=v*m.count(j)*np.prod(X[:,n],axis=1)
    return A

def witnesses(C,ep,U,triples):
    cb=basis(sorted(C))
    for j,g in enumerate(G):
        for s in range(0,256,2):
            if not all((s&w).bit_count()%2==character(cb,ep,j,w) for w in C):continue
            Z=np.array([[(-1)**(s>>i&1)*U[t,g.index(i)] for t in range(8)] for i in range(8)])
            A=U@Z
            for i in range(8):
                assert sum(int(A[a,i])*int(A[b,i])*int(A[c,i]) for a,b,c in triples)==0
                for j2 in range(8):
                    if j2!=i:
                        assert sum(int(A[a,i])*int(A[b,i])*int(A[c,j2])+int(A[a,i])*int(A[c,i])*int(A[b,j2])+int(A[b,i])*int(A[c,i])*int(A[a,j2]) for a,b,c in triples)==0

def verify():
    expected=[{0:(6,0),2:(6,0)},{17:(7,2),1:(5,0),4:(5,0),3:(10,6),0:(11,6)}]
    for k,(C0,e,ds) in enumerate(CASES):
        B=orbit_basis(C0,e,6);Q=orbit_basis(C0,e,4);cb=basis(C0)
        H=span(ds);assert len(H)==8 and all((h&w).bit_count()%2==0 for h in H for w in C0)
        signs={}
        for s in range(256):signs.setdefault(tuple((s&w).bit_count()%2 for w in cb),s)
        vv=np.array([[(-1)**(s>>i&1) for i in range(8)] for s in signs.values()])
        _,ii=np.unique(evalbasis(Q,vv).T,axis=0,return_index=True)
        result={}
        E=[]
        for i,j in combinations(range(8),2):
            for t in range(7):
                z=np.zeros(8,dtype=np.int64);z[i]=1;z[j]=t;E.append(z)
        pts=[];neg=[];mid=[];midneg=[]
        for i in range(8):
            for T in combinations([j for j in range(8) if j!=i],3):
                z=np.isin(range(8),T).astype(np.int64);a=z.copy();b=z.copy();c=z.copy();d=z.copy()
                a[i]=2;b[i]=-2;c[i]=1;d[i]=-1;pts.append(a);neg.append(b);mid.append(c);midneg.append(d)
        E,pts,neg,mid,midneg=map(np.asarray,(E,pts,neg,mid,midneg))
        for i in ii:
            x=vv[i];s=sum(1<<j for j in range(8) if x[j]<0)
            U=np.array([[(-1)**(h>>j&1)*x[j] for j in range(8)] for h in H])
            assert np.array_equal(U@U.T,8*np.eye(8,dtype=np.int64))
            A=Matrix(gradbasis(B,E@U).reshape(len(B),-1).T)
            N=A.nullspace();n=len(N)
            assert n>0
            T=Matrix((evalbasis(B,pts@U)-evalbasis(B,neg@U)-2*(evalbasis(B,mid@U)-evalbasis(B,midneg@U))).T)
            r=len((T*Matrix.hstack(*N)).nullspace());result[s]=(n,r)
            if k==1 and s in WITNESSES:witnesses(C0,e,U,WITNESSES[s])
            print('class',k+1,'sign',s,'gradient nullity',n,'multiquadratic nullity',r,flush=True)
        assert result==expected[k],result
    print('PASS: both classes, all seven equal-magnitude quartic profiles; three exact squarefree-cubic equality witnesses',flush=True)
if __name__=='__main__':verify()
