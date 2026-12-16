#!/usr/bin/env python3
"""Literal independent-set splitting and path-hub forcing diagnostics.
No external packages. Analytic lower bounds do not depend on these tests.
"""
from functools import lru_cache
from itertools import combinations
import random

RULES=('Z','ZD','ZT','TD','ZTD')

class Graph:
    def __init__(self): self.adj=[]; self.shore=[]
    def add(self,s):
        u=len(self.adj); self.adj.append(0); self.shore.append(s); return u
    def edge(self,u,v):
        assert u!=v
        self.adj[u]|=1<<v; self.adj[v]|=1<<u
    def copy(self):
        g=Graph(); g.adj=self.adj.copy(); g.shore=self.shore.copy(); return g
    def full(self): return (1<<len(self.adj))-1

def bits(x):
    while x:
        a=x&-x; x^=a; yield a.bit_length()-1

def mask(vs): return sum(1<<v for v in set(vs))

def bipartite(g):
    return all(g.shore[u]!=g.shore[v] for u,a in enumerate(g.adj) for v in bits(a))

def connected(g,S):
    if not S: return False
    seen=S&-S; todo=seen
    while todo:
        u=(todo&-todo).bit_length()-1; todo^=1<<u
        add=g.adj[u]&S&~seen; seen|=add; todo|=add
    return seen==S

def total(g,S): return all(g.adj[u]&S for u in bits(S))

def legal(g,R,W):
    for u,a in enumerate(g.adj):
        A=a&W; white=bool(W&(1<<u))
        if white and 'D' in R and not A: yield (u,u,'D')
        if A and not A&(A-1):
            rule='T' if white else 'Z'
            if rule in R: yield (u,A.bit_length()-1,rule)

def exact_solver(g,R):
    @lru_cache(None)
    def td(W):
        if not W: return ()
        # An isolated white vertex cannot act as a T actor, so D is safe.
        for u in bits(W):
            if not (g.adj[u]&W):
                out=td(W^(1<<u)); return None if out is None else ((u,u,'D'),)+out
        for event in legal(g,R,W):
            out=td(W^(1<<event[1]))
            if out is not None: return (event,)+out
        return None
    def solve(S):
        W=g.full()^S
        if R=='TD': return td(W)
        path=[]
        while W:
            event=next(legal(g,R,W),None)
            if event is None: return None
            W^=1<<event[1]; path.append(event)
        return tuple(path)
    return solve

def optimum(g,R,variant='unrestricted',limit=None):
    solver=exact_solver(g,R); n=len(g.adj)
    for k in range(n+1 if limit is None else min(n,limit)+1):
        for vs in combinations(range(n),k):
            S=mask(vs)
            if variant=='total' and not total(g,S): continue
            if variant=='connected' and not connected(g,S): continue
            if variant=='complement' and not connected(g,g.full()^S): continue
            path=solver(S)
            if path is not None: return (k,S,path)
    return None

def independent_number(g):
    @lru_cache(None)
    def f(S):
        if not S: return 0
        u=max(bits(S),key=lambda v:(g.adj[v]&S).bit_count())
        return max(f(S^(1<<u)),1+f(S&~((1<<u)|g.adj[u])))
    return f(g.full())

def split_degree(g):
    h=Graph(); ports={}; shift=0
    for u,a in enumerate(g.adj):
        d=max(1,a.bit_count()); shift+=d-1
        path=[h.add(0) for _ in range(2*d-1)]
        for v,w in zip(path,path[1:]): h.edge(v,w)
        for j,v in enumerate(bits(a)): ports[u,v]=path[2*j]
    for u,a in enumerate(g.adj):
        for v in bits(a):
            if u<v: h.edge(ports[u,v],ports[v,u])
    return h,shift

def graphs(n):
    E=list(combinations(range(n),2))
    for z in range(1<<len(E)):
        g=Graph()
        for _ in range(n): g.add(0)
        for i,(u,v) in enumerate(E):
            if z>>i&1: g.edge(u,v)
        yield g

def core_from_rows(rows,p,q):
    g=Graph()
    for _ in range(p): g.add(0)
    for _ in range(q): g.add(1)
    for u in range(p):
        for j in range(q):
            if rows>>(u*q+j)&1: g.edge(u,p+j)
    return g

