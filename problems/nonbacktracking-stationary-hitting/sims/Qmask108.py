#!/usr/bin/env python3
"""Exact third-layer mask gates for the mixed-pentagon frontier.
Floating LP/eigenvectors only propose witnesses; exclusions use rational
inequalities, integer Farkas certificates, or complete discrete enumeration.
"""
from Wlp108 import *
from math import lcm, gcd, floor
from functools import lru_cache
import numpy as np

pair5=list(combinations(range(5),2))+[(i,i) for i in range(5)]

def bare10(g):
    A=[[F(0)]*10 for _ in range(10)]
    for p,cy in components(g):
        G=invert([[3 if i==j else -int(abs(i-j)==1 or cy and abs(i-j)==len(p)-1) for j in range(len(p))] for i in range(len(p))])
        for i,x in enumerate(p):
            for j,y in enumerate(p):A[x][y]=G[i][j]
    return A

def compress10(A):
    return [[sum(A[x][y] for x in (2*i,2*i+1) for y in (2*j,2*j+1)) for j in range(5)] for i in range(5)]

def graphdist(A):
    d=[[99]*len(A) for _ in A]
    for x in range(len(A)):
        d[x][x]=0;q=[x]
        for y in q:
            for z in A[y]:
                if d[x][z]==99:d[x][z]=d[x][y]+1;q.append(z)
    return d

