#!/usr/bin/env python3
"""Literal low-core/one-high-word cover for critical singleton-b heads m>L.

Necessary relaxation: enforce uniqueness and saturation of all a-cores
through N=m+L having at most D internal b's.  A high word is tested with
all possible low contexts in that range.  No SAT survivor is a UD witness.
"""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import product
import argparse,time
from bayonet_window125 import tilings
from bayonet_core_hist125 import hist

@lru_cache(None)
def weak(n,k):
    if n<0:return ()
    if k==0:return ((),) if n==0 else ()
    if k==1:return ((n,),)
    return tuple((i,)+u for i in range(n+1) for u in weak(n-i,k-1))

def valid(g):return g[0]>0 and g[-1]>0

def compressed_type(m,L,A,B):
    T={a+b:(a,b) for a in A for b in B};assert len(T)==len(A)*len(B)
    high=tuple(T.get(m+d) for d in range(L+1))
    S={0,L,m-L,m}
    for p in high:
        if p is not None:
            for x in p:S.update((x,m-x))
    X=sorted(S);phi={X[0]:0}
    for x,y in zip(X,X[1:]):phi[y]=phi[x]+min(y-x,L+1)
    q=phi[m]
    assert L<q<=(4*L+7)*(L+1)
    assert all(phi[m-x]==q-phi[x] for x in X)
    assert all(phi[x]==x for x in X if x<=L)
    high2=tuple(None if p is None else tuple(phi[x] for x in p) for p in high)
    assert all(p is None or sum(p)==q+d for d,p in enumerate(high2))
    return (q,tuple(a for a in A if a<=L),tuple(b for b in B if b<=L),high2),phi

def low_missing_type(m,L,A,B,high,D):
    T={a+b:(a,b) for a in A for b in B if a+b<=L}
    assert len(T)==L+1
    M=[set() for _ in range(L+1)]
    for d in range(L+1):
        s=m+d
        # One unrepresented large a-run, all other lengths sum <= L.
        for H in range(m,s+1):
            if high[H-m] is not None:continue
            for t in range(D+1):
                for z in weak(s-H,t):
                    for i in range(t+1):
                        g=z[:i]+(H,)+z[i:]
                        if valid(g):M[d].add(g)
        # One missing across-b cell (a,b), with all other portions small.
        for c in range(m,s+1):
            if high[c-m] is None:continue
            a,b=high[c-m];assert a and b
            for t in range(1,D+1):
                for z in weak(s-c,t+1):
                    for j in range(1,t+1):
                        if z[j-1] not in B or z[j] not in A:continue
                        g=z[:j-1]+(z[j-1]+a,z[j]+b)+z[j+1:]
                        if valid(g):M[d].add(g)
    return T,M

def low_missing(m,L,A,B,D):
    T={a+b:(a,b) for a in A for b in B};assert len(T)==len(A)*len(B)
    a0=tuple(a for a in A if a<=L);b0=tuple(b for b in B if b<=L)
    high=tuple(T.get(m+d) for d in range(L+1))
    _,M=low_missing_type(m,L,a0,b0,high,D)
    return T,M

def realized(g,m,T):
    if any(v not in T for v in g):return False
    return all(T[g[j-1]][0]+T[g[j]][1]<m for j in range(1,len(g)))

def join(g,h,k):
    if k:return g+(0,)*(k-1)+h
    return g[:-1]+(g[-1]+h[0],)+h[1:]

