#!/usr/bin/env python3
"""Exact rank-one syndrome census for a quartic-carrier three-space.
GF(q)[alpha], alpha irreducible degree 4, V=<1,alpha,alpha^2>.
Enumerates the complete rank-at-most-one locus, not just determinant formulas.
Tested odd, even and nonprime q. NumPy only; no external field library.
"""
import itertools as it
import sys
import numpy as np

class Field:
    def __init__(self,q):
        if q in (2,3,5,7,11,13,17,19): p,n,low=q,1,[1]
        else: p,n,low={4:(2,2,[1,1]),8:(2,3,[1,1,0]),9:(3,2,[1,0]),16:(2,4,[1,1,0,0]),25:(5,2,[2,0])}[q]
        self.q,self.p=q,p
        d=np.array([[(a//p**i)%p for i in range(n)] for a in range(q)],dtype=np.int32)
        w=np.array([p**i for i in range(n)],dtype=np.int32)
        self.add=(((d[:,None,:]+d[None,:,:])%p)@w).astype(np.int32)
        self.neg=((-d%p)@w).astype(np.int32)
        self.sub=self.add[:,self.neg]
        cv=np.zeros((2*n-1,q,q),dtype=np.int32)
        for i in range(n):
            for j in range(n):cv[i+j]+=d[:,i,None]*d[None,:,j]
        for k in range(2*n-2,n-1,-1):
            for i,c in enumerate(low):cv[k-n+i]-=c*cv[k]
            cv[k]%=p
        self.mul=np.sum((cv[:n]%p)*w[:,None,None],axis=0).astype(np.int32)
        assert np.all(np.sum(self.mul[1:,:]==1,axis=1)==1)
    def quartic(self):
        q,A,M,S=self.q,self.add,self.mul,self.sub
        # Any reducible monic quartic has a factor of degree <=2.
        for f0,f1,f2,f3 in it.product(range(q),repeat=4):
            if not f0:continue
            f=[f0,f1,f2,f3,1]
            if any(not self.eval(f,x) for x in range(q)):continue
            reducible=False
            for u,v in it.product(range(q),repeat=2):
                g=f.copy()
                for i in (4,3,2):
                    c=g[i];g[i-1]=int(S[g[i-1],M[c,v]]);g[i-2]=int(S[g[i-2],M[c,u]])
                if g[0]==g[1]==0:reducible=True;break
            if not reducible:return f
        raise AssertionError('no irreducible quartic')
    def eval(self,f,x):
        z=0
        for c in f[::-1]:z=self.add[self.mul[z,x],c]
        return z

def run(q):
    F=Field(q);A,M,S=F.add,F.mul,F.sub
    f=F.quartic(); f0,f1,f2,f3,_=f
    # Multiplication relations: 3 alternating, X0 X2-X1^2, quartic.
    # The 5 independent relations are the full kernel because the four
    # products 1,alpha,alpha^2,alpha^3 are independent.
    ys=np.array(list(it.product(range(q),repeat=3)),dtype=np.int32)
    xs=[(1,b,c) for b in range(q) for c in range(q)]+[(0,1,c) for c in range(q)]+[(0,0,1)]
    seen=np.zeros((q**3,q**2),dtype=np.bool_)
    for x in xs:
        m=M[np.array(x,dtype=np.int32)[None,None,:],ys[:,:,None]]
        r0=S[m[:,1,2],m[:,2,1]];r1=S[m[:,2,0],m[:,0,2]];r2=S[m[:,0,1],m[:,1,0]]
        z0=S[m[:,0,2],m[:,1,1]]
        z1=A[A[A[A[m[:,2,2],M[f3,m[:,1,2]]],M[f2,m[:,0,2]]],M[f1,m[:,0,1]]],M[f0,m[:,0,0]]]
        seen[r0+q*r1+q*q*r2,z0+q*z1]=True
    miss=(~seen).sum(axis=1);assert miss[0]==0
    vals,counts=np.unique(miss[1:],return_counts=True)
    got={int(v):int(c) for v,c in zip(vals,counts)}
    if q%2:
        h=(q-1)**2//2
        pred={h:(q-1)*(q+1)**2//2,h-1:(q-1)*(q*q+1)//2}
    else:
        pred={q*(q-2)//2:(q-1)*(q*q+q),q*(q-1)//2:q-1}
    expect=q*(q-1)*(q**3-q*q-q-1)//2
    assert got==pred,(q,got,pred)
    assert miss.sum()==expect,(q,miss.sum(),expect)
    print('q=',q,'quartic_low=',f[:-1],'rank_at_most_one=',1+(q**3-1)**2//(q-1),
          'syndromes=',q**5,'missing=',int(miss.sum()),'missing_per_nonzero_wedge=',got,'PASS',flush=True)

if __name__=='__main__':
    for q in map(int,sys.argv[1:] or (2,3,4,5,7,8,9,11,13,16)):run(q)
