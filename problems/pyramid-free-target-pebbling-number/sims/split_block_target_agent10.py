"""Exact complete-split-piece target pebbling DP, Agent10."""
from itertools import product
from functools import lru_cache
import random

def split_criterion(a,m):
    phi=lambda z: z if z<0 else z//2
    psi=lambda z: 2*z if z<0 else z//2
    return sum(map(phi,a))>=0 and sum(a[:m])+sum(map(psi,a[m:]))>=0

def split_block_graph(n,blocks):
    adj=[set() for _ in range(n)]
    for U,W in blocks:
        allv=list(U)+list(W)
        for i in U:
            for j in allv:
                if i!=j:adj[i].add(j);adj[j].add(i)
    return tuple(tuple(sorted(s)) for s in adj)

def block_incidence(n,blocks):
    N=n+len(blocks)
    adj=[[] for _ in range(N)]
    core={}
    for i,(U,W) in enumerate(blocks,n):
        for v in U+W:
            adj[i].append(v);adj[v].append(i)
            core[i,v]=v in U
    assert sum(map(len,adj))==2*(N-1)
    return adj,core

def split_block_feasible(C,D,blocks):
    n=len(C)
    adj,core=block_incidence(n,blocks)
    @lru_cache(None)
    def a(v,b):
        return C[v]-D[v]+sum(sig(s,v) for s in adj[v] if s!=b)
    @lru_cache(None)
    def sig(b,v):
        U,W=blocks[b-n]
        U=list(U); W=list(W)
        order=U+W
        x=[0 if u==v else a(u,b) for u in order]
        j=order.index(v)
        def ok(t):
            x[j]=t
            return split_criterion(x,len(U))
        lo=-1; hi=1
        while ok(lo):lo*=2
        while not ok(hi):hi*=2
        while hi-lo>1:
            md=(hi+lo)//2
            if ok(md):hi=md
            else:lo=md
        return -hi
    return C[0]-D[0]+sum(sig(b,0) for b in adj[0])>=0

# descriptor = mode, potential direction (block->vertex +1), reserve, active, gain, bonus
def descriptors(n,core,b,v,D):
    iscore=core[b,v]
    for lam in (1,2):
        for sign in (-1,1):
            gain=2 if (sign==1 and (lam==1 or not iscore)) or (sign==-1 and lam==2 and not iscore) else 1
            bonus=int(lam==2 and not iscore and sign==-1)
            for reserve in range(1+int(sign==1 and D[v]==0)):
                for active in (0,1): yield (lam,sign,reserve,active,gain,bonus)

def split_block_dp(D,blocks,witness=True):
    n=len(D); N=n+len(blocks)
    if not any(D):return 0,None
    adj,core=block_incidence(n,blocks)
    parent=[-2]*N; parent[0]=-1; order=[0]
    for u in order:
        for v in adj[u]:
            if v==parent[u]:continue
            assert parent[v]==-2
            parent[v]=u;order.append(v)
    assert len(order)==N
    children=[[v for v in adj[u] if v!=parent[u]] for u in range(N)]
    def desc(u,v):
        b,w=(u,v) if u>=n else (v,u)
        return tuple(descriptors(n,core,b,w,D))
    edge_opts={u:desc(u,parent[u]) for u in order[1:]}
    def contribution(u,d):
        if d is None:return (0,0,0,0)
        lam,sg,r,act,g,bonus=d
        out=act*int((u>=n)==(sg==1))
        inc=act-out
        if u>=n:return out,inc,bonus-r,0
        return out,inc,r,r*g
    def compatible(u,v,d,e,f):
        if not d[3]:return True
        out=(u>=n)==(d[1]==1)
        return e==f+(d[4]-1) if out else f==e+(d[4]-1)
    tables=[None]*N
    for u in reversed(order):
        tab={}
        pdescs=edge_opts[u] if parent[u]>=0 else (None,)
        for pd in pdescs:
            lam=pd[0] if u>=n else None
            initial=contribution(u,pd)
            for e in range(N):
                states={initial:(0,())}
                for v in children[u]:
                    options={}
                    for cd in edge_opts[v]:
                        if u>=n and cd[0]!=lam:continue
                        c=contribution(u,cd)
                        for f in range(N):
                            if not compatible(u,v,cd,e,f):continue
                            value=tables[v].get((cd,f))
                            if value is None:continue
                            old=options.get(c)
                            if old is None or value[0]>old[0]:options[c]=(value[0],(cd,f))
                    new={}
                    for (o,i,b,g),(score,choices) in states.items():
                        for (oo,ii,bb,gg),(s,choice) in options.items():
                            if o+oo>1:continue
                            if u<n and b+bb>int(D[u]==0):continue
                            key=(o+oo,int(i or ii),b+bb,g+gg)
                            val=score+s
                            if key not in new or val>new[key][0]:
                                new[key]=(val,choices+(choice,))
                    states=new
                    if not states:break
                best=None
                for (o,i,b,g),(score,choices) in states.items():
                    if o==0 and e!=0:continue
                    if u>=n:
                        supply=len(adj[u])-1+b
                        if supply<0 or (o==0 and (supply or i)):continue
                    else:
                        if b!=int(D[u]==0):continue
                        supply=D[u]-1+g
                        if supply<0:continue
                    val=score+supply*(1<<e)
                    if best is None or val>best[0]:best=(val,choices)
                if best is not None:tab[pd,e]=best
        tables[u]=tab
    value,e=max((score,e) for (d,e),(score,_) in tables[0].items())
    if not witness:return value+1,None
    exps={0:e}; ed={}
    def back(u,d,e):
        for v,(cd,f) in zip(children[u],tables[u][d,e][1]):
            ed[v]=cd;exps[v]=f;back(v,cd,f)
    back(0,None,e)
    supply=[d-1 for d in D]+[len(adj[u])-1 for u in range(n,N)]
    outedge={}
    z={}
    for u,d in ed.items():
        v=parent[u];b,w=(u,v) if u>=n else (v,u)
        lam,sg,r,act,g,bonus=d
        supply[b]+=bonus-r;supply[w]+=r*g
        z[b,w]=r*g
        if act:
            tail,head=(b,w) if sg==1 else (w,b)
            assert tail not in outedge
            outedge[tail]=(head,g,b,w,sg)
    indeg=[0]*N
    for v,g,b,w,sg in outedge.values():indeg[v]+=1
    queue=[u for u in range(N) if indeg[u]==0]
    stored=[0]*n
    for u in queue:
        assert supply[u]>=0
        if u in outedge:
            v,g,b,w,sg=outedge[u]; amt=supply[u]
            supply[v]+=amt*g
            z[b,w]+=amt*g if sg==1 else -amt
            indeg[v]-=1
            if indeg[v]==0:queue.append(v)
        elif u<n:stored[u]=supply[u]
        else:assert supply[u]==0
    assert len(queue)==N and sum(stored)==value
    for v in range(n):
        assert stored[v]==D[v]-1+sum(z[b,v] for b in adj[v])
    return value+1,tuple(stored)

