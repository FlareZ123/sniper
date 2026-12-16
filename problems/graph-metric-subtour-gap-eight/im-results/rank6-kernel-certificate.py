"""Accelerated exact rank-six certificate sweep.
Generate kernels with kernel-ear-generator.py, then run:
 python rank6-kernel-certificate.py 6 0 1198
The two latter arguments delimit a half-open kernel-index range.
Floating point LP proposes solutions; exact rational or checked bounded
integer arithmetic verifies each certificate and the all-orders inequality.
"""
from fractions import Fraction as Q
from collections import Counter
from math import floor,lcm
from functools import lru_cache
from pathlib import Path
import importlib.util
import sys,json,time
import networkx as nx
import numpy as np
from scipy.optimize import linprog

spec=importlib.util.spec_from_file_location('base',Path(__file__).with_name('rank4-kernel-certificate.py'))
base=importlib.util.module_from_spec(spec);spec.loader.exec_module(base)

@lru_cache(maxsize=None)
def conditions(r,n0,h,C):
    def U(n): return n+r-1+floor(Q(n-n0,3)+C)
    eq=[]
    for t in range(3):
        n=max(n0,7); n+=(t-n)%3
        hstar=Q(t,2); B=U(n)-Q(4*n,3)
        slope=B-Q(4,3)*h+2
        A=slope*n+(B-Q(4,3)*h)*hstar+2*h
        if A>0 or slope>0: return False,()
        if A==0: eq.append(t)
    for n in range(n0,7):
        if U(n)>n+h: return False,()
    return True,tuple(eq)

def structure(k,E):
    m=len(E); cuts=np.empty((2**(k-1)-1,m),dtype=np.int64)
    for s in range(1,1<<(k-1)):
        cuts[s-1]=[(s>>u^s>>v)&1 for u,v in E]
    tree=nx.Graph(); tree.add_nodes_from(range(k))
    uf=nx.utils.UnionFind(); basis=[]; extra=[]
    for i,(u,v) in enumerate(E):
        if uf[u]!=uf[v]: uf.union(u,v); tree.add_edge(u,v,i=i)
        else: extra.append(i)
    for i in extra:
        u,v=E[i]; p=nx.shortest_path(tree,u,v); f=1<<i
        for a,b in zip(p,p[1:]): f|=1<<tree[a][b]['i']
        basis.append(f)
    ev=[0]
    for b in basis: ev += [x^b for x in ev]
    ev.sort(); fs=[]; jm=[]
    assert len(set(ev))==1<<(m-k+1)
    for f in ev:
        uf=nx.utils.UnionFind(range(k)); parity=0
        for i,(u,v) in enumerate(E):
            if f>>i&1:
                uf.union(u,v); parity^=(1<<u)|(1<<v)
        assert parity==0
        J=((1<<m)-1)^f; jm.append(J)
        fs.append(([(J>>i)&1 for i in range(m)],2*(len({uf[v] for v in range(k)})-1)))
    return cuts,fs,jm

def upper(A,p,D):
    ii=np.flatnonzero(~D); c=p-A@D
    kw=dict(A_ub=A.T[ii],b_ub=np.full(len(ii),1/3)) if len(ii) else {}
    res=linprog(c,**kw,A_eq=np.ones((1,len(A))),b_eq=[1],bounds=(0,None),method='highs')
    assert res.success
    x=[Q(float(v)).limit_denominator(10000) for v in res.x]
    assert all(v>=0 for v in x) and sum(x)==1
    den=lcm(*(v.denominator for v in x)); assert den<10**10
    xx=np.array([int(v*den) for v in x],dtype=np.int64)
    z=xx@A
    assert np.all(3*z[ii]<=den)
    return Q(int(xx@c),den),(int(xx@p),tuple(map(int,z)),den)

def lower(A,D,b):
    c=2-D.astype(np.int64)
    if not np.any(b): return Q(0)
    res=linprog(c,A_ub=-A,b_ub=-b,bounds=(0,None),method='highs')
    assert res.success
    y=[Q(float(-v)).limit_denominator(10000) for v in res.ineqlin.marginals]
    assert all(v>=0 for v in y)
    den=lcm(*(v.denominator for v in y)); assert den<10**10
    # Each cut crosses at least one edge; hence all y<=2 in a valid
    # certificate.  Check this before the bounded integer computation.
    assert all(v<=2 for v in y)
    assert 4*den*len(y)<2**63
    yy=np.array([int(v*den) for v in y],dtype=np.int64)
    assert np.all(yy@A<=c*den)
    return Q(int(yy@b),den)

