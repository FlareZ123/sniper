#!/usr/bin/env python3
"""Pair-only lifted-row LP. Solver is only discovery; integer residual is proof.
Build with g++ -O3 -std=c++17 pair_moments_agent45.cpp -o /tmp/pairmom.
Run /tmp/pairmom 9 m9.bin, then this program m9.bin cert9.npz.
"""
import argparse, math, time, hashlib
from fractions import Fraction
import numpy as np
from scipy.sparse import coo_matrix, diags

def load(path):
    with open(path,'rb') as f:
        n,d,m=map(int,np.fromfile(f,'<i4',3)); s=np.fromfile(f,'<i4',m)
        c=np.fromfile(f,'<i4',d+1); off=np.r_[0,np.cumsum(c)]; ch=[]
        for k in range(d+1):
            keys=np.fromfile(f,'<u8',c[k])
            if k<d:
                a=np.fromfile(f,'<i4',c[k]*m).reshape(c[k],m); a+=off[k+1]; ch.append(a)
        o=np.fromfile(f,'<i4',off[-1]); w=np.fromfile(f,'<u8',off[-1]); assert not f.read()
    assert np.all(w>0) and n==d and 2<=n<=10
    return n,d,s,c,off,ch,o,w

def matrix(n,d,s,c,off,ch):
    rows,cols,vals,r=[0],[0],[1],1
    incidence=[(s&(1<<j))!=0 for j in range(n)]
    for k in range(d):
        for i,a in enumerate(ch[k]):
            seen=set()
            for I in incidence:
                z=tuple(sorted(a[I].tolist()))
                if z in seen: continue
                seen.add(z); rows.extend([r]*(len(z)+1)); cols.extend(z); cols.append(int(off[k]+i)); vals.extend([1]*len(z)); vals.append(-1); r+=1
    return coo_matrix((np.array(vals,dtype=np.int64),(np.array(rows,dtype=np.int32),np.array(cols,dtype=np.int32))),shape=(r,int(off[-1]))).tocsr()

def exact(n,d,off,A,o,w,q,den):
    assert den>0 and q.dtype.kind in 'iu' and len(q)==A.shape[0]
    bound=sum(abs(int(a))*max(map(abs,map(int,A.data[A.indptr[j]:A.indptr[j+1]])),default=0) for j,a in enumerate(q))+den*max(map(abs,map(int,o)))
    assert bound<2**63
    residual=den*o.astype(np.int64)-A.T.dot(q.astype(np.int64));low=Fraction(int(q[0]),den);errors=[]
    for k in range(d+1):
        mn=Fraction(0)
        for v,t in zip(residual[off[k]:off[k+1]],w[off[k]:off[k+1]]):
            if v<0 and int(v)*mn.denominator<mn.numerator*int(t):mn=Fraction(int(v),int(t))
        err=mn*n**k/den;low+=err;errors.append(err)
    print('EXACT',low,float(low),'errors',list(map(float,errors)),flush=True)
    return low

def verify(data,A,path):
    n,d,s,c,off,ch,o,w=data
    with np.load(path,allow_pickle=False) as z:
        den=int(z['den']);q=z['q']
        if 'cut_indices' in z:assert len(z['cut_indices'])==0
    return exact(n,d,off,A,o,w,q,den)

def solve(A,b,obj,seconds,method):
    from scipy.optimize._highspy import _core as H
    A=A.tocsc();h=H._Highs()
    for k,v in dict(output_flag=False,solver=method,threads=2,time_limit=float(seconds),dual_feasibility_tolerance=1e-8,primal_feasibility_tolerance=1e-8,run_crossover='off',presolve='off',pdlp_iteration_limit=1000000).items():h.setOptionValue(k,v)
    lp=H.HighsLp();lp.num_col_=A.shape[1];lp.num_row_=A.shape[0];lp.col_cost_=obj;lp.col_lower_=np.zeros(A.shape[1]);lp.col_upper_=np.full(A.shape[1],H.kHighsInf);lp.row_lower_=b;lp.row_upper_=b.copy();lp.a_matrix_.format_=H.MatrixFormat.kColwise;lp.a_matrix_.start_=A.indptr;lp.a_matrix_.index_=A.indices;lp.a_matrix_.value_=A.data
    assert h.passModel(lp)==H.HighsStatus.kOk;h.run();sol=h.getSolution();return np.array(sol.row_dual),h.getModelStatus(),h.getObjectiveValue()

def generate(data,A,path,target,seconds,method):
    n,d,s,c,off,ch,o,w=data
    W=w.astype(float)/(n**np.repeat(np.arange(d+1),c))
    parents=np.minimum.reduceat(A.indices,A.indptr[:-1]);wr=W[parents]
    Ap=diags(wr)@A@diags(1/W);b=np.zeros(A.shape[0]);b[0]=1;den=10**11;start=time.time()
    q,status,opt=solve(Ap,b,o/W,seconds,method)
    print('LP',status,opt,'elapsed',time.time()-start,flush=True)
    qi=np.rint(q*wr*den).astype(np.int64);low=exact(n,d,off,A,o,w,qi,den)
    np.savez_compressed(path,den=den,q=qi,low=float(low))
    assert low>=target and verify(data,A,path)>=target, 'No certificate at target'
    print('PASS',hashlib.sha256(open(path,'rb').read()).hexdigest(),flush=True)

def main():
    p=argparse.ArgumentParser();p.add_argument('moments');p.add_argument('certificate');p.add_argument('--verify',action='store_true');p.add_argument('--target',type=Fraction,default=Fraction(1,6));p.add_argument('--seconds',type=int,default=90);p.add_argument('--method',choices=['pdlp','ipm'],default='pdlp');a=p.parse_args()
    data=load(a.moments);n,d,s,c,off,ch,o,w=data;A=matrix(n,d,s,c,off,ch)
    print('orbits',c.tolist(),'rows',A.shape[0],'nnz',A.nnz,flush=True)
    if a.verify:assert verify(data,A,a.certificate)>=a.target;print('PASS')
    else:generate(data,A,a.certificate,a.target,a.seconds,a.method)
if __name__=='__main__':main()
