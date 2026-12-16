#!/usr/bin/env python3
"""Finite diagnostics for reference-free shared-slope parity rigidity.
Requires numpy; imports the field tables from verify_medial_parity115.py.
The Fourier and asymptotic arguments in the manuscript are independent.
"""
import numpy as np
from verify_medial_parity115 import tables


def walsh(x):
    a=np.asarray(x,dtype=np.int64).ravel().copy()
    h=1
    while h<a.size:
        v=a.reshape(-1,2*h)
        u=v[:,:h].copy(); w=v[:,h:].copy()
        v[:,:h]=u+w; v[:,h:]=u-w
        h*=2
    return a


def run(k,poly):
    q,mt,it,st,rt,tt=tables(k,poly)
    M=np.asarray(mt); inv=np.asarray(it); sq=np.asarray(st); tr=np.asarray(tt)
    ps=1-2*tr
    u,v,w=np.ogrid[:q,:q,:q]
    h=M[w,inv[sq[v]]]
    C=ps[M[u,h]]
    eig=walsh(C)
    assert eig.min()>=-q and abs(eig).max()<=2*q*q
    for delta in range(1,q):
        S=ps[M[delta,h[0]]]
        assert np.all(np.abs(walsh(S))==q)
        assert np.array_equal(C*S[None,:,:],C[np.arange(q)^delta])
    if q<=8:
        rng=np.random.default_rng(115+k)
        n=3*q**3//2
        X=np.array(np.unravel_index(rng.choice(q**4,n,replace=False),(q,)*4)).T
        U=[X[:,0],X[:,1],X[:,0]^X[:,1]]
        V=X[:,2]; W=X[:,3]
        dv=V[:,None]^V; dw=W[:,None]^W
        nd=(dv!=0)&(dw!=0)
        Cmat=[C[t[:,None]^t,dv,dw] for t in U]
        assert np.array_equal(Cmat[0]*Cmat[1],Cmat[2])
        x=np.arange(q)
        E=[t[:,None]^M[V[:,None],x]^M[W[:,None],sq[x]] for t in U]
        A=[]; B=[]; f=[]
        for i in range(3):
            b=(E[i][:,:,None]==x).reshape(n,q*q).astype(np.int64)
            B.append(b)
            A.append(b@b.T)
            z=np.zeros((q,q,q),dtype=np.int64)
            np.add.at(z,(U[i],V,W),1); f.append(z)
            assert np.array_equal((A[i]-1)[nd],Cmat[i][nd])
        for i in range(3):
            j=(i+1)%3; l=(i+2)%3
            F=(Cmat[i]==1)&(Cmat[j]==-1)&nd
            assert np.array_equal(F,((1+Cmat[i]-Cmat[j]-Cmat[l])==4)&nd)
            T=A[j]-1
            # Cross-Gram inequality and flag-centered sums.
            lhs=np.sum((T@B[i])**2)
            trace=np.sum(T*A[i])
            assert 0<=lhs<=int(f[j].max())*q*q*trace
            for a in range(q):
                b=B[i][:,a*q:(a+1)*q]
                # Exact degree formula on nondegenerate neighbors.
                eq=E[i][:,a,None]==E[i][None,:,a]
                deg=(F&eq).sum(axis=1)
                pred=((nd&eq).sum(axis=1)-(Cmat[j]*(nd&eq)).sum(axis=1))//2
                assert np.array_equal(deg,pred)
            count=np.zeros(n,dtype=np.int64)
            for x0 in range(q):
                for y0 in range(x0+1,q):
                    # Sum full coefficient multiplicities on the K-line.
                    d=(M[x0,y0],x0^y0,1)
                    line=np.zeros(n,dtype=np.int64)
                    for lam in range(1,q):
                        line+=f[i][U[i]^M[lam,d[0]],V^M[lam,d[1]],W^lam]
                    common=(nd & (E[i][:,x0,None]==E[i][None,:,x0]) &
                            (E[i][:,y0,None]==E[i][None,:,y0])).sum(axis=1)
                    assert np.array_equal(line,common)
                    count+=line
            assert np.array_equal(count,(nd&(Cmat[i]==1)).sum(axis=1))
        print(f'q={q}: arbitrary {n}-row X, all parity/Gram/line/degree checks pass')
    print(f'q={q}: all Walsh shift-kernel checks pass')


if __name__=='__main__':
    for k,p in [(2,0b111),(3,0b1011),(4,0b10011),(5,0b100101)]: run(k,p)
