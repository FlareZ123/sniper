#!/usr/bin/env python3
"""Exact small-graph comparison of low-bond orientation with direct scramble.
Requires networkx; connected labelled graphs through n=5 and atlas n=6.
"""
import itertools
import networkx as nx

def check(g):
    n=len(g); full=(1<<n)-1
    nbr=[sum(1<<u for u in g[v]) for v in range(n)]
    def connected(s):
        if not s: return False
        seen=s&-s; todo=seen
        while todo:
            bit=todo&-todo; todo^=bit
            add=nbr[bit.bit_length()-1]&s&~seen
            seen|=add; todo|=add
        return seen==s
    def cutsize(s):
        return sum((nbr[i]&(full^s)).bit_count() for i in range(n) if s>>i&1)
    eggs=[s for s in range(1,full+1) if connected(s)]
    allcuts=[(s,full^s,cutsize(s)) for s in range(1,full) if s&1]
    bonds=[(s,t,c) for s,t,c in allcuts if connected(s) and connected(t)]
    for k in range(1,n+1):
        hs=[s for s in range(full+1) if s.bit_count()==k-1]
        bad=[(s,t) for s,t,c in allcuts if c<k]
        comp=nx.Graph(); comp.add_nodes_from(eggs)
        for a,b in itertools.combinations(eggs,2):
            if not any((a&s==a and b&t==b) or (a&t==a and b&s==b) for s,t in bad):
                comp.add_edge(a,b)
        direct=any(all(any(not (h&e) for e in fam) for h in hs) for fam in nx.find_cliques(comp))
        low=[(s,t) if s.bit_count()<=t.bit_count() else (t,s) for s,t,c in bonds if c<k]
        cubes={}
        for e in eggs:
            pos=neg=0
            for i,(s,t) in enumerate(low):
                if e&s==e: pos|=1<<i
                if e&t==e: neg|=1<<i
            cubes[e]=(pos,neg)
        def components(s):
            return [e for e in eggs if e&s==e and not any(e!=f and e&f==e and f&s==f for f in eggs)]
        options=[[cubes[e] for e in components(full^h)] for h in hs]
        options.sort(key=len)
        from functools import lru_cache
        @lru_cache(None)
        def feasible(i,pos,neg):
            if i==len(options): return True
            return any(not ((pos|p)&(neg|q)) and feasible(i+1,pos|p,neg|q) for p,q in options[i])
        orient=feasible(0,0,0)
        assert direct==orient,(list(g.edges()),k,direct,orient)
        if all(s.bit_count()<k for s,t in low):
            forced=all(any(p==0 for p,q in opts) for opts in options)
            assert direct==forced,(list(g.edges()),k,direct,forced)
    return n

def main():
    counts={}; tests=0
    for n in range(1,6):
        pairs=list(itertools.combinations(range(n),2)); count=0
        for mask in range(1<<len(pairs)):
            g=nx.Graph();g.add_nodes_from(range(n));g.add_edges_from(p for i,p in enumerate(pairs) if mask>>i&1)
            if nx.is_connected(g):
                tests+=check(g); count+=1
        counts[n]=count
    counts[6]=0
    for g in nx.graph_atlas_g():
        if len(g)==6 and nx.is_connected(g):
            tests+=check(g); counts[6]+=1
    print('connected graph counts:',counts)
    print('threshold comparisons:',tests)
if __name__=='__main__': main()
