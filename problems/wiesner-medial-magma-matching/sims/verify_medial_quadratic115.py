#!/usr/bin/env python3
"""Finite diagnostics for the quadratic and additive-binomial spectral kernels.
No external finite-field package; field arithmetic is in a polynomial basis.
FFT is only a numerical cross-check of the analytic character-sum identities.
"""
import math
from collections import Counter
import numpy as np


def field(p, k, modulus):
    q = p**k
    digits = [tuple((a//p**i)%p for i in range(k)) for a in range(q)]
    add = np.zeros((q,q),dtype=int)
    mul = np.zeros_like(add)
    for a in range(q):
        for b in range(q):
            add[a,b] = sum((x+y)%p*p**i for i,(x,y) in enumerate(zip(digits[a],digits[b])))
            poly = [0]*(2*k-1)
            for i,x in enumerate(digits[a]):
                for j,y in enumerate(digits[b]):
                    poly[i+j] = (poly[i+j]+x*y)%p
            for i in range(2*k-2,k-1,-1):
                z = poly[i]
                for j in range(k):
                    poly[i-k+j] = (poly[i-k+j]-z*modulus[j])%p
            mul[a,b] = sum(poly[i]*p**i for i in range(k))
    for a in range(1,q):
        assert len(set(mul[a]))==q, (p,k,modulus,a)
    neg = np.argmax(add==0,axis=1)
    inv = np.argmax(mul==1,axis=1)
    return q,add,mul,neg,inv


def power(mul,x,e):
    y=np.ones_like(x)
    while e:
        if e&1: y=mul[y,x]
        x=mul[x,x]
        e//=2
    return y


def spectrum(a,p,k):
    z=np.fft.fftn(a.reshape((p,)*(a.ndim*k))).reshape(a.shape)
    assert np.max(abs(z.imag))<1e-7
    return z.real


def exact_integer_spectrum(a,p,k):
    z=spectrum(a,p,k)
    assert np.max(abs(z-np.rint(z)))<1e-7
    return Counter(np.rint(z).astype(int).flat)


def check(p,k,modulus):
    q,add,mul,neg,inv=field(p,k,modulus)
    U,V,W=np.ogrid[:q,:q,:q]
    uw=mul[U,W]
    if p!=2:
        chi=np.full(q,-1,dtype=int)
        chi[0]=0
        chi[mul[np.arange(1,q),np.arange(1,q)]]=1
        C=chi[add[mul[V,V],neg[mul[4%p,uw]]]]
        expected=Counter({q*(q-1):q*q,-q:q**3-q*q})
    else:
        trace=np.zeros(q,dtype=int)
        z=np.arange(q)
        for _ in range(k):
            trace=add[trace,z]
            z=mul[z,z]
        assert set(trace)=={0,1}
        C=1-2*trace[mul[uw,inv[mul[V,V]]]]
        expected=Counter({2*q*q-q:1,q*(q-1):q*q+q-2,-q:q**3-q*q-q+1})
    got=exact_integer_spectrum(C,p,k)
    assert got==expected,(q,got,expected)
    x=np.arange(q)
    for v in range(q):
        for w in range(q):
            roots=np.bincount(add[mul[v,x],mul[w,mul[x,x]]],minlength=q)[neg]
            assert np.all(roots[C[:,v,w]==-1]==0)
    print('quadratic q=',q,'spectrum=',dict(sorted(got.items())))
    for j in range(1,k):
        r=p**math.gcd(j,k)
        xp=power(mul,x,p**j)
        A=np.zeros((q,q,q),dtype=int)
        S=np.zeros((q,q),dtype=int)
        for v in range(q):
            for w in range(q):
                F=add[mul[v,x],mul[w,xp]]
                A[:,v,w]=np.bincount(F,minlength=q)[neg]
                if v and w:
                    assert A[0,v,w] in (1,r)
                    S[v,w]=int(A[0,v,w]==r)
        B=(A==0)&(S[None,:,:]==1)
        E=np.zeros_like(A)
        E[:,0,0]=A[:,0,0]-1
        assert np.array_equal(r*B,1+(r-1)*S[None,:,:]-A+E)
        assert B.sum()==q*(q-1)**2//r  # (q-1)^2/(r-1) singular slopes * q*(1-1/r)
        aspec=exact_integer_spectrum(A-1,p,k)
        assert aspec==Counter({q*q:q*(q-1),0:q**3-q*(q-1)})
        K0=S-(V.reshape(q,1)!=0)*(W.reshape(1,q)!=0)/(r-1)
        kspec=spectrum(K0,p,k)
        assert np.max(abs(kspec))<=q+1e-7
        assert np.max(abs(kspec[0,:]))<1e-7 and np.max(abs(kspec[:,0]))<1e-7
        print('  binomial j=',j,'r=',r,'missing=',int(B.sum()),'slope spectral max=',round(float(np.max(abs(kspec))),7))


if __name__=='__main__':
    for p,k,poly in [(3,1,[0]),(5,1,[0]),(7,1,[0]),(2,3,[1,1,0]),(3,2,[1,0]),(2,4,[1,1,0,0]),(5,2,[2,0]),(3,3,[2,2,0])]:
        check(p,k,poly)
    print('all diagnostics PASS')
