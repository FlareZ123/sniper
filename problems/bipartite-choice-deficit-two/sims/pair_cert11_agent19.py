#!/usr/bin/env python3
"""Agent19: exact lifted-row dual residual verifier for the 11-row pair-support system."""
import argparse, math, time, hashlib, gc
from fractions import Fraction
import numpy as np
from scipy.sparse import csr_matrix, csc_matrix, vstack

def load(path):
    with open(path,'rb') as f:
        n,d,m=map(int,np.fromfile(f,'<i4',3)); s=np.fromfile(f,'<i4',m)
        c=np.fromfile(f,'<i4',d+1); off=np.r_[0,np.cumsum(c)]
        o=np.fromfile(f,'<i4',off[-1]); w=np.fromfile(f,'<u8',off[-1]); rows,nnz=map(int,np.fromfile(f,'<i4',2))
        ptr=np.fromfile(f,'<i4',rows+1); ix=np.fromfile(f,'<i4',nnz); vals=np.fromfile(f,'<i1',nnz)
        assert not f.read() and ptr[-1]==nnz and np.all(w>0) and n==d and 2<=n<=11
    A=csr_matrix((vals,ix,ptr),shape=(rows,int(off[-1])))
    return n,d,s,c,off,o,w,A

def exact(data,q,den):
    n,d,s,c,off,o,w,A=data
    assert den>0 and q.dtype.kind in 'iu' and len(q)==A.shape[0]
    # Columnwise absolute-sum bound, so every intermediate int64 accumulation is safe.
    aa=A.copy();aa.data=np.abs(aa.data);colsum=int(aa.sum(axis=0,dtype=np.int64).max());del aa
    bound=colsum*max(abs(int(q.min())),abs(int(q.max())))+den*int(o.max())
    assert bound<2**63, ('int64 overflow bound',bound)
    R=den*o.astype(np.int64)-A.T.dot(q.astype(np.int64))
    low=Fraction(int(q[0]),den);errors=[]
    # Each degree's weighted moment sum is exactly 1, so use the full minimum.
    for k in range(d+1):
        mn=None
        for v,t in zip(R[off[k]:off[k+1]],w[off[k]:off[k+1]]):
            v=int(v);t=int(t)
            if mn is None or v*mn.denominator<mn.numerator*t:mn=Fraction(v,t)
        err=mn*n**k/den;low+=err;errors.append(err)
    print('EXACT',low,float(low),'corrections',list(map(float,errors)),flush=True)
    return low

def verify(data,path,target):
    with np.load(path,allow_pickle=False) as z:
        den=int(z['den']);q=z['q']
    low=exact(data,q,den)
    print('PASS' if low>=target else 'BELOW TARGET',target,flush=True)
    return low

def solve(data,path,target,seconds,method,den,normalize,threads):
    from scipy.optimize._highspy import _core as H
    n,d,s,c,off,o,w,A=data
    # Normalized coordinates z_M = w_M*y_M/n^degree.
    W=w.astype(float)/(n**np.repeat(np.arange(d+1),c))
    wr=W[A.indices[A.indptr[:-1]]]
    # Each parent is the first (smallest column) in its row.
    Av=A.data.astype(float)
    for start in range(0,len(wr),100000):
        end=min(start+100000,len(wr));lo=A.indptr[start];hi=A.indptr[end]
        Av[lo:hi]*=np.repeat(wr[start:end],np.diff(A.indptr[start:end+1]))/W[A.indices[lo:hi]]
    Ap=csr_matrix((Av,A.indices,A.indptr),shape=A.shape)
    b=np.zeros(A.shape[0]);b[0]=1
    if normalize:
        # Redundant exact degree normalizations (useful for convergence only).
        An=csr_matrix((np.ones(int(off[-1])),np.arange(off[-1],dtype=np.int32),off.astype(np.int32)),shape=(d+1,int(off[-1])))
        Ap=vstack([Ap,An],format='csr');b=np.r_[b,np.ones(d+1)];del An
    Ac=Ap.tocsc();del Ap,Av;gc.collect()
    print('scaled matrix',Ac.shape,Ac.nnz,flush=True)
    h=H._Highs()
    for k,v in dict(output_flag=True,solver=method,threads=threads,time_limit=float(seconds),dual_feasibility_tolerance=1e-8,primal_feasibility_tolerance=1e-8,run_crossover='off',presolve='off',pdlp_iteration_limit=100000000).items():
        assert h.setOptionValue(k,v)==H.HighsStatus.kOk,(k,v)
    lp=H.HighsLp();lp.num_col_=Ac.shape[1];lp.num_row_=Ac.shape[0];lp.col_cost_=o/W;lp.col_lower_=np.zeros(Ac.shape[1]);lp.col_upper_=np.full(Ac.shape[1],H.kHighsInf);lp.row_lower_=b;lp.row_upper_=b.copy();lp.a_matrix_.format_=H.MatrixFormat.kColwise;lp.a_matrix_.start_=Ac.indptr;lp.a_matrix_.index_=Ac.indices;lp.a_matrix_.value_=Ac.data
    assert h.passModel(lp)==H.HighsStatus.kOk
    del lp,Ac,b;gc.collect()
    t=time.time();h.run();sol=h.getSolution();status=h.getModelStatus();opt=h.getObjectiveValue();q=np.array(sol.row_dual[:len(wr)]);del sol,h;gc.collect()
    print('LP',status,opt,'elapsed',time.time()-t,flush=True)
    qi=np.rint(q*wr*den).astype(np.int64)
    np.savez_compressed(path,den=np.int64(den),q=qi)
    low=verify(data,path,target)
    print('SHA256',hashlib.sha256(open(path,'rb').read()).hexdigest(),flush=True)
    return low

def main():
    p=argparse.ArgumentParser();p.add_argument('moments');p.add_argument('certificate');p.add_argument('--verify',action='store_true');p.add_argument('--target',type=Fraction,default=Fraction(101,1000));p.add_argument('--seconds',type=int,default=300);p.add_argument('--method',choices=['pdlp','ipm'],default='pdlp');p.add_argument('--den',type=int,default=10**11);p.add_argument('--normalize',action='store_true');p.add_argument('--threads',type=int,default=4);a=p.parse_args()
    data=load(a.moments);n,d,s,c,off,o,w,A=data
    print('orbits',c.tolist(),'total',off[-1],'rows',A.shape[0],'nnz',A.nnz,flush=True)
    if a.verify:low=verify(data,a.certificate,a.target)
    else:low=solve(data,a.certificate,a.target,a.seconds,a.method,a.den,a.normalize,a.threads)
    assert low>=a.target,'No exact certificate at target'
if __name__=='__main__':main()
