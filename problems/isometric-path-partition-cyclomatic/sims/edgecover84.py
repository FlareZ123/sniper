#!/usr/bin/env python3
"""Exact standard-library regressions for the edge-cover FPT theorem.
Full graph oracle: literal BFS geodesics and edge-mask set cover. Reduced
algorithm: core-witness enumeration plus closed port completion. The symbolic
FPT placement algorithm is analytic; its threshold 2-SAT is tested separately.
"""
from collections import Counter, deque
from functools import lru_cache
from itertools import combinations, product
import random


def graph(n, E):
    g=[[] for _ in range(n)]
    for i,(u,v) in enumerate(E): g[u].append((v,i)); g[v].append((u,i))
    return g


def connected(n,E):
    g=graph(n,E); seen={0}; stack=[0]
    while stack:
        for v,_ in g[stack.pop()]:
            if v not in seen: seen.add(v); stack.append(v)
    return len(seen)==n


def geodesics(n,E):
    g=graph(n,E); out=[]
    for s in range(n):
        d=[-1]*n; d[s]=0; q=deque([s])
        while q:
            u=q.popleft()
            for v,_ in g[u]:
                if d[v]<0: d[v]=d[u]+1; q.append(v)
        def dfs(u,mask):
            if u>s: out.append((mask,s,u))
            for v,i in g[u]:
                if d[v]==d[u]+1: dfs(v,mask|(1<<i))
        dfs(s,0)
    return out


def cover_solver(m,paths):
    full=(1<<m)-1; by=[[p for p,*_ in paths if p>>i&1] for i in range(m)]
    @lru_cache(None)
    def solve(mask):
        if mask==full: return 0
        i=min((i for i in range(m) if not(mask>>i&1)),key=lambda j:len(by[j]))
        return 1+min(solve(mask|p) for p in by[i])
    return solve


def cost(l,f,k): return (l+f+1)//2 if k==0 else (max(0,l-k)+1)//2


def port_type(l,f,w):
    r=max(0,l-w); a=2 if w==0 and f and l%2==0 else r%2
    assert not(a==2 and r<2)
    return cost(l,f,w),a,int(a==2),int(r>=2)


