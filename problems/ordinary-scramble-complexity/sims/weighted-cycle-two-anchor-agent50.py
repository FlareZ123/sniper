#!/usr/bin/env python3
"""Exact polynomial two-anchor solver and independent brute regression.

Input model: internally r-edge-inseparable cliques (represented here by their
unweighted internal adjacencies), arranged on a simple cycle of >=4 bags,
positive weighted interbag edges. Every link can pair cheaply with another.
The solver handles h>=r and arbitrary protected vertex set R, including R=V.
No external libraries. Exhaustive regression uses the full set of cheap
bipartitions and all (h-1)-deletions, without the anchor restriction.
"""
import argparse
import itertools as it
import json
import random
from functools import lru_cache


def bits(m):
    while m:
        v = (m & -m).bit_length()-1
        yield v
        m &= m-1


def mask(xs): return sum(1<<x for x in set(xs))


def subsets_size(n,k):
    for S in it.combinations(range(n),k): yield mask(S)


class Ring:
    def __init__(self,sizes,links):
        self.n=len(sizes); self.N=sum(sizes); self.V=(1<<self.N)-1
        self.bags=[]; k=0
        for s in sizes:
            self.bags.append(mask(range(k,k+s))); k+=s
        self.links=links
        self.w=[sum(c for u,v,c in L) for L in links]
        self.edges=[[(u,v) for u,v,c in L] for L in links]
        self.adj=[0]*self.N
        self.bag_of={v:i for i,B in enumerate(self.bags) for v in bits(B)}
        for B in self.bags:
            for v in bits(B): self.adj[v] |= B ^ (1<<v)
        for L in self.edges:
            for u,v in L: self.adj[u] |= 1<<v; self.adj[v] |= 1<<u
        self.intervals=[]
        self.shore={}
        # (bag mask, actual vertex mask, boundary-link mask)
        allb=(1<<self.n)-1
        self.intervals.append((allb,self.V,0))
        for i,j in it.combinations(range(self.n),2):
            b=mask(range(i+1,j+1)); v=0
            for u in bits(b): v |= self.bags[u]
            f=(1<<i)|(1<<j)
            self.intervals.extend([(b,v,f),(allb^b,self.V^v,f)])
            self.shore[(i,j)]=v
        self.at=[]
        for p,B in enumerate(self.bags):
            # Empty projected interval means all vertices in the anchor deleted.
            self.at.append([(V,F,0) for b,V,F in self.intervals if b>>p&1]+[(0,0,B)])

    def comps(self,H):
        todo=self.V ^ H; out=[]
        while todo:
            m=todo & -todo; todo ^= m; frontier=m
            while frontier:
                x=frontier & -frontier; frontier ^= x
                v=x.bit_length()-1; add=self.adj[v]&todo
                m |= add; todo ^= add; frontier |= add
            out.append(m)
        return out

    def cheap_targets(self,r,R):
        # Always-true literal 0 is the protected-vertex target R.
        targets=[(R,0)]; nvar=0
        for (i,j),S in self.shore.items():
            if self.w[i]+self.w[j]<r:
                nvar+=1; targets.extend([(S,nvar),(self.V^S,-nvar)])
        return targets,nvar

    @lru_cache(None)
    def residual_cover(self,F,D):
        """Bipartite min vertex cover by augmenting paths (Konig)."""
        if not F: return 0
        adj={}
        for i in bits(F):
            for u,v in self.edges[i]:
                if D>>u&1 or D>>v&1: continue
                adj.setdefault(u,[]).append(v); adj.setdefault(v,[]).append(u)
        color={}
        for x in adj:
            if x in color: continue
            color[x]=0; stack=[x]
            while stack:
                u=stack.pop()
                for v in adj[u]:
                    if v in color: assert color[v] != color[u], (F,D)
                    else: color[v]=1-color[u]; stack.append(v)
        match={}
        def augment(u,seen):
            for v in adj[u]:
                if v in seen: continue
                seen.add(v)
                if v not in match or augment(match[v],seen):
                    match[v]=u; return True
            return False
        for u in adj:
            if color[u]==0: augment(u,set())
        return len(match)

    def separate2(self,p,Z,q,Y,limit=None):
        """Min deletion separating each anchor from its target; exact."""
        best=self.N+1
        for I,F,DP in self.at[p]:
            d1=DP | (I&Z)
            for J,F2,DQ in self.at[q]:
                D=d1 | DQ | (J&Y); cnt=D.bit_count()
                if cnt >= best: continue
                cost=cnt+self.residual_cover(F|F2,D)
                if cost<best: best=cost
                if limit is not None and best<limit: return best
        return best

    def brute_sep2(self,p,Z,q,Y):
        for d in range(self.N+1):
            for H in subsets_size(self.N,d):
                C=self.comps(H)
                if not any((c&self.bags[p] and c&Z) or (c&self.bags[q] and c&Y) for c in C): return d
        assert False


