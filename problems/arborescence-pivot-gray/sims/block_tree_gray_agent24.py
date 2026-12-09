"""Literal replay of endpoint-preserving block-tree gluing (Python 3).
Uses exhaustive local path search only for small semicomplete block diagnostics.
The mathematical theorem uses published local Gray paths, not this search.
"""
from itertools import product
import random
import sys

# An arc label is (target, local copy number); all actual exits target 0.
def merged(a,b):
    assert not (a.keys() & b.keys())
    return dict(a,**{}) | b

def prodpaths(paths):
    out=[{}]
    for p in paths:
        out=[merged(a,b) for i,b in enumerate(p)
             for a in (out if i%2==0 else out[::-1])]
    return out

def terminal(a,v):
    seen=set()
    while v in a:
        if v in seen:return None
        seen.add(v);v=a[v][0]
    return v

def acyclic(a):return all(terminal(a,v) is not None for v in a)
def key(a):return tuple(sorted(a.items()))
def adjacent(a,b):return a.keys()==b.keys() and sum(a[v]!=b[v] for v in a)==1

def literal(opts):
    vs=list(opts)
    return [dict(zip(vs,z)) for z in product(*(opts[v] for v in vs))
            if acyclic(dict(zip(vs,z)))]

def check(path,expected):
    assert len(path)==len(expected)
    assert len({key(a) for a in path})==len(path)
    assert {key(a) for a in path}=={key(a) for a in expected}
    assert all(adjacent(a,b) for a,b in zip(path,path[1:]))

def local_path(opts):
    """Exhaustive search for the tiny diagnostic blocks, not a proof premise."""
    states=literal(opts);n=len(states);assert n
    if n==1:return states
    # Group by all but one coordinate to build the actual adjacency graph.
    vs=list(opts);ix={key(a):i for i,a in enumerate(states)};N=[[] for _ in states]
    for i,a in enumerate(states):
        for v in vs:
            for z in opts[v]:
                if z!=a[v]:
                    b=a.copy();b[v]=z;j=ix.get(key(b))
                    if j is not None:N[i].append(j)
    def dfs(u):
        if len(p)==n:return True
        for w in sorted((w for w in N[u] if not used[w]),
                        key=lambda w:sum(not used[z] for z in N[w])):
            used[w]=True;p.append(w)
            if dfs(w):return True
            p.pop();used[w]=False
        return False
    for s in sorted(range(n),key=lambda i:len(N[i])):
        used=[False]*n;used[s]=True;p=[s]
        if dfs(s):return [states[i] for i in p]
    raise AssertionError('no local path')

def expand(path,v,base,extra):
    """Duplicate a nonconstant coordinate label, preserving both endpoints."""
    if not extra:return path
    labels=[base]+extra;assert len(set(labels))==len(labels)
    assert any(a[v]!=base for a in path) and any(a[v]==base for a in path)
    out=[];i=0
    while i<len(path):
        if path[i][v]!=base:out.append(path[i]);i+=1;continue
        j=i+1
        while j<len(path) and path[j][v]==base:j+=1
        backward=j==len(path);run=path[i:j];cur=base;sub=[]
        for a in (run[::-1] if backward else run):
            order=[cur]+[z for z in labels if z!=cur]
            for z in order:
                b=a.copy();b[v]=z;sub.append(b)
            cur=order[-1]
        out.extend(sub[::-1] if backward else sub);i=j
    assert out[0]==path[0] and out[-1]==path[-1]
    return out

