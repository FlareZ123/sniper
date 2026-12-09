#!/usr/bin/env python3
"""Exact bounded-complement-component theorem. Library generator: Agent67.
Usage: python replay.py LIBRARY DIRECTIONS JOIN_BINARY CAP LAST_ORDER [SKIP_CAP].
If SKIP_CAP is nonzero, a separate completed proof for that component cap through
LAST_ORDER is required. No floating solver is used. OPEN is never a proof.
"""
import sys,io,subprocess
from collections import Counter
from functools import lru_cache
import numpy as np
T=np.array([-1,0,0,0],dtype=np.int64)
EXPECTED=[0,1,2,4,9,21,54,152,471,1638,6380,28336,141732]
@lru_cache(None)
def parts(n,lo,hi):
    if n==0:return [()]
    if n<lo or hi<lo:return []
    return [(x,)+p for x in range(min(hi,n),lo-1,-1) for p in parts(n-x,lo,x)]
def maximal(n,cap):
    # Pairwise sums exceed cap. There is at most one part <=floor(cap/2).
    yield from parts(n,cap//2+1,cap)
    for s in range(1,cap//2+1):
        for p in parts(n-s,cap+1-s,cap):yield p+(s,)
class Oracle:
    def __init__(self,V,D,maxorder):
        self.V,self.D=V,D;self.t=D@T;self.Z=[None]
        self.lo=np.zeros((len(V),len(D)),dtype=np.int64);self.hi=self.lo.copy()
        for n,v in enumerate(V[1:],1):
            assert int(np.max(np.abs(v)))*int(np.max(np.abs(D)))*4*maxorder<2**62
            z=v@D.T;assert z.min()>=-2**31 and z.max()<2**31
            z=z.astype(np.int32);self.Z.append(np.ascontiguousarray(z.T))
            self.lo[n]=z.min(0);self.hi[n]=z.max(0)
    def prune(self,p):
        c=Counter(p);ns=np.array(sorted(c));m=np.array([c[i] for i in ns]);L=m@self.lo[ns];H=m@self.hi[ns];t=self.t
        if np.any((t<L)|(t>H)):return None
        ix=[np.arange(len(self.V[i]),dtype=np.int32) for i in ns]
        # A floating ranking only chooses an order for exact integer cuts.
        order=np.argsort(np.minimum(t-L,H-t)/np.maximum(H-L,1));rounds=0
        while True:
            rounds+=1;changed=False
            for k in order if rounds>1 else order[:128]:
                vv=[self.Z[i][k,j] for i,j in zip(ns,ix)]
                lo=[int(z.min()) for z in vv];hi=[int(z.max()) for z in vv]
                l=sum(int(x)*y for x,y in zip(m,lo));h=sum(int(x)*y for x,y in zip(m,hi));q=int(t[k])
                if q<l or q>h:return None
                for j in range(len(ns)):
                    # Convert to int64 before comparison to avoid overflow in NumPy casts.
                    z=vv[j].astype(np.int64);keep=(z>=q-h+hi[j])&(z<=q-l+lo[j])
                    if not keep.any():return None
                    if not keep.all():changed=True;ix[j]=ix[j][keep]
            if not changed and rounds>1:break
        return {int(i):self.V[i][j] for i,j in zip(ns,ix)}

def join(P,D,exe):
    if len(P)==1:return ('YES',0) if np.any(np.all(P[0]==T,axis=1)) else ('NO',0)
    lo=[];hi=[]
    for x in P:
        l=[];h=[]
        for i in range(0,len(D),128):
            z=x@D[i:i+128].T;l.extend(z.min(0));h.extend(z.max(0))
        lo.append(l);hi.append(h)
    L=np.sum(lo,axis=0);H=np.sum(hi,axis=0);t=D@T
    ids=np.argsort(np.minimum(t-L,H-t)/np.maximum(H-L,1))[:64]
    D=np.unique(np.vstack([D[ids],np.eye(4,dtype=np.int64)]),axis=0)
    f=io.StringIO();print(len(P),len(D),file=f);np.savetxt(f,D,fmt='%d')
    for x in P:print(len(x),file=f);np.savetxt(f,x,fmt='%d')
    # The C++ engine is exact; an exhausted cap is explicitly OPEN.
    proc=subprocess.run([exe,'2000000000','16000000'],input=f.getvalue(),stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True,check=True)
    z=proc.stdout.splitlines();status,ops=z[0].split()[:2]
    if status=='YES':
        W=np.array([list(map(int,l.split())) for l in z[1:]],dtype=np.int64)
        assert len(W)==len(P) and np.array_equal(W.sum(0),T)
        assert all(np.any(np.all(p==w,axis=1)) for p,w in zip(P,W))
        print('WITNESS RESIDUES',W.tolist(),flush=True)
    return status,int(ops)

def main():
    library,directions,exe=sys.argv[1:4];cap,last=map(int,sys.argv[4:6]);skip=int(sys.argv[6]) if len(sys.argv)>6 else 0
    assert 1<=cap<=12 and 0<=skip<cap and last>0
    A=np.loadtxt(library,dtype=np.int64);V=[None]
    for n in range(1,cap+1):
        v=A[A[:,0]==n,1:5].copy();assert len(v)==EXPECTED[n] and len(np.unique(v,axis=0))==len(v);v[:,0]-=1;V.append(v)
    D=np.loadtxt(directions,dtype=np.int64);assert D.ndim==2 and D.shape[1]==4
    oracle=Oracle(V,D,last);tot=Counter()
    for n in range(1,last+1):
        count=Counter()
        for p in maximal(n,cap):
            assert sum(p)==n and all(0<x<=cap for x in p) and all(p[i]+p[j]>cap for i in range(len(p)) for j in range(i))
            if skip and p[0]<=skip:count['prior']+=1;continue
            P=oracle.prune(p)
            if P is None:count['projection']+=1;continue
            status,ops=join([P[i] for i in p],D,exe);print('JOIN',p,status,ops,flush=True)
            if status!='NO':raise SystemExit('NOT EXCLUDED: '+str((p,status)))
            count['join']+=1;tot['pair_ops']+=ops
        tot.update(count);print('ORDER',n,dict(count),flush=True)
    print('ALL EXACT',cap,last,skip,dict(tot),flush=True)
if __name__=='__main__':main()
