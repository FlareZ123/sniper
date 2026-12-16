"""Exact parametric cycle-rank sweep: batched reusable primal/dual certificates.
Uses float LP only to propose rational witnesses; no floating verdicts.
Input kernel list from kernel-ear-generator.py; outputs exact per-range summary.
Requires NumPy >=2 and SciPy.
"""
from fractions import Fraction as Q
from math import lcm
from collections import Counter
import numpy as np
from scipy.optimize import linprog
import json,sys,time

def structure(k,E):
    m=len(E); cuts=np.empty((2**(k-1)-1,m),dtype=np.int64)
    ss=np.arange(1,1<<(k-1),dtype=np.int64)
    for i,(u,v) in enumerate(E):cuts[:,i]=((ss>>u)^(ss>>v))&1
    cutmask=cuts@ (1<<np.arange(m,dtype=np.int64))
    adj=[[] for _ in range(k)]; parent=list(range(k)); extra=[]
    def root(v):
        while parent[v]!=v:parent[v]=parent[parent[v]];v=parent[v]
        return v
    for i,(u,v) in enumerate(E):
        a,b=root(u),root(v)
        if a!=b:parent[a]=b;adj[u].append((v,i));adj[v].append((u,i))
        else:extra.append(i)
    def path(u,v,p):
        if u==v:return 0
        for w,i in adj[u]:
            if w==p:continue
            z=path(w,v,u)
            if z>=0:return z|(1<<i)
        return -1
    ev=[0]
    for i in extra:
        u,v=E[i]; b=(1<<i)|path(u,v,-1); ev += [x^b for x in ev]
    assert len(set(ev))==1<<(m-k+1)
    J=np.array([((1<<m)-1)^f for f in ev],dtype=np.int64)
    A=((J[:,None]>>np.arange(m))&1).astype(np.int64);p=[]
    for f in ev:
        parent[:]=range(k);parity=0
        for i,(u,v) in enumerate(E):
            if f>>i&1:parent[root(u)]=root(v);parity^=(1<<u)|(1<<v)
        assert parity==0;p.append(2*(len({root(v) for v in range(k)})-1))
    return cuts,cutmask,A,np.array(p,dtype=np.int64),J

def exact_vector(x,maxden=10000):
    z=[Q(float(v)).limit_denominator(maxden) for v in x];assert all(v>=0 for v in z)
    den=lcm(*(v.denominator for v in z));assert 0<den<10**10
    return np.array([int(v*den) for v in z],dtype=np.int64),den

def upper(A,p,D,objective_D=None):
    if objective_D is None:objective_D=D
    ii=np.flatnonzero(~D);c=p-A@objective_D
    kw=dict(A_ub=A.T[ii],b_ub=np.full(len(ii),1/3)) if len(ii) else {}
    res=linprog(c,**kw,A_eq=np.ones((1,len(A))),b_eq=[1],bounds=(0,None),method='highs')
    assert res.success
    x,den=exact_vector(res.x);assert int(x.sum())==den
    z=x@A;assert np.all(3*z[ii]<=den)
    return int(x@p),z,den

def lower(cuts,D,b):
    c=2-D.astype(np.int64)
    active=np.flatnonzero(b>0)
    if not len(active):return np.array([],dtype=np.int64),np.array([],dtype=np.int64),1,np.zeros(len(D),dtype=np.int64)
    res=linprog(c,A_ub=-cuts[active],b_ub=-b[active],bounds=(0,None),method='highs')
    assert res.success
    y,den=exact_vector(-res.ineqlin.marginals)
    good=y>0;active=active[good];y=y[good]
    assert np.all(y<=2*den) and 4*den*len(y)<2**63
    load=y@cuts[active];assert np.all(load<=c*den)
    return active,y,den,load

def patterns(E):
    first=[i for i,e in enumerate(E) if i==0 or e!=E[i-1]]
    a=np.arange(1<<len(first),dtype=np.int64);mask=np.zeros(len(a),dtype=np.int64)
    for j,i in enumerate(first):mask|=((a>>j)&1)<<i
    return first,mask

def vconditions(r,n0,hn,hd,cn,cd):
    assert 0<hd<10**10 and 0<cd<10**10
    assert int(np.max(n0))<100 and int(np.max(np.abs(cn)))<100*cd
    assert int(np.max(hn))<100*hd and np.all(hn>=0)
    result=np.ones(len(n0),dtype=bool)
    for t in range(3):
        n=np.maximum(n0,7);n=n+(t-n)%3
        U=n+r-1+(cd*(n-n0)+3*cn)//(3*cd)
        A=3*hd*U*(2*n+t)-(4*(2*n+t)-12)*(n*hd+hn)
        A3=3*hd*(U+4)*(2*n+6+t)-(4*(2*n+6+t)-12)*((n+3)*hd+hn)
        result&=(A<=0)&(A3<=A)
    for n in range(int(n0.min()),7):
        U=n+r-1+(cd*(n-n0)+3*cn)//(3*cd)
        result&=(n0>n)|(hd*U<=hd*n+hn)
    return result

def cost_for(mask,cert):
    base,z,den=cert;cn=np.full(len(mask),base,dtype=np.int64)
    for i,x in enumerate(z):
        if x:cn-=((mask>>i)&1)*x
    return cn,den

def valid_upper(mask,cert):
    _,z,den=cert;required=sum(1<<i for i,x in enumerate(z) if 3*x>den)
    return (mask&required)==required

