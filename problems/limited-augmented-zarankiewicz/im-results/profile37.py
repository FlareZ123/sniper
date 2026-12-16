#!/usr/bin/env python3
"""Independent exact-rational upper certificates for fixed-width strict z_L.
LP discovery uses SciPy/HiGHS, but every reported bound is an exact dual
inequality over the integer constraint matrix, and every integer leaf is
certified either by such a bound or by an exact phase-I contradiction.
No claim is based on floating-point solver status alone.
"""
from itertools import combinations, permutations, product
from fractions import Fraction
from math import lcm, floor
from pathlib import Path
import argparse, json, os, sys, time
from collections import defaultdict
from concurrent.futures import ProcessPoolExecutor
os.environ.setdefault('OPENBLAS_NUM_THREADS','1')
os.environ.setdefault('OMP_NUM_THREADS','1')
import numpy as np
from scipy.sparse import coo_matrix, csc_matrix, vstack, hstack
from scipy.optimize import linprog

class Geometry:
    def __init__(self,n):
        self.n=n; self.ss=tuple(range(1,1<<n)); self.cols={s:tuple(j for j in range(n) if s>>j&1) for s in self.ss}
        self.P=tuple(sum(1<<j for j in p) for p in combinations(range(n),2))
        self.T=tuple(sum(1<<j for j in t) for t in combinations(range(n),3))
        self.Ti={t:i for i,t in enumerate(self.T)}
        self.trips={s:tuple(i for i,t in enumerate(self.T) if s&t==t) for s in self.ss}
        self.perm=[]
        for p in permutations(range(n)):
            self.perm.append(tuple(self.Ti[sum(1<<p[j] for j in self.cols[t])] for t in self.T))
    def orbits(self,binary):
        base=2 if binary else 3; k=len(self.T); cap=base**k; flags=bytearray(cap); out=[]
        powb=[base**i for i in range(k)]
        perm=[[powb[j] for j in p] for p in self.perm]
        for a in range(cap):
            if flags[a]:continue
            v=a; dig=[]
            for i in range(k):dig.append(v%base);v//=base
            out.append(tuple((2 if d else 3) if binary else d for d in dig))
            active=[(i,d) for i,d in enumerate(dig) if d]
            for p in perm:flags[sum(p[i]*d for i,d in active)]=1
        assert all(flags)
        assert len(out)==(2136 if binary else 792),(self.n,len(out))
        return out
    def model(self,status):
        n=self.n; S=[s for s in self.ss if all(status[i]!=0 for i in self.trips[s])]
        ep=[(s,j) for s in S if s.bit_count()>=2 for j in self.cols[s]]
        epi={p:i for i,p in enumerate(ep)}; npair=len(self.P)
        tri=[i for i,v in enumerate(status) if v in (1,3)]; ti={i:j for j,i in enumerate(tri)}
        neq=len(ep)+npair; nu=len(tri)
        E=[]; U=[]; N=[]; typ=[]; rows=[]; obj=[]
        # E includes endpoint conservation and exact saturated double base counts.
        for s in S:
            for b in self.ss:
                if b.bit_count()>2 or b&s!=b:continue
                ee={epi[s,j]:-1 for j in self.cols[s] if not b>>j&1}
                if b.bit_count()==2:ee[len(ep)+self.P.index(b)]=1
                uu={ti[i]:1 for i in self.trips[s] if i in ti}
                E.append(ee);U.append(uu);N.append(('row',b,s));typ.append(0);rows.append(1)
        for k,(s,j) in enumerate(ep):
            for t,q in ep[k+1:]:
                if s==t:
                    # Only horizontal pair in one row possible (distinct columns).
                    if s.bit_count()<3:continue
                    if any(status[self.Ti[(1<<j)|(1<<q)|(1<<l)]] not in (1,3) for l in self.cols[s] if l not in (j,q)):continue
                elif j==q:
                    # Base row covering the shared pair of columns is a distinct third row.
                    if s&t != 1<<j:continue
                else:
                    if s>>q&1 and t>>j&1:continue
                    ok=True
                    for l in range(n):
                        if l in (j,q) or not (s&t)>>l&1:continue
                        v=(1<<j)|(1<<q)|(1<<l); z=status[self.Ti[v]]
                        # Triple count can be at most one if one endpoint row contains it, else zero.
                        if z!=3 and z>int(v&s==v or v&t==v):ok=False;break
                    if not ok:continue
                E.append({epi[s,j]:1,epi[t,q]:1});U.append({});N.append(('pair',s,j,t,q));typ.append(1);rows.append(0)
        def mat(L,nd):
            a=[];b=[];c=[]
            for j,d in enumerate(L):
                for i,v in d.items():a.append(i);b.append(j);c.append(v)
            return coo_matrix((c,(a,b)),shape=(nd,len(L)),dtype=np.int64).tocsc()
        A=mat(E,neq);B=mat(U,nu);be=[0]*len(ep)+[1]*npair;bu=[1]*nu
        return A,B,be,bu,np.array(typ,dtype=np.int64),np.array(rows,dtype=np.int64),N

