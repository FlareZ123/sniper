#!/usr/bin/env python3
"""Enumerate all top coefficient templates for scalar cubic permutations over F5^2.
C is normalised by affine change and common scaling.
"""
import numpy as np
from itertools import product
from pathlib import Path
P=5
X=np.array(list(product(range(P),repeat=2)),dtype=np.int64)
def basis(d):return [(k-j,j) for k in range(d+1) for j in range(k+1)]
B={d:basis(d) for d in (1,2,3,4)}
M={d:np.array([(X[:,0]**a*X[:,1]**b)%P for a,b in B[d]]).T for d in B}

def rref(A,n):
    A=np.array(A,dtype=np.int64).copy().reshape((-1,A.shape[-1]))%P
    piv=[]
    for j in range(n):
        k=len(piv); z=next((i for i in range(k,len(A)) if A[i,j]),None)
        if z is None:continue
        A[[k,z]]=A[[z,k]];A[k]=A[k]*pow(int(A[k,j]),-1,P)%P
        fac=A[:,j].copy();fac[k]=0;A=(A-fac[:,None]*A[k])%P;piv.append(j)
        if len(piv)==len(A):break
    return A,piv

def null(A,n):
    R,piv=rref(A,n); V=[]
    for j in range(n):
        if j in piv:continue
        v=np.zeros(n,dtype=np.int64);v[j]=1;v[piv]=-R[:len(piv),j]%P;V.append(v)
    return np.array(V,dtype=np.int64).reshape((-1,n))

def space(V):
    if len(V)==0:return np.zeros((1,V.shape[1]),dtype=np.int64)
    return np.array(list(product(range(P),repeat=len(V))),dtype=np.int64)@V%P

def conv(a,b):return np.convolve(a,b)%P

def gettops(c):
    C=M[2]@c%P;Z=C==0;N=~Z
    # D must vanish on Z; quotient by C*affine linear.
    Dnull=null(M[3][Z],10)
    CL=np.zeros((3,10),dtype=np.int64)
    for i,(a,b) in enumerate(B[1]):
        for v,(j,k) in zip(c,B[2]):CL[i,B[3].index((a+j,b+k))]=v
    assert len(rref(CL,10)[1])==3
    assert not np.any(M[3][Z]@CL.T%P)
    cols=list(CL);Q=[]
    for v in Dnull:
        if len(rref(np.vstack([cols,v]),10)[1])>len(cols):cols.append(v);Q.append(v)
    Q=np.array(Q).reshape((-1,10));assert len(cols)==len(Dnull)
    D=space(Q);DV=D@M[3].T%P
    T=M[4][N];nr=len(T);R,piv=rref(np.hstack([T,np.eye(nr,dtype=np.int64)]),15);S=R[:,15:];Eker=space(null(T,15))
    rhs=DV[:,N]**2*np.array([pow(int(3*v)%P,-1,P) for v in C[N]])%P
    Y=rhs@S.T%P;ok=~np.any(Y[:,len(piv):],axis=1);D=D[ok];Y=Y[ok];E=np.zeros((len(Y),15),dtype=np.int64);E[:,piv]=Y[:,:len(piv)]
    tops=set();extensions=0
    for d,e in zip(D,E):
        allE=(e+Eker)%P;good=np.all(allE@M[4][Z].T%P!=0,axis=1);allE=allE[good];extensions+=len(allE)
        for l in product(range(P),repeat=2):
            dt=(d[-4:]+conv(c[-3:],l))%P
            shift=(2*(2*conv(d[-4:],l)+conv(c[-3:],conv(l,l))))%P
            for e in allE:tops.add(tuple(np.r_[dt,(e[-5:]+shift)%P]))
    return tops,(sum(Z),len(Dnull),len(Q),len(Eker),len(D),extensions)

def main():
    out=Path(__file__).parent
    for label,q in [('split',(0,1,0)),('aniso',(1,0,2)),('rank1',(1,0,0))]:
        tops=set()
        for s in range(P):
            ts,counts=gettops(np.array([s,0,0,*q]));print(label,s,counts,len(ts),flush=True);tops|=ts
        if label=='rank1':
            ts,counts=gettops(np.array([0,0,1,*q]));print(label,'radical-linear',counts,len(ts),flush=True);tops|=ts
        assert len(tops)=={'split':700,'aniso':900,'rank1':525}[label]
        print(label,'union',len(tops),flush=True)
        np.savetxt(out/f'f5_top_{label}.txt',np.array(sorted(tops),dtype=int),fmt='%d')
    for label,c,n in [('linear',[0,1,0,0,0,0],104),('constant',[1,0,0,0,0,0],663)]:
        tops,counts=gettops(np.array(c));assert len(tops)==n
        print(label,counts,len(tops),flush=True)
        np.savetxt(out/f'f5_top_{label}.txt',np.array(sorted(tops),dtype=int),fmt='%d')
    for C,D,E in product(range(5),repeat=3):
        assert (len({(C*t**3+D*t*t+E*t)%5 for t in range(5)})==5)==(D*D%5==3*C*E%5 and (C!=0 or E!=0))
if __name__=='__main__':main()