class Cover:
    def __init__(self,m,L,A,B,D=3,high=None):
        assert m>L and D>=3
        self.m=m;self.L=L;self.D=D
        if high is None:self.T,self.M=low_missing(m,L,A,B,D)
        else:self.T,self.M=low_missing_type(m,L,A,B,high,D)
        # Small cores are uniquely low-realized; record exact exterior runs.
        self.ctx=defaultdict(list)
        for s in range(1,L+1):
            for t in range(D+1):
                for g in weak(s,t+1):
                    if not valid(g):continue
                    l=int(self.T[g[0]][1]>0);r=int(self.T[g[-1]][0]>0)
                    self.ctx[s,t].append((g,l,r))
        self.cov={};self.ctx_cache={};self.calls=0
        self.cores=[];self.ids={};self.masks=[]
        for U in self.M:
            start=len(self.cores);self.cores.extend(sorted(U))
            for i in range(start,len(self.cores)):self.ids[self.cores[i]]=i
            self.masks.append(((1<<len(U))-1)<<start)
    def contexts(self,E,D,k,side):
        # (extra a, internal b contributed, small core, joining b-run)
        key=E,D,k,side
        if key in self.ctx_cache:return self.ctx_cache[key]
        out=[(0,0,None,0)]
        for s in range(1,E+1):
            for t in range(D+1):
                for g,l,r in self.ctx[s,t]:
                    b=(r if side==0 else l)+k
                    for j in range(b,D-t+1):out.append((s,t+j,g,j))
        ans=tuple(out);self.ctx_cache[key]=ans;return ans
    def coverage(self,g,l,r):
        key=g,l,r
        if key in self.cov:return self.cov[key]
        d=sum(g)-self.m;E=self.L-d;D=self.D-len(g)+1
        out=0;self.calls+=1
        for a,b,p,j in self.contexts(E,D,l,0):
            h=join(p,g,j) if p is not None else g
            for c,f,q,k in self.contexts(E-a,D-b,r,1):
                u=join(h,q,k) if q is not None else h
                # distinct context triples correspond to distinct realizations
                if u not in self.M[d+a+c]:self.cov[key]=None;return None
                bit=1<<self.ids[u]
                if out & bit:self.cov[key]=None;return None
                out |= bit
        self.cov[key]=out;return out
    def solve(self,typ,enter=0,maxnodes=1000000):
        H=hist(self.L,typ,enter);nodes=0;peak=0;chosen=[];cut=False
        e=self.L-1;dead=set()
        def visit(d,covered):
            nonlocal nodes,peak,cut
            key=d,covered
            if key in dead:return None
            nodes+=1;peak=max(peak,d)
            if nodes>maxnodes:cut=True;return None
            bits=self.masks[d]&~covered;rem=[]
            while bits:
                x=bits&-bits;rem.append(self.cores[x.bit_length()-1]);bits-=x
            ranks=[k for k in range(1,5) for _ in range(H[d][k])]
            if d==self.L:
                # Top row: only rank-one words, no later saturation requirement.
                good=[g for g in rem if len(g)<=2]
                if len(good)>=len(ranks):return tuple(chosen)+((d,tuple((g,1,0) if len(g)==1 else (g,0,0) for g in good[:len(ranks)])),)
                
                if len(dead)<10000:dead.add(key)
                return None
            if len(rem)!=len(ranks)+int(d==e):
                if len(dead)<10000:dead.add(key)
                return None
            # All high words have <=3 internal b's (rank-four word exterior nonempty).
            # At e the sole deficit is also within 0..3 internal b's (A26).
            if d==e:
                omit=range(len(rem))
            else:omit=(None,)
            for j in omit:
                gg=[g for i,g in enumerate(rem) if i!=j]
                gg.sort(key=lambda g:(-len(g),g))
                def assign(i,rr,cc,ww):
                    if i==len(gg):
                        chosen.append((d,tuple(ww)))
                        ans=visit(d+1,cc&~self.masks[d]);chosen.pop();return ans
                    g=gg[i];t=len(g)-1
                    for k in sorted(set(rr)):
                        if k<t:continue
                        rrr=rr[:];rrr.remove(k)
                        for l in range(k-t+1):
                            r=k-t-l
                            cov=self.coverage(g,l,r)
                            if cov is None or cc & cov:continue
                            ans=assign(i+1,rrr,cc|cov,ww+[(g,l,r)])
                            if ans is not None:return ans
                            if cut:return None
                    return None
                ans=assign(0,ranks,covered,[])
                if ans is not None:return ans
                if cut:break
            if not cut and len(dead)<10000:dead.add(key)
            return None
        ans=visit(0,0)
        if ans is not None:
            return 'sat',ans,nodes,peak
        return ('unknown' if cut else 'unsat'),None,nodes,peak

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('m',type=int);p.add_argument('L',type=int);p.add_argument('--index',type=int);p.add_argument('--D',type=int,default=3);p.add_argument('--maxnodes',type=int,default=1000000);p.add_argument('--stop',action='store_true');p.add_argument('--compress',action='store_true');a=p.parse_args();tic=time.monotonic();st=Counter();peak=0
 for i,(A,B) in enumerate(tilings(a.m)):
    if a.index is not None and i!=a.index:continue
    if a.compress:
        (m,U,V,F),_=compressed_type(a.m,a.L,A,B);C=Cover(m,a.L,U,V,a.D,high=F)
    else:C=Cover(a.m,a.L,A,B,a.D)
    for t,enter in [(0,0),(1,0),(2,0)]+[(0,k) for k in range(2,a.L)]:
        ans,w,n,pk=C.solve(t,enter,a.maxnodes);st[ans]+=1;peak=max(peak,pk)
        if ans!='unsat':print('UNRESOLVED',i,A,B,t,enter,ans,w,n,pk,flush=True)
        if ans!='unsat' and a.stop:break
    if i%10==0 or a.index is not None:print('PROGRESS',i,dict(st),'peak',peak,'seconds',round(time.monotonic()-tic,1),flush=True)
    if a.stop and (st['sat'] or st['unknown']):break
 print('RESULT',a.m,a.L,dict(st),'peak',peak,'time',round(time.monotonic()-tic,1),flush=True)
