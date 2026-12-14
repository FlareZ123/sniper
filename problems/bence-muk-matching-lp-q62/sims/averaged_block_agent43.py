#!/usr/bin/env python3
"""Averaged shifted three-matching LP, exact checked upper certificates.
Requires Python 3, numpy==2.3.5, scipy==1.17.0 for discovery; the bound
checker uses Python integers. No solver status is a proof.
"""
import argparse
from itertools import accumulate
from math import comb, prod
from pathlib import Path
import subprocess
import numpy as np
from scipy.sparse import coo_matrix, vstack
from scipy.optimize import linprog
from scipy.optimize._highspy._core import _Highs, HighsLp, MatrixFormat

def model(r, k=3, singles=2, block=2):
    n = 3*r+1
    L = [1]*singles+[block]*((n-singles)//block)+[1]*((n-singles)%block)
    m=len(L); ends=list(accumulate([0]+L))
    def gen(j,left,a):
        if j==m:
            if left==0: yield a
            return
        for b in range(min(left,L[j])+1):
            if left-b<=n-ends[j+1]: yield from gen(j+1,left-b,a+(b,))
    def allowed(a):
        p=0
        for j,b in enumerate(a):
            if 3*(p+b)>ends[j]+b:return True
            p+=b
        return False
    S=[]; T=[]
    for a in gen(0,r,()):
        if allowed(a): (S if a[0]+a[1] else T).append(a)
    A=S+T; N=len(A); s=len(S); ids={a:i for i,a in enumerate(A)}
    W=np.array([prod(comb(l,b) for l,b in zip(L,a)) for a in A],dtype=np.int64)
    assert W[:s].sum()==comb(n,r)-comb(n-2,r)
    rows=[];cols=[];vals=[];rhs=[]
    def row(terms,b):
        i=len(rhs);rhs.append(b)
        for j,c in terms:rows.append(i);cols.append(j);vals.append(c)
    for i,a in enumerate(A):
        for j in range(m-1):
            if a[j]<L[j] and a[j+1]>0:
                b=a[:j]+(a[j]+1,a[j+1]-1)+a[j+2:]
                assert all(x<=y for x,y in zip(accumulate(a),accumulate(b)))
                row([(i,1),(ids[b],-1)],0)
    for i,a in enumerate(A):
        cap=np.array(ends)-2*np.cumsum([0]+list(a));cap[:-1]-=a
        cap=np.minimum.accumulate(cap[::-1])[::-1]
        if min(cap)<0 or cap[-1]<r:continue
        b=[];p=0
        for j,l in enumerate(L,1):
            q=min(p+l,cap[j],r);b.append(q-p);p=q
        j=ids.get(tuple(b))
        if j is not None and (i<s)!=(j<s):
            slack=0
            for l,v,w in zip(L,a,b):
                assert slack>=v
                slack+=l-2*v-w
                assert slack>=0
            row([(i,1),(j,1)],1)
    for i,a in enumerate(T,s):
        U=tuple(j for j in range(2,m) for _ in range(L[j]-a[j]));assert len(U)==2*r-1
        U=U[:-1];rng=np.random.default_rng(i)
        choices=[tuple(range(0,2*r-2,2)),tuple(range(r-1))]
        for _ in range(k):choices.append(tuple(sorted(rng.choice(2*r-2,r-1,replace=False))))
        for p in sorted(set(choices)):
            q=tuple(x for x in range(2*r-2) if x not in p)
            b=[0]*m;c=[0]*m;b[0]=1;c[1]=1
            for j in p:b[U[j]]+=1
            for j in q:c[U[j]]+=1
            assert all(x+y+z<=l for x,y,z,l in zip(a,b,c,L))
            row([(i,1),(ids[tuple(b)],1),(ids[tuple(c)],1)],2)
            b[0]=0;b[1]=1;c[0]=1;c[1]=0
            assert all(x+y+z<=l for x,y,z,l in zip(a,b,c,L))
            row([(i,1),(ids[tuple(b)],1),(ids[tuple(c)],1)],2)
    M=coo_matrix((np.array(vals,dtype=np.int64),(rows,cols)),shape=(len(rhs),N)).tocsr()
    return L,A,W,s,M,np.array(rhs,dtype=np.int64)

def exact_bound(M,b,W,y,D,s):
    """Integer arithmetic only: nonnegative row weights, then add box weights."""
    assert D>0 and len(y)==M.shape[0] and len(W)==M.shape[1]
    c=[0]*len(W);cost=0;used=0
    for i,w in enumerate(y):
        w=int(w);assert w>=0
        if not w:continue
        used+=1;cost+=w*int(b[i])
        for k in range(M.indptr[i],M.indptr[i+1]):
            c[int(M.indices[k])]+=w*int(M.data[k])
    u=[max(D*int(w)-v,0) for w,v in zip(W,c)]
    cost+=sum(u);target=D*sum(map(int,W[:s]))
    assert cost>=target
    print('EXACT',cost,'/',D,'target',target//D,'integer bound',cost//D,'used rows',used,flush=True)
    return cost,cost==target

def dual_feasible(M,b,W,s,margin=.001,normalize=False,cost_one=True,limit=240):
    star=np.arange(len(W))<s;tight=np.flatnonzero(b-M@star.astype(np.int64)==0)
    B0=M[tight].tocsr();scale=np.maximum(1,np.asarray(abs(B0).max(axis=1).toarray()).ravel()) if normalize else np.ones(len(tight))
    B=B0.multiply(1/scale[:,None]).T.tocsc();N=len(W)
    lo=np.full(N,-np.inf);hi=np.full(N,np.inf);lo[s:]=(1+margin)*W[s:];hi[:s]=(1-margin)*W[:s]
    h=_Highs();h.setOptionValue('solver','ipm');h.setOptionValue('run_crossover','off');h.setOptionValue('presolve','off');h.setOptionValue('time_limit',float(limit));h.setOptionValue('threads',1)
    lp=HighsLp();lp.num_col_=B.shape[1];lp.num_row_=N;lp.col_cost_=np.ones(B.shape[1]) if cost_one else np.zeros(B.shape[1]);lp.col_lower_=np.zeros(B.shape[1]);lp.col_upper_=np.full(B.shape[1],np.inf);lp.row_lower_=lo;lp.row_upper_=hi
    lp.a_matrix_.num_col_=B.shape[1];lp.a_matrix_.num_row_=N;lp.a_matrix_.format_=MatrixFormat.kColwise;lp.a_matrix_.start_=B.indptr;lp.a_matrix_.index_=B.indices;lp.a_matrix_.value_=B.data
    h.passModel(lp);h.run();sol=h.getSolution()
    if not sol.value_valid:return None
    y0=np.zeros(len(b));y0[tight]=np.maximum(np.array(sol.col_value),0)/scale
    for D in (100,1000,10000,100000,1000000,10000000,100000000):
        y=np.rint(y0*D).astype(np.int64);cost,ok=exact_bound(M,b,W,y,D,s)
        if ok:return D,y
    return None

def write_sep_input(path,r,L,A,W,s,x,top=None):
    with open(path,'w') as f:
        print(r,len(L),len(A),s,*([top] if top is not None else []),file=f);print(*L,file=f)
        for a,v in zip(A,x):print(*a,repr(float(v)),file=f)

def add_triples(M,b,L,A,s,r,x,exe,top=4):
    import tempfile
    with tempfile.TemporaryDirectory() as d:
        p=Path(d)/'input';q=Path(d)/'output';write_sep_input(p,r,L,A,None,s,x,top)
        with p.open() as f,q.open('w') as g:subprocess.run([str(exe)],stdin=f,stdout=g,check=True)
        rows=[tuple(map(int,z.split())) for z in q.read_text().splitlines()]
    if not rows:return M,b
    for i,j,k in rows:
        assert i>=s and j<s and k<s and all(u+v+w<=l for u,v,w,l in zip(A[i],A[j],A[k],L))
    z=np.array(rows,dtype=np.int32);R=coo_matrix((np.ones(z.size,dtype=np.int64),(np.repeat(np.arange(len(z)),3),z.ravel())),shape=(len(z),len(A))).tocsr()
    return vstack([M,R],format='csr'),np.concatenate([b,np.full(len(z),2,dtype=np.int64)])

def primal(M,b,W,limit=240,presolve=True):
    if presolve:
        # SciPy forwards threads to HiGHS; match both direct _Highs calls.
        # Otherwise its process-global scheduler may reject the later solve.
        res=linprog(-W.astype(float),A_ub=M,b_ub=b,bounds=(0,1),method='highs-ipm',options={'time_limit':limit,'disp':True,'threads':1})
        if not res.success:raise RuntimeError(res.message)
        return res.x,np.maximum(-res.ineqlin.marginals,0)
    N=len(W);C=M.astype(float).tocsc();h=_Highs();h.setOptionValue('solver','ipm');h.setOptionValue('run_crossover','off');h.setOptionValue('presolve','off');h.setOptionValue('time_limit',float(limit));h.setOptionValue('threads',1)
    lp=HighsLp();lp.num_col_=N;lp.num_row_=M.shape[0];lp.col_cost_=-W.astype(float);lp.col_lower_=np.zeros(N);lp.col_upper_=np.ones(N);lp.row_lower_=np.full(M.shape[0],-np.inf);lp.row_upper_=b.astype(float);lp.a_matrix_.num_col_=N;lp.a_matrix_.num_row_=M.shape[0];lp.a_matrix_.format_=MatrixFormat.kColwise;lp.a_matrix_.start_=C.indptr;lp.a_matrix_.index_=C.indices;lp.a_matrix_.value_=C.data
    h.passModel(lp);h.run();sol=h.getSolution()
    if not sol.value_valid:raise RuntimeError('No candidate solution')
    return np.array(sol.col_value),np.maximum(-np.array(sol.row_dual),0)

def main():
    ap=argparse.ArgumentParser();ap.add_argument('r',type=int);ap.add_argument('--k',type=int,default=3);ap.add_argument('--singles',type=int,default=2);ap.add_argument('--block',type=int,default=2);ap.add_argument('--dual',action='store_true');ap.add_argument('--margin',type=float,default=.001);ap.add_argument('--cuts',type=int,default=0);ap.add_argument('--separate',type=Path);ap.add_argument('--output',type=Path);ap.add_argument('--certificate',type=Path)
    a=ap.parse_args();L,A,W,s,M,b=model(a.r,a.k,a.singles,a.block);print('types',len(A),'rows',len(b),'objective weight',sum(map(int,W)),'star',sum(map(int,W[:s])),flush=True)
    if a.certificate:
        p=np.load(a.certificate);cost,ok=exact_bound(M,b,W,p['y'],int(p['D']),s);assert ok;return
    if a.dual:
        cert=dual_feasible(M,b,W,s,a.margin)
        if cert is None:raise RuntimeError('No exact tight certificate found')
        D,y=cert
        if a.output:np.savez_compressed(a.output,D=D,y=y)
        return
    for i in range(a.cuts+1):
        x,y0=primal(M,b,W,presolve=(i==0));D=10**8;y=np.rint(y0*D).astype(np.int64);cost,ok=exact_bound(M,b,W,y,D,s)
        if a.output:np.savez_compressed(a.output,D=D,y=y,x=x)
        if cost<(sum(map(int,W[:s]))+1)*D or i==a.cuts:break
        assert a.separate is not None;M,b=add_triples(M,b,L,A,s,a.r,x,a.separate.resolve())

if __name__=='__main__':main()
