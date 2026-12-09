#!/usr/bin/env python3
"""Conditional union-law relaxation for independent eight-covers, no private neighbors.
A numerical LP proposes certificates only; check_gap uses exact Python integers.
"""
from collections import defaultdict
from math import comb
import json, sys, time

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def mulx(v):
    a,b,c,d=v
    return (-d,a,b-3*d,c)

def add(v,w):return tuple(a+b for a,b in zip(v,w))

def poly(a,k):
    v=(1,0,0,0)
    for _ in range(a):v=add(v,mulx(v))
    for _ in range(k):v=mulx(v)
    return v

class Model:
    def __init__(self):self.groups=[]; self.names=[]; self.rows=[]; self.rhs=[]; self.tags=[];self.idx={}
    def group(self, name, keys):
        start=len(self.names)
        for k in keys:
            self.idx[(name,k)]=len(self.names);self.names.append((name,k))
        g=list(range(start,len(self.names))); assert g
        self.groups.append(g);return g
    def row(self,d,b=0,tag=''):
        d={i:int(v) for i,v in d.items() if v}
        if not d:
            if b<0: raise ValueError('inconsistent empty row')
            return
        self.rows.append(d);self.rhs.append(int(b));self.tags.append(tag)
    def eq(self,d,b=0,tag=''):
        self.row(d,b,tag); self.row({i:-v for i,v in d.items()},-b,tag)
    def exact(self,y,rows=None,rhs=None):
        rows=self.rows if rows is None else rows; rhs=self.rhs if rhs is None else rhs
        assert len(y)==len(rows) and all(v<=0 for v in y)
        z=[0]*len(self.names); b=0
        for m,d,r in zip(y,rows,rhs):
            if m:
                b+=m*r
                for i,v in d.items():z[i]+=m*v
        return b-sum(max(z[i] for i in g) for g in self.groups)
    def solve(self, extra=(), verbose=False, time_limit=90):
        import numpy as np
        import scipy.sparse as sp
        from scipy.optimize import linprog
        rows=self.rows+[v[0] for v in extra];rhs=self.rhs+[v[1] for v in extra]
        rr=[];cc=[];dd=[];ss=[]; n=len(self.names)
        for j,(d,b) in enumerate(zip(rows,rhs)):
            s=max(1,abs(b),max(map(abs,d.values()),default=0));ss.append(s)
            for i,v in d.items():rr.append(j);cc.append(i);dd.append(v/s)
            rr.append(j);cc.append(n);dd.append(-1.0)
        A=sp.coo_matrix((dd,(rr,cc)),shape=(len(rows),n+1)).tocsr()
        gr=[j for j,g in enumerate(self.groups) for _ in g]; gc=[i for g in self.groups for i in g]
        E=sp.coo_matrix((np.ones(len(gc)),(gr,gc)),shape=(len(self.groups),n+1)).tocsr()
        c=np.zeros(n+1);c[-1]=1
        r=linprog(c,A_ub=A,b_ub=np.asarray(rhs,dtype=float)/ss,A_eq=E,b_eq=np.ones(len(self.groups)),bounds=(0,None),method='highs',options={'time_limit':time_limit,'dual_feasibility_tolerance':1e-9,'primal_feasibility_tolerance':1e-9})
        if r.status!=0:return ('OPEN',str(r.message),None,None)
        if verbose:print('slack',r.fun,flush=True)
        if r.fun<=0:return ('FEASIBLE',r.fun,r.x[:-1],None)
        raw=r.ineqlin.marginals/ss
        for scale in [10**9,10**12,10**15,10**18,10**21]:
            y=[min(0,round(float(x)*scale)) for x in raw]
            gap=self.exact(y,rows,rhs)
            if gap>0:
                return ('EXCLUDED',gap/scale,r.x[:-1],(scale,gap,[(i,v) for i,v in enumerate(y) if v]))
        return ('OPEN',r.fun,r.x[:-1],None)

