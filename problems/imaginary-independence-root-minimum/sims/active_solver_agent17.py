"""Row-generation LP heuristic for exact certificate builder; full ray returned.
No change to the proof system or exact verifier. Any subset infeasibility
certificate suffices; feasible points are screened against every full row.
"""
import numpy as np
from scipy.optimize import linprog as solve
import os,time

class Active:
    def __init__(self):self.warm=np.zeros(0,dtype=np.int64);self.calls=0
    def __call__(self,c,A_ub,b_ub,bounds,method='highs',**kw):
        A=A_ub.tocsr();b=b_ub; m,n=A.shape
        lens=np.diff(A.indptr)
        idx=np.unique(np.r_[np.flatnonzero((lens<=2)|(b<0)),self.warm[self.warm<m]])
        if len(idx)==0:idx=np.arange(min(m,100))
        active=np.zeros(m,dtype=bool);active[idx]=True
        maxbatch=int(os.environ.get('AGENT17_BATCH','300'))
        method=os.environ.get('AGENT17_METHOD','highs-ds')
        start=time.monotonic();rounds=0
        while True:
            idx=np.flatnonzero(active)
            p=solve(c,A_ub=A[idx],b_ub=b[idx],bounds=bounds,method=method,**kw)
            rounds+=1
            if not p.success:
                p=solve(c,A_ub=A,b_ub=b,bounds=bounds,method='highs',**kw)
                self.warm=np.arange(m) if not p.success else np.flatnonzero(abs(p.ineqlin.marginals)>1e-10)
                return p
            mu=p.ineqlin.marginals
            if p.fun>1e-10:
                marg=np.zeros(m);marg[idx]=mu;p.ineqlin.marginals=marg
                self.warm=idx
                break
            viol=A@p.x-b;viol[active]=-np.inf
            v=np.flatnonzero(viol>1e-8)
            if len(v)==0:
                self.warm=idx;break
            if len(v)>maxbatch:v=v[np.argpartition(viol[v],-maxbatch)[-maxbatch:]]
            active[v]=True
        self.calls+=1
        print('LP ACTIVE',self.calls,'rounds',rounds,'rows',len(idx),'/',m,'slack',p.fun,'sec',round(time.monotonic()-start,2),flush=True)
        return p
