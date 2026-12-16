#!/usr/bin/env python3
"""Finite diagnostics for tensor-character rigidity and twisted cubic AA families.
Requires numpy and the neighboring verify_medial_quadratic115.py.
The exhaustive integer identities below complement, not replace, the proof.
"""
from itertools import combinations
import math
import numpy as np
from verify_medial_quadratic115 import field, power


def tensor_check(k, poly):
    q, add, mul, neg, inv = field(3,k,poly)
    x=np.arange(q)
    chi=np.full(q,-1,dtype=np.int64); chi[0]=0
    chi[mul[x[1:],x[1:]]]=1
    H=chi[add[x[:,None],neg[x[None,:]]]]
    assert np.array_equal(H@H.T,q*np.eye(q,dtype=np.int64)-1)
    # Direct quartic character sums after affine normalizing two roots to 0,1.
    maximum=0
    for a,b in combinations(range(2,q),2):
        c=int(np.sum(H[0]*H[1]*H[a]*H[b]))
        maximum=max(maximum,abs(c))
        assert c*c<=9*q
    # Verify a tensor anti-isometry, with different Frobenius powers.
    t=int(np.flatnonzero(chi==-1)[0])
    sigma=power(mul,x,3)
    tau=mul[t,x]
    assert np.array_equal(H[sigma[:,None],sigma[None,:]],H)
    assert np.array_equal(H[tau[:,None],tau[None,:]],-H)
    T=np.kron(H,H)
    perm=(sigma[:,None]*q+tau[None,:]).ravel()
    assert np.array_equal(T[perm[:,None],perm[None,:]],-T)
    if q<=27:
        assert np.array_equal(T@T,np.kron(q*np.eye(q,dtype=np.int64)-1,q*np.eye(q,dtype=np.int64)-1))
    print('q=',q,'quartic max=',maximum,'tensor anti-isometry PASS')
    return q,add,mul,neg,chi,sigma,tau


def twisted_aa(k,poly):
    q,add,mul,neg,chi,sigma,tau=tensor_check(k,poly)
    rng=np.random.default_rng(115)
    # Full K^3 coefficient set and independently scrambled intercept fibers.
    u,v,w=np.indices((q,q,q)).reshape(3,-1)
    u1=np.empty_like(u)
    for a in range(q):
        for b in range(q):
            idx=np.flatnonzero((v==a)&(w==b))
            u1[idx]=rng.permutation(q)[u[idx]]
    v1=sigma[v]; w1=tau[w]
    code0=np.stack([u,v,w],axis=1); code1=np.stack([u1,v1,w1],axis=1)
    assert len(set(map(tuple,code1)))==q**3
    x=np.arange(q); x3=power(mul,x,3)
    ev0=add[add[u[:,None],mul[v[:,None],x]],mul[w[:,None],x3]]
    ev1=add[add[u1[:,None],mul[v1[:,None],x]],mul[w1[:,None],x3]]
    n=q**3; base=(q-1)**2//2
    for a in range(n):
        d0=add[v[a],neg[v]]; d1=add[w[a],neg[w]]
        general=(d0!=0)&(d1!=0)
        singular0=(chi[neg[mul[d0,d1]]]==1)&general
        e0=ev0==ev0[a]; e1=ev1==ev1[a]
        count0=e0.sum(axis=1); count1=e1.sum(axis=1)
        assert np.all(count0[general & ~singular0]==1)
        assert np.all(count1[general & singular0]==1)
        assert np.all(np.isin((count0+count1)[general],[1,4]))
        l0=e0[general & ~singular0].sum(axis=0)
        l1=e1[general & singular0].sum(axis=0)
        assert np.all(l0==base) and np.all(l1==base)
    print('q=',q,'all',n,'twisted AA rows, exact general-position loads',base,'PASS')


if __name__=='__main__':
    twisted_aa(2,[1,0])
    tensor_check(3,[2,2,0])
    print('all diagnostics PASS')