def singleton_h(r,k,E,mask,d):
    s=np.zeros(len(mask),dtype=np.int64);mx=np.zeros(len(mask),dtype=np.int64)
    for v in range(k):
        inc=sum(1<<i for i,e in enumerate(E) if v in e)
        b=np.maximum(0,2-inc.bit_count()+np.bitwise_count(mask&inc).astype(np.int64));s+=b;mx=np.maximum(mx,b)
    return np.maximum(2*np.maximum(0,r-1-d),np.maximum(2*(r-1-d)+s,2*(r-1-d+mx)))

def target(n):return Q(1) if n<=6 else Q(4,3)-2/(Q(n)+Q(n%3,2))

def process(idx,k,E,r):
    m=len(E); cuts,cutmask,A,p,J=structure(k,E);first,mask=patterns(E)
    counts=Counter(total=len(mask));bad=[]
    zero=np.zeros(m,dtype=bool);obj=zero.copy();obj[first]=True
    globalcert=upper(A,p,zero,obj);cp,z,den=globalcert
    B=Q(2*(r-1-k),3)+Q(cp,den)+sum(Q(1,3)-Q(int(z[i]),den) for i in first)
    if B<=-2:counts['global']=len(mask);return counts,bad
    d=np.bitwise_count(mask).astype(np.int64);n0=2*m-d-(r-1)
    ham=np.zeros(len(mask),dtype=bool)
    for j,pp in zip(map(int,J),p):
        if int(pp)-j.bit_count()<=-(r-1):ham|=((mask&j)==j)
    counts['ham']=int(ham.sum());mask=mask[~ham];d=d[~ham];n0=n0[~ham]
    if not len(mask):return counts,bad
    h2=singleton_h(r,k,E,mask,d)
    alld=np.flatnonzero(d==m)
    for ix in alld:
        D=np.ones(m,dtype=bool);b=np.maximum(0,2-cuts@(~D));active,y,hd,load=lower(cuts,D,b)
        h=max(Q(0),Q(r-1-m)+Q(int(y@b[active]),hd))
        g=min(int(pp)-j.bit_count() for pp,j in zip(p,map(int,J)))
        if Q(int(n0[ix])+r-1+g,Q(int(n0[ix]))+h)>target(int(n0[ix])):bad.append((idx,int(mask[ix]),'all',str(h),g))
    counts['all']=len(alld);keep=d<m;mask=mask[keep];d=d[keep];n0=n0[keep];h2=h2[keep]
    if not len(mask):return counts,bad
    basecert=upper(A,p,zero);certs=[globalcert,basecert]
    def filter_upper(cert,name):
        nonlocal mask,d,n0,h2
        if not len(mask):return
        cn,cd=cost_for(mask,cert)
        good=valid_upper(mask,cert)&vconditions(r,n0,h2,2,cn,cd)
        counts[name]+=int(good.sum());keep=~good;mask=mask[keep];d=d[keep];n0=n0[keep];h2=h2[keep]
    for cert in certs:filter_upper(cert,'shared')
    while len(mask):
        sel=len(mask)-1;chosen=int(mask[sel]);DD=((chosen>>np.arange(m))&1).astype(bool)
        b=np.maximum(0,2-cuts@(~DD));active,y,hd,load=lower(cuts,DD,b)
        forbidden=sum(1<<i for i,x in enumerate(load) if x>hd)
        valid=(mask&forbidden)==0
        hn=(r-1-d)*hd
        for s,weight in zip(active,y):
            c=int(cutmask[s]);bvec=np.maximum(0,2-c.bit_count()+np.bitwise_count(mask&c).astype(np.int64));hn+=weight*bvec
        hn=np.maximum(2*hn,h2*hd);hd2=2*hd
        good=np.zeros(len(mask),dtype=bool)
        for cert in certs:
            cn,cd=cost_for(mask,cert);good|=valid&valid_upper(mask,cert)&vconditions(r,n0,hn,hd2,cn,cd)
        if not good[sel]:
            cert=upper(A,p,DD);certs.append(cert)
            cn,cd=cost_for(mask,cert)
            good|=valid&valid_upper(mask,cert)&vconditions(r,n0,hn,hd2,cn,cd)
            if not good[sel]:
                bad.append((idx,chosen,int(n0[sel]),str(Q(int(hn[sel]),hd2)),str(Q(int(cn[sel]),cd))))
                good[sel]=True;counts['bad']+=1
            counts['new_upper']+=1
        counts['dual_batches']+=1;counts['dual_covered']+=int(good.sum())
        keep=~good;mask=mask[keep];d=d[keep];n0=n0[keep];h2=h2[keep]
        if len(mask) and counts['new_upper']:filter_upper(certs[-1],'new_upper_only')
    return counts,bad

if __name__=='__main__':
    r=int(sys.argv[1]);ks=[(k,list(map(tuple,E))) for k,E in json.load(open('augment-rank%d.json'%r))]
    lo,hi=map(int,sys.argv[2:4]);t=time.time();tot=Counter();bad=[]
    for i in range(lo,min(hi,len(ks))):
        c,b=process(i,*ks[i],r);tot.update(c);bad+=b
        if i%20==0 or b or i==hi-1:print('kernel',i,'k',ks[i][0],'counts',dict(tot),'sec',round(time.time()-t,1),flush=True)
        for x in b:print('BAD',x,flush=True)
    print('FINAL',lo,hi,dict(tot),'bad',len(bad),'sec',time.time()-t,flush=True)
    json.dump({'counts':dict(tot),'bad':bad},open('rank-batch-%d-%d-%d.json'%(r,lo,hi),'w'))
    assert not bad
