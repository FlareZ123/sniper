#!/usr/bin/env python3
"""Exact-zero presolve and warm-row-generation phase I for cert_branch.

Only proof search changes. The existing journal format, root digest, split
semantics and independent exact Farkas replay are unchanged. Every derived
zero is justified by an original row plus earlier zero and unit-lower rows;
reverse-topological integer repair lifts reduced duals to original rows.
"""
from collections import defaultdict, deque
from math import gcd
from types import SimpleNamespace
import os,sys,time
import numpy as np
from scipy.optimize import linprog as solve
import cert_branch as CB
import golden_solve_agent93 as driver

class ZeroPresolve:
    def __init__(self,rows,rhs,n):
        self.rows=rows;self.rhs=rhs;self.n=n
        # All variables are nonnegative. Only genuine original unit rows
        # with coefficient -1 are used as positive lower-bound witnesses.
        self.low={};self.unit={}
        for i,(row,b) in enumerate(zip(rows,rhs)):
            if len(row)!=1:continue
            j,a=next(iter(row.items()))
            if a==-1 and b<0 and (j not in self.low or b<rhs[self.low[j]]):self.low[j]=i
            if a==1 and (j not in self.unit or b<rhs[self.unit[j]]):self.unit[j]=i
        # The adjusted row is row plus a_j times each selected -x_j<=-L_j.
        # Its positive terms at these j vanish exactly. All remaining
        # negative terms must already be known zero before propagation.
        self.adj={};self.order=[];self.origin={};self.contradiction=None
        wait=defaultdict(list);remaining={};ready=deque()
        for i,(row,b) in enumerate(zip(rows,rhs)):
            adjusted=b+sum(a*rhs[self.low[j]] for j,a in row.items() if a>0 and j in self.low)
            if adjusted>0:continue
            negatives=[j for j,a in row.items() if a<0]
            self.adj[i]=adjusted;remaining[i]=len(negatives)
            for j in negatives:wait[j].append(i)
            if not negatives:ready.append(i)
        while ready:
            i=ready.popleft();row=rows[i]
            if self.adj[i]<0:
                self.contradiction=i;break
            for j,a in row.items():
                if a>0 and j not in self.low and j not in self.origin:
                    self.origin[j]=(i,a);self.order.append(j)
                    for k in wait[j]:
                        remaining[k]-=1
                        if remaining[k]==0:ready.append(k)
        self.keep=np.array([j for j in range(n) if j not in self.origin]+[n],dtype=np.int32)

    def adjusted_add(self,i,w,weights,col):
        """Add the actual original row and unit lower-bound cancellations."""
        weights[i]+=w
        for j,a in self.rows[i].items():
            col[j]+=w*a
            if a>0 and j in self.low:
                weights[self.low[j]]+=w*a;col[j]-=w*a

    def lift(self,weights):
        """Repair exact negative columns. Every repair uses original rows."""
        weights=defaultdict(int,weights);col=[0]*self.n
        for i,w in weights.items():
            if w:
                for j,a in self.rows[i].items():col[j]+=w*a
        for j,a in enumerate(col):
            if a<0 and j not in self.origin:
                i=self.unit.get(j)
                if i is None:return None
                weights[i]+=-a;col[j]=0
        for j in reversed(self.order):
            if col[j]<0:
                i,a=self.origin[j]
                self.adjusted_add(i,(-col[j]+a-1)//a,weights,col)
        if min(col,default=0)<0:return None
        if sum(w*self.rhs[i] for i,w in weights.items())>=0:return None
        g=gcd(*weights.values());assert g>0
        ray=[[i,w//g] for i,w in sorted(weights.items()) if w]
        assert CB.check_ray(self.rows,self.rhs,self.n,ray)
        return ray

    def direct_ray(self):
        if self.contradiction is None:return None
        w=defaultdict(int);col=[0]*self.n
        self.adjusted_add(self.contradiction,1,w,col)
        return self.lift(w)

    def ray(self,y):
        d=self.direct_ray()
        if d is not None:return d
        for scale in [10**6,10**9,10**12,10**15,10**18,10**21]:
            w={i:max(0,int(round(a*scale))) for i,a in enumerate(y) if a>0}
            z=self.lift(w)
            if z is not None:return z
        return None

class Track:
    def __init__(self):self.base=None;self.branch=None;self.state=None
    def scaled(self,rows,rhs,n):
        if self.base is None:self.base=(rows,rhs,n)
        else:self.branch=(rows,rhs,n)
        return original_scaled(rows,rhs,n)
    def presolve(self,m,n):
        rows,rhs,N=self.base;assert N==n
        if len(rows)!=m:
            R,B,N=self.branch;assert len(rows)+len(R)==m and N==n
            rows=rows+R;rhs=rhs+B
        self.state=ZeroPresolve(rows,rhs,n)
        return self.state
    def ray(self,rows,rhs,n,y):
        s=self.state
        assert s is not None and len(rows)==len(s.rows) and n==s.n
        # Original exact verifier checks every emitted lifted ray.
        z=s.ray(y)
        if z is not None:return z
        return original_ray(rows,rhs,n,y)

original_scaled=CB.scaled;original_ray=CB.ray
track=Track()

class WarmIPM:
    def __init__(self,mode):
        self.mode=mode;self.warm=np.zeros(0,dtype=np.int64);self.calls=0
    def __call__(self,c,A_ub,b_ub,bounds,method='highs',**kw):
        M=A_ub.tocsr();b=b_ub;m,n=M.shape;self.calls+=1;start=time.monotonic()
        st=track.presolve(m,n-1);keep=st.keep;red=M[:,keep].tocsr();cc=c[keep]
        print('A93 ZERO',self.calls,'eliminated',n-len(keep),'of',n-1,'seconds',round(time.monotonic()-start,2),flush=True)
        if st.direct_ray() is not None:
            return SimpleNamespace(success=True,fun=1.,x=np.zeros(n),ineqlin=SimpleNamespace(marginals=np.zeros(m)))
        # Keep every violated row found in preceding sibling solves. Branch
        # constraints are always present in the numerical relaxation.
        nb=len(track.base[0]);active=np.zeros(m,dtype=bool)
        lens=np.diff(red.indptr)
        if self.mode=='ipm':active[:]=True
        else:
            active[(lens<=3)|(b<0)]=True
            active[self.warm[self.warm<nb]]=True;active[nb:]=True
        # Rows involving only slack with nonnegative RHS are redundant.
        active[(lens==1)&(b>=0)]=False
        if not active.any():active[:min(m,100)]=True
        limit=float(os.environ.get('AGENT93_LP_ROUND_LIMIT','45'))
        # scipy exposes HiGHS's native incremental API in 1.17.0. It is an
        # optional proposal engine only; old public scipy solver is fallback.
        try:
            from scipy.optimize._highspy._core import _Highs, HighsStatus, HighsModelStatus
            h=_Highs();h.setOptionValue('output_flag',False);h.setOptionValue('threads',1)
            h.setOptionValue('solver','ipm');h.setOptionValue('time_limit',limit)
            empty=np.array([],np.int32);emptyf=np.array([],float)
            nr=len(keep);inf=h.getInfinity()
            assert h.addCols(nr,cc,np.zeros(nr),np.full(nr,inf),0,np.zeros(nr+1,np.int32),empty,emptyf)!=HighsStatus.kError
            ids=[]
            def add(ix):
                mat=red[ix].tocsr();k=len(ix)
                if not k:return
                assert h.addRows(k,np.full(k,-inf),b[ix],mat.nnz,
                                 mat.indptr.astype(np.int32),mat.indices.astype(np.int32),mat.data)!=HighsStatus.kError
                ids.extend(map(int,ix))
            add(np.flatnonzero(active))
            for rnd in range(1,81):
                # Incremental additions can retain the crossover basis. Dual
                # simplex reoptimizes the old optimum after adding cuts.
                h.setOptionValue('solver','ipm' if rnd==1 else 'simplex')
                h.setOptionValue('time_limit',h.getRunTime()+limit)
                h.run();status=h.getModelStatus();s=h.getSolution()
                if status!=HighsModelStatus.kOptimal:
                    # Discard unusable numerical status. A dual vector can
                    # still certify a contradiction via exact integer lift.
                    if getattr(s,'dual_valid',False):
                        y=np.zeros(m);y[ids]=s.row_dual
                        # Need original unscaled weights, recovered from
                        # exact row magnitudes (same as cert_branch.scaled).
                        sc=np.array([max(1,abs(bb),max(map(abs,row.values()),default=0)) for row,bb in zip(st.rows,st.rhs)],float)
                        if st.ray(-y/sc) is not None:
                            return SimpleNamespace(success=True,fun=1.,x=np.zeros(n),ineqlin=SimpleNamespace(marginals=y))
                    # Try cold IPM on current rows once, then return a
                    # non-success status rather than inventing a certificate.
                    ix=np.flatnonzero(active)
                    p=solve(cc,A_ub=red[ix],b_ub=b[ix],bounds=bounds,method='highs-ipm',options={'time_limit':limit})
                    if not p.success:return p
                    x=p.x;fun=p.fun;y=np.zeros(m);y[ix]=p.ineqlin.marginals
                else:
                    x=np.array(s.col_value);fun=x[-1];y=np.zeros(m);y[ids]=s.row_dual
                print('A93 WARM',self.calls,rnd,'rows',int(active.sum()),'/',m,'cols',len(keep),'slack',fun,'seconds',round(time.monotonic()-start,2),flush=True)
                viol=red@x-b;viol[active]=-np.inf
                bad=np.flatnonzero(viol>1e-8)
                if fun>1e-10 or not len(bad):
                    self.warm=np.flatnonzero(active[:nb]);full=np.zeros(n);full[keep]=x
                    return SimpleNamespace(success=True,fun=fun,x=full,ineqlin=SimpleNamespace(marginals=y))
                batch=max(2500,min(16000,int(active.sum())//3))
                if len(bad)>batch:bad=bad[np.argpartition(viol[bad],-batch)[-batch:]]
                active[bad]=True;add(bad)
            raise RuntimeError('warm row generation did not return a screened result')
        except ImportError:
            p=solve(cc,A_ub=red,b_ub=b,bounds=bounds,method='highs-ipm',options={'time_limit':limit})
            if p.success:
                full=np.zeros(n);full[keep]=p.x;p.x=full
            return p

if __name__=='__main__':
    if '--verify' not in sys.argv:
        CB.scaled=track.scaled;CB.ray=track.ray;driver.IPM=WarmIPM
    driver.main()
