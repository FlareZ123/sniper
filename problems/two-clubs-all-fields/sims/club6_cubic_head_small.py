#!/usr/bin/env python3
"""Independent exact census for the rank-six cubic-subfield head.

Uses the block criterion and normalization in cubic-head-agent11.md.
No random search, no machine floating point, no use of A65's full census.
Requires numpy only for vectorized integer table lookups.
"""
import itertools
import sys
import numpy as np

class Field:
    def __init__(self, q):
        if q not in (2,3,4,5,7):
            raise ValueError('supported base fields: 2,3,4,5,7')
        self.q=q
        self.Q=q**3
        self.addF=np.array([[a^b if q==4 else (a+b)%q for b in range(q)] for a in range(q)],dtype=np.int64)
        self.mulF=np.array([[self.mul4(a,b) if q==4 else a*b%q for b in range(q)] for a in range(q)],dtype=np.int64)
        self.negF=np.array([next(b for b in range(q) if self.addF[a,b]==0) for a in range(q)],dtype=np.int64)
        self.invF=np.array([0]+[next(b for b in range(1,q) if self.mulF[a,b]==1) for a in range(1,q)],dtype=np.int64)
        self.mod=next(h for h in itertools.product(range(q),repeat=3)
                      if all(self.eval_cubic(h,a)!=0 for a in range(q)))
        self.digits=np.array([(a%q,(a//q)%q,a//q**2) for a in range(self.Q)],dtype=np.int64)
        powers=np.array([1,q,q*q],dtype=np.int64)
        self.add=(self.addF[self.digits[:,None,:],self.digits[None,:,:]]@powers).astype(np.int64)
        self.neg=(self.negF[self.digits]@powers).astype(np.int64)
        # Exact vectorized polynomial products and monic cubic reduction.
        z=np.zeros((self.Q,self.Q,5),dtype=np.int64)
        for i in range(3):
            for j in range(3):
                z[:,:,i+j]=self.addF[z[:,:,i+j],self.mulF[self.digits[:,None,i],self.digits[None,:,j]]]
        for i in (4,3):
            for j in range(3):
                z[:,:,i-3+j]=self.addF[z[:,:,i-3+j],self.mulF[z[:,:,i],self.negF[self.mod[j]]]]
        self.mul=(z[:,:,:3]@powers).astype(np.int64)
        self.inv=np.array([0]+[int(np.where(self.mul[a]==1)[0][0]) for a in range(1,self.Q)],dtype=np.int64)
        self.frob=np.array([self.pow(a,q) for a in range(self.Q)],dtype=np.int64)
        self.frob2=self.frob[self.frob]
        self.trace=self.add[self.add[np.arange(self.Q),self.frob],self.frob2]
        assert np.all(self.trace<q)
        self.pair=self.trace[self.mul]
        self.reps=[v for v in range(1,self.Q) if self.digits[v,np.flatnonzero(self.digits[v])[0]]==1]
        assert len(self.reps)==q*q+q+1
    @staticmethod
    def mul4(a,b):
        t=0
        for _ in range(2):
            if b&1:t^=a
            b>>=1;a<<=1
            if a&4:a^=7
        return t
    def eval_cubic(self,h,a):
        z=1
        for c in reversed(h):z=self.addF[self.mulF[z,a],c]
        return z
    def pow(self,a,n):
        z=1
        while n:
            if n&1:z=int(self.mul[z,a])
            a=int(self.mul[a,a]);n//=2
        return z

def run(q):
    F=Field(q);Q=F.Q;E=np.arange(Q);A,M,N=F.add,F.mul,F.neg
    odd=q%2==1
    if odd:
        squares=set(int(x) for x in M[E,E])
        eta=np.array([i for i in range(1,Q) if i not in squares],dtype=np.int64) # mu
        assert len(eta)==(Q-1)//2
        shiftA=F.pair[:,eta]
        shiftD=None
    else:
        # d has absolute trace one, so X^2+X+d is irreducible over E.
        d=next(x for x in range(q) if (x==1 if q==2 else (x^int(F.mulF[x,x]))==1))
        eta=np.arange(1,Q,dtype=np.int64)
        delta=M[d,M[eta,eta]]
        shiftA=F.pair[:,delta]
        shiftD=F.pair[:,eta]
    allmask=(1<<q)-1
    S=A[F.frob,N[F.frob2]] # tau normalized to 1
    repZ={v:E[F.digits[:,np.flatnonzero(F.digits[v])[0]]==0] for v in F.reps}
    counts={'scattered_T':0,'non_scattered_T':0,'k_cases':0,'value_masks':0,'tested_z':0}
    for t1 in E:
        t2=int(A[F.frob2[t1],N[1]])
        t0=int(N[A[t1,t2]])
        T=A[A[M[t0,E],M[t1,F.frob]],M[t2,F.frob2]]
        assert T[1]==0
        slopes={v:int(M[T[v],F.inv[v]]) for v in F.reps}
        if len(set(slopes.values()))<len(F.reps):
            counts['non_scattered_T']+=1;continue
        counts['scattered_T']+=1
        # All potential kernel planes with one nonzero first coordinate.
        pre={}
        for v in F.reps:
            a=slopes[v];z=repZ[v]
            Dz=A[T[z],N[M[a,z]]]
            pre[v]=(a,z,Dz,F.pair[S[z],v],F.pair[Dz,z])
        for k in E:
            counts['k_cases']+=1
            masks=np.zeros(len(eta),dtype=np.uint32)
            for v,(a,z,Dz,cond,quad) in pre.items():
                match=np.flatnonzero(cond==F.pair[k,v])
                for i in match:
                    base=F.addF[quad[i],F.negF[F.pair[k,z[i]]]]
                    vals=F.addF[base,shiftA[a]]
                    if shiftD is not None:vals=F.addF[vals,shiftD[Dz[i]]]
                    masks |= np.left_shift(np.uint32(1),vals.astype(np.uint32))
                    counts['tested_z']+=1
                if np.all(masks==allmask):break
            counts['value_masks']+=len(eta)
            if not np.all(masks==allmask):
                i=int(np.flatnonzero(masks!=allmask)[0]);h=next(j for j in range(q) if not (int(masks[i])>>j)&1)
                raise AssertionError(('uncovered',q,int(t1),int(k),int(eta[i]),h,int(masks[i])))
    print('q=',q,'modulus=',F.mod,'coefficient choices=',len(eta),'counts=',counts,'uncovered=0',flush=True)

if __name__=='__main__':
    for q in map(int,sys.argv[1:] or ['2','3','4','5']):run(q)
