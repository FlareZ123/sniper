#!/usr/bin/env python3
"""Exact joint histogram/profile certificates for finite image-square collapse.
HiGHS is used only to discover integer multipliers. Verification enumerates all
necessary row histograms and single-color profiles, then computes integer minima.
A nonpositive/unknown search outcome excludes nothing. Supports n=17,m=7 and
n=17,18,m=6. No external solver for verification.
"""
import argparse
import itertools as it
import json
from functools import lru_cache
from pathlib import Path
from time import monotonic
import numpy as np

INF=100000

def require(ok,msg='invalid certificate/model'):
    if not ok: raise ValueError(msg)

@lru_cache(maxsize=8)
def compositions(n,m):
    return np.array([np.diff((-1,)+x+(n+m-1,))-1
                     for x in it.combinations(range(n+m-1),m-1)],dtype=np.int16)

@lru_cache(maxsize=4)
def subsets(m):
    return np.array([[s>>z&1 for z in range(m)] for s in range(1,1<<m)],dtype=np.int16).T

@lru_cache(maxsize=128)
def profile_data(n,m,gg0,Fbytes,T):
    """Complete sorted integer profile enumeration and exact one-color cuts."""
    a=n-m;R=(n-1)//2;C=R*a*(a-1)//2
    gg=np.array(gg0,dtype=np.int16);F=np.frombuffer(Fbytes,dtype=np.int32).reshape(a,n+1)
    G=int(gg.sum());gg=np.sort(gg)[::-1]
    result=[]
    def rec(h,mass,I,c,prev):
        r=len(h)
        if r==a:
            if mass>=G: result.append((*h,I,c))
            return
        for x in range(prev+1):
            cc=c+int(F[r,x]);ii=I+r*x
            if cc<=T and ii<=C:rec(h+(x,),mass+x,ii,cc,x)
    rec((),0,0,0,n)
    if not result:return np.empty((0,a),dtype=np.int16),np.empty((0,3),dtype=np.int16)
    raw=np.array(result,dtype=np.int16);out=[];cost=[]
    gc=np.r_[0,gg.cumsum()];gm=np.minimum(np.arange(a+1)[:,None],gg).sum(axis=1)
    k=np.arange(a+1)[None,:,None];grid=np.arange(a+1)[:,None]+np.arange(m+1)[None,:]
    for i in range(0,len(raw),20000):
        r=raw[i:i+20000];hs=r[:,:a];mass=hs.sum(axis=1)
        pref=np.column_stack([np.zeros(len(hs),dtype=np.int64),hs.cumsum(axis=1)])
        trunc=np.minimum(hs[:,:,None],np.arange(n+1)[None,None,:]).sum(axis=1)
        req=pref[:,:,None]+gc[None,None,:];sup=trunc[:,grid]+gm[None,:,None]
        ok=(req<=sup).all(axis=(1,2))
        count=(hs[:,:,None]>=np.arange(n+1)[None,None,:]).sum(axis=1)
        miss=np.minimum(k,count[:,grid]);d=np.maximum(0,(req-sup+miss).max(axis=(1,2)))
        d+=(d^(mass-G))&1
        ok&=(d<=np.minimum(np.minimum(a,mass-G),(hs>0).sum(axis=1)))
        out.append(hs[ok]);cost.append(np.column_stack([r[ok,a],d[ok],r[ok,a+1]-2*r[ok,a]]).astype(np.int16))
    return np.concatenate(out),np.concatenate(cost)

