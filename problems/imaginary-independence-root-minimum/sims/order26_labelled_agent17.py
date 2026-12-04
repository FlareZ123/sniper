#!/usr/bin/env python3
"""Three private-bearing vertices, five labelled free vertices."""
from collections import defaultdict
from functools import lru_cache
import private2 as P
B=P.B;C=B.C
B.poly=lru_cache(None)(B.poly)
N=18; p=3; r=5; R=(1<<r)-1
CLUTTERS=((),(3,),(7,),(15,),(3,5),(3,12),(3,13),(7,11))
@lru_cache(None)
def subs(u):
 return tuple(v for v in range(u+1) if v&u==v)
def build(MIN,mode=0):
    n=N-p-len(MIN); m={u:sum(a&u==a for a in MIN) for u in range(R+1)}
    M=B.Model();V={}
    for u in range(R+1):
        cap=min(n,N-9+u.bit_count()-m[u])
        for j in range(p+1):
            v=([n] if u==R and j==p else [0] if j==0 and m[u]==0 else list(range(cap+1)))
            V[u,j]=v;M.group(('p',u,j),v)
    P=lambda u,j,h:M.idx[(('p',u,j),h)]
    def add(d,e,s=1):
        for i,v in e.items():d[i]+=s*v
    @lru_cache(None)
    def tail(u,j,t):return {P(u,j,h):1 for h in V[u,j] if h>=t}
    for k in range(4):
        M.eq({P(u,j,h):C(p,j)*B.poly(j+m[u]+h,8-u.bit_count()-j)[k] for (u,j),v in V.items() for h in v},tag='root')
    d=defaultdict(int)
    for i in range(r):
        u=R^(1<<i)
        for h in V[u,p]:d[P(u,p,h)]-=p+m[u]+h
    for h in V[R,p-1]:d[P(R,p-1,h)]-=p*(p-1+m[R]+h)
    M.row(d,113-8*N,tag='cross cap')
    for u in range(R+1):
        for k in range(p+1):
            for t in range(1,n+1):
                d={}
                for w in subs(u):
                    for j in range(k+1):
                        s=-(-1)**((u^w).bit_count()+k-j)*C(k,j)
                        for h in V[w,j]:
                            if h>=t:d[P(w,j,h)]=s*C(h,t)
                M.row(d,tag='union transform')
    for u in range(R+1):
        for j in range(p+1):
            targets=[(u|(1<<i),j) for i in range(r) if not(u&(1<<i))]
            if j<p:targets.append((u,j+1))
            for w,k in targets:
                for t in range(1,n+1):
                    d=defaultdict(int);add(d,tail(u,j,t));add(d,tail(w,k,t),-1);M.row(d,tag='monotone')
    for u in range(R+1):
        for j in range(p):
            for k in range(j+1,p):
                for t in range(N+1):
                    d={P(u,j,h):max(0,(p-k)*(N-j-m[u]-h)-(p-j)*t) for h in V[u,j]}
                    d.update({P(u,k,h):-(p-j)*max(0,N-k-m[u]-h-t) for h in V[u,k]});M.row(d,tag='coverage Jensen')
    for u in range(R+1):
        for w in range(u,R+1):
            if u|w!=R:continue
            if mode==0 and (u.bit_count()<4 or w.bit_count()<4):continue
            z=u&w
            for j in range(p+1):
                for k in range(p+1):
                    if j+k<p or (u==w and j>k):continue
                    l=j+k-p
                    for a in range(1,max(V[u,j])+1):
                        for b in range(max(1,n+1-a),max(V[w,k])+1):
                            d=defaultdict(int);add(d,tail(u,j,a));add(d,tail(w,k,b));add(d,tail(z,l,a+b-n),-1);M.row(d,1,tag='labelled union overlap')
    b1={}
    for (u,j),v in V.items():
        e=8-u.bit_count()-j
        for h in v:
            a=j+m[u]+h
            c=(-1)**e*(-e if a==0 else 1 if a==1 else 0)*C(p,j)
            if c:b1[P(u,j,h)]=c
    return M,V,b1
