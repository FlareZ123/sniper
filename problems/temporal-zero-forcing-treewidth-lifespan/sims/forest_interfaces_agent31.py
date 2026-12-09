#!/usr/bin/env python3
"""Independent diagnostics for the temporal-forest interface DP in its path/cycle regimes."""
from itertools import combinations, product
from random import Random
from math import inf

# Type 0=00, 1=01, 2=11; edge mark +1 means endpoint 0 forces 1, -1 the reverse.
def typ(a,t): return 2 if a<t else 1 if a==t else 0


def oracle(n, edges, labels, weights):
    rounds=sorted({t for a in labels for t in a}); allblue=(1<<n)-1
    adj=[]
    for t in rounds:
        row=[0]*n
        for (u,v),a in zip(edges,labels):
            if t in a: row[u]|=1<<v;row[v]|=1<<u
        adj.append(row)
    best=inf
    for s in range(1<<n):
        c=sum(w for v,w in enumerate(weights) if s>>v&1)
        if c>=best: continue
        b=s
        for row in adj:
            nxt=b
            for u,mask in enumerate(row):
                if b>>u&1:
                    white=mask&~b
                    if white and white&(white-1)==0:nxt|=white
            b=nxt
        if b==allblue:best=c
    return best


def domain(ts):
    q=len(ts)
    pats=[(0,)*j+(2,)*(q-j) for j in range(q+1)]
    pats += [(0,)*j+(1,)+(2,)*(q-j-1) for j in range(q)]
    states=[]
    for a,b in product(pats,repeat=2):
        states.append((a,b,-1,0)) # (types at endpoints, marked index, direction)
        allowed=[(i,1 if x==2 else -1) for i,(x,y) in enumerate(zip(a,b)) if (x,y) in ((2,1),(1,2))]
        assert len(allowed)<=1
        states += [(a,b,i,d) for i,d in allowed]
    return states


def forest_opt(n, edges, labels, weights):
    inc=[[] for _ in range(n)]; adj=[[] for _ in range(n)]
    times=[]
    for e,((u,v),ts) in enumerate(zip(edges,labels)):
        inc[u].append(e);inc[v].append(e);adj[u].append((v,e));adj[v].append((u,e));times.append(sorted(ts))
    domains=[domain(ts) for ts in times]
    side={(v,e):i for e,uv in enumerate(edges) for i,v in enumerate(uv)}
    timepos=[{t:i for i,t in enumerate(ts)} for ts in times]
    parent=[None]*n; pedge=[None]*n; children=[[] for _ in range(n)]; order=[]; roots=[]
    for v in range(n):
        if parent[v] is not None:continue
        roots.append(v);parent[v]=-1;stack=[v]
        while stack:
            x=stack.pop();order.append(x)
            for y,e in adj[x]:
                if y==parent[x]:continue
                assert parent[y] is None
                parent[y]=x;pedge[y]=e;children[x].append((y,e));stack.append(y)
    messages={}
    for v in reversed(order):
        pe=pedge[v]; localtimes=sorted({t for e in inc[v] for t in times[e]})
        factors={t:[] for t in localtimes}
        for e in inc[v]:
            for t in times[e]:factors[t].append(e)
        assert all(len(es)<=2 for es in factors.values()), 'diagnostic uses unary/binary local factors'
        child={e:u for u,e in children[v]}
        # Factor graph on incident-edge variables; multiple shared times combine.
        nbr={e:set() for e in inc[v]}; pairtimes={}; one={e:[] for e in inc[v]}
        for t,es in factors.items():
            if len(es)==1:one[es[0]].append(t)
            else:
                x,y=sorted(es);nbr[x].add(y);nbr[y].add(x);pairtimes.setdefault((x,y),[]).append(t)
        assert all(len(ns)<=2 for ns in nbr.values())
        comps=[]; left=set(inc[v])
        while left:
            x=next(iter(left)); comp={x};stack=[x]
            while stack:
                for y in nbr[stack.pop()]:
                    if y not in comp:comp.add(y);stack.append(y)
            left-=comp; ends=[e for e in comp if len(nbr[e])<2];cycle=not ends
            x=ends[0] if ends else min(comp);seq=[x]
            while True:
                nxt=[e for e in nbr[seq[-1]] if e not in seq]
                if not nxt:break
                seq.append(nxt[0])
            assert set(seq)==comp;comps.append((seq,cycle))
        result={i:inf for i in range(len(domains[pe]))} if pe is not None else {None:inf}
        for a in [0]+localtimes:
            def valid(t, chosen):
                own=typ(a,t); white=0; outgoing=0; incoming=0
                for e,i in chosen:
                    s=domains[e][i]; j=timepos[e][t]; k=side[v,e]
                    white+=s[1-k][j]!=2
                    if s[2]==j:
                        if s[3]==(1 if k==0 else -1):outgoing+=1
                        else:incoming+=1
                return (own!=1 or incoming>=1) and (not outgoing or white==1)
            allowed={}
            for e in inc[v]:
                k=side[v,e]; pat=tuple(typ(a,t) for t in times[e]); out={}
                for i,s in enumerate(domains[e]):
                    if s[k]!=pat or not all(valid(t,[(e,i)]) for t in one[e]):continue
                    val=messages[child[e]].get(i,inf) if e in child else 0
                    if val<inf:out[i]=val
                allowed[e]=out
            def compatible(x,i,y,j):
                return all(valid(t,[(x,i),(y,j)]) for t in pairtimes[tuple(sorted((x,y)))])
            def opt(seq,cycle,fix):
                lists=[allowed[e] if e!=pe else ({fix:allowed[e][fix]} if fix in allowed[e] else {}) for e in seq]
                best=inf
                for i,c in lists[0].items():
                    prev={i:c}
                    for pos in range(1,len(seq)):
                        x,y=seq[pos-1:pos+1]
                        prev={j:c2+min((c1 for z,c1 in prev.items() if compatible(x,z,y,j)),default=inf) for j,c2 in lists[pos].items()}
                        prev={j:c for j,c in prev.items() if c<inf}
                    best=min(best,min((c for j,c in prev.items() if not cycle or compatible(seq[-1],j,seq[0],i)),default=inf))
                return best
            common=sum(opt(s,cy,None) for s,cy in comps if pe not in s)+(weights[v] if a==0 else 0)
            if common==inf:continue
            if pe is None:result[None]=min(result[None],common)
            else:
                s,cy=next((s,cy) for s,cy in comps if pe in s)
                for i in allowed[pe]:result[i]=min(result[i],common+opt(s,cy,i))
        messages[v]=result
    return sum(messages[v][None] for v in roots)


