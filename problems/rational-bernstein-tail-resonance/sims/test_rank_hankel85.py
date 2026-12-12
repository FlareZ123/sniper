#!/usr/bin/env python3
"""Finite diagnostics for the weighted Hankel-rank proof (NumPy).
These test algebra and finite periodic compression, not the analytic estimates.
"""
import numpy as np

RNG=np.random.default_rng(851226)


def periodicization():
    count=0
    maxerr=0.0
    for m in (8,12,16,24,32):
        indices=np.arange(-m//2,m//2)
        extended=np.arange(-m,m+1)
        for trial in range(8):
            h=np.zeros(m,dtype=np.complex128)
            small=np.arange(-m//4+1,m//4)
            h[small+m//2]=RNG.normal(size=len(small))+1j*RNG.normal(size=len(small))
            phase=RNG.uniform(-2,2)
            h*=np.exp(1j*phase*indices)
            def sym(u):
                out=np.zeros(np.shape(u),dtype=np.complex128)
                valid=(u>=-m//2)&(u<m//2)
                out[valid]=h[u[valid]+m//2]
                return out
            H=sym(extended[:,None]+extended[None,:])
            wrapped=h[((indices[:,None]+indices[None,:]+m//2)%m)]
            pieces=[]
            for k in (-1,0,1):
                loc=indices+k*(m//2)+m
                pieces.append(H[np.ix_(loc,loc)])
            assert np.array_equal(wrapped,sum(pieces))
            actual=np.sort(np.linalg.svd(wrapped,compute_uv=False))
            expected=np.sort(np.abs(np.fft.fft(np.fft.ifftshift(h))))
            err=np.max(np.abs(actual-expected))
            maxerr=max(maxerr,float(err))
            assert np.allclose(actual,expected,rtol=1e-10,atol=1e-10)
            # Rotfel'd inequality on the actual finite wrap terms, and compression.
            singular=[np.linalg.svd(a,compute_uv=False) for a in pieces]
            for q in (0.25,0.5,1.0):
                # Tiny roundoff singular values can be amplified by q<1.
                power=lambda v: np.sum(np.where(v>1e-11,v,0)**q)
                assert power(actual)<=sum(power(v) for v in singular)+1e-7
                count+=1
    return count,maxerr


def rank_factorization():
    count=0
    maxerr=0.0
    for d in (2,3,5):
        for n in (1,3,7,12):
            for near in (False,True):
                x=RNG.normal(size=(30,d)); y=RNG.normal(size=(27,d))
                b=RNG.normal(size=(n,d))
                if near: b=b[:1]+1e-6*b
                a=RNG.normal(size=n)+1j*RNG.normal(size=n)
                u=np.exp(-np.linalg.norm(x,axis=1))[:,None]*np.exp(-1j*x@b.T)
                v=np.exp(-np.linalg.norm(y,axis=1))[:,None]*np.exp(-1j*y@b.T)
                exact=(u*a)@v.T
                direct=np.zeros((len(x),len(y)),dtype=complex)
                for i in range(n):
                    direct+=a[i]*np.exp(-1j*(x[:,None,:]+y[None,:,:])@b[i])
                direct*=np.exp(-np.linalg.norm(x,axis=1)[:,None]-np.linalg.norm(y,axis=1)[None,:])
                err=np.max(np.abs(exact-direct));maxerr=max(maxerr,float(err))
                assert np.allclose(exact,direct,rtol=1e-10,atol=1e-10)
                sing=np.linalg.svd(exact,compute_uv=False)
                assert sing[n]<=1e-10*max(1,sing[0])
                count+=1
    return count,maxerr


def geometry():
    count=0
    maxerr=0.0
    for d in (2,3,5,8):
        for T in (1,4,16,64,256,1024,4096):
            for _ in range(30):
                v=RNG.uniform(0.3,1.4);w=RNG.uniform(0.3,1.4)
                u=RNG.normal(size=d-1);z=RNG.normal(size=d-1)
                x=np.r_[T*v,np.sqrt(T)*u];y=np.r_[T*w,np.sqrt(T)*z]
                a=np.linalg.norm(x);b=np.linalg.norm(y);c=np.linalg.norm(x+y)
                stable=a*b*np.sum((x/a-y/b)**2)/(a+b+c)
                direct=a+b-c
                err=abs(stable-direct);maxerr=max(maxerr,float(err))
                assert abs(stable-direct)<=1e-11*(a+b+c)
                direction=(x+y)/c
                transverse=x-direction*(x@direction)
                assert stable+1e-10>=np.dot(transverse,transverse)/(2*max(a,b))
                count+=1
    return count,maxerr


if __name__=='__main__':
    print('periodic wrap / DFT / Schatten power checks:',periodicization())
    print('finite Hankel factorization and rank checks:',rank_factorization())
    print('triangle-excess / transverse-width checks:',geometry())
    print('PASS; finite floating-point diagnostics only.')