def sat2(n,clauses):
    # Iterative Kosaraju on signed-literal implication graph.
    g={i:[] for i in range(-n,n+1) if i}; rg={i:[] for i in g}
    for clause in clauses:
        if not clause: return False
        a=clause[0]; b=clause[-1]
        for u,v in [(-a,b),(-b,a)]: g[u].append(v);rg[v].append(u)
    seen=set();order=[]
    for x in g:
        if x in seen:continue
        seen.add(x);stack=[(x,0)]
        while stack:
            u,i=stack[-1]
            if i==len(g[u]):order.append(u);stack.pop();continue
            v=g[u][i];stack[-1]=(u,i+1)
            if v not in seen:seen.add(v);stack.append((v,0))
    comp={}
    for x in reversed(order):
        if x in comp:continue
        comp[x]=x;stack=[x]
        while stack:
            u=stack.pop()
            for v in rg[u]:
                if v not in comp:comp[v]=x;stack.append(v)
    return all(comp[i]!=comp[-i] for i in range(1,n+1))


def solve(G,h,r,R):
    if R.bit_count()<h: return False
    assert G.n>=4 and h>=r>=1
    p=(min(range(G.n),key=lambda i:G.w[i])+1)%G.n
    assert all(G.w[i]+G.w[(p-1)%G.n]<r for i in range(G.n) if i!=(p-1)%G.n)
    targets,nvar=G.cheap_targets(r,R)
    for q in range(G.n):
        if (G.bags[p]|G.bags[q]).bit_count()<h: continue
        clauses=[]
        for Z,a in targets:
            for Y,b in targets:
                if a and a==-b: continue # tautological clause
                if G.separate2(p,Z,q,Y,h)<h:
                    cl=tuple(x for x in [-a,-b] if x)
                    clauses.append(cl)
        if sat2(nvar,clauses): return True
    return False


def exact_brute(G,h,r,R):
    """No anchors, every cheap cut (not just bonds), actual deletion comps."""
    if R.bit_count()<h: return False
    cheap=[]
    for b in range(1,1<<(G.n-1)):
        cost=sum(G.w[i] for i in range(G.n) if ((b>>i)^(b>>((i+1)%G.n)))&1)
        if cost<r:
            S=0
            for i in bits(b):S |= G.bags[i]
            cheap.append(S)
    allreq=set()
    for H in subsets_size(G.N,h-1):
        opts=[]
        for C in G.comps(H):
            if not C&R: continue
            pos=neg=0
            for i,S in enumerate(cheap):
                if not C&S: neg |= 1<<i
                elif not C&(G.V^S): pos |= 1<<i
            opts.append((pos,neg))
        if not opts:return False
        if (0,0) in opts:continue
        opts=set(opts)
        opts={x for x in opts if not any(x!=y and x[0]&y[0]==y[0] and x[1]&y[1]==y[1] for y in opts)}
        allreq.add(tuple(sorted(opts)))
    req=tuple(sorted(allreq,key=lambda x:(len(x),x)))
    @lru_cache(None)
    def dfs(pos,neg):
        best=None
        for opts in req:
            if any(a&pos==a and b&neg==b for a,b in opts):continue
            viable=[(a,b) for a,b in opts if not (a&neg or b&pos)]
            if not viable:return False
            if best is None or len(viable)<len(best):best=viable
            if len(best)==1:break
        if best is None:return True
        return any(dfs(pos|a,neg|b) for a,b in best)
    return dfs(0,0)