def literal_solve_factory(adj,D):
    @lru_cache(None)
    def solve(C):
        if all(c>=d for c,d in zip(C,D)):return True
        if sum(C)<sum(D):return False
        for i,c in enumerate(C):
            if c>=2:
                for j in adj[i]:
                    z=list(C);z[i]-=2;z[j]+=1
                    if solve(tuple(z)):return True
        return False
    return solve

def compose(total,n):
    if n==1:yield (total,)
    else:
        for i in range(total+1):
            for rest in compose(total-i,n-1):yield (i,)+rest

def random_blocks(rng,n):
    blocks=[]
    used=1
    while used<n:
        count=min(n-used,rng.randint(1,5))
        vs=[rng.randrange(used)]+list(range(used,used+count))
        rng.shuffle(vs)
        m=rng.randint(1,len(vs))
        blocks.append((tuple(vs[:m]),tuple(vs[m:])))
        used+=count
    return blocks

def replay():
    ncheck=0
    for m,k in [(1,2),(2,2),(2,3),(3,2),(3,1)]:
        adj=split_block_graph(m+k,[(tuple(range(m)),tuple(range(m,m+k)))])
        for a in product(range(-2,4),repeat=m+k):
            D=tuple(max(-x,0) for x in a); C=tuple(max(x,0) for x in a)
            assert split_criterion(a,m)==literal_solve_factory(adj,D)(C),(m,k,a)
            ncheck+=1
    print(ncheck,"literal signed tests PASS")
    smallcases=[
        (4,[((0,1),(2,3))]),
        (5,[((0,1),(2,3,4))]),
        (5,[((0,1,2),(3,4))]),
        (5,[((0,1),(2,3)),((3,4),())]),
        (5,[((0,1),(2,3)),((0,4),())])]
    results=[]
    for n,B in smallcases:
        checks=lit=targets=0
        adj=split_block_graph(n,B)
        for D in [t for mass in (1,2) for t in compose(mass,n)]:
            pi,C=split_block_dp(D,B)
            assert not split_block_feasible(C,D,B) and sum(C)==pi-1
            for C0 in compose(pi,n):
                assert split_block_feasible(C0,D,B)
                checks+=1
            sol=literal_solve_factory(adj,D)
            assert not sol(C)
            lit+=1
            for i in range(n):
                C0=tuple(c+(j==i) for j,c in enumerate(C))
                assert sol(C0)
                lit+=1
            if len(B)==1:
                for C0 in compose(pi,n):
                    assert sol(C0)
                    lit+=1
            targets+=1
        results.append((targets,checks,lit))
        print(n,B,results[-1])
    print("totals",tuple(sum(r[i] for r in results) for i in range(3)))
    rng=random.Random(1796209500)
    for i in range(500):
        n=rng.randrange(2,16)
        B=random_blocks(rng,n)
        D=tuple(rng.randrange(10**60) if rng.random()<.5 else 0 for _ in range(n))
        if not any(D):D=(1,)+D[1:]
        pi,C=split_block_dp(D,B)
        assert sum(C)==pi-1 and not split_block_feasible(C,D,B)
        assert all(split_block_feasible(tuple(c+(j==v) for j,c in enumerate(C)),D,B) for v in range(n))
    print("500 huge random cases PASS")

if __name__=="__main__": replay()
