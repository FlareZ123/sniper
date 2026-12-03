#!/usr/bin/env python3
"""Independent exact word DP vs contracted formulas for 0/1/2 mixed cores.
Core edges (u,v,length) may be parallel or loops; length >= 3.
"""
import itertools as it
import random
from functools import lru_cache

@lru_cache(None)
def local(ell,a,b,kind):
    out={}
    for w in it.product(range(2),repeat=ell-1):
        x=(a,)+w+(b,)
        triple=[sum(x[i:i+3]) for i in range(ell-1)]
        if kind=='D':
            if 0 in triple: continue
            val=sum(w)
        elif kind=='W':
            val=2*sum(w)+triple.count(0)
        else:
            if 3 in triple: continue
            val=-sum(w)
        key=(w[0],w[-1])
        out[key]=min(out.get(key,10**9),val)
    return out

def direct(n,edges,kind):
    best=10**9
    for flags in it.product(range(2),repeat=n):
        states={(0,)*n:0}
        for u,v,ell in edges:
            nxt={}
            for st,cost in states.items():
                for (p,q),val in local(ell,flags[u],flags[v],kind).items():
                    ss=list(st)
                    if kind=='L':
                        ss[u]+=p; ss[v]+=q
                        if ss[u]+flags[u]>2 or ss[v]+flags[v]>2: continue
                    else:
                        ss[u]|=p; ss[v]|=q
                    key=tuple(ss); nxt[key]=min(nxt.get(key,10**9),cost+val)
            states=nxt
        for st,cost in states.items():
            uncovered=sum(not (x or y) for x,y in zip(st,flags))
            if kind=='D' and uncovered: continue
            val=cost + (2*sum(flags)+uncovered if kind=='W' else sum(flags) if kind=='D' else -sum(flags))
            best=min(best,val)
    return -best if kind=='L' else best

def comps(n,es):
    par=list(range(n))
    def root(i):
        while par[i]!=i: i=par[i]
        return i
    for u,v in es: par[root(u)]=root(v)
    ids={}; labels=[]
    for i in range(n):
        r=root(i)
        if r not in ids: ids[r]=len(ids)
        labels.append(ids[r])
    N=[0]*len(ids); E=[0]*len(ids)
    for r in labels:N[r]+=1
    for u,v in es:E[labels[u]]+=1
    return labels,N,E

def matching(vertices,edges):
    vs=frozenset(vertices)
    adj={v:set() for v in vs}
    for u,v in edges:
        if u!=v and u in vs and v in vs:adj[u].add(v);adj[v].add(u)
    @lru_cache(None)
    def rec(S):
        if not S:return 0
        u=min(S);R=S-{u}
        return max([rec(R)]+[1+rec(R-{v}) for v in adj[u]&R])
    return rec(vs)

def reduced(n,edges):
    s=sum((ell-({0:3,1:4,2:5}[ell%3]))//3 for u,v,ell in edges)
    zero=[(u,v) for u,v,l in edges if l%3==0]
    lab,N,E=comps(n,zero)
    T={i for i in range(len(N)) if E[i]==N[i]-1}; t=len(T)
    H1=[(lab[u],lab[v]) for u,v,l in edges if l%3==1]
    H2=[(lab[u],lab[v]) for u,v,l in edges if l%3==2]
    d_best=w_best=10**9; l_best=-1
    for bits in it.product(range(2),repeat=t):
        C={v for v,b in zip(sorted(T),bits) if b}; A=set(range(len(N)))-C
        e2=[(u,v) for u,v in H2 if u in C and v in C]
        free1={u for u,v in H1+[(v,u) for u,v in H1] if u in C and v in A}
        free2={u for e in e2 for u in e}
        e1aa=sum(u in A and v in A for u,v in H1)
        D=C-free1-free2; W=C-free1
        # domination formula with all deficient tree components handled by selected vertices or paired type-1 edges
        d_best=min(d_best, t-len(C)+len(e2)+len(D)-matching(D,H1))
        w_best=min(w_best,2*n-2*len(C)+2*len(H1)-e1aa+2*len(H2)+len(e2)+len(W)-matching(W,H2))
        # independent simplified domination objective: remaining type-2 graph a matching, isolated components type-1 dominated
        # no self-loop allowed in the induced type-2 matching
        deg={u:0 for u in C}
        for u,v in e2:deg[u]+=1;deg[v]+=1
        if max(deg.values(),default=0)<=1 and all(deg[u] or u in free1 for u in C):
            pass
        # packing: C unmarked, A intersect T marked, cyclic components have zero capacity
        cap={u:(2 if u in C else 1) for u in T}
        st={(0,)*len(N):0}
        for kind,hs in [(1,H1),(2,H2)]:
            for u,v in hs:
                opts=[()]
                if kind==1:
                    if u in C or v in C:
                        opts += [(x,) for x in {u,v}&C]
                    elif u in T and v in T:opts.append((u,v))
                elif u in T and v in T and (u in C or v in C):opts.append((u,v))
                nxt={}
                for a,cost in st.items():
                    for opt in opts:
                        z=list(a)
                        for x in opt:z[x]+=1
                        if any(z[x]>cap[x] for x in opt):continue
                        key=tuple(z);nxt[key]=max(nxt.get(key,-1),cost+bool(opt))
                st=nxt
        l_best=max(l_best,t-len(C)+max(st.values()))
    d2_best=10**9
    for bits in it.product(range(2),repeat=t):
        C={v for v,b in zip(sorted(T),bits) if b};A=set(range(len(N)))-C
        e2=[(u,v) for u,v in H2 if u in C and v in C]
        free1={u for u,v in H1+[(v,u) for u,v in H1] if u in C and v in A}
        deg={u:0 for u in C}
        for u,v in e2:deg[u]+=1;deg[v]+=1
        if max(deg.values(),default=0)<=1 and all(deg[u] or u in free1 for u in C):
            d2_best=min(d2_best,t-len(C)+len(e2))
    assert d_best==d2_best,(n,edges,d_best,d2_best)
    return (s+len(H1)+len(H2)+n-t+d_best,2*s+w_best,2*s+len(H1)+2*len(H2)+2*n-2*t+l_best)

def main():
    rng=random.Random(151203)
    tests=[]
    # full 3-state residue multiplicities on two vertices incl loops (0/1 copies per residue/endpoint pair)
    pairs=[(u,v,l) for u,v in [(0,0),(0,1),(1,1)] for l in [3,4,5]]
    for bits in it.product(range(2),repeat=len(pairs)):
        tests.append((2,[e for e,b in zip(pairs,bits) if b]))
    for _ in range(400):
        n=rng.randint(1,6); m=rng.randint(0,8)
        es=[]
        for j in range(m):
            u,v=rng.randrange(n),rng.randrange(n)
            es.append((u,v,rng.choice([3,4,5,6,7,8])))
        tests.append((n,es))
    for i,(n,es) in enumerate(tests):
        a=tuple(direct(n,es,k) for k in ['D','W','L']); b=reduced(n,es)
        assert a==b,(i,n,es,a,b)
    print(f'PASS {len(tests)} exact independent word-DP comparisons, both domination expressions; loops, parallel edges, isolates, all residues')
if __name__=='__main__':main()
