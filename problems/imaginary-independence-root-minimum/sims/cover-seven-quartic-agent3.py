#!/usr/bin/env python3
"""Exact seven-cover restrictions; imports Agent3's earlier interval checker."""
from fractions import Fraction
from math import comb
from itertools import combinations
import importlib.util
from pathlib import Path
import numpy as np
spec=importlib.util.spec_from_file_location("chain_certificate",Path(__file__).with_name("monotone-chain-quartic-agent3.py"))
C=importlib.util.module_from_spec(spec);spec.loader.exec_module(C)
SHAPES={
(3,1):[(0,0,1,0),(1,0,2,0),(1,0,2,1),(1,0,3,0),(2,0,5,1),(4,0,8,3),(9,1,20,7)],
(4,1):[(0,0,1,0),(1,0,2,0),(1,0,3,0),(3,2,8,1),(3,2,10,1),(4,2,10,1)],
(5,1):[(0,0,1,0),(1,0,2,0),(1,0,3,-1),(1,0,3,0),(1,0,4,-1),(2,1,5,0),(7,3,16,0),(21,9,50,-4),(22,10,50,1)],
(6,1):[(0,0,1,0),(1,0,2,0),(1,0,3,-1),(1,0,3,0),(1,1,3,0),(2,1,4,0),(2,1,5,-1),(5,2,10,-1),(24,10,50,-5)],
(4,2):[(0,0,1,0),(1,0,2,0),(1,0,2,1),(2,0,3,2),(3,0,5,3),(4,0,8,3),(8,1,16,6)]}
VC={32767:[([0,1,2,3,4,5],11,(2,0,5,1)),([6],3,(190,0,500,61))],
65535:[([0,1,2,3,4,5],11,(3,0,8,1)),([6],5,(2,0,5,1))],
131071:[([0,1,2,3,4,5],11,(3,0,8,1)),([6],7,(2,0,5,1))],
262143:[([0,1,2],12,(2,0,5,1)),([3,4,5],11,(67,0,200,19)),([6],9,(2,0,5,1))],
524287:[([0,1,2,3,4,5],12,(3,0,8,1)),([6],11,(2,0,5,1))],
1048063:[([0,1,2],11,(1,0,3,0)),([3,4,5,6],11,(3,0,8,1))],
1048575:[([0,1,2,3,4],13,(3,0,8,1)),([5,6],13,(2,0,5,1))],
2097151:[([0,1,2,3,4,5,6],15,(190,0,500,61))]}
WEIGHTS=[(0,0,1,0),(1,0,2,0),(1,0,2,1),(1,0,3,0),(2,0,5,1),(4,0,8,3),(9,1,20,7),(45,-7,50,26),(3,-3,3,-1),(18,-17,20,-8),(4,-2,8,-3),(9219,-6361,10000,-229),(2,-2,1,0),(1,0,3,-1),(2,-1,1,0),(2,0,1,1),(4,-1,16,-6),(11,-3,32,-12),(21,-6,50,-16),(4,-4,2,-1),(8,-3,3,1),(30,-32,27,-12),(3,-1,1,1),(3,-1,3,1),(1,0,4,0),(523,-110,2000,-807),(3,0,1,1),(32,-12,28,9),(2,0,8,1),(9,1,32,-11),(18,-6,32,-3),(4,-5,2,-1),(10,-6,4,-1),(200,-142,92,-31),(8,-2,32,3),(5,0,16,-6),(5,-1,16,-7),(142,21,500,-166),(3,-2,8,-5),(769,-1000,406,-236),(12,-6,32,-19),(18,-10,50,-30),(73,-40,200,-120),(65,-15,200,-92),(15,-20,12,-10),(25,-32,20,-15),(26,-3,100,11),(6,-1,10,2),(8,-2,3,2),(323,-75,1000,-461)]

def powi(x,n):
    v=C.I(1)
    for _ in range(n):v=C.mul(v,x)
    return v

def moduli(a,b):
    delta=C.sqrt(C.I(a*a-4*b))
    for sign in [-1,1]:
        u=C.div(C.add(C.I(a),C.times(sign,delta)),C.I(2*b));t=C.sqrt(u);rho=C.sqrt(C.div(C.I(1),C.add(C.I(1),u)))
        yield t,rho

