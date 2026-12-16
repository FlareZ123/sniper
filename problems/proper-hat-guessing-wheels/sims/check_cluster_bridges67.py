"""Vectorized exact integer checks for the large cluster/full-color bridges.
Run with NumPy from this directory; no dense matrix multiplication or solver.
The source color order can be identity, since only its interval supports matter.
"""
import numpy as np
from math import gcd
from sharp_pair_rounding67 import clustered_phases,fwd_kind
from sharp_full_rounding67 import full_kind
from sharp_double_block67 import double_kind

def max_cyclic_rows(A,L):
    AA=np.concatenate([A,A[:,:L-1]],axis=1) if L>1 else A
    P=np.pad(np.cumsum(AA,axis=1,dtype=np.int32),((0,0),(1,0)))
    return int(np.max(P[:,L:]-P[:,:-L]))

def block_check(s,w,d,D,double=False):
    assert double_kind(s,w,d,D) if double else fwd_kind(s,w,d,D)=='blocks'
    m=2*s;q=2*m;t=q-1-d;h=m-d;L=D//2;n=m if double else s
    theta,tau=clustered_phases(n,L,2*h if double else h,d);theta=np.asarray(theta if double else theta*2)
    own=[[] for _ in range(m)];used={}
    for i in range(m):
        c=tau(i);k=used.get(c,0);used[c]=k+1;j=(c-k)%m if double else (c-k//2)%s
        own[j].append(2*i);own[(j+(L if double else s))%m].append(2*i+1)
    assert all(len(x)==2 for x in own)
    order=np.asarray(own);assert sorted(order.ravel())==list(range(q))
    A=np.empty((q,q),dtype=np.int8)
    for i in range(m):
        x0=2*i;x1=x0+1
        omit0=(d*i+theta)%m<h;omit1=(d*i+theta+(-h if double else s))%m<h
        omit=np.stack([omit0,omit1],axis=1);assert np.all(omit.sum(axis=1)<=1)
        own0=order==x0;own1=order==x1
        N=2+omit.sum(axis=1)-own0.sum(axis=1)-own1.sum(axis=1)
        odd=N%2;par=(np.cumsum(odd)-odd)%2
        v=N//2+par*odd
        lo=(omit|own0).astype(np.int8)-own0
        hi=(omit|~own1).astype(np.int8)-own0
        rem=v-lo.sum(axis=1);extra0=np.minimum(hi[:,0]-lo[:,0],rem);extra1=rem-extra0
        assert np.all(extra0>=0) and np.all(extra1>=0) and np.all(extra1<=hi[:,1]-lo[:,1])
        V=lo+np.stack([extra0,extra1],axis=1)
        U=1+omit.astype(np.int8)-own0-own1-V
        assert np.all((V>=0)&(V<=1)) and np.all((U>=0)&(U<=1))
        A[x0,order.ravel()]=V.ravel();A[x1,order.ravel()]=U.ravel()
    assert np.all(A.sum(axis=0)==t) and np.all(A.sum(axis=1)==t) and not A.diagonal().any()
    B=1-np.eye(q,dtype=np.int8)-A
    C=B.reshape(m,2,q).sum(axis=1)
    assert C.max()<=1 and np.all(C.sum(axis=0)==d)
    c1=max_cyclic_rows(C.T,w//2)
    c2=max_cyclic_rows(A[:,order.ravel()].reshape(q,m,2).sum(axis=2),L)
    assert max(c1,c2)<=s
    print('PASS literal vectorized',s,w,d,D,'caps',c1,c2,flush=True)

def full_check(s,w,d,D):
    q=4*s;h=q-d;t=q-1-d;delta=4*s*s-t*D;kind=full_kind(s,w,d,D);assert kind
    if kind=='slack':
        phase=[d*j%q for j in range(q)];positions=[(-i)%q for i in range(q)]
    else:
        G=gcd(D,q);g=gcd(d,q);length=delta-G+2;phase,tau=clustered_phases(q,D,h,d);offset={}
        for k in range(0,-length,-1):
            if phase[k%q]<h:offset.setdefault(k%g,k)
            if len(offset)==g:break
        assert len(offset)==g
        used={};positions=[]
        for i in range(q):
            a=tau(i);j=used.get(a,0);used[a]=j+1;positions.append((a+offset[j])%q)
    assert sorted(positions)==list(range(q))
    C=((d*np.arange(q,dtype=np.int64)[:,None]+np.array(phase)[None,:])%q<h)
    assert np.all(C[np.arange(q),positions]);C[np.arange(q),positions]=False
    assert np.all(C.sum(axis=0)==t) and np.all(C.sum(axis=1)==t)
    B=~C;B[np.arange(q),positions]=False
    c1=max_cyclic_rows(B.T,w);c2=max_cyclic_rows(C,D)
    assert c1<=s and c2<=s
    print('PASS literal full-color',s,w,d,D,kind,'caps',c1,c2,flush=True)

if __name__=='__main__':
    for tup in [(459,972,867,870),(570,1200,1083,1086),(15,36,25,26)]:block_check(*tup)
    block_check(1595,3364,3025,3034,double=True)
    for tup in [(756,1593,1435,1439),(945,1955,1827,1829),(950,2033,1775,1783),(962,2041,1813,1819)]:full_check(*tup)