def build_spine(core,groups,R,kind):
    """Returns extended graph, hubs, and literal attachment records."""
    g=core.copy(); hubs=[]; private=[]; block=[]
    def hub(s,old=None):
        h=g.add(s)
        if hubs: g.edge(hubs[-1],h)
        hubs.append(h)
        if old is not None: g.edge(h,old)
        return h
    for group in groups:
        if not group: continue
        start=len(hubs)
        for v in group:
            s=1-g.shore[v]
            # Start each block in shore 0 and end it in shore 1.
            if len(hubs)==start and s==1: hub(0)
            elif len(hubs)>start and g.shore[hubs[-1]]==s: hub(1-s)
            hub(s,v)
        if g.shore[hubs[-1]]==0: hub(1)
        block.append(hubs[start:])
    if not hubs: hub(0); hub(1); block.append(hubs.copy())
    def add_path(h,n,both=False):
        vs=[g.add(g.shore[h]^((j+1)&1)) for j in range(n)]
        g.edge(h,vs[0])
        for u,v in zip(vs,vs[1:]): g.edge(u,v)
        if both: g.edge(h,vs[-1])
        return vs
    def add_square(h,both=False):
        a,x,b,y=[g.add(g.shore[h]^((j+1)&1)) for j in range(4)]
        for u,v in ((a,x),(x,b),(b,y),(y,a),(h,a)): g.edge(u,v)
        if both: g.edge(h,b)
        return [a,x,b,y]
    for h in hubs:
        if kind=='H':
            if R in ('Z','ZT'): rec=('leaves',[add_path(h,1)[0] for _ in range(3)])
            elif R=='ZD': rec=('paths',[add_path(h,3,True),add_path(h,3,True)],add_path(h,2))
            else: rec=('squares',[add_square(h,True),add_square(h,True)],add_square(h) if R=='ZTD' else None)
        else:
            if R in ('Z','ZD'): rec=('arms',[add_path(h,2),add_path(h,2)])
            else: rec=('oneleaf',add_path(h,1)[0],add_square(h) if R=='ZTD' else None)
        private.append(rec)
    assert bipartite(g) and connected(g,g.full())
    return g,hubs,private,block

def witness(core,groups,R,kind):
    k,S,old_path=optimum(core,R)
    g,hubs,recs,_=build_spine(core,groups,R,kind)
    h=len(hubs); seeds=list(bits(S)); before=[]; after=[]
    for v,rec in zip(hubs,recs):
        tag=rec[0]
        if kind=='H':
            seeds.append(v)
            if tag=='leaves':
                a,b,c=rec[1]; seeds.extend((a,b)); after.append((v,c,'Z'))
            elif tag=='paths':
                for a,x,b in rec[1]:
                    seeds.append(a); before.extend(((a,x,'Z'),(x,b,'Z')))
                y,z=rec[2]; after.extend(((v,y,'Z'),(y,z,'Z')))
            else:
                for a,x,b,y in rec[1]:
                    seeds.append(a); before.extend(((x,b,'T'),(x,x,'D'),(y,y,'D')))
                if rec[2] is not None:
                    a,x,b,y=rec[2]; after.extend(((v,a,'Z'),(x,b,'T'),(x,x,'D'),(y,y,'D')))
        else:
            if tag=='arms':
                (a,b),(c,d)=rec[1]; seeds.append(b)
                before.extend(((b,a,'Z'),(a,v,'Z'))); after.extend(((v,c,'Z'),(c,d,'Z')))
            else:
                leaf=rec[1]; before.append((leaf,v,'T'))
                if 'D' in R: before.append((leaf,leaf,'D'))
                else: after.append((v,leaf,'Z'))
                if rec[2] is not None:
                    a,x,b,y=rec[2]; after.extend(((v,a,'Z'),(x,b,'T'),(x,x,'D'),(y,y,'D')))
    S=mask(seeds)
    expected=k+(3*h if kind=='H' else h if R in ('Z','ZD') else 0)
    assert S.bit_count()==expected
    W=g.full()^S
    for ev in tuple(before)+old_path+tuple(after):
        assert ev in legal(g,R,W),(R,kind,ev,W)
        W^=1<<ev[1]
    assert not W
    if kind=='H': assert connected(g,S) and total(g,S)
    else: assert connected(g,g.full()^S)
    assert max(a.bit_count() for a in g.adj)<=max(8,1+max((a.bit_count() for a in core.adj),default=0))
    return g,expected,h

def main():
    split_count=0
    for n in range(6):
        for g in graphs(n):
            h,shift=split_degree(g)
            assert all(a.bit_count()<=3 for a in h.adj)
            assert independent_number(h)==shift+independent_number(g)
            split_count+=1
    exact_count=0
    # Exactly two hubs on a one-per-shore core, or two dummy hubs for empty core.
    cases=[(Graph(),[]),(core_from_rows(0,1,1),[[1,0]]),(core_from_rows(1,1,1),[[1,0]])]
    for core,groups in cases:
        for R in RULES:
            for kind in ('H','K'):
                g,k,h=witness(core,groups,R,kind)
                assert h==2
                for variant in (('connected','total') if kind=='H' else ('unrestricted','complement')):
                    got=optimum(g,R,variant,k)
                    assert got is not None and got[0]==k,(R,kind,variant,k,got)
                    exact_count+=1
    rng=random.Random(5413972); witness_count=0
    for _ in range(50):
        p=rng.randrange(1,4); q=rng.randrange(1,4)
        core=core_from_rows(rng.randrange(1<<(p*q)),p,q)
        order=list(range(p+q)); rng.shuffle(order)
        # Keep each core in one block; separately exercise a truly disjoint multi-block core below.
        for R in RULES:
            for kind in ('H','K'):
                witness(core,[order],R,kind); witness_count+=1
    for z in range(8):
        core=Graph(); groups=[]
        for j in range(3):
            a=core.add(0); b=core.add(1); groups.append([a,b] if (z>>j)&1 else [b,a])
            if (z>>j)&1: core.edge(a,b)
        for R in RULES:
            for kind in ('H','K'):
                witness(core,groups,R,kind); witness_count+=1
    print(f'PASS {split_count} independent-set degree splits; {exact_count} exact two-hub optima; {witness_count} longer-spine literal schedules')

if __name__=='__main__': main()
