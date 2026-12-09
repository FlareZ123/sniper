"""Vectorized exact affine certificates. Python 3, NumPy >=2, SciPy, NetworkX.
Generate augment-rank7.json with kernel-ear-generator.py first.
Usage: python rank7-vector-certificate.py 7 START END
"""
import importlib.util
from pathlib import Path
from fractions import Fraction as Q
from collections import Counter
import sys,json,time
import networkx as nx
import numpy as np
from scipy.optimize import linprog
spec=importlib.util.spec_from_file_location('fast',Path(__file__).with_name('rank6-kernel-certificate.py'))
fast=importlib.util.module_from_spec(spec);spec.loader.exec_module(fast)
structure=fast.structure;upper=fast.upper;lower=fast.lower;conditions=fast.conditions;target=fast.base.target

def all_direct_distribution(A,p):
    m=A.shape[1];B=np.vstack([np.ones((1,len(A))),A.T]);rhs=np.r_[1,np.full(m,1/3)]
    res=linprog(p,A_eq=B,b_eq=rhs,bounds=(0,None),method='highs')
    assert res.success
    x=[Q(float(v)).limit_denominator(10000) for v in res.x]
    assert all(v>=0 for v in x) and sum(x)==1
    assert all(sum(v*int(a) for v,a in zip(x,A[:,j]))==Q(1,3) for j in range(m))
    return sum(v*int(c) for v,c in zip(x,p))

def patterns_raw(E):
    first=[i for i,e in enumerate(E) if i==0 or e!=E[i-1]]
    a=np.arange(1<<len(first),dtype=np.int64);mask=np.zeros(len(a),dtype=np.int64)
    for j,i in enumerate(first):mask|=((a>>j)&1)<<i
    return first,mask

def orbit_reps(k,E,masks,first):
    edges=[E[i] for i in first];G=nx.Graph();G.add_nodes_from(range(k));G.add_edges_from((a,b,{'m':E.count((a,b))}) for a,b in edges)
    M=nx.algorithms.isomorphism.GraphMatcher(G,G,edge_match=lambda a,b:a['m']==b['m']);idx={e:i for i,e in enumerate(edges)}
    maps=[]
    for p in M.isomorphisms_iter():
        assert sorted(p.values())==list(range(k))
        maps.append([(1<<first[i],1<<first[idx[tuple(sorted((p[a],p[b])))]] ) for i,(a,b) in enumerate(edges)])
    seen=set()
    for x in map(int,masks):
        if x in seen:continue
        for z in maps:seen.add(sum(b for a,b in z if x&a))
        yield x

def vcondition(r,n0,h2,cn,den):
    # All operations exact. Restrict to rank <=7, small N for the affine
    # checks and verified denominator < 10^10, so int64 is ample.
    assert r<=7 and 0<den<10**10 and np.max(np.abs(cn))<10**12
    assert np.max(n0)<100 and np.max(h2)<100
    result=np.ones(len(n0),dtype=bool)
    for t in range(3):
        n=np.maximum(n0,7);n=n+(t-n)%3
        U=n+r-1+(den*(n-n0)+3*cn)//(3*den)
        A=6*U*(2*n+t)-(4*(2*n+t)-12)*(2*n+h2)
        A3=6*(U+4)*(2*n+6+t)-(4*(2*n+6+t)-12)*(2*n+6+h2)
        result&=(A<=0)&(A3<=A)
    for n in range(int(n0.min()),7):
        U=n+r-1+(den*(n-n0)+3*cn)//(3*den)
        result&=(n0>n)|(2*U<=2*n+h2)
    return result