def formula(L,F,W):
    g,a,t,b=map(sum,zip(*(port_type(l,f,w) for l,f,w in zip(L,F,W))))
    return g-(0 if a==2 and t==1 and b==1 else a//2)


def completion_dp(L,F,W):
    base=sum(cost(l,f,w) for l,f,w in zip(L,F,W)); best=base
    for p in range(1,base+1):
        inf=base+1; dp=[0]+[inf]*(2*p)
        for l,f,w in zip(L,F,W):
            nxt=[inf]*(2*p+1); C=[cost(l,f,w+d) for d in range(p+1)]
            for i,v in enumerate(dp):
                if v>=inf: continue
                for d in range(min(p,2*p-i)+1): nxt[i+d]=min(nxt[i+d],v+C[d])
            dp=nxt
        best=min(best,p+dp[2*p])
    return best


def test_tree(n,E):
    g=graph(n,E); paths=geodesics(n,E); solve=cover_solver(len(E),paths); tests=0
    for root in range(n):
        l=sum(len(g[v])==1 for v in range(n) if v!=root); f=int(len(g[root])==1)
        free=[0]+[m for m,u,v in paths if root in (u,v)]; reach={0}
        for k in range(l+2):
            assert min(solve(m) for m in reach)==cost(l,f,k),(E,root,k)
            tests+=1; reach={m|p for m in reach for p in free}
    return tests


def peel(n,E):
    g=graph(n,E); deg=list(map(len,g)); alive=[True]*n; q=deque(i for i,d in enumerate(deg) if d<2)
    while q:
        v=q.popleft()
        if not alive[v]: continue
        alive[v]=False
        for u,_ in g[v]:
            if alive[u]:
                deg[u]-=1
                if deg[u]==1: q.append(u)
    C=[v for v in range(n) if alive[v]]
    if not C: return None
    loc={v:i for i,v in enumerate(C)}; ce=[(loc[u],loc[v]) for u,v in E if alive[u] and alive[v]]
    L=[]; F=[]
    for v in C:
        stack=[(u,v) for u,_ in g[v] if not alive[u]]; F.append(int(len(stack)==1)); count=0
        while stack:
            u,p=stack.pop(); count+=len(g[u])==1
            for z,_ in g[u]:
                if z!=p: assert not alive[z]; stack.append((z,u))
        L.append(count)
    return C,ce,L,F


def core_optimum(n,E):
    red=peel(n,E)
    if red is None: return (sum(len(z)==1 for z in graph(n,E))+1)//2,0
    C,ce,L,F=red; b=len(C); m=len(ce); c=m-b+1; full=(1<<m)-1
    paths=geodesics(b,ce); by=[[p for p in paths if p[0]>>i&1] for i in range(m)]
    cap=min(m,8*(3*c-3 if c>=2 else 1)); best=len(E); seen=set(); leaves=0
    def rec(mask,w,k):
        nonlocal best,leaves
        if mask==full:
            leaves+=1; best=min(best,k+formula(L,F,w)); return
        if k>=min(cap,best-1): return
        key=(mask,tuple(w))
        if key in seen: return
        seen.add(key); i=min((i for i in range(m) if not(mask>>i&1)),key=lambda j:len(by[j]))
        for p,u,v in by[i]:
            w[u]+=1; w[v]+=1; rec(mask|p,w,k+1); w[u]-=1; w[v]-=1
    rec(0,[0]*b,0)
    return best,leaves


def greedy(I,a,b):
    cur=a; out=[]
    while cur<b:
        ids=[i for i,(l,r) in enumerate(I) if l<=cur<r]
        if not ids: return None
        i=max(ids,key=lambda i:(I[i][1],-I[i][0])); out.append(i); cur=I[i][1]
    return out


def compress(L,I,a,b):
    initial=Counter(x for pair in I for x in pair); union=lambda J:{x for l,r in J for x in range(l,r)}
    covered=union(I); n=len(I); steps=0
    while True:
        ids=greedy(I,a,b); assert ids is not None
        if len(ids)<=6: break
        chain=[I[i] for i in ids]
        assert all(x[0]<y[0] and x[1]<y[1] and y[0]<=x[1] for x,y in zip(chain,chain[1:]))
        assert all(chain[i+2][0]>chain[i][1] for i in range(len(chain)-2))
        j=next((j for j in range(len(chain)-2) if 2*(chain[j+2][1]-chain[j][0])<=L),None)
        assert j is not None,(L,chain)
        (u1,v1),(u2,v2),(u3,v3)=chain[j:j+3]; new=[(u1,v3),(u2,u3),(v1,v2)]
        assert all(u<v and 2*(v-u)<=L for u,v in new)
        remove=set(ids[j:j+3]); I=[p for i,p in enumerate(I) if i not in remove]+new
        assert covered<=union(I) and Counter(x for pair in I for x in pair)==initial and len(I)==n
        assert len(greedy(I,a,b))<=len(ids)-2; steps+=1
    return steps


def threshold_sat(D,C):
    off=[]; count=0
    for d in D: off.append(count); count+=len(d)-1
    G=[[] for _ in range(2*count)]; R=[[] for _ in G]
    def neg(a): return not a if type(a) is bool else a^1
    def th(i,j):
        if j==0: return True
        if j==len(D[i]): return False
        return 2*(off[i]+j-1)
    def edge(a,b): G[a].append(b); R[b].append(a)
    def clause(a,b):
        if a is True or b is True: return True
        if a is False and b is False: return False
        if a is False: a=b
        if b is False: b=a
        edge(neg(a),b); edge(neg(b),a); return True
    for i,d in enumerate(D):
        for j in range(1,len(d)-1): assert clause(neg(th(i,j+1)),th(i,j))
    for i,j,a,b,k in C:
        for p,x in enumerate(D[i]):
            for q,y in enumerate(D[j]):
                if a*x+b*y<=k: continue
                u=th(i,p) if a>0 else neg(th(i,p+1)); v=th(j,q) if b>0 else neg(th(j,q+1))
                if not clause(neg(u),neg(v)): return False
    seen=set(); order=[]
    def dfs(v):
        seen.add(v)
        for w in G[v]:
            if w not in seen: dfs(w)
        order.append(v)
    for v in range(len(G)):
        if v not in seen: dfs(v)
    comp=[-1]*len(G)
    def flood(v,c):
        comp[v]=c
        for w in R[v]:
            if comp[w]<0: flood(w,c)
    for v in reversed(order):
        if comp[v]<0: flood(v,v)
    return all(comp[2*i]!=comp[2*i+1] for i in range(count))


def main():
    rng=random.Random(84020261215); counts=Counter()
    def check(n,E):
        oracle=cover_solver(len(E),geodesics(n,E))(0); actual,w=core_optimum(n,E)
        assert actual==oracle,(n,E,actual,oracle)
        counts['full_graphs']+=1; counts['witness_covers']+=w
    for n in range(1,6):
        E=list(combinations(range(n),2))
        for mask in range(1<<len(E)):
            edges=[e for j,e in enumerate(E) if mask>>j&1]
            if not connected(n,edges): continue
            check(n,edges)
            if len(edges)==n-1: counts['tree_port_tests']+=test_tree(n,edges)
    for trial in range(180):
        n=rng.randrange(6,11); E=[(i,rng.randrange(i)) for i in range(1,n)]
        counts['tree_port_tests']+=test_tree(n,E)
        for _ in range(rng.randrange(1,3)):
            E.append(rng.choice([e for e in combinations(range(n),2) if e not in E and e[::-1] not in E]))
        check(n,E)
    for trial in range(1400):
        n=rng.randrange(1,8); L=[rng.randrange(8) for _ in range(n)]
        F=[int(l>0 and rng.randrange(2)) for l in L]; W=[rng.randrange(5) for _ in L]
        assert formula(L,F,W)==completion_dp(L,F,W),(L,F,W)
        counts['completion_arrays']+=1
    for L,F,W,answer in [([2,0],[1,0],[0,0],2),([2,2],[1,0],[0,0],2),([2,1],[1,0],[0,0],2)]:
        assert formula(L,F,W)==completion_dp(L,F,W)==answer; counts['completion_arrays']+=1
    for trial in range(1000):
        L=rng.randrange(8,101); a=rng.randrange(1,L-2); b=rng.randrange(a+1,L)
        I=[(x,x+1) for x in range(a,b)]
        for _ in range(rng.randrange(10)):
            u=rng.randrange(1,L-1); I.append((u,rng.randrange(u+1,L)))
        counts['interval_swaps']+=compress(L,I,a,b); counts['interval_families']+=1
    for trial in range(2000):
        n=rng.randrange(2,6); D=[sorted(rng.sample(range(-7,10),rng.randrange(1,7))) for _ in range(n)]; C=[]
        for _ in range(rng.randrange(15)):
            i,j=rng.sample(range(n),2); C.append((i,j,rng.choice([-1,1]),rng.choice([-1,1]),rng.randrange(-13,15)))
        oracle=any(all(a*x[i]+b*x[j]<=k for i,j,a,b,k in C) for x in product(*D))
        assert threshold_sat(D,C)==oracle,(D,C)
        counts['threshold_systems']+=1
    print(dict(counts)); print('PASS: full edge-cover oracle, ports, completion, interval swaps, threshold 2-SAT')


if __name__=='__main__': main()