class Gluer:
    def __init__(self,blocks,arcs,exits):
        self.blocks=blocks;self.arcs=arcs;self.exits=exits
        self.inc={v:[] for v in exits}
        for b,B in enumerate(blocks):
            for v in B:self.inc[v].append(b)
        self.columns=0;self.extra=0;self.expansions=0
    def attached(self,b,p=None):
        B=self.blocks[b];U=[v for v in B if v!=p]
        opts={v:self.exits[v]+self.arcs[b][v] for v in U}
        local=local_path(opts)
        sub=[];child={v:[] for v in U}
        for v in U:
            for c in self.inc[v]:
                if c!=b:
                    sub.append(self.attached(c,v))
                    child[v].extend(self.arcs[c][v])
        base=prodpaths(sub);out=[]
        for i,x in enumerate(base):
            path=local;wide={v:opts[v][:] for v in U};self.columns+=1
            for v in U:
                extra=[z for z in child[v] if terminal(x,z[0])==0]
                if extra:
                    assert self.exits[v]
                    self.extra+=len(extra);self.expansions+=1
                    path=expand(path,v,self.exits[v][0],extra)
                    # Independent relative-to-block oracle: extra labels act as exits.
                    wide[v].extend(extra)
            check(path,literal(wide))
            out.extend(merged(x,a) for a in (path if i%2==0 else path[::-1]))
        assert all(adjacent(a,b) for a,b in zip(out,out[1:]))
        return out
    def run(self):
        X=[v for v in self.exits if self.exits[v]];assert X
        if len(X)==1:
            w=X[0];return prodpaths([[{w:z} for z in self.exits[w]]]+[self.attached(b,w) for b in self.inc[w]])
        root=next(b for b,B in enumerate(self.blocks) if sum(bool(self.exits[v]) for v in B)>=2)
        return self.attached(root)
    def allopts(self):
        return {v:self.exits[v]+sum((self.arcs[b][v] for b in self.inc[v]),[]) for v in self.exits}

def enforce_hull(blocks,exits):
    adj={v:set() for v in exits}
    for B in blocks:
        for v in B:adj[v].update(w for w in B if w!=v)
    changed=True
    while changed:
        changed=False
        for v in exits:
            if exits[v]:continue
            seen={v};cnt=0
            for w in adj[v]-seen:
                if w in seen:continue
                comp={w};todo=[w];seen.add(w)
                while todo:
                    a=todo.pop()
                    for z in adj[a]-seen:seen.add(z);comp.add(z);todo.append(z)
                cnt+=any(exits[z] for z in comp)
            if cnt>=2:exits[v]=[(0,0)];changed=True

def make(rng,nblocks,mode):
    blocks=[];arcs=[];nextv=1
    for b in range(nblocks):
        n=rng.choice([2,2,3,3,4]) if mode=='cycle' else rng.choice([2,3,3])
        B=([rng.randrange(1,nextv)] if b else [])+list(range(nextv,nextv+n-(b>0)))
        nextv=max(B)+1;blocks.append(B)
        A={v:[(B[(i+1)%n],0)] for i,v in enumerate(B)}
        if mode!='cycle' and n==3:
            # Keep a directed Hamilton cycle, add any subset of reverse arcs.
            for i,v in enumerate(B):
                if rng.randrange(2):A[v].append((B[(i-1)%n],0))
        arcs.append(A)
    exits={v:([(0,j) for j in range(1+rng.randrange(2))] if rng.randrange(3)==0 else []) for v in range(1,nextv)}
    if not any(exits.values()):exits[rng.randrange(1,nextv)]=[(0,0)]
    enforce_hull(blocks,exits)
    return Gluer(blocks,arcs,exits)

def main():
    rng=random.Random(241202);cases=states=columns=extras=expansions=unique=nonexitcuts=0;maxn=0
    for mode in ('cycle','mixed'):
        for _ in range(500):
            g=make(rng,rng.randrange(1,6),mode)
            opts=g.allopts();N=1
            for z in opts.values():N*=len(z)
            if N>90000:continue
            p=g.run();check(p,literal(opts))
            cases+=1;states+=len(p);columns+=g.columns;extras+=g.extra;expansions+=g.expansions
            unique+=sum(bool(z) for z in g.exits.values())==1
            nonexitcuts+=any(len(g.inc[v])>1 and not g.exits[v] for v in g.exits)
            maxn=max(maxn,len(opts))
    print(dict(cases=cases,states=states,columns=columns,extra_labels=extras,expansions=expansions,
               unique_exit=unique,nonexit_cut_cases=nonexitcuts,max_vertices=maxn,status='PASS'))
if __name__=='__main__':main()