class Model:
    def __init__(self,n,m,record):
        self.n=n;self.m=m;self.a=a=n-m;self.R=R=(n-1)//2;self.C=R*a*(a-1)//2
        require((n,m) in ((17,7),(17,6),(18,6)))
        self.record=list(map(int,record));self.SM=subsets(m);self.TH=compositions(R+1,m)
        if m==7:
            require(len(record)>=m);self.record=self.record[:m]
            mask=self.record;require(all(0<b<1<<m and (b>>i&1) for i,b in enumerate(mask)))
            self.e=e=np.array([b.bit_count()-1 for b in mask]);self.g=g=np.array([[(a-e[b]) if b==z else (mask[b]>>z)&1 for z in range(m)] for b in range(m)],dtype=np.int16)
        else:
            require(len(record)==m*m and all(0<=int(x)<=a for x in record));g=np.array(record,dtype=np.int16).reshape(m,m);self.g=g
            self.e=e=a-np.diag(g);mask=[sum((1<<z) for z in range(m) if g[b,z]) for b in range(m)]
        t=R-m;require((g>=0).all() and (g.sum(axis=1)==a).all() and (np.diag(g)>t).all())
        require(all(g[b,z]<=t for b in range(m) for z in range(m) if z!=b))
        require(all(np.minimum(g[b],g[c]).sum()<=t for b in range(m) for c in range(b)))
        B=g.copy();B[:,0]+=m;H=compositions(n,m)
        ov=np.minimum(H[:,None,:],B[None,:,:]).sum(axis=2)
        v=H[((ov<=R)&(ov>=1)).all(axis=1)&(H<=a+(g>0).sum(axis=0)).all(axis=1)&((H>0)|(e>0)).all(axis=1)]
        hall=np.array([sum((b&s)==b for b in mask) for s in range(1,1<<m)])
        self.v=v=v[(v@self.SM>=hall).all(axis=1)]
        dw=sorted([r for r in range(a) for _ in range(m)]);pw=sorted([r+s for r in range(a) for s in range(r+1,a) for _ in range(m)])
        ld=dw[a-1];lp=pw[a*(a-1)//2-1]
        if a<len(dw):ld=dw[a]
        if a*(a-1)//2<len(pw):lp=pw[a*(a-1)//2]
        D=sum(dw[:a]);P=sum(pw[:a*(a-1)//2]);M=int((g*(g-1)//2).sum());self.S0=self.C-D-P-M
        self.F=[];L=0;self.empty=not len(v)
        if self.empty:return
        for z in range(m):
            p=np.full((a,n+1),INF,dtype=np.int32);proj=set(v[:,z])
            for r in range(a):
                w=sorted([2*(r-ld)]+[r+s-lp for s in range(a) if s!=r]+[2*(r-int(gg)) for gg in g[:,z] if gg])
                val=-sum(min(w0,0) for w0 in w)
                for h in range(len(w)+1):
                    if h in proj and (h or r>=a-e[z]):p[r,h]=val
                    if h<len(w):val+=w[h]
            b=p.min(axis=1);L+=int(b.sum());self.F.append(p-b[:,None])
        self.L=L;self.T=T=2*self.S0-L;self.empty=T<0
        if self.empty:return
        self.ks=[int(v[:,z].max()) for z in range(m)];self.offset=np.r_[0,np.cumsum(self.ks)];self.k=int(self.offset[-1])
        self.X=np.hstack([v[:,z,None]>=np.arange(1,self.ks[z]+1)[None,:] for z in range(m)]).astype(np.int16)
        self.P=[];self.G=[]
        for z in range(m):
            hs,G=profile_data(n,m,tuple(sorted(map(int,g[:,z]))),self.F[z].tobytes(),T)
            if not len(hs):self.empty=True;return
            self.P.append((hs[:,:,None]>=np.arange(1,self.ks[z]+1)[None,None,:]).sum(axis=1).astype(np.int16));self.G.append(G)
        self.cuts=[];self.cutvec=np.empty((len(v),0),dtype=np.int16);self.b=np.array([self.C,a,T-2*self.C],dtype=np.int64)
        self.rectcap=a*np.arange(1,m+1)[None,:]-np.sort(g@self.SM,axis=0)[::-1].cumsum(axis=0).T
        self.hS=v@self.SM;self.isubs=np.array([i-1 for i in range(2,1<<m,2)]);self.iS=self.hS[:,self.isubs]
        self.samples=[set([0]) for _ in range(m+1)]
        for group,F in enumerate([self.X]+[np.hstack([p,g]) for p,g in zip(self.P,self.G)]):
            if F.shape[1]:self.samples[group].update(np.argmin(F,axis=0));self.samples[group].update(np.argmax(F,axis=0))
    def addcuts(self,cuts):
        vs=[];bs=[]
        for c0 in cuts:
            c=tuple(c0)
            if c in self.cuts:continue
            self.cuts.append(c)
            if c[0]=='rect':
                s,k=c[1:];require(1<=s<1<<self.m and 1<=k<=self.m);vs.append(np.maximum(k-self.hS[:,s-1],0));bs.append(int(self.rectcap[s-1,k-1]))
            elif c[0]=='pack':
                th=np.array(c[1:]);require(len(th)==self.m and th.sum()==self.R+1 and (th>=0).all());vs.append((self.v>=th).all(axis=1));bs.append(1)
            elif c[0]=='interval':
                lo=np.array([int(x) for x in c[1]],dtype=np.int16);require(len(lo)==len(self.isubs) and (lo>=0).all() and (lo<=self.R+1).all());w=self.n-self.R-1;vs.append(((self.iS>=lo)&(self.iS<=lo+w)).all(axis=1));bs.append(1)
            elif c[0]=='clique':
                ids=[int(x) for x in c[1:]]
                require(len(ids)>=1 and len(set(ids))==len(ids) and all(0<=i<len(self.v) for i in ids))
                for q,i in enumerate(ids):
                    for j in ids[q+1:]:
                        ov=int(np.minimum(self.v[i],self.v[j]).sum())
                        require(ov==0 or ov>self.R,'invalid row-conflict clique')
                row=np.zeros(len(self.v),dtype=np.int16);row[ids]=1;vs.append(row);bs.append(1)
            else:raise ValueError(c)
        if vs:self.cutvec=np.hstack([self.cutvec,np.array(vs,dtype=np.int16).T]);self.b=np.r_[self.b,np.array(bs,dtype=np.int64)]
        return len(vs)
    def values(self,y,u):
        vals=[self.X@y+self.cutvec@u[3:]]
        for z in range(self.m):
            lo,hi=self.offset[z:z+2];vals.append(-self.P[z]@y[lo:hi]+self.G[z]@u[:3])
        return vals
    def exact(self,y,u):
        require(len(y)==self.k and len(u)==len(self.b));require((u>=0).all() and np.issubdtype(y.dtype,np.signedinteger) and np.issubdtype(u.dtype,np.signedinteger))
        max_coeff=max(self.a,self.m,1,int(np.max(np.abs(self.b))),max(int(np.max(np.abs(g))) for g in self.G))
        require((sum(abs(int(x)) for x in y)+sum(abs(int(x)) for x in u))*max_coeff*(self.a+self.m+1)<2**62,'overflow guard')
        mins=[int(v.min()) for v in self.values(y,u)];gap=self.a*mins[0]+sum(mins[1:])-sum(int(x)*int(b) for x,b in zip(u,self.b));return gap,mins
    def verify(self,c):
        require(c['mask']==self.record)
        if c.get('empty'):require(self.empty);return 1
        require(not self.empty and c['ks']==self.ks);require(self.addcuts(c['cuts'])==len(c['cuts']))
        require(all(type(x) is int for x in c['y']+c['u']))
        y=np.array(c['y'],dtype=np.int64);u=np.array(c['u'],dtype=np.int64)
        gap,mins=self.exact(y,u);require(gap==c['gap'] and mins==c['mins'] and gap>0,'nonpositive or incorrect exact gap');return gap
    def rounded(self,y,u):
        for scale in [10**3,10**5,10**7,10**9,10**11]:
            Y=np.rint(scale*y).astype(np.int64);U=np.maximum(np.rint(scale*u).astype(np.int64),0)
            gap,mins=self.exact(Y,U)
            if gap>0:
                nz=np.flatnonzero(U[3:]);cuts=[self.cuts[i] for i in nz];U=np.r_[U[:3],U[3:][nz]]
                return dict(mask=self.record,ks=self.ks,y=Y.tolist(),u=U.tolist(),cuts=cuts,gap=gap,mins=mins,scale=scale)
        return None
    def matrix(self):
        d=self.k+len(self.b)+self.m+1;mats=[];idx=[]
        for z,S in enumerate(self.samples):
            i=np.array(sorted(S));idx.append(i);mat=np.zeros((len(i),d));mat[:,self.k+len(self.b)+z]=1
            if z==0:mat[:,:self.k]=-self.X[i];mat[:,self.k+3:self.k+len(self.b)]=-self.cutvec[i]
            else:
                lo,hi=self.offset[z-1:z+1];mat[:,lo:hi]=self.P[z-1][i];mat[:,self.k:self.k+3]=-self.G[z-1][i]
            mats.append(mat)
        return np.vstack(mats),idx
    def separate(self,ind,weight):
        sel=ind[weight>1e-8];weights=weight[weight>1e-8];hs=self.hS[sel]
        vals=(np.maximum(np.arange(1,self.m+1)[None,None,:]-hs[:,:,None],0)*weights[:,None,None]).sum(axis=0);viol=vals-self.rectcap
        idx=np.argwhere(viol>1e-7);idx=sorted(idx,key=lambda p0:-viol[tuple(p0)])[:20];cuts=[('rect',int(si+1),int(ki+1)) for si,ki in idx]
        vals=((self.v[sel,None,:]>=self.TH[None,:,:]).all(axis=2)*weights[:,None]).sum(axis=0);ids=np.flatnonzero(vals>1+1e-7);ids=ids[np.argsort(-vals[ids])][:60]
        cuts += [('pack',*map(int,self.TH[i])) for i in ids]
        hs=self.iS[sel];w=self.n-self.R-1;compatible=np.max(np.abs(hs[:,None,:]-hs[None,:,:]),axis=2)<=w
        order=np.argsort(-weights);cand={}
        for seed in order:
            chosen=[int(seed)];allowed=compatible[seed].copy();allowed[seed]=False
            for j in order:
                if allowed[j]:chosen.append(int(j));allowed&=compatible[j];allowed[j]=False
            total=weights[chosen].sum()
            if total<=1+1e-7:continue
            low=hs[chosen].min(axis=0);high=hs[chosen].max(axis=0);lower=np.maximum(0,high-w);upper=np.minimum(low,self.n-w)
            for lo in (lower,upper,(lower+upper)//2):
                c=('interval',''.join(str(int(x)) for x in lo));cand[c]=max(cand.get(c,0),total)
        cuts += [c for c,w0 in sorted(cand.items(),key=lambda x:-x[1])[:40]]
        # Exact row-conflict graph: two A histograms cannot coexist when their
        # overlap is zero or exceeds R. Separate violated weighted clique cuts.
        rows=self.v[sel];ov=np.minimum(rows[:,None,:],rows[None,:,:]).sum(axis=2)
        conflict=(ov==0)|(ov>self.R);np.fill_diagonal(conflict,False)
        order=np.argsort(-weights);candclique={}
        for seed in order:
            chosen=[int(seed)];allowed=conflict[seed].copy();allowed[seed]=False
            for j in order:
                if allowed[j]:
                    chosen.append(int(j));allowed &= conflict[j];allowed[j]=False
            total=weights[chosen].sum()
            if total>1+1e-7:
                ids0=tuple(sorted(int(x) for x in sel[chosen]))
                c=('clique',*ids0);candclique[c]=max(candclique.get(c,0),float(total))
        cuts += [c for c,w0 in sorted(candclique.items(),key=lambda x:-x[1])[:40]]
        return self.addcuts(cuts)
    def solve(self,iters=150,verbose=False):
        from scipy.optimize import linprog
        from scipy import sparse
        if self.empty:return dict(mask=self.record,empty=True)
        for itr in range(iters):
            M,idx=self.matrix();obj=np.r_[np.zeros(self.k),self.b,-self.a,-np.ones(self.m)];bounds=[(-1,1)]*self.k+[(0,1)]*len(self.b)+[(None,None)]*(self.m+1)
            rr=linprog(obj,A_ub=sparse.csr_matrix(M),b_ub=np.zeros(len(M)),bounds=bounds,method='highs')
            if not rr.success:return None
            y=rr.x[:self.k];u=rr.x[self.k:self.k+len(self.b)];q=rr.x[-(self.m+1):];vals=self.values(y,u);mins=[v.min() for v in vals];gap=self.a*mins[0]+sum(mins[1:])-u@self.b
            if verbose and (itr%5==0 or gap>1e-6):print('iter',itr,'master',-rr.fun,'true',gap,'cuts',len(self.cuts),flush=True)
            if gap>1e-7:
                cert=self.rounded(y,u)
                if cert:return cert
            added=0
            for z,v in enumerate(vals):
                bad=np.flatnonzero(v<q[z]-1e-7);count=120 if z==0 else 35
                if len(bad)>count:bad=bad[np.argpartition(v[bad],count-1)[:count]]
                old=len(self.samples[z]);self.samples[z].update(map(int,bad));added+=len(self.samples[z])-old
            if not added:
                if -rr.fun>1e-6:return None
                weights=-rr.ineqlin.marginals[:len(idx[0])]
                if abs(weights.sum()-self.a)>1e-6:return None
                if not self.separate(idx[0],weights):return None
        return None

def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--n',type=int,default=17);ap.add_argument('--m',type=int,default=7);ap.add_argument('--input',type=Path);ap.add_argument('--out',type=Path);ap.add_argument('--verify',type=Path);ap.add_argument('--shard',type=int,default=0);ap.add_argument('--shards',type=int,default=1);ap.add_argument('--max-iters',type=int,default=150);ap.add_argument('--verbose',action='store_true');args=ap.parse_args()
    if args.verify:
        count=0
        for line in args.verify.read_text().splitlines():
            c=json.loads(line);mod=Model(args.n,args.m,c['mask']);mod.verify(c);count+=1
        print('VERIFIED',count);return
    require(args.input and args.out and 0<=args.shard<args.shards)
    seen=set()
    if args.out.exists():
        for line in args.out.read_text().splitlines():
            c=json.loads(line);Model(args.n,args.m,c['mask']).verify(c);seen.add(c['index'])
    with args.out.open('a') as f:
        for i,line in enumerate(args.input.read_text().splitlines()):
            if i%args.shards!=args.shard or i in seen:continue
            t=monotonic();rec=list(map(int,line.split()));mod=Model(args.n,args.m,rec);c=mod.solve(args.max_iters,args.verbose)
            if c:
                c['index']=i;Model(args.n,args.m,c['mask']).verify(c);f.write(json.dumps(c,separators=(',',':'))+'\n');f.flush();print('EXCLUDED',i,c.get('gap','empty'),round(monotonic()-t,3),flush=True)
            else:print('UNRESOLVED',i,round(monotonic()-t,3),flush=True)

if __name__=='__main__':main()
