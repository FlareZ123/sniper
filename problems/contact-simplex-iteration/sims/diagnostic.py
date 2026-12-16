#!/usr/bin/env python3
"""Floating-point diagnostics only; not a proof of the analytic theorem."""
import numpy as np


def data(x):
    d=x.shape[1]
    normals=[]; supports=[]
    for i in range(d+1):
        y=np.delete(x,i,axis=0)
        n=np.linalg.svd(y[1:]-y[0],full_matrices=True)[2][-1]
        if n@(x[i]-y[0])>0: n=-n
        normals.append(n); supports.append(n@y[0])
    normals=np.array(normals)
    sol=np.linalg.solve(np.column_stack([normals,np.ones(d+1)]),supports)
    return sol[:-1],sol[-1],normals


def run():
    rng=np.random.default_rng(20261211)
    worst=0.; cases=0; ratio_cases=0
    for d in (2,3,4,5):
        for trial in range(150):
            x=rng.normal(size=(d+1,d)); x/=np.linalg.norm(x,axis=1)[:,None]
            if np.linalg.cond(np.column_stack([x,np.ones(d+1)]))>1e5: continue
            for k in range(14):
                I,r,y=data(x); J,rp,z=data(y)
                delta=np.linalg.norm(I)
                if delta<1e-8: break
                assert r>0 and rp>0
                s=np.linalg.norm(x-I,axis=1)
                a=np.linalg.solve(np.vstack([x.T,np.ones(d+1)]),np.r_[I,1])
                L=a@s
                assert abs(rp*L-r)<2e-8
                assert rp>=r/np.sqrt(1-delta**2)-2e-8
                assert r<=1/d+2e-8
                assert np.max(np.abs(z-(x-I)/s[:,None]))<1e-7
                bound=(rp/r)*delta**2/4
                err=np.linalg.norm(J-rp*I)
                assert err<=bound+2e-8
                if bound>1e-7: worst=max(worst,err/bound)
                cases+=1
                if 1e-5<delta<1e-3:
                    assert abs(np.linalg.norm(J)/delta-rp)<(rp/r)*delta/4+1e-7
                    ratio_cases+=1
                x=y
    print('center transport cases:',cases,'small-displacement ratio cases:',ratio_cases,'max reliable error/bound:',worst)
    sig=np.array([[1,1,1],[1,-1,-1],[-1,1,-1],[-1,-1,1]])
    mx=0.
    for k in range(100):
        d=rng.uniform(.15,2,size=3)
        x=sig*d/np.linalg.norm(d)
        I,r,y=data(x)
        v=rng.normal(size=3);v/=np.linalg.norm(v)
        h=1e-5
        def displacement(t):
            p=x-t*v;p/=np.linalg.norm(p,axis=1)[:,None]
            Ii,ri,yi=data(p);Ji,_,zi=data(yi);Ki,_,_=data(zi)
            return Ii,Ki
        a,b=displacement(h);c,e=displacement(-h)
        DI=(a-c)/(2*h);DF=(b-e)/(2*h)
        assert np.linalg.norm(DI-(r*r-1)*v)<1e-7
        err=np.linalg.norm(DF-r*r*DI);mx=max(mx,err)
        assert err<1e-7
    print('100 disphenoid transverse tests, max error:',mx)


if __name__=='__main__': run()
