#!/usr/bin/env python3
"""Min-plus cut tensor contraction for exact generalized Sierpinski DP."""
from generalized_dp import *
from itertools import permutations
import sys
class Tensor(Fast):
    def __init__(self,m,E):
        self.m=m;self.E=E;es=set(E)
        self.adj=[{v for v in range(m) if tuple(sorted((i,v))) in es} for i in range(m)]
        def width(order):
            S=set();cur=0;tot=0
            for i in order:
                cut=sum((u in S)!=(v in S) for u,v in E)
                out=len(self.adj[i]-S);cur=max(cur,cut+out);tot+=4**(cut+out);S.add(i)
            return cur,tot
        self.order=min(permutations(range(m)),key=width);self.width=width(self.order)[0]
        self.steps=[];S=set();cut=[]
        for i in self.order:
            incoming=sorted(tuple(sorted((i,j))) for j in self.adj[i]&S)
            outgoing=sorted(tuple(sorted((i,j))) for j in self.adj[i]-S)
            union=cut+outgoing;axes=tuple(union.index(e) for e in incoming)
            nxt=[e for e in union if e not in incoming]
            inc_indices=[j if u==i else u for u,j in incoming]
            out_indices=[j if u==i else u for u,j in outgoing];loc=inc_indices+out_indices
            local_edges=incoming+outgoing
            perm=sorted(range(len(loc)),key=lambda a:union.index(local_edges[a]))
            lshape=[1]*len(union)
            for e in local_edges:lshape[union.index(e)]=4
            self.steps.append((i,incoming,outgoing,inc_indices,out_indices,loc,perm,tuple(lshape),axes,len(outgoing)))
            cut=nxt;S.add(i)
        autos=[p for p in permutations(range(m)) if {tuple(sorted((p[i],p[j]))) for i,j in E}==es]
        rem=set(range(4**m));self.orbits=[]
        while rem:
            q=min(rem);x=vec(q,m);orb={code(tuple(x[p[i]] for i in range(m))) for p in autos}
            rem-=orb;self.orbits.append((x,list(orb)))
        self.valid=[x for x in range(4**m) if 3 not in vec(x,m)]
    def step(self,v):
        v=v.reshape((4,)*self.m,order='F');L={}
        allowed_for=[tuple(a for a in range(4) if (a,b) in PAIRS) for b in range(4)]
        for i,inc,out,ii,oo,loc,perm,lshape,axes,nout in self.steps:
            missing=[j for j in range(self.m) if j not in loc and j!=i];opts=[]
            for x in range(4):
                index=tuple(x if j==i else slice(0,3) if j in missing else slice(None) for j in range(self.m))
                a=v[index];ax=tuple(j-(j>i) for j in missing)
                if ax:a=a.min(axis=ax)
                natural=sorted(loc);a=np.transpose(a,[natural.index(j) for j in loc]) if loc else a
                for z in range(len(ii),len(loc)):
                    a=np.stack([np.take(a,allowed_for[b],axis=z).min(axis=z) for b in range(4)],axis=z)
                if loc:a=a.transpose(perm).reshape(lshape)
                else:a=a.reshape(lshape)
                opts.append(a)
            L[i]=opts
        w=np.empty(4**self.m,dtype=np.int32)
        for x,orb in self.orbits:
            d=np.array(0,dtype=np.int32)
            for i,inc,out,ii,oo,loc,perm,lshape,axes,nout in self.steps:
                d=d.reshape(d.shape+(1,)*nout)+L[i][x[i]]
                if axes:d=d.min(axis=axes)
                d=np.minimum(d,INF)
            w[orb]=int(d)
        return w
if __name__=='__main__':
    checked=0
    for m in range(2,5):
        for mask,E in canonical_bases(m):
            a=Fast(m,E);b=Tensor(m,E)
            for k in range(1,max(len(b.adj[i]) for i in range(m))+2):
                v=np.full(4**m,INF,dtype=np.int32)
                for q,(w,c) in base(m,E,k).items():v[q]=w
                for n in range(1,5):
                    x=a.step(v);y=b.step(v);assert np.array_equal(x,y),(m,mask,k,n)
                    v=x;v[v<INF]-=v.min();checked+=1
    print('PASS full min-plus tables',checked,flush=True)
    m=int(sys.argv[1]) if len(sys.argv)>1 else 5
    for mask,E in canonical_bases(m):
        b=Tensor(m,E)
        for k in range(1,max(len(b.adj[i]) for i in range(m))+2):
            p,d,r,beta,vals=b.orbit(k)
            print(f'm={m} mask={mask} e={len(E)} width={b.width} k={k}: pre={p} period={d} rho={r} beta={beta} gamma={vals}',flush=True)