def process(idx,k,E,r):
    cuts,fs,jm=structure(k,E); m=len(E)
    A=np.array([row for row,p in fs],dtype=np.int64)
    p=np.array([p for row,p in fs],dtype=np.int64)
    zero=np.zeros(m,dtype=bool)
    _,(basep,basez,based)=upper(A,p,zero)
    # Subset-min transform gives best constant even-set bound for each D.
    cc=[999]*(1<<m)
    for j,(_,pp) in zip(jm,fs): cc[j]=min(cc[j],pp-j.bit_count())
    for i in range(m):
        b=1<<i
        for j in range(b,1<<m):
            if j&b: cc[j]=min(cc[j],cc[j^b])
    sing=[(1<<i)-1 for i in range(k-1)]+[(1<<(k-1))-2]
    counters=Counter(); bad=[]; eqs=[]
    for D in base.patterns(k,E,True):
        mask=sum(d<<i for i,d in enumerate(D)); d=mask.bit_count()
        n0=2*m-d-(r-1); counters['total']+=1
        if cc[mask]<=-(r-1): counters['ham']+=1; continue
        # Shared distribution from the all-nondirect problem.
        C=Q(basep-sum(z for z,dd in zip(basez,D) if dd),based)
        h0=max(0,r-1-d); h=Q(h0)
        if d==m:
            g=min(pp-(j&mask).bit_count() for j,(_,pp) in zip(jm,fs))
            if Q(n0+r-1+g,n0+h)<=base.target(n0):
                counters['all']+=1; continue
        else:
            good,eq=conditions(r,n0,h,C)
            if good:
                counters['common']+=1
                if eq: eqs.append((idx,mask,n0,str(h),str(C),eq,cc[mask]))
                continue
        DD=np.array(D,dtype=bool); b=np.maximum(0,2-cuts@(~DD))
        # Half on each singleton cut, or one on a single cut.
        hs=max(Q(h0),Q(r-1-d)+Q(int(b[sing].sum()),2),Q(r-1-d)+int(b.max()))
        if d<m:
            good,eq=conditions(r,n0,hs,C)
            if good:
                counters['simple_dual']+=1
                if eq: eqs.append((idx,mask,n0,str(hs),str(C),eq,cc[mask]))
                continue
        h=max(Q(h0),Q(r-1-d)+lower(cuts,DD,b))
        if d==m:
            if Q(n0+r-1+g,n0+h)>base.target(n0):
                bad.append((idx,k,E,mask,n0,str(h),str(g),'all direct'))
            counters['all']+=1; continue
        good,eq=conditions(r,n0,h,C)
        if good:
            counters['lower']+=1
            if eq: eqs.append((idx,mask,n0,str(h),str(C),eq,cc[mask]))
            continue
        C,_=upper(A,p,DD); good,eq=conditions(r,n0,h,C)
        if good:
            counters['both']+=1
            if eq: eqs.append((idx,mask,n0,str(h),str(C),eq,cc[mask]))
            continue
        bad.append((idx,k,E,mask,n0,str(h),str(C),cc[mask]))
        counters['bad']+=1
    return idx,counters,bad,eqs

if __name__=='__main__':
    r=int(sys.argv[1])
    ks=[(k,list(map(tuple,E))) for k,E in json.load(open('augment-rank%d.json'%r))]
    lo,hi=map(int,sys.argv[2:4]); t=time.time()
    total=Counter(); bad=[]; eq=[]
    for i in range(lo,min(hi,len(ks))):
        idx,c,b,e=process(i,*ks[i],r)
        total.update(c); bad+=b; eq+=e
        print('kernel',idx,'k',ks[i][0],dict(c),'total',dict(total),'sec',round(time.time()-t,1),flush=True)
        for x in b: print('BAD',x,flush=True)
    print('FINAL',lo,hi,dict(total),'bad',len(bad),'eq',len(eq),'sec',time.time()-t,flush=True)
    json.dump({'counts':dict(total),'bad':bad,'eq':eq},open('rank-fast-%d-%d-%d.json'%(r,lo,hi),'w'))
    assert not bad