def build(n, min_support=2, all_pairs=True, overlap=True, conditional=True):
    M=Model();vals={k:([0] if k<min_support else ([n] if k==8 else list(range(max(0,n-(8-k)*(n)),n-9+k+1)))) for k in range(9)}
    # k<=1 forced 0; strict Hall h(U) <= n-9+|U| for all proper U.
    for k in range(9):M.group(('p',k),vals[k])
    p=lambda k,a:M.idx[(('p',k),a)]
    # q_(k,l) distributions of (h(T),h(S)) on nested uniformly chosen sets.
    Q={}
    for k in range(2,8):
        for l in range(min_support,k):
            keys=[(a,b) for a in vals[k] for b in vals[l] if b<=a]
            Q[k,l]=keys;M.group(('q',k,l),keys)
    q=lambda k,l,a,b:M.idx[(('q',k,l),(a,b))]
    def cell(k,l,a,b):
        if l==k:return {p(k,a):1} if a==b else {}
        if l<min_support:return {p(k,a):1} if b==0 else {}
        if k==8:return {p(l,b):1} if a==n else {}
        return {q(k,l,a,b):1} if b<=a else {}
    def accum(d,e,m=1):
        for i,v in e.items():d[i]+=m*v
    def moment(k,l,a,t):
        d=defaultdict(int)
        for b in vals[l]:
            if C(b,t):accum(d,cell(k,l,a,b),C(b,t))
        return d
    def tail(k,l,a,t):
        d=defaultdict(int)
        for b in vals[l]:
            if b>=t:accum(d,cell(k,l,a,b))
        return d
    for (k,l),keys in Q.items():
        for a in vals[k]:
            d={q(k,l,aa,b):1 for aa,b in keys if aa==a};d[p(k,a)]=-1;M.eq(d,tag='q marginal')
        for b in vals[l]:
            d={q(k,l,a,bb):1 for a,bb in keys if bb==b};d[p(l,b)]=-1;M.eq(d,tag='q marginal')
    # Root residue, exact integer coefficients.
    for j in range(4):
        d={p(k,a):C(8,k)*poly(a,8-k)[j] for k in range(9) for a in vals[k]};M.eq(d,tag='root')
    M.row({p(7,a):-8*a for a in vals[7]},113-8*n,tag='cross cap')
    # Conditional union moments for each k,a: exact local incidence union counts.
    for k in range(min_support,9):
        for a in vals[k]:
            for s in range(min_support,k+1):
                for t in range(1,a+1):
                    if not conditional and k<8:continue
                    d=defaultdict(int)
                    for l in range(s+1):
                        accum(d,moment(k,l,a,t),-(-1)**(s-l)*C(s,l))
                    M.row(d,tag='conditional union')
    # Conditional stochastic monotonicity of nested smaller/larger sets.
    for k in range(min_support+1,9):
        for a in vals[k]:
            for l in range(min_support,k):
                for t in range(1,a+1):
                    d=defaultdict(int);accum(d,tail(k,l,a,t));accum(d,tail(k,l+1,a,t),-1);M.row(d,tag='down chain')
    for l in range(min_support,8):
        for b in vals[l]:
            for k in range(l+1,8):
                for t in range(b+1,n+1):
                    d=defaultdict(int)
                    for a in vals[k]:
                        if a>=t:accum(d,cell(k,l,a,b))
                    for a in vals[k+1]:
                        if a>=t:accum(d,cell(k+1,l,a,b),-1)
                    M.row(d,tag='up chain')
    # Conditional overlapping subsets: h(S)+h(R)<=h(T)+h(S∩R).
    # If union=T, overlap rank l+r-k; for all threshold pairs a fixed T gives a union-bound inequality.
    if overlap:
        for k in range(min_support+1,9):
            for a in vals[k]:
                for l in range(min_support,k):
                    for r in range(l,k):
                        if l+r<k:continue
                        u=l+r-k
                        for i in range(1,a+1):
                            for j in range(max(1,a+1-i),a+1):
                                d=defaultdict(int);accum(d,tail(k,l,a,i));accum(d,tail(k,r,a,j));accum(d,tail(k,u,a,i+j-a),-1);d[p(k,a)]-=1;M.row(d,tag='overlap')
    return M,vals,Q

def verify(path):
    import base64, zlib, struct
    raw=zlib.decompress(base64.b64decode(open(path,'rb').read()))
    pos=0; seen=[]
    while pos<len(raw):
        n,s,scale,gap,m=struct.unpack_from('<BBqqH',raw,pos);pos+=20
        M,_,_=build(n,s); y=[0]*len(M.rows); i=0
        for _ in range(m):
            di,v=struct.unpack_from('<Hi',raw,pos);pos+=6;i+=di
            assert 0<=i<len(y) and y[i]==0 and v<0
            y[i]=v
        g=M.exact(y); assert scale>0 and g==gap and g>0
        print('PASS',n,s,len(M.names),len(M.rows),g,scale)
        seen.append((n,s))
    assert pos==len(raw) and seen==[(16,2),(17,3),(18,3)]

if __name__=='__main__':
    if len(sys.argv)>1 and sys.argv[1]=='--verify':
        verify(sys.argv[2] if len(sys.argv)>2 else 'golden-conditional-union-agent19.b64');sys.exit(0)
    n=int(sys.argv[1]) if len(sys.argv)>1 else 16
    s=int(sys.argv[2]) if len(sys.argv)>2 else 2
    t=time.time(); M,vals,Q=build(n,s)
    print('model',n,s,len(M.names),len(M.groups),len(M.rows),'build',time.time()-t,flush=True)
    result=M.solve(verbose=True,time_limit=180)
    print('RESULT',result[:2],'elapsed',time.time()-t,flush=True)
    if result[0]=='EXCLUDED':
        scale,gap,y=result[3]; print('exact',scale,gap,'nonzero rows',len(y),flush=True)
        json.dump({'n':n,'min_support':s,'scale':scale,'gap':gap,'y':y},open(f'certificate_{n}_{s}.json','w'))
    elif result[2] is not None:
        x=result[2]
        for k in range(9):
            print('p',k,[(a,round(x[M.idx[(('p',k),a)]]*C(8,k),6)) for a in vals[k] if x[M.idx[(('p',k),a)]]>1e-7])
