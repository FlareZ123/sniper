#!/usr/bin/env python3
"""Verify bounded-width assignment-mode GP gates (small widths)."""
from itertools import combinations, product
from pathlib import Path
import runpy
shared=runpy.run_path(str(Path(__file__).with_name('scvc-gates-agent18.py')))
Graph,bits,mask=(shared[k] for k in ('Graph','bits','mask'))

def merge(*parts):
    z={}
    for p in parts:
        for x,v in p:
            if x in z and z[x]!=v:return None
            z[x]=v
    return tuple(sorted(z.items()))
def conflict(a,b):return merge(a,b) is None

def subcubes(n,d):
    for k in range(min(n,d)+1):
        for S in combinations(range(n),k):
            for b in product((0,1),repeat=k):yield tuple(zip(S,b))

def fits(a,x):return all(x[i]==v for i,v in a)

def split_cube(a,conditions):
    """Leaves (additional restrictions) of a decision tree evaluating conditions."""
    out=[]
    def go(t):
        b=merge(a,t);assert b is not None
        unresolved=next((c for c in conditions if not conflict(c,b) and not set(c)<=set(b)),None)
        if unresolved is None:
            out.append(t);return
        i=next(i for i,v in unresolved if i not in dict(b))
        for v in (0,1):go(merge(t,((i,v),)))
    go(());return out

class Gate:
    def __init__(self,n,fs,d):
        self.n,self.fs,self.d=n,fs,d
        self.V=[(-1,a) for a in subcubes(n,d)]
        for k,f in enumerate(fs):
            self.V += [(k,a) for a in subcubes(n,d) if not set(dict(a))&set(dict(f))]
        self.index={v:i for i,v in enumerate(self.V)}
        self.full=[a if k==-1 else merge(fs[k],a) for k,a in self.V]
        self.g=Graph()
        for v in self.V:self.g.vertex(v)
        for u,v in combinations(range(len(self.V)),2):
            k,_=self.V[u];l,_=self.V[v]
            if (k>=0 and l>=0 and k!=l) or conflict(self.full[u],self.full[v]):self.g.edge(u,v)
        self.out=[]
        for x in product((0,1),repeat=n):
            avail=[k for k,f in enumerate(fs) if fits(f,x)]
            for k in avail or [-1]:
                self.out.append(mask(i for i,(l,a) in enumerate(self.V) if (l==-1 or l==k) and fits(a,x)))
        self.events=[mask(i for i,I in enumerate(self.out) if I>>v&1) for v in range(len(self.V))]
    def cert(self,u,v):
        k,a=self.V[u];l,b=self.V[v];C=[]
        def add(m,t):
            if m>=0:
                if conflict(t,self.fs[m]):return
                t=tuple((i,v) for i,v in t if i not in dict(self.fs[m]))
            assert len(t)<=self.d,(m,t,self.V[u],self.V[v])
            C.append(self.index[m,t])
        def free_partition(branch,cond,keep):
            for t in split_cube(branch,cond):
                z=merge(branch,t)
                if keep(z):add(-1,z)
        def inside_mode(m,branch,cond,keep):
            base=merge(self.fs[m],branch)
            if base is None:return
            for t in split_cube(base,cond):
                z=merge(branch,t)
                if keep(merge(base,t)):add(m,z)
        if k==l==-1:
            i=next(i for i,x in a if i in dict(b) and dict(b)[i]!=x)
            for c in (a,b):
                branch=((i,dict(c)[i]),)
                free_partition(branch,[c],lambda z:True)
        elif k==l:
            f=self.fs[k]
            free_partition((),[f],lambda z: conflict(z,f))
            i=next(i for i,x in a if i in dict(b) and dict(b)[i]!=x)
            for c in (a,b):
                inside_mode(k,((i,dict(c)[i]),),[c],lambda z:True)
            for m in range(len(self.fs)):
                if m!=k:add(m,f)
        elif min(k,l)==-1:
            if k!=-1:return self.cert(v,u)
            f=self.fs[l];B=self.full[v]
            i=next(i for i,x in a if i in dict(B) and dict(B)[i]!=x)
            brA=((i,dict(a)[i]),);brB=((i,dict(B)[i]),)
            free_partition(brA,[a],lambda z:True)
            free_partition(brB,[f],lambda z:conflict(z,f))
            for m in range(len(self.fs)):
                if m==l:inside_mode(m,brB,[b],lambda z:True)
                else:
                    t=merge(f,brB)
                    if t is not None:add(m,t)
        else:
            f,h=self.fs[k],self.fs[l]
            free_partition((),[f,h],lambda z:conflict(z,f) and conflict(z,h))
            inside_mode(k,(),[a],lambda z:True)
            inside_mode(l,(),[b],lambda z:True)
            for m in range(len(self.fs)):
                if m not in (k,l):
                    inside_mode(m,(),[f,h],lambda z:set(f)<=set(z) or set(h)<=set(z))
        assert u in C and v in C,(self.V[u],self.V[v], [self.V[c] for c in C])
        assert len(set(C))==len(C)
        assert all(self.g.adj[x]>>y&1 for x,y in combinations(C,2))
        U=0
        for x in C:
            assert not (U & self.events[x])
            U|=self.events[x]
        assert U==(1<<len(self.out))-1
        return C
    def verify(self,guard_modes=(),check_mis=True):
        if check_mis:
            actual=set(self.g.complement().cliques())
            assert actual==set(self.out),(len(actual),len(self.out))
        count=0
        for u in range(len(self.V)):
            for v in bits(self.g.adj[u]&~((1<<(u+1))-1)):
                self.cert(u,v);count+=1
        if guard_modes:
            T=[self.index[k,()] for k in guard_modes]
            candidates=[v for v in range(len(self.V)) if v not in T and all(self.g.adj[v]>>t&1 for t in T)]
            assert all(self.V[v][0]>=0 for v in candidates)
            W=mask(self.index[k,()] for k in range(len(self.fs)))
            assert all(self.g.adj[x]>>y&1 for x,y in combinations(bits(W),2))
            no_mode=any(not I&W for I in self.out)
            if no_mode:assert any(not I&mask(T+candidates) for I in self.out)
            else:assert all(I&W for I in self.out)
        return len(self.V),len(self.out),count

if __name__=='__main__':
    for fs in [ [((0,0),)], [((0,0),),((0,1),)], [((0,0),),((1,1),)], [((0,0),(1,0)),((0,1),(1,1))] ]:
        n=max(i for f in fs for i,v in f)+1;d=max(2*max(map(len,fs)),2)
        print('base',fs,Gate(n,fs,d).verify(),flush=True)
    for fs in [[],[((3,0),)], [((3,0),),((3,1),)]]:
        F=[((i,0),) for i in range(3)]+fs
        n=max(i for f in F for i,v in f)+1
        print('guarded',fs,Gate(n,F,2).verify(range(3)),flush=True)
    print('PASS')
