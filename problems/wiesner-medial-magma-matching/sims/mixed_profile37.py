#!/usr/bin/env python3
"""Exact joint profile certificates with literal mixed-row marginals.

The discovery LP is floating-point, but every reported certificate is
reconstructed and verified by integer minima and exact compatibility cuts.
Imports the original row/profile domain and cut implementation unchanged.
"""
import argparse,itertools as it,json
from pathlib import Path
from time import monotonic
import numpy as np
from joint_profile37 import Model,require


def clique_exists(adj,k,limit=250000):
    """Exact decision with greedy coloring bounds; None means node limit."""
    nodes=0
    def rec(P,t):
        nonlocal nodes
        nodes+=1
        if nodes>limit:raise TimeoutError
        if t<=0:return True
        if P.bit_count()<t:return False
        order=[];bounds=[];color=0;Q=P
        while Q:
            color+=1;avail=Q
            while avail:
                bit=avail&-avail;v=bit.bit_length()-1
                order.append(v);bounds.append(color)
                Q^=bit;avail&=Q&~adj[v]
        for v,b in zip(reversed(order),reversed(bounds)):
            if b<t:return False
            if rec(P&adj[v],t-1):return True
            P&=~(1<<v)
        return False
    try:return rec((1<<len(adj))-1,k)
    except TimeoutError:return None

def compatible_graph(rows,R):
    ov=np.minimum(rows[:,None,:],rows[None,:,:]).sum(axis=2)
    ok=(ov>=1)&(ov<=R);np.fill_diagonal(ok,False)
    return [int.from_bytes(np.packbits(row,bitorder='little').tobytes(),'little') for row in ok]