def is_forest(n,edges):
    p=list(range(n))
    def root(x):
        while x!=p[x]:x=p[x]
        return x
    for u,v in edges:
        a,b=root(u),root(v)
        if a==b:return False
        p[a]=b
    return True


def within(n,E,L,d):
    return all(sum(v in e and t in ts for e,ts in zip(E,L))<=d for v in range(n) for t in {z for ts in L for z in ts})


def main():
    rng=Random(3112026);count=0
    choices=[(x,) for x in (1,2,3)]+list(combinations((1,2,3),2))
    for n in range(1,5):
        pairs=list(combinations(range(n),2))
        for mask in range(1<<len(pairs)):
            E=[e for i,e in enumerate(pairs) if mask>>i&1]
            if not is_forest(n,E):continue
            for L in product(choices,repeat=len(E)):
                if not within(n,E,L,2):continue
                w=[rng.randrange(6) for _ in range(n)]
                assert forest_opt(n,E,L,w)==oracle(n,E,L,w),(n,E,L,w);count+=1
    print('Exhaustive r,d<=2 temporal forests:',count,flush=True)
    tested=0;matched=0
    for trial in range(900):
        n=rng.randrange(1,10);E=[(rng.randrange(v),v) for v in range(1,n) if rng.random()<0.8]; L=[]
        d=1 if trial%3==0 else 2
        for u,v in E:
            ts=[t for t in (2,10,20,99,500) if all(sum(x in e and t in a for e,a in zip(E,L))<d for x in (u,v))]
            if not ts:break
            L.append(tuple(sorted(rng.sample(ts,rng.randrange(1,min(len(ts),5 if d==1 else 2)+1)))))
        if len(L)!=len(E):continue
        w=[rng.randrange(11) for _ in range(n)]
        assert forest_opt(n,E,L,w)==oracle(n,E,L,w),(n,E,L,w);tested+=1;matched+=d==1
    print('Random weighted forest comparisons:',tested,'matching snapshots (arbitrary r):',matched,flush=True)

if __name__=='__main__':main()