def process_vector(idx,k,E,r):
    m=len(E);cuts,fs,jm=structure(k,E);A=np.array([row for row,p in fs],dtype=np.int64);p=np.array([p for row,p in fs],dtype=np.int64)
    first,mask=patterns_raw(E);total=len(mask);counts=Counter(total=total);bad=[]
    C0=all_direct_distribution(A,p)
    if Q(2*(r-1-k),3)+C0<=-2:
        counts['global']=total;return counts,bad
    zero=np.zeros(m,dtype=bool);_,(basep,basez,based)=upper(A,p,zero)
    B=Q(2*(r-1-k),3)+Q(basep,based)+sum(Q(1,3)-Q(basez[i],based) for i in first)
    if B<=-2:
        counts['global_ineq']=total;return counts,bad
    d=np.bitwise_count(mask).astype(np.int64);n0=2*m-d-(r-1);h2=2*np.maximum(0,r-1-d)
    cn=np.full(total,basep,dtype=np.int64)
    for i in first:cn-=((mask>>i)&1)*basez[i]
    good=vcondition(r,n0,h2,cn,based)&(d<m)
    counts['common']=int(good.sum())
    mask=mask[~good];d=d[~good];n0=n0[~good];h2=h2[~good];cn=cn[~good]
    if not len(mask):return counts,bad
    ham=np.zeros(len(mask),dtype=bool)
    for j,(_,pp) in zip(jm,fs):
        if pp-j.bit_count()<=-(r-1):ham|=((mask&j)==j)
    counts['ham']=int(ham.sum())
    mask=mask[~ham];d=d[~ham];n0=n0[~ham];h2=h2[~ham];cn=cn[~ham]
    if not len(mask):return counts,bad
    s=np.zeros(len(mask),dtype=np.int64);mx=np.zeros(len(mask),dtype=np.int64)
    for v in range(k):
        incident=sum(1<<i for i,(u,w) in enumerate(E) if v in (u,w));deg=incident.bit_count()
        b=np.maximum(0,2-deg+np.bitwise_count(mask&incident).astype(np.int64));s+=b;mx=np.maximum(mx,b)
    h2=np.maximum(h2,np.maximum(2*(r-1-d)+s,2*(r-1-d+mx)))
    good=vcondition(r,n0,h2,cn,based)&(d<m)
    counts['singleton']=int(good.sum())
    mask=mask[~good]
    if not len(mask):return counts,bad
    counts['residual_raw']=len(mask)
    for mask in orbit_reps(k,E,mask,first):
        counts['residual_orbits']+=1
        D=tuple((mask>>i)&1 for i in range(m));DD=np.array(D,dtype=bool);d=mask.bit_count();n0=2*m-d-(r-1)
        C=Q(basep-sum(z for z,dd in zip(basez,D) if dd),based)
        h0=max(0,r-1-d);b=np.maximum(0,2-cuts@(~DD));sing=[(1<<i)-1 for i in range(k-1)]+[(1<<(k-1))-2]
        h=max(Q(h0),Q(r-1-d)+Q(int(b[sing].sum()),2),Q(r-1-d)+int(b.max()))
        if d<m and conditions(r,n0,h,C)[0]:counts['cut']+=1;continue
        h=max(Q(h0),Q(r-1-d)+lower(cuts,DD,b))
        if d==m:
            g=min(pp-(j&mask).bit_count() for j,(_,pp) in zip(jm,fs))
            if Q(n0+r-1+g,n0+h)>target(n0):bad.append((idx,k,E,mask,n0,str(h),str(g),'all direct'))
            counts['all']+=1;continue
        if conditions(r,n0,h,C)[0]:counts['lower']+=1;continue
        C,_=upper(A,p,DD)
        if conditions(r,n0,h,C)[0]:counts['both']+=1;continue
        cc=min((pp-j.bit_count() for j,(_,pp) in zip(jm,fs) if (j&mask)==j),default=999)
        bad.append((idx,k,E,mask,n0,str(h),str(C),cc));counts['bad']+=1
    return counts,bad

if __name__=='__main__':
    r=int(sys.argv[1]);ks=[(k,list(map(tuple,E))) for k,E in json.load(open('augment-rank%d.json'%r))]
    lo,hi=map(int,sys.argv[2:4]);t=time.time();tot=Counter();bad=[]
    for i in range(lo,min(hi,len(ks))):
        c,b=process_vector(i,*ks[i],r);tot.update(c);bad+=b
        if i%20==0 or b or i==hi-1:print('kernel',i,'k',ks[i][0],'counts',dict(tot),'sec',round(time.time()-t,1),flush=True)
        for x in b:print('BAD',x,flush=True)
    print('FINAL',lo,hi,dict(tot),'bad',len(bad),'sec',time.time()-t,flush=True)
    json.dump({'counts':dict(tot),'bad':bad},open('rank-vector-%d-%d-%d.json'%(r,lo,hi),'w'))
    assert not bad