class MixedModel(Model):
    def __init__(self,n,m,record):
        super().__init__(n,m,record)
        if self.empty:return
        self.pairs=[(b,z) for b in range(m) for z in range(m) if b!=z and self.g[b,z]>0]
        self.d=len(self.pairs);self.target=np.array([self.g[b,z] for b,z in self.pairs],dtype=np.int64)
        self.choice=np.array(list(it.product(*[np.flatnonzero(self.g[b]) for b in range(m)])),dtype=np.int16)
        self.Z=np.column_stack([self.choice[:,b]==z for b,z in self.pairs]).astype(np.int16) if self.d else np.empty((len(self.choice),0),dtype=np.int16)
        self.numchoice=len(self.choice)
        ch=np.column_stack([(self.choice==z).sum(axis=1) for z in range(m)])
        self.Q,self.qinv=np.unique(ch,axis=0,return_inverse=True)
        self.allowed=(self.Q[:,None,:]<=self.v[None,:,:]).all(axis=2)
        require(self.allowed.any(axis=0).all(),'row-domain Hall mismatch')
        # Initial row columns include a feasible mixed assignment for each
        # old row sample, plus one row for each attainable choice type.
        first=self.best_choice(np.zeros(self.d,dtype=np.int64))[1]
        old=self.samples[0];self.samples[0]={int(h)*self.numchoice+int(first[h]) for h in old}
        for q in range(len(self.Q)):
            hs=np.flatnonzero(self.allowed[q]);cs=np.flatnonzero(self.qinv==q)
            if len(hs):self.samples[0].add(int(hs[0])*self.numchoice+int(cs[0]))
    def best_choice(self,w):
        cost=self.Z@w;order=np.argsort(cost,kind='stable')
        arg=np.full(len(self.v),-1,dtype=np.int32);best=np.zeros(len(self.v),dtype=cost.dtype);done=np.zeros(len(self.Q),dtype=bool)
        remaining=len(self.v)
        for j in order:
            q=self.qinv[j]
            if done[q]:continue
            done[q]=True
            ids=(arg<0)&self.allowed[q]
            k=int(ids.sum())
            if k:
                arg[ids]=j;best[ids]=cost[j];remaining-=k
                if not remaining:break
        require(not remaining,'uncovered row')
        return best,arg
    def addcuts(self,cuts):
        # Keep exact order when interleaving original and new cut types.
        added=0
        for c0 in cuts:
            c=tuple(c0)
            if c in self.cuts:continue
            if c[0]!='capacity':added+=super().addcuts([c]);continue
            k=int(c[1]);ids=[int(x) for x in c[2:]]
            require(1<=k<min(self.a,len(ids)) and len(ids)<=256 and len(set(ids))==len(ids) and all(0<=i<len(self.v) for i in ids),'invalid capacity shape')
            require(clique_exists(compatible_graph(self.v[ids],self.R),k+1) is False,'unproved capacity')
            vec=np.zeros(len(self.v),dtype=np.int16);vec[ids]=1
            self.cuts.append(c);self.cutvec=np.column_stack([self.cutvec,vec]);self.b=np.r_[self.b,np.int64(k)];added+=1
        return added
    def separate_capacity(self,ind,weight):
        sel=ind[weight>1e-8];weights=weight[weight>1e-8]
        order=np.argsort(-weights);cuts=[]
        # Test several high-weight prefixes. Their integer clique capacity
        # is checked exactly, rather than inferred from a failed search.
        W=np.cumsum(weights[order]);candidates=[]
        for k in range(1,self.a):
            ix=np.flatnonzero((W>k+1e-7)&(W<k+1-1e-7))
            if len(ix):
                for j in (ix[0],ix[len(ix)//2],ix[-1]):
                    if 3<=j+1<=256 and j+1>k:candidates.append((int(j+1),k))
        for size,k in sorted(set(candidates),key=lambda p:-float(W[p[0]-1]-p[1])):
            ids=tuple(sorted(map(int,sel[order[:size]])))
            c=('capacity',k,*ids)
            if c in self.cuts:continue
            if clique_exists(compatible_graph(self.v[list(ids)],self.R),k+1,limit=250000) is False:cuts.append(c)
            if len(cuts)>=8:break
        return self.addcuts(cuts)
    def values_mixed(self,y,u,w):
        vals=super().values(y,u);best,arg=self.best_choice(w);vals[0]=vals[0]+best
        return vals,arg
    def exact_mixed(self,y,u,w):
        require(len(y)==self.k and len(u)==len(self.b) and len(w)==self.d)
        require((u>=0).all() and all(np.issubdtype(x.dtype,np.signedinteger) for x in (y,u,w)))
        max_coeff=max(self.a,self.m,1,int(np.max(np.abs(self.b))),max(int(np.max(np.abs(g))) for g in self.G))
        require(sum(abs(int(t)) for x in (y,u,w) for t in x)*max_coeff*(self.a+self.m+1)<2**62,'overflow guard')
        vals,_=self.values_mixed(y,u,w);mins=[int(v.min()) for v in vals]
        gap=self.a*mins[0]+sum(mins[1:])-sum(int(x)*int(b) for x,b in zip(u,self.b))-sum(int(x)*int(b) for x,b in zip(w,self.target))
        return gap,mins
    def verify_mixed(self,c):
        require(c['mask']==self.record)
        if c.get('empty'):require(self.empty);return 1
        require(not self.empty and c['ks']==self.ks and c['pairs']==[list(p) for p in self.pairs]);require(self.addcuts(c['cuts'])==len(c['cuts']))
        require(all(type(x) is int for x in c['y']+c['u']+c['w']))
        y=np.array(c['y'],dtype=np.int64);u=np.array(c['u'],dtype=np.int64);w=np.array(c['w'],dtype=np.int64)
        gap,mins=self.exact_mixed(y,u,w);require(gap==c['gap'] and mins==c['mins'] and gap>0,'nonpositive or incorrect exact gap');return gap
    def rounded_mixed(self,y,u,w):
        for scale in [10**3,10**5,10**7,10**9,10**11]:
            Y=np.rint(scale*y).astype(np.int64);U=np.maximum(np.rint(scale*u).astype(np.int64),0);W=np.rint(scale*w).astype(np.int64)
            gap,mins=self.exact_mixed(Y,U,W)
            if gap>0:
                nz=np.flatnonzero(U[3:]);cuts=[self.cuts[i] for i in nz];U=np.r_[U[:3],U[3:][nz]]
                return dict(mask=self.record,ks=self.ks,pairs=[list(p) for p in self.pairs],y=Y.tolist(),u=U.tolist(),w=W.tolist(),cuts=cuts,gap=gap,mins=mins,scale=scale)
        return None
    def matrix_mixed(self):
        d0=self.k+len(self.b);d=d0+self.d+self.m+1;mats=[];idx=[]
        for z,S in enumerate(self.samples):
            i=np.array(sorted(S));idx.append(i);mat=np.zeros((len(i),d));mat[:,d0+self.d+z]=1
            if z==0:
                h,c=np.divmod(i,self.numchoice)
                mat[:,:self.k]=-self.X[h];mat[:,self.k+3:d0]=-self.cutvec[h];mat[:,d0:d0+self.d]=-self.Z[c]
            else:
                lo,hi=self.offset[z-1:z+1];mat[:,lo:hi]=self.P[z-1][i];mat[:,self.k:self.k+3]=-self.G[z-1][i]
            mats.append(mat)
        return np.vstack(mats),idx
    def solve_mixed(self,iters=300,verbose=False):
        from scipy.optimize import linprog
        from scipy import sparse
        if self.empty:return dict(mask=self.record,empty=True)
        for itr in range(iters):
            M,idx=self.matrix_mixed();d0=self.k+len(self.b)
            obj=np.r_[np.zeros(self.k),self.b,self.target,-self.a,-np.ones(self.m)]
            bounds=[(-1,1)]*self.k+[(0,1)]*len(self.b)+[(-1,1)]*self.d+[(None,None)]*(self.m+1)
            rr=linprog(obj,A_ub=sparse.csr_matrix(M),b_ub=np.zeros(len(M)),bounds=bounds,method='highs')
            if not rr.success:return None
            y=rr.x[:self.k];u=rr.x[self.k:d0];w=rr.x[d0:d0+self.d];q=rr.x[-(self.m+1):]
            vals,arg=self.values_mixed(y,u,w);mins=[v.min() for v in vals];gap=self.a*mins[0]+sum(mins[1:])-u@self.b-w@self.target
            if verbose and (itr%5==0 or gap>1e-6):print('iter',itr,'master',-rr.fun,'true',gap,'cuts',len(self.cuts),'cols',len(idx[0]),flush=True)
            if gap>1e-7:
                cert=self.rounded_mixed(y,u,w)
                if cert:return cert
            added=0
            for z,v in enumerate(vals):
                bad=np.flatnonzero(v<q[z]-1e-7);count=120 if z==0 else 35
                if len(bad)>count:bad=bad[np.argpartition(v[bad],count-1)[:count]]
                if z==0:bad=bad*self.numchoice+arg[bad]
                old=len(self.samples[z]);self.samples[z].update(map(int,bad));added+=len(self.samples[z])-old
            if not added:
                if -rr.fun>1e-6:return None
                weight=-rr.ineqlin.marginals[:len(idx[0])]
                if abs(weight.sum()-self.a)>1e-6:return None
                ind,inv=np.unique(idx[0]//self.numchoice,return_inverse=True);weights=np.bincount(inv,weights=weight)
                if self.separate(ind,weights):continue
                if self.separate_capacity(ind,weights):continue
                return None
        return None

def selftest():
    # Compare exact clique decision against brute force, including empty graph.
    import random
    rng=random.Random(37)
    for n in range(1,11):
        for _ in range(40):
            adj=[0]*n
            for i,j in it.combinations(range(n),2):
                if rng.randrange(2):adj[i]|=1<<j;adj[j]|=1<<i
            for k in range(1,n+1):
                want=any(all(adj[i]>>j&1 for i,j in it.combinations(c,2)) for c in it.combinations(range(n),k))
                assert clique_exists(adj,k)==want
    print('PASS exact clique decision',flush=True)

def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--input',type=Path);ap.add_argument('--out',type=Path);ap.add_argument('--verify',type=Path);ap.add_argument('--seed',type=Path);ap.add_argument('--shard',type=int,default=0);ap.add_argument('--shards',type=int,default=1);ap.add_argument('--max-iters',type=int,default=300);ap.add_argument('--verbose',action='store_true');ap.add_argument('--selftest',action='store_true');ap.add_argument('--index',type=int);a=ap.parse_args()
    if a.selftest:selftest();return
    if a.verify:
        count=0
        for line in a.verify.read_text().splitlines():
            c=json.loads(line);MixedModel(17,7,c['mask']).verify_mixed(c);count+=1
        print('VERIFIED MIXED',count);return
    require(a.input and a.out and 0<=a.shard<a.shards)
    seen=set()
    if a.seed:seen.update(json.loads(l)['index'] for l in a.seed.read_text().splitlines())
    if a.out.exists():
        for l in a.out.read_text().splitlines():
            c=json.loads(l);MixedModel(17,7,c['mask']).verify_mixed(c);seen.add(c['index'])
    with a.out.open('a') as f:
        for i,line in enumerate(a.input.read_text().splitlines()):
            if i%a.shards!=a.shard or i in seen or (a.index is not None and i!=a.index):continue
            t=monotonic();rec=list(map(int,line.split()));mod=MixedModel(17,7,rec);c=mod.solve_mixed(a.max_iters,a.verbose)
            if c:
                c['index']=i;MixedModel(17,7,c['mask']).verify_mixed(c);f.write(json.dumps(c,separators=(',',':'))+'\n');f.flush();print('EXCLUDED',i,c.get('gap','empty'),round(monotonic()-t,3),flush=True)
            else:print('UNRESOLVED',i,round(monotonic()-t,3),flush=True)
if __name__=='__main__':main()