def degree_cap(a,b,w,D):
    k=6;R=200
    lower=Fraction(C.chain_lower(k,R,a,b,w,True),C.S)-(2**k-1)*sum(abs(t) for t in w)*Fraction(19,20)**(R+1-k)
    err=C.I(0)
    for j,(t,rho) in enumerate(moduli(a,b)):
        v=C.mul(C.mul(powi(rho,D),t),powi(C.add(C.I(1),t),6))
        err=C.add(err,C.times(abs(w[2*j])+abs(w[2*j+1]),v))
    assert lower>Fraction(err[1],C.S)
    return lower-Fraction(err[1],C.S)

def costs(k,R,a,b,w):
    vals={}
    for j,z in enumerate(C.roots(a,b)):
        z1=(C.sub(C.I(1),z[0]),C.neg(z[1]));t=C.ONE
        for s in range(1,k+1):
            t=C.cmul(t,z1);v=t
            for d in range(s,R+1):
                x=C.add(C.times(w[2*j],v[0]),C.times(w[2*j+1],v[1]))
                vals[s,d]=vals.get((s,d),0)+x[0]
                v=C.cmul(v,z)
    return vals

def stop_minima(k,cap,a,b,w,R=None):
    infinite=R is not None
    if not infinite:R=k*cap
    val=costs(k,R,a,b,w);ans=[];N=R+int(infinite)
    for l in range(1,k+1):
        nxt=[0]*(N+1)
        for s in range(l,0,-1):
            here=[None]*(N+1)
            if infinite:here[N]=nxt[N]
            for d in range(R if infinite else s*cap,s-1,-1):
                v=None if nxt[d] is None else comb(k,s)*val[s,d]+nxt[d]
                other=here[d+1] if d<N else None
                here[d]=other if v is None else (v if other is None else min(v,other))
            for d in range(s-1,-1,-1):here[d]=here[s]
            nxt=here
        assert nxt[1] is not None
        ans.append((w[0]+w[2])*C.S+nxt[1])
    return ans

def mix(k,ws,mins):
    ps=[Fraction(ws[s-1],comb(k,s)) for s in range(1,k+1)]+[Fraction(0)]
    assert ps[0]==1 and all(ps[i]>=ps[i+1] for i in range(k))
    return sum((ps[i]-ps[i+1])*mins[i] for i in range(k))

def graph(m):
    adj=[0]*7;p=0
    for j in range(1,7):
        for i in range(j):
            if m>>p&1:adj[i]|=1<<j;adj[j]|=1<<i
            p+=1
    cs=[];ok=[True]+[False]*127
    for s in range(1,128):
        v=(s&-s).bit_length()-1;t=s&(s-1);ok[s]=ok[t] and adj[v]&t==t
        if ok[s]:cs.append(s)
    twin=[]
    for i in range(7):
        for g in twin:
            j=g[0]
            if adj[i]&~(1<<j)==adj[j]&~(1<<i):g.append(i);break
        else:twin.append([i])
    mask=np.array([[(s>>i)&1 for i in range(7)] for s in cs],dtype=np.int16);ss=mask.sum(axis=1)
    return mask,ss,twin

def caps(m):
    mask,ss,twin=graph(m);cap=[None]*7;R=160
    for vs,D,w in VC[m]:
        mins=stop_minima(6,None,3,1,w,R)
        assert all(100*C.S<=81*(C.S+C.div(C.add(C.I(3),C.times(sign,C.sqrt(C.I(5)))),C.I(2))[0]) for sign in (-1,1))
        tail=63*sum(abs(t) for t in w)*Fraction(9,10)**(R+1-6)
        for v in vs:
            wc=[int(((mask[:,v]==0)&(ss==s)).sum()) for s in range(1,7)]
            tc=[int(((mask[:,v]==1)&(ss==s)).sum()) for s in range(1,8)]
            low=mix(6,wc,mins)/C.S-tail
            err=C.I(0)
            for j,(t,rho) in enumerate(moduli(3,1)):
                for s in range(1,8):
                    err=C.add(err,C.times(tc[s-1]*(abs(w[2*j])+abs(w[2*j+1])),C.mul(powi(rho,max(D,s)),powi(t,s))))
            assert low>Fraction(err[1],C.S),(m,v,low-Fraction(err[1],C.S))
            assert cap[v] is None;cap[v]=D-1
    assert all(c is not None for c in cap)
    return np.array(cap,dtype=np.int16)

