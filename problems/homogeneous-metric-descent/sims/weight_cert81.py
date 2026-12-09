#!/usr/bin/env python3
"""Torus-block exact rank certificates for the SU(4) metric of su4_curvature81.py."""
import numpy as np
import itertools as it
import sys
from pathlib import Path
D=15
cert=np.load(sys.argv[1] if len(sys.argv)>1 else 'cert101.npz')
P=int(cert['P']);assert P==101
G=cert['G']%P;Ric=cert['Ric'];F=cert['F'];Bnum=cert['Bnum'];den=int(cert['den'])

def rref(a):
    a=a.copy()%P;i=0;piv=[]
    for j in range(a.shape[1]):
        k=next((k for k in range(i,a.shape[0]) if a[k,j]),None)
        if k is None:continue
        a[[i,k]]=a[[k,i]];a[i]=a[i]*pow(int(a[i,j]),-1,P)%P
        for k in range(a.shape[0]):
            if k!=i and a[k,j]:a[k]=(a[k]-a[k,j]*a[i])%P
        piv.append(j);i+=1
        if i==a.shape[0]:break
    return a,piv

def null(a):
    b,ps=rref(a);qs=[j for j in range(a.shape[1]) if j not in ps]
    v=np.zeros((a.shape[1],len(qs)),dtype=np.int64)
    for i,j in enumerate(qs):v[j,i]=1;v[ps,i]=-b[:len(ps),j]%P
    assert not (a@v%P).any();return v

def inv(a):
    n=len(a);b,p=rref(np.concatenate([a,np.eye(n,dtype=np.int64)],axis=1));assert p==list(range(n));v=b[:,n:]
    assert np.array_equal(a@v%P,np.eye(n,dtype=np.int64));return v

A=Bnum[2,3:,3:].T*pow(den,-1,P)%P
Ws=[];weights=[]
for w in range(-2,3):
    V=null(A-w*10*np.eye(D,dtype=np.int64));Ws.append(V);weights.extend([w]*V.shape[1])
U=np.concatenate(Ws,axis=1);Ui=inv(U)
assert weights==[-2]+[-1]*4+[0]*5+[1]*4+[2]
assert np.array_equal(A@U%P,U*np.array(weights)[None,:]*10%P)
G1=U.T@G@U%P;Gi=inv(G1);Ric1=U.T@Ric@U%P
# Four separate contractions to bound every intermediate value.
F1=np.einsum('ijkl,ia->ajkl',F,U)%P
F1=np.einsum('ajkl,jb->abkl',F1,U)%P
F1=np.einsum('abkl,kc->abcl',F1,U)%P
F1=np.einsum('abcl,ld->abcd',F1,U)%P
for i,j in it.product(range(D),repeat=2):
    if weights[i]+weights[j]:assert not G1[i,j] and not Ric1[i,j]
for i,j,k,l in it.product(range(D),repeat=4):
    if weights[i]+weights[j]+weights[k]+weights[l]:assert not F1[i,j,k,l]
pairs=list(it.combinations(range(D),2));N=len(pairs)
AA=[];W=[]
for i,j in pairs:
    S=np.zeros((D,D),dtype=np.int64);S[i,j]=1;S[j,i]=-1
    AA.append(Gi@S%P);W.append(weights[i]+weights[j])
AA=np.array(AA)
M=(AA.transpose(0,2,1)@Ric1+Ric1@AA)%P
blocks=[]
for w in sorted(set(W)):
    cols=[i for i in range(N) if W[i]==w];n=len(cols)
    rows=[];labs=[]
    for i,j in it.combinations_with_replacement(range(D),2):
        if weights[i]+weights[j]!=w:continue
        rows.append(M[cols,i,j]);labs.append((0,i,j,0,0))
    for a,(i,j) in enumerate(pairs):
        for k,l in pairs[a:]:
            if weights[i]+weights[j]+weights[k]+weights[l]!=w:continue
            v=(AA[cols,:,i]@F1[:,j,k,l]+AA[cols,:,j]@F1[i,:,k,l]+AA[cols,:,k]@F1[i,j,:,l]+AA[cols,:,l]@F1[i,j,k,:])%P
            rows.append(v);labs.append((1,i,j,k,l))
    R=np.array(rows);_,ps=rref(R);_,rs=rref(R[:,ps].T)
    minor=R[rs,:][:,ps];mi=inv(minor);print(w,'cols',n,'rank',len(ps),'nonzeros',np.count_nonzero(minor),'inverse nonzeros',np.count_nonzero(mi),flush=True)
    assert len(ps)==n-(1 if w in [-2,0,2] else 0)
    blocks.append((w,np.array([cols[j] for j in ps]),np.array([labs[i] for i in rs]),minor,mi))
print('sum ranks',sum(len(b[1]) for b in blocks))
out=Path(sys.argv[2] if len(sys.argv)>2 else 'weight_cert101.npz')
d={'U':U,'Ui':Ui,'weights':weights,'G1':G1,'Gi':Gi,'Ric1':Ric1,'F1':F1}
for i,(w,cols,labs,m,mi) in enumerate(blocks):d.update({f'b{i}_w':w,f'b{i}_cols':cols,f'b{i}_rows':labs,f'b{i}_minor':m,f'b{i}_inv':mi})
np.savez(out,**d)
