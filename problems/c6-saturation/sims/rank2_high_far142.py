"""Exact rank-two far-spine extension, reusing A145's full-rank forest search.
Usage: rank2_high_far142.py f target profile_file lo hi sole
lo,hi are zero-based, half-open. The C++ profile generator must run first.
"""
from collections import Counter, defaultdict
from itertools import product
import sys
import time
import near4_rankone145 as base

# A145 lower bound includes 3*r-3=0 for rank one. At rank two add 3.
rankone_lower = base.lower
def lower(g, r, uncolored=False, allowed=None):
    return 3 + rankone_lower(g, r, uncolored=uncolored, allowed=allowed)
base.lower = lower

def valid_bound(g, r, target, sole=False, allowed=None):
    f = r.count(base.F)
    a = sum(c >= 0 for c in r)
    return (a+2 <= 2*(target+1+f) and len(g) <= 5*target+3+6*f
            and lower(g,r,allowed=allowed) <= target
            and (not sole or base.bad_possible(g,r)))
base.valid_bound = valid_bound

def core(t,p,q,l):
    g=[set() for _ in range(1 if t=='fig' else 2)]
    def edge(u,v):
        assert u!=v and v not in g[u]
        g[u].add(v);g[v].add(u)
    def chain(u,v,L):
        for _ in range(L-1):
            w=len(g);g.append(set());edge(u,w);u=w
        edge(u,v)
    if t=='fig':chain(0,0,p);chain(0,0,q)
    elif t=='dumb':chain(0,0,p);chain(1,1,q);chain(0,1,l)
    else:
        assert t=='theta';chain(0,1,p);chain(0,1,q);chain(0,1,l)
    assert sum(map(len,g))//2-len(g)+1 == 2
    return g

def skeleta(t,p,q,l,prof):
    roots=defaultdict(list)
    for i,d in prof:roots[i].append(d)
    opts=[]
    for i,hs in sorted(roots.items()):
        assert len(hs)<=2
        if len(hs)==1:opts.append([(i,hs,0)])
        else:
            a,b=sorted(hs)
            opts.append([(i,[a,b],(a+b-z)//2) for z in (1,5)
                         if abs(a-b)<=z<=a+b and (a+b-z)%2==0])
    for o in product(*opts):
        g=core(t,p,q,l);FF=[]
        def append(i,k):
            for _ in range(k):
                n=len(g);g.append({i});g[i].add(n);i=n
            return i
        for i,hs,lca in o:
            if len(hs)==1:FF.append(append(i,hs[0]))
            else:
                root=append(i,lca);FF.extend(append(root,h-lca) for h in hs)
        assert len(set(FF))==len(prof)
        assert all(v in g[u] or base.path(g,u,v,5)
                   for i,u in enumerate(FF) for v in FF[i+1:])
        yield g,set(FF)

if __name__=='__main__':
    assert len(sys.argv)==7 # disable A145 optional mask slicing
    f,target=map(int,sys.argv[1:3]);rows=open(sys.argv[3]).read().splitlines()
    lo,hi,sole=map(int,sys.argv[4:7]);assert 0<=lo<hi<=len(rows)
    assert len(rows)=={5:939,6:70,7:1}[f]
    cnt=Counter();seen=set();start=time.time()
    for idx in range(lo,hi):
        t,*args=rows[idx].split();p,q,l=map(int,args[:3])
        prof=[tuple(map(int,s.split(':'))) for s in args[3:]]
        assert len(prof)==f and max(p,q,l)<16
        for g,FF in skeleta(t,p,q,l,prof):
            cnt['spines']+=1
            for H,R in base.initial_roles(g,FF,cnt,target):
                base.search(H,R,cnt,seen,target,sole=bool(sole))
        if idx%10==0 or idx+1==hi:
            print('profile',idx,t,p,q,l,dict(cnt),'elapsed',round(time.time()-start,1),flush=True)
    print('FINAL',dict(cnt),flush=True)
    assert cnt['spines']>0 and cnt['unresolved']==0
