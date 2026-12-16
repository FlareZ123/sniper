#!/usr/bin/env python3
"""Exact rational Farkas certificates for the harmonic port constraints.

SciPy HiGHS proposes supports, SymPy constructs a rational null vector,
and integer arithmetic verifies every exclusion. A failure to find a
certificate retains the case. Requires numpy, scipy, sympy.
"""
from pentagon_layer108 import *
import numpy as np
from scipy.optimize import linprog
from math import gcd,lcm
from time import monotonic

class LP:
    def __init__(self,n):self.n=n;self.A=[];self.b=[]
    def le(self,terms,rhs):
        row=[F(0)]*self.n
        for i,v in terms:row[i]+=F(v)
        z=lcm(*(x.denominator for x in row),F(rhs).denominator)
        rr=[int(x*z) for x in row];bb=int(F(rhs)*z)
        g=gcd(*rr,bb) or 1
        self.A.append([x//g for x in rr]);self.b.append(bb//g)
    def eq(self,terms,rhs):
        self.le(terms,rhs);self.le([(i,-v) for i,v in terms],-rhs)
    def bounds(self,i,lo,hi):self.le([(i,-1)],-lo);self.le([(i,1)],hi)
    def solve(self):
        A=np.array(self.A,dtype=float);b=np.array(self.b,dtype=float)
        scale=np.maximum(1,np.maximum(np.max(abs(A),axis=1),abs(b)))
        return linprog(np.zeros(self.n),A_ub=A/scale[:,None],b_ub=b/scale,bounds=[(None,None)]*self.n,method='highs')
    def farkas(self):
        A=np.array(self.A,dtype=float);b=np.array(self.b,dtype=float)
        scale=np.maximum(1,np.maximum(np.max(abs(A),axis=1),abs(b)))
        Y=A/scale[:,None];z=b/scale
        r=linprog(z,A_eq=np.concatenate((Y.T,np.ones((1,len(b)))),axis=0),b_eq=np.r_[np.zeros(self.n),1],bounds=(0,None),method='highs')
        if r.status!=0 or r.fun>=-1e-10:return None
        inds=[i for i,v in enumerate(r.x) if v>1e-10]
        import sympy as sp
        mat=sp.Matrix([[self.A[i][k] for i in inds] for k in range(self.n)])
        null=mat.nullspace()
        for v in null:
            if all(x<=0 for x in v):v=-v
            if all(x>=0 for x in v) and sum(x*self.b[i] for i,x in zip(inds,v))<0:
                coeff=[F(int(x.p),int(x.q)) for x in v];d=lcm(*(x.denominator for x in coeff));num=[int(x*d) for x in coeff];g=gcd(*num) or 1
                res=[(i,x//g) for i,x in zip(inds,num) if x]
                assert self.verify(res);return res
        return None
    def verify(self,cert):
        return all(i>=0 and i<len(self.b) and x>=0 for i,x in cert) and all(sum(x*self.A[i][j] for i,x in cert)==0 for j in range(self.n)) and sum(x*self.b[i] for i,x in cert)<0

def make_lp(l,a,m,edges,S,masks,opts,fixed=None):
    PP,VP,E,deg,labels=boundary_data(l,a,m,edges,S)
    ns=[neighbors(mask) for mask in masks]
    h=lambda t,j:5*t+j
    slots=[(t,i) for t,nn in enumerate(ns) for i in nn]
    idx={s:5*len(ns)+j for j,s in enumerate(slots)}
    src=[[t for t,nn in enumerate(ns) if i in nn] for i in range(5)]
    lp=LP(5*len(ns)+len(slots))
    lower=diagonal_lowers(masks)
    for t,nn in enumerate(ns):
        lp.eq([(h(t,j),1) for j in range(5)],1)
        for j in range(5):
            lo=lower[t] if j in nn else F(0)
            hi=1-sum(lower[t] for i in nn if i!=j)
            lp.bounds(h(t,j),lo,hi)
    for i in range(5):
        for j in range(5):lp.eq([(h(t,j),1) for t in src[i]],S[i][j])
    for t,i in slots:
        ls={opt[t][i] for opt in opts}
        if fixed is not None:ls={fixed[t][i]}
        lp.bounds(idx[t,i],min(ls),max(ls))
        terms=[(h(t,j),m*(VP[i][j]-PP[i][j])) for j in range(5)]+[(idx[t,i],1)]
        rhs=F(m,3)-2*a[i]
        if len(src[i])==2:
            t2=next(k for k in src[i] if k!=t);terms.append((idx[t2,i],-1))
        else:
            e=next(e for e in E if i in e);rhs+=labels[e]
        lp.eq(terms,rhs)
    for t,nn in enumerate(ns):
        for i,j in combinations(nn,2):
            lp.eq([(h(t,k),m*(PP[i][k]-PP[j][k])) for k in range(5)]+[(idx[t,i],1),(idx[t,j],-1)],0)
            d=m*(1-PP[i][j]);terms=[(idx[t,i],2),(idx[t,j],2)]
            if len(nn)==3:
                k=next(k for k in nn if k!=i and k!=j);lp.eq(terms+[(idx[t,k],-1)],d)
            else:
                lp.le(terms,d+2);lp.le([(k,-v) for k,v in terms],-d-1)
    for t,nn in enumerate(ns):
        for j in range(5):
            if j in nn or not src[j]:continue
            cap=max(S[j][j]-sum(lower[k] for k in src[j] if k!=w) for w in src[j])
            lp.le([(h(t,j),1)],F(3-len(nn),3)*cap)
    return lp

def run_lp(cert_path=None):
    import json
    st=Counter();out=[];res=[];t0=monotonic()
    for l,a,m,edges,S,masks,opts in run_layers():
        if not masks:
            res.append((l,a,m,edges,S,masks,opts));st['empty']+=1;continue
        lp=make_lp(l,a,m,edges,S,masks,opts);st['attempts']+=1
        r=lp.solve()
        if r.status==2:
            cert=lp.farkas()
            if cert:
                st['exact_excluded']+=1;out.append([list(l),list(a),m,edges,list(masks),cert]);continue
            st['unverified_exclusion']+=1
        elif r.status==0:st['relax_feasible']+=1
        else:st['other']+=1
        res.append((l,a,m,edges,S,masks,opts))
    print('LP stats',dict(st),'remaining',len(res),'labels',sum(len(x[-1]) for x in res))
    assert st['exact_excluded']==476 and len(res)==103
    by=defaultdict(list)
    for l,a,m,edges,S,masks,opts in res:by[l,a].append((m,len(edges),masks,len(opts)))
    for (l,a),v in by.items():print(''.join(map(str,l)),''.join(map(str,a)),len(v),min(m for m,e,ms,n in v),max(m for m,e,ms,n in v),'labels',sum(n for m,e,ms,n in v))
    if cert_path:
        with open(cert_path,'w') as f:json.dump(out,f,separators=(',',':'))
    return res
if __name__=='__main__':
    import sys
    run_lp(sys.argv[1] if len(sys.argv)>1 else None)