def dual_check(M,c,rhs,ys,inequality_start):
    """Use exact integer coefficients and common denominator; no float dot products."""
    # Retry denominator caps only on failure; a non-exact certificate never passes.
    for cap in (10000,1000000,100000000):
        q=[Fraction(float(-y)).limit_denominator(cap) for y in ys]
        if any(v<0 for v in q[inequality_start:]):continue
        D=lcm(*(x.denominator for x in q));u=[x.numerator*(D//x.denominator) for x in q]
        if all(sum(u[int(i)]*int(a) for i,a in zip(M.indices[M.indptr[j]:M.indptr[j+1]], M.data[M.indptr[j]:M.indptr[j+1]])) >= int(cj)*D for j,cj in enumerate(c)):
            return Fraction(sum(v*int(b) for v,b in zip(u,rhs)),D),[str(x) for x in q]
    raise RuntimeError('No valid rational dual recovered')

def solve(A,B,be,bu,c,need_infeas=False):
    M=vstack([A,B],format='csc');rhs=be+bu
    r=linprog(-c,A_eq=A,b_eq=be,A_ub=B if bu else None,b_ub=bu if bu else None,bounds=(0,None),method='highs')
    if r.status==2 and need_infeas:
        # Phase I: all equalities are converted to inequalities, and a common nonnegative slack is subtracted.
        C=vstack([A,-A,B],format='csc');rd=be+[-b for b in be]+bu
        C=hstack([C,csc_matrix(-np.ones((len(rd),1),dtype=np.int64))],format='csc')
        cc=np.array([0]*len(c)+[-1],dtype=np.int64)
        s=linprog(-cc,A_ub=C,b_ub=rd,bounds=(0,None),method='highs')
        assert s.success,s.message
        bd,cert=dual_check(C,cc,rd,s.ineqlin.marginals,0)
        assert bd<0,(bd,s.fun)
        return None,cert,None
    assert r.success,r.message
    yy=list(r.eqlin.marginals)+(list(r.ineqlin.marginals) if bu else [])
    bd,cert=dual_check(M,c,rhs,yy,len(be))
    return bd,cert,r.x

G=None

def init(n):
    global G;G=Geometry(n)

def intercept(status):
    A,B,be,bu,p,r,N=G.model(status)
    c=(8*p-9*r) if G.n==5 else (2*p-3*r)
    bd,ce,x=solve(A,B,be,bu,c)
    return status,str(bd),ce

def fixed_branch(task):
    status,m,target=task
    A,B,be,bu,p,r,N=G.model(status)
    # add total row count equality
    A=vstack([A,csc_matrix(r.reshape(1,-1))],format='csc');be=be+[m]
    # add exact target inequality to phase I; use maximum F as prune objective
    B=vstack([B,csc_matrix((-p).reshape(1,-1))],format='csc');bu=bu+[-target]
    trace=[]; nodes=0
    def rec(B,bu,depth):
        nonlocal nodes
        nodes+=1
        bd,ce,x=solve(A,B,be,bu,p,True)
        if bd is None:
            trace.append(['leaf','infeasible',ce]);return
        if bd<target:
            trace.append(['leaf',str(bd),ce]);return
        frac=[(i,w) for i,w in enumerate(x) if abs(w-round(w))>1e-7]
        if not frac:raise RuntimeError(('integral relaxed target',G.n,m,target,status,[(N[i],round(w)) for i,w in enumerate(x) if w>1e-7]))
        i,w=max(frac,key=lambda t:(N[t[0]][0]=='row',min(t[1]%1,1-t[1]%1)));k=floor(w)
        trace.append(['split',i,k])
        a=csc_matrix(([1],([0],[i])),shape=(1,len(p)),dtype=np.int64)
        rec(vstack([B,a],format='csc'),bu+[k],depth+1)
        rec(vstack([B,-a],format='csc'),bu+[-k-1],depth+1)
    rec(B,bu,0)
    return status,m,target,nodes,trace

def work(n,workers,out):
    init(n)
    t0=time.time();st=G.orbits(n==6);print('orbits',n,len(st),'seconds',time.time()-t0,flush=True)
    with ProcessPoolExecutor(max_workers=workers,initializer=init,initargs=(n,)) as pool:
        results=[]
        with open(out+'-intercept.jsonl','w') as f:
            for k,v in enumerate(pool.map(intercept,st,chunksize=1)):
                results.append(v);f.write(json.dumps(v,separators=(',',':'))+'\n')
                if k%100==0:print('intercept',n,k,'best',max(Fraction(x[1]) for x in results),'seconds',int(time.time()-t0),flush=True)
        if n==6:
            bad=[v for v in results if Fraction(v[1])>=-15]
            print('non-strict binary',[(v[0],v[1]) for v in bad],flush=True)
            ref=[]
            for s,bd,_ in bad:
                idx=[i for i,v in enumerate(s) if v==3]
                for vals in product((0,1),repeat=len(idx)):
                    t=list(s)
                    for i,v in zip(idx,vals):t[i]=v
                    ref.append(tuple(t))
            assert len(ref)==512,len(ref)
            results=[v for v in results if Fraction(v[1])<-15]
            with open(out+'-refined.jsonl','w') as f:
                for k,v in enumerate(pool.map(intercept,ref,chunksize=1)):
                    results.append(v);f.write(json.dumps(v,separators=(',',':'))+'\n')
                    if k%50==0:print('refined',k,'best',max(Fraction(x[1]) for x in results),'seconds',int(time.time()-t0),flush=True)
        mx=max(Fraction(x[1]) for x in results);print('universal bound',n,mx,flush=True)
        assert mx<=(-38 if n==5 else -15)
        m,target=(23,21) if n==5 else (19,21);threshold=(8*target-9*m) if n==5 else (2*target-3*m)
        cand=[v[0] for v in results if Fraction(v[1])>=threshold]
        # Exact ternary column permutation orbit reduction for equality/near equality.
        def canon(s):return min(tuple(s[i] for i in p) for p in G.perm)
        cand=sorted(set(canon(s) for s in cand))
        print('exception states',n,m,target,len(cand),flush=True)
        with open(out+'-exception.jsonl','w') as f:
            for v in pool.map(fixed_branch,[(s,m,target) for s in cand],chunksize=1):
                f.write(json.dumps(v,separators=(',',':'))+'\n');print('exception done',v[:4],flush=True)
        print('PASS',n,'bound',mx,'exception',m,'seconds',int(time.time()-t0),flush=True)

def main():
    p=argparse.ArgumentParser();p.add_argument('n',type=int,choices=(5,6));p.add_argument('--workers',type=int,default=3);p.add_argument('--out',default=None);a=p.parse_args();assert __debug__;work(a.n,a.workers,a.out or f'profile{a.n}')
if __name__=='__main__':main()