def mask_setup(m,g,S):
    A=bare10(g);R=add(S,sm(-1,compress10(A)));Si=invert(S)
    H=[[3*int(x==y)-int(y in g[x])-Si[x//2][y//2] for y in range(10)] for x in range(10)]
    residual=tuple(2-len(row) for row in g);active=[x for x in range(10) if residual[x]]
    known,ps=pentagons_known(g);dist=graphdist(known);on_p=set().union(*map(set,ps))
    candidates=[];single={}
    for k in (1,2,3):
        for ns in combinations(active,k):
            if any(dist[10+x][10+y]<=2 or (dist[10+x][10+y]==3 and (10+x in on_p or 10+y in on_p)) for x,y in combinations(ns,2)):continue
            v=[sum(A[x][y] for x in (2*i,2*i+1) for y in ns) for i in range(5)]
            selfv=sum(A[x][y] for x in ns for y in ns);b=1/(3-selfv)
            con=tuple(b*v[i]*v[j] for i,j in pair5)
            if k==1:single[ns[0]]=con
            extra=tuple(con[t]-sum(single[x][t] for x in ns) for t in range(15));assert all(z>=0 for z in extra)
            candidates.append((ns,extra,v,b))
    budget=tuple(R[i][j]-sum(residual[x]*single[x][t] for x in active) for t,(i,j) in enumerate(pair5))
    if any(z<0 for z in budget):return None
    candidates=[c for c in candidates if all(x<=b for x,b in zip(c[1],budget))]
    return A,R,H,residual,candidates,budget

def qcut(lp,H,cs,y):
    rhs=sum(y[i]*H[i][j]*y[j] for i in range(10) for j in range(10))
    terms=[(t,F(sum(y[i] for i in ns)**2,6-len(ns))) for t,(ns,*_) in enumerate(cs)]
    lp.le(terms,rhs)

def find_mask_relax(m,g,S,maxiter=40):
    setup=mask_setup(m,g,S)
    if setup is None:return 'entrywise',None,[]
    A,R,H,res,cs,budget=setup;n=len(cs);lp=LP(n);Hf=np.array(H,dtype=float)
    for j,(ns,_,v,b) in enumerate(cs):lp.bounds(j,0,min(res[x] for x in ns))
    for x in range(10):lp.eq([(j,1) for j,c in enumerate(cs) if x in c[0]],res[x])
    for x,y in combinations(range(10),2):
        inds=[(j,1) for j,c in enumerate(cs) if x in c[0] and y in c[0]]
        if inds:lp.le(inds,1)
    lp.le([(j,1) for j in range(n)],2*((m-5)//3)-20)
    for t,b in enumerate(budget):lp.le([(j,c[1][t]) for j,c in enumerate(cs)],b)
    csf=np.zeros((n,10,10))
    for t,(ns,*_) in enumerate(cs):
        c=np.array([int(i in ns) for i in range(10)]);csf[t]=np.outer(c,c)/(6-len(ns))
    cuts=[]
    for i in range(10):
        y=[int(j==i) for j in range(10)];qcut(lp,H,cs,y);cuts.append(y)
    for i,j in combinations(range(10),2):
        for s in (-1,1):
            y=[int(k==i)+s*int(k==j) for k in range(10)];qcut(lp,H,cs,y);cuts.append(y)
    for t in range(maxiter):
        r=lp.solve()
        if r.status==2:
            cert=lp.farkas()
            return ('cert' if cert else 'unknown'),cert,cuts
        if r.status!=0:return 'unknown',None,cuts
        M=Hf-np.einsum('t,tij->ij',r.x[:n],csf)
        ev,U=np.linalg.eigh(M)
        if ev[0]>=-1e-8:return 'relax',None,cuts
        for k,e in enumerate(ev):
            if e>=-1e-8:break
            y=np.rint(U[:,k]*10000).astype(int).tolist();qcut(lp,H,cs,y);cuts.append(y)
    return 'limit',None,cuts

def discrete(m,g,S,cuts,limit=500000):
    setup=mask_setup(m,g,S)
    if setup is None:return [],{'entrywise':1}
    A,R,H,res,cs,budget=setup
    n=len(cs);maxq=2*((m-5)//3)-20
    den=lcm(*(x.denominator for x in budget),*(x.denominator for ns,extra,*_ in cs for x in extra))
    caps=list(int(x*den) for x in budget)
    costs=[list(int(x*den) for x in c[1]) for c in cs]
    pairs=[sum(1<<(10*x+y) for x,y in combinations(ns,2)) for ns,*_ in cs]
    by=[[] for _ in range(10)]
    for i,(ns,*_) in enumerate(cs):by[ns[0]].append(i)
    directions=set()
    for y in cuts:
        d=0
        for x in y:d=gcd(d,abs(x))
        if d==0:continue
        y=tuple(x//d for x in y)
        if next(x for x in y if x)<0:y=tuple(-x for x in y)
        directions.add(y)
    for y in product((-1,0,1),repeat=5):
        if not any(y) or next(x for x in y if x)<0:continue
        directions.add(tuple(x for x in y for _ in range(2)))
    dp_candidates=[]
    for y in sorted(directions):
        cap=floor(60*sum(y[i]*H[i][j]*y[j] for i in range(10) for j in range(10)))
        c=[60//(6-len(ns))*sum(y[i] for i in ns)**2 for ns,*_ in cs]
        if cap<0:return [],{'negative_direction':1}
        z=[min((F(c[t],len(ns)) for t,(ns,*_) in enumerate(cs) if x in ns),default=F(10**100)) for x in range(10)]
        lb=sum(v*w for v,w in zip(z,res) if v)
        if lb>cap:return [],{'root_stub_bound':1}
        ub=sum(res[x]*max((F(c[t],len(ns)) for t,(ns,*_) in enumerate(cs) if x in ns),default=F(0)) for x in range(10))
        if ub<=cap:continue
        dp_candidates.append((F(cap-lb,max(1,cap)),cap,c))
    dp_candidates.sort(key=lambda t:t[0])
    # Exact int64 dynamic programming; bound all intermediates before use.
    dc=np.array([c for _,cap,c in dp_candidates]+[[1]*n],dtype=np.int64).T.copy()
    capv=np.array([cap for _,cap,c in dp_candidates]+[maxq],dtype=np.int64)
    assert np.all(dc>=0) and np.all(dc<2**50)
    assert np.all(capv>=0) and np.all(capv<2**60)
    pw=[3**i for i in range(10)]
    codes=[sum(pw[x] for x in ns) for ns,*_ in cs]
    @lru_cache(None)
    def choices(state):
        left=tuple((state//p)%3 for p in pw)
        x=next((x for x,v in enumerate(left) if v),None)
        return () if x is None else tuple(k for k in by[x] if all(left[y] for y in cs[k][0]))
    @lru_cache(None)
    def lower(state):
        if not state:return np.zeros(len(capv),dtype=np.int64)
        mins=np.full(len(capv),2**60,dtype=np.int64)
        for k in choices(state):
            v=lower(state-codes[k]);np.minimum(mins,v+dc[k],out=mins)
        return mins
    st=Counter();out=[];root=sum(v*p for v,p in zip(res,pw))
    if np.any(lower(root)>capv):return [],{'root_dp':1}
    def rec(state,cap,dcap,used,arr,prev):
        st['nodes']+=1
        if limit is not None and st['nodes']>limit:raise RuntimeError('node cap')
        if np.any(lower(state)>dcap):st['dp']+=1;return
        if state==0:
            st['complete']+=1
            HH=[r[:] for r in H]
            for k in arr:
                ns=cs[k][0];b=F(1,6-len(ns))
                for x in ns:
                    for y in ns:HH[x][y]-=b
            if not psd(HH):st['psd']+=1;return
            G=[r[:] for r in A]
            for k in arr:
                ns=cs[k][0];beta=F(3,6+len(ns));z=[sum(G[x][y] for y in ns) for x in range(10)]
                fac=beta/(1-beta*sum(z[y] for y in ns))
                G=[[G[i][j]+fac*z[i]*z[j] for j in range(10)] for i in range(10)]
            SS=compress10(G)
            if any(SS[i][j]>S[i][j] for i in range(5) for j in range(5)):st['strong_entry']+=1;return
            out.append([cs[k][0] for k in arr]);st['survive']+=1
            return
        for k in choices(state):
            if prev>=0 and cs[k][0][0]==cs[prev][0][0] and k<prev:continue
            if used & pairs[k]:continue
            c=costs[k]
            if any(z>b for z,b in zip(c,cap)):continue
            rec(state-codes[k],tuple(b-z for z,b in zip(c,cap)),dcap-dc[k],used|pairs[k],arr+[k],k)
    try:rec(root,tuple(caps),capv,0,[],-1)
    except RuntimeError:return None,dict(st)
    return out,dict(st)