class Tables:
    def __init__(self):
        self.const=np.array([(w[0]+w[2])*10**9 for w in WEIGHTS],dtype=np.int64)
        self.tables=[None]+[np.zeros((len(WEIGHTS),s*15+1,s*15+1),dtype=np.int64) for s in range(1,8)]
        for j,w in enumerate(WEIGHTS):
            val=costs(7,105,3,1,w)
            for s in range(1,8):
                d=s*15+1;row=np.array([0]*s+[val[s,i]*10**9//C.S for i in range(s,d)],dtype=np.int64)
                for l in range(s,d):self.tables[s][j,l,l:]=np.minimum.accumulate(row[l:])
        assert 128*(1+max(sum(abs(t) for t in w) for w in WEIGHTS))*10**9<2**63
    def excludes(self,ss,ll,hh):
        assert np.all(ss<=ll) and np.all(ll<=hh) and np.all(hh<=15*ss)
        m=self.const.copy()
        for s in range(1,8):
            ids=np.flatnonzero(ss==s)
            if len(ids):m+=self.tables[s][:,ll[ids],hh[ids]].sum(axis=1)
        return m.max()>0

def degree_leaves(m,tab):
    mask,ss,twin=graph(m);cap=caps(m);stack=[(np.ones(7,dtype=np.int16),cap)];nodes=0;bad=[]
    while stack:
        lo,hi=stack.pop();nodes+=1
        for g in twin:
            lo[g]=np.maximum.accumulate(lo[g]);hi[g]=np.minimum.accumulate(hi[g][::-1])[::-1]
        if np.any(lo>hi):continue
        ll=np.maximum(ss,np.max(mask*lo,axis=1));hh=mask@hi
        if np.any(ll>hh) or tab.excludes(ss,ll,hh):continue
        w=hi-lo;j=int(w.argmax())
        if w[j]==0:bad.append(lo.tolist());continue
        mid=(int(lo[j])+int(hi[j]))//2
        a,b=lo.copy(),hi.copy();b[j]=mid;stack.append((a,b));a,b=lo.copy(),hi.copy();a[j]=mid+1;stack.append((a,b))
    return nodes,bad

def parts(ds):
    c=[];val=[]
    def rec(i):
        if i==len(ds):yield tuple(c);return
        for j,d in enumerate(val):
            if d==ds[i]:
                c.append(j);yield from rec(i+1);c.pop()
        c.append(len(val));val.append(ds[i]);yield from rec(i+1);val.pop();c.pop()
    yield from rec(0)

def part_bounds(mask,ss,ds,p):
    c=max(p)+1;dd=np.array([ds[p.index(j)] for j in range(c)],dtype=np.int16)
    cl=np.zeros((len(ss),c),dtype=np.int16)
    for i,j in enumerate(p):cl[:,j]|=mask[:,i]
    hh=cl@dd;ll=np.maximum(ss,np.max(cl*dd,axis=1))
    for d in set(dd):
        num=cl[:,dd==d].sum(axis=1)
        for n in range(2,c+1):
            u=int(d)
            while comb(u,int(d))<n:u+=1
            ll=np.maximum(ll,np.where(num>=n,u,0))
    return ll,hh,cl,dd

def pair_search(tab,ss,l0,h0,cl,dd):
    c=len(dd);pairs=list(combinations(range(c),2));assert c>1
    pm=np.array([cl[:,i]*cl[:,j] for i,j in pairs],dtype=np.int16).T
    dsum=cl@dd;psum=np.array([dd[i]+dd[j] for i,j in pairs],dtype=np.int16);card=cl.sum(axis=1)
    L=np.array([max(dd[i],dd[j])+int(dd[i]==dd[j]) for i,j in pairs],dtype=np.int16);U=psum.copy()
    ix={e:i for i,e in enumerate(pairs)}
    def idx(i,j):return ix[tuple(sorted((i,j)))]
    tri=np.array([(idx(i,j),idx(i,v),idx(j,v),dd[v]) for i,j in pairs for v in range(c) if v not in (i,j)],dtype=np.int16)
    a,b,cc,e=tri.T if len(tri) else ([],[],[],[])
    stack=[(L,U)];nodes=0;bad=[]
    while stack:
        l,h=stack.pop();nodes+=1
        if len(tri):
            for _ in range(c):
                oldl=l.copy();oldh=h.copy()
                np.minimum.at(h,a,h[b]+h[cc]-e);np.maximum.at(l,b,l[a]-h[cc]+e);np.maximum.at(l,cc,l[a]-h[b]+e)
                if np.any(l>h) or (np.array_equal(oldl,l) and np.array_equal(oldh,h)):break
        if np.any(l>h):continue
        ll=np.maximum(l0,dsum-pm@(psum-l));ll=np.maximum(ll,np.max(pm*l,axis=1))
        M=np.zeros((c,c),dtype=np.int16);np.fill_diagonal(M,dd)
        for k,(i,j) in enumerate(pairs):M[i,j]=M[j,i]=h[k]
        ub=cl@M-(card[:,None]-1)*dd;ub=np.where(cl,ub,32767);hh=np.minimum(h0,np.min(ub,axis=1))
        if np.any(ll>hh) or tab.excludes(ss,ll,hh):continue
        w=h-l
        if w.max()==0:bad.append(l.tolist());continue
        j=int(np.argmax(w*(pm.sum(axis=0)+1)));mid=(int(l[j])+int(h[j]))//2
        x,y=l.copy(),h.copy();y[j]=mid;stack.append((x,y));x,y=l.copy(),h.copy();x[j]=mid+1;stack.append((x,y))
    return nodes,bad

def run(m,tab):
    n,bad=degree_leaves(m,tab);print('degree',m,n,len(bad),flush=True);mask,ss,_=graph(m);np_,ns,nb=0,0,0
    for ds in bad:
        for p in parts(ds):
            np_+=1;l,h,cl,dd=part_bounds(mask,ss,ds,p)
            if np.any(l>h) or tab.excludes(ss,l,h):continue
            if len(dd)==1:print('one class residual',m,ds,p);nb+=1;continue
            nn,bb=pair_search(tab,ss,l,h,cl,dd);ns+=nn;nb+=len(bb)
            if bb:print('pair residual',m,ds,p,bb[:3],len(bb),flush=True)
    print('result',m,'degree nodes',n,'parts',np_,'pair nodes',ns,'residual',nb,flush=True)
    return nb

def shapes():
    import tempfile,subprocess
    with tempfile.TemporaryDirectory() as d:
        exe=Path(d)/"census"
        subprocess.run(["g++","-O2","-std=c++17",str(Path(__file__).with_name("cover-seven-clique-types-agent3.cpp")),"-o",str(exe)],check=True)
        data=subprocess.check_output([str(exe)],text=True)
    alltypes=[(int(l.split()[0]),tuple(map(int,l.split()[1:]))) for l in data.splitlines()]
    allv={v for m,v in alltypes};assert len(alltypes)==1044 and len(allv)==152
    cases=[(3,1,16),(4,1,20),(5,1,19),(6,1,19),(4,2,35)]
    expected=[8,8,5,2,23]
    for (a,b,D),(a1,b1,w),n in zip(cases,C.ALL,expected):
        assert (a,b)==(a1,b1)
        print('cap',a,b,D-1,'margin >=',degree_cap(a,b,w,D)*10**6//1,'/ 10^6',flush=True)
        mins={w:stop_minima(7,D-1,a,b,w) for w in SHAPES[a,b]}
        bad={v for v in allv if all(mix(7,v,ms)<=0 for ms in mins.values())}
        residual=[m for m,v in alltypes if v in bad]
        assert len(bad)==n
        if (a,b) in [(3,1),(4,1)]:assert residual==list(VC)
        if (a,b)==(5,1):assert residual==[131071,262143,524287,1048575,2097151]
        if (a,b)==(6,1):assert residual==[1048575,2097151]
        print('shape',a,b,'excluded',len(allv)-len(bad),'residual',len(bad),'types',residual,flush=True)

if __name__=='__main__':
    import sys
    if not sys.argv[1:]:shapes();todo=list(VC)[:-2]
    else:todo=list(map(int,sys.argv[1:]))
    tab=Tables()
    for m in todo:assert run(m,tab)==0
