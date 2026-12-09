#!/usr/bin/env python3
"""Independent exact checks for the thread transfer tables and residue-2 formulas."""
from itertools import product, combinations
from functools import lru_cache
import random

BITS = list(product(range(2), repeat=2))
TABLE = {
 'W': (((0,1,1,2),(0,1,0,2),(0,0,1,2),(-1,0,0,2)),
       ((1,2,2,2),(0,2,1,2),(0,1,2,2),(0,1,1,2)),
       ((2,2,2,3),(1,2,2,3),(1,2,2,3),(0,2,2,3))),
 'L': (((-1,0,0,0),(-1,-1,0,0),(-1,0,-1,0),(-1,-1,-1,0)),
       ((0,0,0,1),(0,0,0,1),(0,0,0,1),(0,0,0,0)),
       ((0,1,1,2),(0,1,1,1),(0,1,1,1),(0,1,1,1))),
 'G': (((0,1,1,1),(0,1,0,1),(0,0,1,1),(0,0,0,1)),
       ((1,1,1,1),(0,1,1,1),(0,1,1,1),(0,1,1,1)),
       ((1,1,1,2),(1,1,1,2),(1,1,1,2),(0,1,1,2)))
}
SHORT = {
 'W': ((2,2,2,4),(1,2,2,4),(1,2,2,4),(0,2,2,4)),
 'L': ((0,1,1,2),(0,1,1,None),(0,1,1,None),(0,1,1,None)),
 'G': ((None,1,1,2),(None,1,1,2),(None,1,1,2),(0,1,1,2))
}

def step(kind, v):
    nxt = {}
    for (a,x), val in v.items():
        for y in range(2):
            t = a+x+y
            if kind=='L' and t==3 or kind=='G' and t==0: continue
            k=x,y
            z=val+(2*x+(t==0) if kind=='W' else x)
            if k not in nxt or (z>nxt[k] if kind=='L' else z<nxt[k]): nxt[k]=z
    return nxt

def local(kind, m, a,b,x,y):
    v={(a,x):0}
    for _ in range(m):v=step(kind,v)
    return v.get((y,b))

def exact(adj):
    n=len(adj);rows=[(1<<i)|sum(1<<j for j in adj[i]) for i in range(n)]
    @lru_cache(None)
    def W(s):
        if not s:return 0
        a=s&-s
        return min(1+W(s^a),*(2+W(s&~r) for r in rows if r&a))
    @lru_cache(None)
    def G(s):
        if not s:return 0
        a=s&-s
        return 1+min(G(s&~r) for r in rows if r&a)
    @lru_cache(None)
    def L(s):
        r=next((r&s for r in rows if (r&s).bit_count()>2),0)
        return max(L(s^(1<<i)) for i in range(n) if (r>>i)&1) if r else s.bit_count()
    return W,L,G

def add(adj,u,v):adj[u].add(v);adj[v].add(u)
def new(adj):adj.append(set());return len(adj)-1

def expand(n, edges):
    adj=[set() for _ in range(n)];threads=[]
    for u,v,ell in edges:
        p=[u]+[new(adj) for _ in range(ell-1)]+[v]
        for a,b in zip(p,p[1:]):add(adj,a,b)
        threads.append(p)
    return adj,threads