@lru_cache(None)
def profiles(n,cap,a0,full):
    out=set()
    for a in ([0] if a0 else range(cap+1)):
        zs=[n] if full else range(a,cap+1)
        for z in zs:
            d=z-a
            for b0 in range(d//3+1):
                for b1 in range(b0,(d-b0)//2+1):
                    for b2 in range(b1,d-b0-b1+1):
                        s=(a+b0,a+b1,a+b2)
                        if s[-1]>cap:continue
                        e=d-b0-b1-b2
                        for c0 in range(e+1):
                            t0=a+b1+b2+c0
                            if t0>cap:continue
                            for c1 in range(e-c0+1):
                                t1=a+b0+b2+c1
                                if t1>cap:continue
                                for c2 in range(e-c0-c1+1):
                                    t2=a+b0+b1+c2
                                    if t2>cap:continue
                                    out.add((a,*s,*sorted((t0,t1,t2)),z))
    return tuple(sorted(out))
def local_cut(M,V,x,u,MIN,seen,limit=60):
    import numpy as np
    from scipy.optimize import linprog
    from scipy.sparse import coo_matrix
    n=N-p-len(MIN);cap=max(V[u,1]);a0=(V[u,0]==[0]);full=u==R
    pp=profiles(n,cap,a0,full)
    ix={};inds=[]; vals=[]
    for j in range(p+1):
        for h in V[u,j]:
            ix[j,h]=len(inds);idx=M.idx[(('p',u,j),h)];inds.append(idx);vals.append(C(p,j)*x[idx])
    idxs=np.array([[ix[0,a],*(ix[1,b] for b in (b0,b1,b2)),*(ix[2,b] for b in (c0,c1,c2)),ix[3,z]] for a,b0,b1,b2,c0,c1,c2,z in pp],dtype=np.int32)
    vals=np.array(vals);L=len(inds)
    active=[0,len(pp)-1];aset=set(active)
    for it in range(limit):
        a=idxs[active];nr=len(active)
        rr=np.repeat(np.arange(nr),9);cc=np.column_stack([a,np.full(nr,L)]).ravel();dd=np.tile([1.]*8+[-1.],nr)
        A=coo_matrix((dd,(rr,cc)),shape=(nr,L+1)).tocsr()
        obj=np.r_[-vals,1.]
        res=linprog(obj,A_ub=A,b_ub=np.zeros(nr),bounds=[(-1.,1.)]*L+[(None,None)],method='highs')
        if res.status!=0:return None
        coeff=res.x[:-1];lam=res.x[-1]
        scores=coeff[idxs].sum(axis=1);order=np.argsort(scores)[-min(20,len(scores)):][::-1]
        if scores[order[0]]<=lam+1e-8:
            if -res.fun<1e-7:return None
            ci=np.rint(coeff*10**6).astype('int64');b=int(ci[idxs].sum(axis=1).max());d={}
            for (j,h),k in ix.items():
                if ci[k]:d[inds[k]]=int(ci[k])*C(p,j)
            key=(tuple(sorted(d.items())),b)
            if key in seen:return None
            seen.add(key)
            if sum(v*x[i] for i,v in d.items())<=b+1e-4:return None
            return d,b,('local occupancy',u,tuple(map(int,ci)))
        new=[int(k) for k in order if scores[k]>lam+1e-8 and int(k) not in aset]
        if not new:return None
        active.extend(new);aset.update(new)
    return None
def appendcut(M,V,MIN,tag):
    name,u,ci=tag;assert name=='local occupancy';ci=tuple(ci);n=N-p-len(MIN);cap=max(V[u,1]);a0=V[u,0]==[0];full=u==R
    ix={};inds=[]
    for j in range(4):
        for h in V[u,j]:
            ix[j,h]=len(inds);inds.append(M.idx[(('p',u,j),h)])
    assert len(inds)==len(ci) and all(isinstance(x,int) for x in ci)
    b=max(ci[ix[0,a]]+sum(ci[ix[1,h]] for h in (b0,b1,b2))+sum(ci[ix[2,h]] for h in (c0,c1,c2))+ci[ix[3,z]] for a,b0,b1,b2,c0,c1,c2,z in profiles(n,cap,a0,full))
    d={inds[k]:int(ci[k])*C(3,j) for (j,h),k in ix.items() if ci[k]};M.row(d,b,tag='local profile')
