#!/usr/bin/env python3
"""Independent rational-certificate audit of strict limited augmented Zarankiewicz Q2.
The model is constructed from set intersections; SciPy proposes duals only.
All reported upper bounds are validated using Python arbitrary-precision integers.
Every integer branch leaf is certified via exact dual or exact phase-I bound.
Run without -O: python zl59.py 5; python zl59.py 6.
"""
import os
os.environ['OPENBLAS_NUM_THREADS']='1'
os.environ['OMP_NUM_THREADS']='1'
from itertools import combinations, permutations, product
from fractions import Fraction
from math import lcm, floor
from collections import Counter
from concurrent.futures import ProcessPoolExecutor
from scipy.sparse import csc_matrix, coo_matrix, vstack, hstack
from scipy.optimize import linprog
import numpy as np
import sys,time

class Width:
    def __init__(self,n):
        self.n=n
        self.cols=tuple(range(n))
        self.subs=[frozenset(c) for k in range(1,n+1) for c in combinations(self.cols,k)]
        self.triples=[s for s in self.subs if len(s)==3]
        self.doubles=[s for s in self.subs if len(s)==2]
        self.triidx={t:i for i,t in enumerate(self.triples)}
        self.intr={s:tuple(i for i,t in enumerate(self.triples) if t<=s) for s in self.subs}
        self.action=[tuple(self.triidx[frozenset(p[j] for j in t)] for t in self.triples) for p in permutations(self.cols)]
    def representatives(self,radix):
        # Every labeled string is scanned; a permutation orbit can be marked
        # only by actual images of its representative. The number of distinct
        # visited codes and the final full bitmap independently ensure coverage.
        powers=[radix**j for j in range(len(self.triples))]
        L=radix**len(powers)
        seen=bytearray(L);reps=[]
        for k in range(L):
            if seen[k]: continue
            digits=tuple(k//q%radix for q in powers)
            reps.append(tuple((2 if d else 3) if radix==2 else d for d in digits))
            nz=[(i,d) for i,d in enumerate(digits) if d]
            for p in self.action:
                seen[sum(powers[p[i]]*d for i,d in nz)]=1
        assert sum(seen)==L
        return reps
    def canon(self,status):
        return min(tuple(status[i] for i in p) for p in self.action)
    def make(self,status):
        legal=[s for s in self.subs if all(status[i]!=0 for i in self.intr[s])]
        ports=[(s,j) for s in legal if len(s)>1 for j in sorted(s)]
        pid={p:i for i,p in enumerate(ports)}
        did={b:len(ports)+i for i,b in enumerate(self.doubles)}
        limited=[i for i,z in enumerate(status) if z in (1,3)]
        tid={i:len(ports)+len(self.doubles)+k for k,i in enumerate(limited)}
        ne=len(ports)+len(self.doubles)
        rhs=[0]*len(ports)+[1]*(len(self.doubles)+len(limited))
        columns=[];kind=[]
        for s in legal:
            for b in self.subs:
                if len(b)>2 or not b<=s: continue
                col=[(pid[s,j],-1) for j in sorted(s-b)]
                if len(b)==2:col.append((did[b],1))
                col.extend((tid[i],1) for i in self.intr[s] if i in tid)
                columns.append(col);kind.append(0)
        def permitted(s,j,t,q):
            if s==t:
                if j==q or len(s)<3:return False
                return all(status[self.triidx[frozenset((j,q,l))]] in (1,3) for l in s-{j,q})
            if j==q:return s&t=={j}
            if q in s and j in t:return False
            for l in (s&t)-{j,q}:
                H=frozenset((j,q,l));z=status[self.triidx[H]]
                if z!=3 and z>int(H<=s or H<=t):return False
            return True
        for (s,j),(t,q) in combinations(ports,2):
            if permitted(s,j,t,q):
                columns.append([(pid[s,j],1),(pid[t,q],1)]);kind.append(1)
        rr=[];cc=[];vv=[]
        for j,c in enumerate(columns):
            for i,v in c:rr.append(i);cc.append(j);vv.append(v)
        M=coo_matrix((vv,(rr,cc)),shape=(len(rhs),len(columns)),dtype=np.int64).tocsc()
        p=np.array(kind,dtype=np.int64);r=1-p
        return M[:ne,:].tocsc(),M[ne:,:].tocsc(),rhs[:ne],rhs[ne:],p,r

def cert(M,b,c,y,ne):
    # LP signs are for minimization of -c. Reconstruction is never trusted.
    for cap in (1000,100000,10000000):
        q=[Fraction(-float(x)).limit_denominator(cap) for x in y]
        if len(q)!=len(b) or any(t<0 for t in q[ne:]):continue
        D=lcm(*(x.denominator for x in q));u=[int(x*D) for x in q]
        ok=True
        for j,v in enumerate(c):
            lo,hi=M.indptr[j:j+2]
            z=sum(u[int(i)]*int(a) for i,a in zip(M.indices[lo:hi],M.data[lo:hi]))
            if z<D*int(v):ok=False;break
        if ok:return Fraction(sum(x*int(z) for x,z in zip(u,b)),D)
    raise AssertionError('no exact dual')

def lp(A,U,b,d,c,phase=False):
    out=linprog(-c,A_eq=A,b_eq=b,A_ub=U if d else None,b_ub=d if d else None,bounds=(0,None),method='highs')
    if out.success:
        M=vstack([A,U],format='csc')
        return cert(M,b+d,c,list(out.eqlin.marginals)+list(out.ineqlin.marginals),len(b)),out.x
    assert phase and out.status==2,(out.status,out.message)
    # Add a common nonnegative violation variable t. Any feasible original
    # solution extends with t=0, so a certified upper bound on -t <0 refutes it.
    M=vstack([A,-A,U],format='csc');bb=b+[-x for x in b]+d
    M=hstack([M,csc_matrix(-np.ones((len(bb),1),dtype=np.int64))],format='csc')
    obj=np.array([0]*len(c)+[-1],dtype=np.int64)
    o=linprog(-obj,A_ub=M,b_ub=bb,bounds=(0,None),method='highs')
    assert o.success
    assert cert(M,bb,obj,o.ineqlin.marginals,0)<0
    return None,None

W=None

def init(n):
    global W;W=Width(n)

def upper(status):
    A,U,b,d,p,r=W.make(status)
    c=8*p-9*r if W.n==5 else 2*p-3*r
    bd,_=lp(A,U,b,d,c)
    return status,bd

def fixed(task):
    status,m,target=task
    A,U,b,d,p,r=W.make(status)
    A=vstack([A,csc_matrix(r.reshape(1,-1))],format='csc');b=b+[m]
    U=vstack([U,csc_matrix((-p).reshape(1,-1))],format='csc');d=d+[-target]
    nodes=0;leaves=0
    stack=[(U,d)]
    while stack:
        U,d=stack.pop();nodes+=1
        bd,x=lp(A,U,b,d,p,True)
        if bd is None or bd<target:leaves+=1;continue
        frac=[(min(v%1,1-v%1),i,v) for i,v in enumerate(x) if abs(v-round(v))>1e-7]
        if not frac:raise AssertionError(('integral relaxed target',status,m,target,bd))
        # Favor row counts, then most fractional; arbitrary branching is sound.
        _,j,v=max(frac,key=lambda z:(int(r[z[1]]),z[0]));k=floor(v)
        row=csc_matrix(([1],([0],[j])),shape=(1,len(p)),dtype=np.int64)
        stack.append((vstack([U,-row],format='csc'),d+[-k-1]))
        stack.append((vstack([U,row],format='csc'),d+[k]))
    assert nodes==2*leaves-1
    return nodes,leaves

def run(n):
    t=time.time();init(n);rep=W.representatives(3 if n==5 else 2)
    print('profiles',n,len(rep),'elapsed',round(time.time()-t,1),flush=True)
    with ProcessPoolExecutor(max_workers=4,initializer=init,initargs=(n,)) as pool:
        results=[]
        for i,v in enumerate(pool.map(upper,rep,chunksize=4)):
            results.append(v)
            if (i+1)%200==0:print('intercept',n,i+1,'elapsed',round(time.time()-t,1),flush=True)
        if n==6:
            near=[(s,b) for s,b in results if b>=-15]
            print('non-strict bounds',sorted(str(b) for _,b in near),flush=True)
            refinements=[]
            for s,_ in near:
                ix=[i for i,z in enumerate(s) if z==3]
                for bits in product((0,1),repeat=len(ix)):
                    p=list(s)
                    for i,b in zip(ix,bits):p[i]=b
                    refinements.append(tuple(p))
            print('refinements',len(refinements),flush=True)
            results=[v for v in results if v[1]<-15]+list(pool.map(upper,refinements,chunksize=4))
        bound=max(b for s,b in results)
        assert bound<=(-38 if n==5 else -15)
        print('exact intercept',n,bound,flush=True)
        m,target=(23,21) if n==5 else (19,21)
        cut=(8*target-9*m) if n==5 else 2*target-3*m
        candidates=sorted({W.canon(s) for s,b in results if b>=cut})
        print('exception profiles',n,len(candidates),flush=True)
        counts=list(pool.map(fixed,[(s,m,target) for s in candidates],chunksize=1))
        print('PASS',n,'nodes',sum(c[0] for c in counts),'leaves',sum(c[1] for c in counts),'counts',counts,'elapsed',round(time.time()-t,1),flush=True)
if __name__=='__main__':
    assert __debug__
    run(int(sys.argv[1]))
