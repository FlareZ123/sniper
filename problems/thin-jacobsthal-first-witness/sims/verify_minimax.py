#!/usr/bin/env python3
"""Exhaustive exact LP-cover certificates for the odd thin-Jacobsthal constants.

Usage: python verify_minimax.py 7 9
Requires numpy and scipy. Floating LPs suggest branches and dual multipliers;
all terminal certificates and all branch ranges are verified by integer/rational
arithmetic. A solver failure or an uncertified leaf is an error, never a proof.
The analytic reduction of the entire torus to this cover is in the manuscript.
"""
from fractions import Fraction as F
from itertools import permutations
from math import ceil, floor, gcd, lcm
import argparse
import time
import numpy as np
from scipy.optimize import linprog

def coefficients(k):
    t=k//2
    # Keep one representative from each pair {a,-a}.
    p=np.array([p for p in permutations(range(-t,t+1))
                if next(x for x in p if x)>0],dtype=int)
    return -np.cumsum(p,axis=1)[:,:-1]

def exact_band(a,k):
    s=sorted(map(int,a))
    lo=min([F(0)]+[F(sum(s[:r]),r+1) for r in range(1,len(s)+1)])
    hi=max([F(0)]+[F(sum(s[-r:]),r+1) for r in range(1,len(s)+1)])
    return ceil(lo-1+F(1,k)),floor(hi-F(1,k))

def approx_band_counts(A,k):
    # Used exclusively to choose a convenient split, never for coverage.
    B=np.sort(A,axis=1)
    den=np.arange(2,A.shape[1]+2)
    lo=np.minimum(0,(np.cumsum(B,axis=1)/den).min(1))
    hi=np.maximum(0,(np.cumsum(B[:,::-1],axis=1)/den).max(1))
    return np.floor(hi-1/k+1e-10).astype(int)-np.ceil(lo-1+1/k-1e-10).astype(int)+1

def rational_solve(rows,rhs,n):
    aug=[[F(x) for x in row]+[F(b)] for row,b in zip(rows,rhs)]
    h=0
    for j in range(n):
        p=next((i for i in range(h,len(aug)) if aug[i][j]),None)
        if p is None: raise ValueError("rank-deficient rational reconstruction")
        aug[h],aug[p]=aug[p],aug[h]
        z=aug[h][j]; aug[h]=[x/z for x in aug[h]]
        for i in range(len(aug)):
            if i==h: continue
            z=aug[i][j]
            if z: aug[i]=[x-z*y for x,y in zip(aug[i],aug[h])]
        h+=1
    assert all(not a[-1] for a in aug[n:] if not any(a[:-1]))
    return [aug[j][-1] for j in range(n)]