def core_params(n, edges):
    adj=[set() for _ in range(n)]
    for u,v in edges:add(adj,u,v)
    masks=[sum(1<<j for j in a) for a in adj]
    full=(1<<n)-1
    wedges=list(set((1<<v)|(1<<x)|(1<<y) for v in range(n) for x,y in combinations(adj[v],2)))
    @lru_cache(None)
    def P(s):
        if not s:return 0
        a=s&-s
        return max([P(s^a)]+[1+P(s^w) for w in wedges if w&a and w&s==w])
    diss=ind=weighted=0
    for s in range(1<<n):
        deg=[(masks[v]&s).bit_count() for v in range(n) if (s>>v)&1]
        if any(d>1 for d in deg):continue
        diss=max(diss,s.bit_count());weighted=max(weighted,2*s.bit_count()-sum(deg)//2)
        if all(d==1 for d in deg):ind=max(ind,s.bit_count()//2)
    return diss,P(full),ind,weighted

def check_slots(n, edges, C):
    # Construct one slot certificate. Exhaust choices for modest cores.
    adj,paths=expand(n,[(u,v,5) for u,v in edges]); A=set(range(n))-C
    inc=[[] for _ in range(n)];centers=set(A);slots=[];groups=[]
    for p in paths:
        u,v=p[0],p[-1];inc[u].append(p);inc[v].append(p[::-1])
    pairs=[p for p in paths if p[0] in C and p[-1] in C]
    paired={x for p in pairs for x in (p[0],p[-1])}
    mixed=[p if p[0] in C else p[::-1] for p in paths if (p[0] in C)!=(p[-1] in C)]
    for p in paths:
        if p[0] in A and p[-1] in A:centers.add(p[2])
    # C--C edge: put one internal slot on port of degree-2 endpoint, if any.
    fixed=[];supplement={}
    for p in pairs:
        if len(inc[p[-1]])==2 and len(inc[p[0]])>2:p=p[::-1]
        assert len(inc[p[-1]])>=3
        fixed.append(p[1]);centers.add(p[3])
        if len(inc[p[0]])==2:supplement[p[0]]=p[1]
    choices=[]
    for u in C:
        ps=[p for p in inc[u] if p[-1] in A]
        choices.append((u,ps))
        slots.append([u]+[p[3] for p in ps])
        witnesses=set(slots[-1])
        if u in supplement:witnesses.add(supplement[u])
        assert len(witnesses)>=3
        groups.append(witnesses)
    union=set.union(set(),*groups)
    assert all(len((x|{i})&union)<=2 for i,x in enumerate(adj))
    for u,ps in choices:
        assert ps
    assert len(set(fixed))==len(fixed)
    h=len(centers)+len(mixed)
    Wprime=2*h+len(slots)+len(fixed)
    i=len(C)-len(paired);j=len(pairs)
    assert Wprime==2*len(edges)+2*n-i-j
    count=0
    for pick in product(*slots):
        z=set(centers)
        for (u,ps),x in zip(choices,pick):
            for p in ps:z.add(p[1] if x==p[3] else p[2])
        assert len(z)==h
        covered=set.union(set(),*[{x}|adj[x] for x in z])|set(pick)|set(fixed)
        assert covered==set(range(len(adj)))
        count+=1
    return count,len(groups),Wprime

def test_periodicity():
    rng=random.Random(20261203);dist={};cnt=0
    for _ in range(1200):
        n=rng.randrange(2,8);adj=[set() for _ in range(n)]
        for u,v in combinations(range(n),2):
            if rng.random()<.3:add(adj,u,v)
        u,v=rng.sample(range(n),2);adj[u].discard(v);adj[v].discard(u)
        if rng.random()<.3:p=[u,v]
        else:p=[u]+[new(adj) for _ in range(rng.randrange(1,5))]+[v]
        for a,b in zip(p,p[1:]):add(adj,a,b)
        w,l,g=exact(adj);full=(1<<len(adj))-1;base=(w(full),l(full),g(full))
        a,b=p[0],p[1];adj[a].remove(b);adj[b].remove(a);q=[a]+[new(adj) for _ in range(3)]+[b]
        for x,y in zip(q,q[1:]):add(adj,x,y)
        w,l,g=exact(adj);full=(1<<len(adj))-1
        d=tuple(x-y for x,y in zip((w(full),l(full),g(full)),base))
        if len(p)>2:assert d==(2,2,1), (p,d)
        else:assert d[0] in (1,2) and d[1] in (1,2) and d[2]==1,d
        dist[(len(p),d)]=dist.get((len(p),d),0)+1
        cnt+=1
    print(f'{cnt} independent edge-extension checks: PASS; increments by path order: {dist}')

def main():
    tables=0
    for kind in TABLE:
        shift=1 if kind=='G' else 2
        for m in range(2,81):
            for i,(a,b) in enumerate(BITS):
                for j,(x,y) in enumerate(BITS):
                    val=local(kind,m,a,b,x,y)
                    exp=SHORT[kind][i][j] if m==2 else TABLE[kind][m%3][i][j]
                    if exp is not None:exp+=shift*(m//3)
                    assert val==exp,(kind,m,a,b,x,y,val,exp)
                    tables+=1
        # All states stabilize after 3 transitions; translation invariance proves all lengths.
        for start in BITS:
            v={start:0}
            vs=[]
            for _ in range(6):v=step(kind,v);vs.append(v)
            assert vs[5]=={k:x+shift for k,x in vs[2].items()}
    rng=random.Random(20261203);cases=0
    while cases<200:
        n=rng.randrange(1,6)
        edges=[e for e in combinations(range(n),2) if rng.random()<.42]
        if n+4*len(edges)>23:continue
        lengths=[5+3*(rng.random()<.2) for e in edges]
        if n+sum(ell-1 for ell in lengths)>24:continue
        adj,_=expand(n,[(u,v,ell) for (u,v),ell in zip(edges,lengths)])
        d,p,j,_=core_params(n,edges);M=sum((ell-1)//3 for ell in lengths)
        w,l,g=exact(adj);full=(1<<len(adj))-1
        assert (w(full),l(full),g(full))==(2*M+2*n-d,2*M+n+p,M+n-j)
        cases+=1
    # Random connected cores are not needed for the local slot lift; all partitions tested.
    certs=choices=0
    for _ in range(160):
        n=rng.randrange(4,9)
        edges=[(i,(i+1)%n) for i in range(n)];edges=[tuple(sorted(e)) for e in edges]
        deg=[2]*n
        for u,v in rng.sample(list(combinations(range(n),2)),n*(n-1)//2):
            if (u,v) not in edges and deg[u]<3 and deg[v]<3 and rng.random()<.5:
                edges.append((u,v));deg[u]+=1;deg[v]+=1
        if max(deg)<3:continue
        d,p,j,_=core_params(n,edges)
        for s in range(1<<n):
            C={i for i in range(n) if s>>i&1}
            if 2*len(C)<n:continue
            degC=[sum(1 for u,v in edges if i in (u,v) and u in C and v in C) for i in C]
            if max(degC,default=0)>1 or any(u in C and v in C and deg[u]==deg[v]==2 for u,v in edges):continue
            k,g,Wprime=check_slots(n,edges,C)
            L=2*len(edges)+n+p
            assert g>=Wprime-L
            choices+=k;certs+=1;break
        else:raise AssertionError(('partition not found',n,edges))
    print(f'{tables} boundary table entries; {cases} independent exact core formulas; {certs} composable certificates / {choices} slot choices: PASS')
    test_periodicity()

if __name__=='__main__':main()
