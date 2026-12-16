#!/usr/bin/env python3
"""Finite certificates for nonsplit inverted cyclic-factor Haar lifting.
Small deterministic label searches replace the conservative Sidon bound.
All checks on the returned sets, and rooted color refinements, are exact.
"""
from itertools import product
import random
import numpy as np


def canon(S,m):
    return min(tuple(sorted((x-a)%m for x in S)) for a in range(m))


def aper(S,m):
    return {(x+m//2)%m for x in S}!=set(S)


def refine(A):
    n=A.shape[0]
    color=np.r_[0,np.ones(n-1,dtype=np.int32),np.full(n,2,dtype=np.int32)]
    Q=np.block([[np.zeros_like(A),A],[A.T,np.zeros_like(A)]])
    last=0
    for it in range(2*n):
        c=int(color.max()+1)
        if c==2*n or c==last:return c,it
        last=c
        keys=np.empty((2*n,c+1),np.int16)
        keys[:,0]=color
        for i in range(c):keys[:,i+1]=Q[:,color==i].sum(1,dtype=np.int16)
        _,color=np.unique(keys,axis=0,return_inverse=True)
    return int(color.max()+1),2*n


def example(mods,beta0,c0,v0,m,cq,vq,seed,full=True):
    rng=random.Random(seed)
    Q=list(product(*(range(d) for d in mods),(0,1)));h=len(Q)
    dims=mods+(2,)
    zero=(0,)*len(dims)
    add=lambda x,y:tuple((a+b)%d for a,b,d in zip(x,y,dims))
    neg=lambda x:tuple(-a%d for a,d in zip(x,dims))
    beta=lambda x:beta0(x[:-1])+(x[-1],)
    psi=lambda x:neg(beta(x))
    v=v0+(vq%2,);c=c0+(cq%2,)
    th=lambda x:add(beta(x),add(v,c))
    D={add(beta(x),neg(x)) for x in Q}
    L=D|{add(v,x) for x in D}
    K={x for x in Q if psi(x)==x}
    assert L<=K
    if K==L and len(Q)//len(K)<=2:return 'excluded'
    if K-L:J={min(K-L)}
    else:
        pairs=[{x,psi(x)} for x in Q if x not in L and x<psi(x)]
        J=next((P for P in pairs if all({add(x,t) for x in P}!=P for t in Q if t!=zero)),None)
        if J is None:
            J=next(P|T for i,P in enumerate(pairs) for T in pairs[i+1:] if all({add(x,t) for x in P|T}!=P|T for t in Q if t!=zero))
    assert {psi(x) for x in J}==J and not J&L
    assert all({add(x,t) for x in J}!=J for t in Q if t!=zero)
    S={0,1,2,3,7};T=S if len(J)==1 else set(range(m))-S
    A0=np.array([[(y-x)%m in T for y in range(m)] for x in range(m)],dtype=np.uint8)
    assert refine(A0)[0]==2*m
    W={};seen=set()
    for x in Q:
        if x in W:continue
        y=th(x)
        a=((-x[-1]+vq+cq-y[-1])//2)%m
        assert ((-y[-1]+vq+cq-x[-1])//2)%m==a
        for it in range(100000):
            k=rng.randrange(3,min(8,m//2-1)+1)
            if x==y:
                orbs=[];vis=set()
                for z in range(m):
                    if z not in vis:
                        P={z,(a-z)%m};vis|=P;orbs.append(P)
                rng.shuffle(orbs);U=set()
                for P in orbs:
                    if len(U)+len(P)<=k:U|=P
                    if len(U)==k:break
                if len(U)!=k:continue
            else:U=set(rng.sample(range(m),k))
            V={(a-z)%m for z in U}
            if not aper(U,m) or not aper(V,m):continue
            u,vv=canon(U,m),canon(V,m)
            if u in seen or vv in seen or (x!=y and u==vv):continue
            if x==y and U!=V:continue
            W[x]=U;W[y]=V;seen|={u,vv};break
        else:raise AssertionError(('labels',mods,m,x))
    assert len(seen)==h
    assert h*m-2*sum(map(len,W.values()))>2*len(J)*len(T)
    if len(J)>1:assert len(J)*(m-10)>(len(J)-1)*(m-5)
    assert all(0<len(w)<m/2 for w in W.values())
    B=list(product(*(range(d) for d in mods),range(2*m)));n=len(B)
    R=np.array([x[:-1]+(x[-1]%2,) in J and x[-1]//2 in T for x in B],np.uint8)
    w=np.array([x[-1]//2 in W[x[:-1]+(x[-1]%2,)] for x in B],np.uint8)
    F=1-w
    vals=np.array(B,dtype=np.int32);ds=np.array(mods+(2*m,));stride=np.r_[np.cumprod(ds[:0:-1])[::-1],1]
    bmap=np.array([beta0(x[:-1])+((-x[-1])%(2*m),) for x in B],np.int32)
    cf=np.array(c0+(cq,));vf=np.array(v0+(vq,))
    assert np.array_equal(R,R[((-bmap)%ds)@stride]);assert np.array_equal(w,w[((bmap+vf+cf)%ds)@stride])
    assert np.all(R[((bmap-vals)%ds)@stride]==0)
    assert np.all(R[((bmap-vals+vf)%ds)@stride]==0)
    if full:
        diff=((vals[None,:,:]-vals[:,None,:])%ds)@stride
        sm=((vals[None,:,:]+vals[:,None,:])%ds)@stride
        smc=((vals[None,:,:]+vals[:,None,:]+cf)%ds)@stride
        A=np.block([[R[diff],F[sm]],[F[smc],R[diff]]])
        sigma=np.r_[(bmap%ds)@stride,n+((bmap+vf)%ds)@stride]
        X=A[:,sigma];assert np.array_equal(X,X.T) and not X.diagonal().any()
        nc,it=refine(A);assert nc==4*n,(mods,m,len(J),nc,4*n)
    else:nc,it=0,0
    print('mods',mods,'m',m,'shift',v0,vq,'square',c0,cq,'j',len(J),'cover',4*n,'colors',nc,'iterations',it,flush=True)
    return len(J)

if __name__=='__main__':
    for c0,v0,cq,vq in [((0,),(0,),0,0),((2,),(2,),0,1),((0,),(2,),16,2),((2,),(0,),16,3)]:
        assert example((4,),lambda x:x,c0,v0,16,cq,vq,123)==1
    assert example((4,4),lambda x:(x[1],x[0]),(2,2),(1,3),32,0,1,124)==2
    assert example((2,2,2,2),lambda x:(x[0]^x[1],x[1],x[2]^x[3],x[3]),(0,0,0,0),(0,0,0,0),32,0,1,125)==4
    assert example((2,2),lambda x:(x[0]^x[1],x[1]),(0,0),(0,0),16,0,1,126,False)=='excluded'
