#!/usr/bin/env python3
"""Generate and independently check exact rational width-seven pivot certificates.

The floating optimizers only propose witnesses. The verification path uses
Python integers and Fraction, checks coverage of the exhaustive profile
enumeration, and accepts only strict exact rational bounds < 6/5.
"""
import argparse
import hashlib
import json
from fractions import Fraction as Q
from math import gcd
from functools import reduce
from pathlib import Path

R, TD, CD = 7, 10000, 1000000
THRESHOLD = Q(6,5)

def read_profiles(path):
    allw = [tuple(map(int,s.split())) for s in Path(path).read_text().splitlines() if s.strip()]
    assert len(allw) == len(set(allw)) == 2483
    assert all(len(w)==R and tuple(sorted(w))==w and w[0]<0<w[-1]
               and all(0<abs(x)<=14 for x in w)
               and reduce(gcd,map(abs,w))==1
               and w<=tuple(-x for x in reversed(w)) for w in allw)
    flats = [w for w in allw if len(set(map(abs,w)))==1]
    assert set(flats)=={tuple([-1]*k+[1]*(R-k)) for k in (4,5,6)}
    return [w for w in allw if len(set(map(abs,w)))!=1]

def exact_upper(record):
    w,c,ts,d = record
    assert len(w)==len(c)==len(ts)==R
    assert all(type(x) is int for x in w+c) and type(d) is int
    assert all(x>=0 for x in c) and sum(c)==CD
    assert all(len(row)==R and all(type(x) is int for x in row) for row in ts)
    aa=[Q(0)]*R;bb=[Q(0)]*R
    for j in range(R):
        for i in range(R):
            if i==j: continue
            assert ts[j][i]>0
            t=Q(ts[j][i],TD); cj=Q(c[j],CD)
            aa[i]+=cj*t/2
            aa[j]+=cj*t*Q(abs(w[i]),abs(w[j]))/2
            bb[i]+=cj/(2*t)
    return max(aa)+max(b-Q(d,CD)*v for b,v in zip(bb,w))

def verify(profiles,records):
    assert len(records)==len(profiles)==2480
    assert [tuple(x[0]) for x in records]==profiles
    worst=(Q(0),None)
    for record in records:
        bound=exact_upper(record)
        assert bound<THRESHOLD,(record[0],str(bound))
        if bound>worst[0]: worst=(bound,record[0])
    print("PASS exact rational coverage and bounds:",len(records),
          "worst profile",worst[1],"worst bound decimal",float(worst[0]))
    print("Worst exact bound:",worst[0])

def generate(profiles):
    import numpy as np
    from scipy.optimize import minimize,linprog
    r=R;mask=1-np.eye(r)
    records=[]
    for w0 in profiles:
        w=np.array(w0);rat=abs(w[None,:]/w[:,None])
        def vals(z):
            A=z[:r];B=z[r:2*r];U=A[None,:]+rat*A[:,None]
            return (np.sqrt(np.maximum(U*B[None,:],1e-30))*mask).sum(axis=1)-z[-1]
        def jac(z):
            A=z[:r];B=z[r:2*r];U=A[None,:]+rat*A[:,None]
            T=np.sqrt(B[None,:]/np.maximum(U,1e-30))*mask
            dA=T/2;dA[np.arange(r),np.arange(r)]=(T*rat).sum(axis=1)/2
            dB=np.sqrt(np.maximum(U,0)/B[None,:])*mask/2
            return np.column_stack([dA,dB,-np.ones(r)])
        B=np.where(w>0,1/(sum(w>0)*abs(w)),1/(sum(w<0)*abs(w)));B/=B.sum()
        z=np.r_[np.ones(r)/r,B,1.]
        E=np.zeros((3,2*r+1));E[0,:r]=1;E[1,r:2*r]=1;E[2,r:2*r]=w
        res=minimize(lambda z:-z[-1],z,jac=lambda z:np.r_[np.zeros(2*r),-1],
            method='SLSQP',bounds=[(1e-10,1)]*(2*r)+[(0,2)],
            constraints=[{'type':'eq','fun':lambda z:E@z-[1,1,0],'jac':lambda z:E},
                         {'type':'ineq','fun':vals,'jac':jac}],
            options={'ftol':1e-11,'maxiter':200})
        assert res.success,(w0,res.message)
        A=res.x[:r];B=res.x[r:2*r]
        T=np.sqrt(B[None,:]/(A[None,:]+rat*A[:,None]));np.fill_diagonal(T,0)
        ts=np.rint(T*TD).astype(int);T=ts/TD
        AA=np.zeros((r,r));BB=np.zeros((r,r))
        for j in range(r):
            for i in range(r):
                if i==j:continue
                AA[i,j]+=T[j,i]/2;AA[j,j]+=T[j,i]*rat[j,i]/2
                BB[i,j]+=1/(2*T[j,i])
        Aub=np.vstack([np.column_stack([AA,np.zeros(r),-np.ones(r),np.zeros(r)]),
                       np.column_stack([BB,-w,np.zeros(r),-np.ones(r)])])
        lp=linprog(np.r_[np.zeros(r+1),1.,1.],A_ub=Aub,b_ub=np.zeros(2*r),
            A_eq=[np.r_[np.ones(r),0.,0.,0.]],b_eq=[1.],
            bounds=[(0,None)]*r+[(None,None)]*3,method='highs')
        assert lp.success,(w0,lp.message)
        c=np.rint(lp.x[:r]*CD).astype(int);c[c.argmax()]+=CD-c.sum()
        d=round(lp.x[r]*CD)
        record=[list(w0),c.tolist(),ts.tolist(),int(d)]
        assert exact_upper(record)<THRESHOLD,w0
        records.append(record)
        if len(records)%500==0:print("generated",len(records),flush=True)
    return records

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('profiles')
    parser.add_argument('certificates')
    parser.add_argument('--verify-only',action='store_true')
    a=parser.parse_args()
    profiles=read_profiles(a.profiles)
    if a.verify_only:
        raw=Path(a.certificates).read_bytes()
        records=json.loads(raw)
    else:
        records=generate(profiles)
        raw=json.dumps(records,separators=(',',':')).encode()
        Path(a.certificates).write_bytes(raw)
    verify(profiles,records)
    print("Certificate SHA-256:",hashlib.sha256(raw).hexdigest(),"bytes",len(raw))
if __name__=='__main__':main()