def make(rng,n,sizes,style):
    bags=[];a=0
    for s in sizes:bags.append(list(range(a,a+s)));a+=s
    links=[]
    for i in range(n):
        poss=list(it.product(bags[i],bags[(i+1)%n]));rng.shuffle(poss)
        if style==0:
            t=rng.randrange(1,min(sizes[i],sizes[(i+1)%n])+1)
            X=rng.sample(bags[i],t);Y=rng.sample(bags[(i+1)%n],t)
            L=[(u,v,1) for u,v in zip(X,Y)]
        elif style==1:
            L=[(u,v,1) for u,v in poss[:rng.randrange(1,len(poss)+1)]]
        else:
            L=[(u,v,rng.randrange(1,3)) for u,v in poss[:rng.randrange(1,min(3,len(poss))+1)]]
        links.append(L)
    return Ring(sizes,links)


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--seed',type=int,default=5050154);ap.add_argument('--trials',type=int,default=200);args=ap.parse_args()
    rng=random.Random(args.seed)
    count={'seed':args.seed,'instances':0,'yes':0,'no':0,'directional':0,'nonuniform':0,'noncheap_pairs':0,'brute_sep2_checks':0}
    for trial in range(args.trials):
        if trial%3==0:
            n=rng.randrange(4,8);t=rng.randrange(1,3)
            sizes=[rng.randrange(t,2*t+1) for _ in range(n)]
            bags=[];a=0
            for s in sizes:bags.append(list(range(a,a+s)));a+=s
            links=[[(u,v,1) for u,v in zip(rng.sample(bags[i],t),rng.sample(bags[(i+1)%n],t))] for i in range(n)]
            G=Ring(sizes,links)
            r=2*t+1;h=r
        else:
            n=rng.randrange(4,8);sizes=[rng.randrange(1,4) for _ in range(n)]
            G=make(rng,n,sizes,rng.randrange(3))
            lo=min(G.w)+max(G.w)+1
            if lo>G.N:continue
            r=rng.randrange(lo,min(G.N,lo+2)+1);h=rng.randrange(r,min(G.N,r+1)+1)
        R=G.V if rng.randrange(3) else mask(rng.sample(range(G.N),rng.randrange(h,G.N+1)))
        v=solve(G,h,r,R);u=exact_brute(G,h,r,R)
        assert v==u,(G.n,sizes,G.links,h,r,R,v,u)
        count['instances']+=1;count['yes' if v else 'no']+=1
        count['directional']+=R!=G.V;count['nonuniform']+=len(set(G.w))>1
        count['noncheap_pairs']+=any(a+b>=r for a,b in it.combinations(G.w,2))
        if G.N<=13:
            targets,_=G.cheap_targets(r,R)
            for j in range(3):
                p,q=rng.randrange(n),rng.randrange(n);Z=rng.choice(targets)[0];Y=rng.choice(targets)[0]
                x=G.separate2(p,Z,q,Y);y=G.brute_sep2(p,Z,q,Y)
                assert x==y,(p,q,Z,Y,x,y,G.links)
                count['brute_sep2_checks']+=1
        G.residual_cover.cache_clear()
    print(json.dumps(count,sort_keys=True));print('PASS')
if __name__=='__main__':main()