class Cover:
    def __init__(self,k,upper_denominator):
        assert k>=3 and k%2
        self.k=k
        self.upper_den=upper_denominator
        self.d=k-1
        self.target=1/k
        self.A=coefficients(k)
        self.counts=approx_band_counts(self.A,k)
        d=self.d
        self.M0=np.column_stack([np.ones((d,d),dtype=int)+np.eye(d,dtype=int),np.zeros(d,dtype=int)])
        self.M0=np.vstack([self.M0,np.r_[1,np.zeros(d-2,dtype=int),-1,0],
                           np.r_[np.zeros(d,dtype=int),1],np.r_[np.zeros(d,dtype=int),-1]])
        self.B0=[F(1)]*d+[F(0),F(1,upper_denominator),-F(1,k)]
        self.obj=np.r_[np.zeros(d),-1]
        self.stack=[()]
        self.nodes=self.leaves=self.internal=self.maxmult=self.maxdepth=0
        self.infeasible=self.bounded=0

    def rows(self,path):
        if not path:return self.M0,self.B0
        a=self.A[[i for i,z in path]]
        z=[z for i,z in path]
        M=np.vstack([self.M0,np.c_[a,np.ones(len(a),dtype=int)],np.c_[-a,np.ones(len(a),dtype=int)]])
        B=self.B0+[F(x+1) for x in z]+[F(-x) for x in z]
        return M,B

    def certify(self,M,B,lam,bound):
        # Use exact original integer rows and exact rational RHS, not float b.
        inds=np.where(lam>1e-10)[0]
        Mi=M[inds].tolist()
        D=lcm(self.k,self.upper_den)
        bi=[int(B[i]*D) for i in inds]
        assert all(F(y,D)==B[i] for i,y in zip(inds,bi))
        def verify(l):
            if not l:return None
            den=lcm(*(x.denominator for x in l))
            ints=[int(x*den) for x in l]
            gd=gcd(*ints)
            if not gd:return None
            ints=[x//gd for x in ints]
            if not all(x>0 for x in ints):return None
            cols=[sum(x*row[j] for x,row in zip(ints,Mi)) for j in range(self.d+1)]
            rhs=sum(x*y for x,y in zip(ints,bi))
            # For nonnegative variables, lambda M >= c e_t and
            # lambda B <= c/k proves t <= 1/k; lambda M>=0 and
            # lambda B<0 proves infeasibility.
            ok=(all(x>=0 for x in cols[:-1]) and cols[-1]>0 and rhs*self.k<=cols[-1]*D
                if bound else all(x>=0 for x in cols) and rhs<0)
            return max(ints) if ok else None
        l=[F(float(lam[i])).limit_denominator(1000000) for i in inds]
        v=verify(l)
        if v is None:
            cols=np.array(Mi,dtype=int).T
            target=np.r_[np.zeros(self.d),1 if bound else 0]
            active=np.abs(M.T@lam-target)<1e-8
            rr=cols[active].tolist();bb=target[active].astype(int).tolist()
            if not bound:rr.append([1]*len(inds));bb.append(1)
            l=rational_solve(rr,bb,len(inds))
            v=verify(l)
        assert v is not None, "uncertified LP leaf"
        self.maxmult=max(self.maxmult,v)
        self.leaves+=1
        if bound:self.bounded+=1
        else:self.infeasible+=1

    def step(self):
        path=self.stack.pop()
        self.nodes+=1
        self.maxdepth=max(self.maxdepth,len(path))
        M,B=self.rows(path)
        b=np.array([float(x) for x in B])
        res=linprog(self.obj,A_ub=M,b_ub=b,bounds=(0,None),method='highs')
        if res.status==2:
            # Farkas multiplier; exact check below.
            r=linprog(b,A_ub=-M.T,b_ub=np.zeros(self.d+1),
                      A_eq=np.ones((1,len(b))),b_eq=[1],bounds=(0,None),method='highs')
            assert r.success
            self.certify(M,B,r.x,False)
            return
        assert res.success, res.message
        x,t=res.x[:-1],res.x[-1]
        if t<self.target+1e-9:
            self.certify(M,B,-res.ineqlin.marginals,True)
            return
        vals=np.einsum('ij,j->i',self.A,x)
        dist=np.abs(vals-np.round(vals))
        violating=np.where(dist<t-1e-8)[0]
        assert len(violating), ("unresolved candidate", x,t,dist.min())
        score=dist[violating]+0.08*self.counts[violating]
        i=int(violating[np.argmin(score)])
        assert i not in [j for j,z in path], "floating split inconsistency"
        # This exact interval contains EVERY possible integer floor z,
        # regardless of floating optimization or branch heuristics.
        lo,hi=exact_band(self.A[i],self.k)
        zs=list(range(lo,hi+1))
        assert zs
        zs.sort(key=lambda z:abs(z+0.5-vals[i]),reverse=True)
        for z in zs:self.stack.append(path+((i,z),))
        self.internal+=1

    def run(self,seconds=None):
        start=time.monotonic()
        while self.stack and (seconds is None or time.monotonic()-start<seconds):
            self.step()
        if not self.stack:
            assert self.nodes==self.internal+self.leaves
            assert self.leaves==self.infeasible+self.bounded
            print("EXACT PASS",self.k,"nodes",self.nodes,"leaves",self.leaves,
                  "infeasible",self.infeasible,"bounded",self.bounded,
                  "maxdepth",self.maxdepth,"maxmult",self.maxmult,flush=True)
        else:
            print("progress",self.k,self.nodes,self.leaves,len(self.stack),flush=True)

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("orders",type=int,nargs="*",default=[7,9],choices=[7,9])
    args=parser.parse_args()
    # Analytic C5=1/5. Then C7=1/7 by first exact cover.
    for k in args.orders:
        Cover(k,5 if k==7 else 7).run()
if __name__=="__main__":
    main()
