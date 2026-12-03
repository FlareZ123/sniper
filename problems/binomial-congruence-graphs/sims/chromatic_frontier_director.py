#!/usr/bin/env python3
"""Exact first single-binomial chromatic >=k valuation frontier.
Horn closure (Agent29) and an exhaustive obstruction-deletion tree.
Run python chromatic_frontier_director.py [k], k=4..10, or omit k for all.
Standard Python only. All arithmetic and coloring decisions are exact.
"""
from math import gcd
from functools import lru_cache

EXPECTED = {
    4: (71,3055,12,40,112,2,4),
    5: (113,6488,13,39,158,2,4),
    6: (173,14133,15,49,227,1,1),
    7: (229,22341,22,66,285,1,1),
    8: (311,39764,23,69,373,1,1),
    9: (385,56672,23,73,443,2,4),
    10: (489,90941,44,160,558,1,1),
}

def colorable(edges, colors_count):
    g={}
    for r,s in edges:
        g.setdefault(r,set()).add(s); g.setdefault(s,set()).add(r)
    # Iteratively remove low-degree vertices; any coloring extends back.
    todo=[v for v in g if len(g[v])<colors_count]
    while todo:
        v=todo.pop()
        if v not in g or len(g[v])>=colors_count: continue
        for w in g[v]:
            g[w].remove(v)
            if len(g[w])<colors_count: todo.append(w)
        del g[v]
    colors={}
    def dfs():
        if len(colors)==len(g): return True
        v=max((v for v in g if v not in colors), key=lambda v:(len({colors[w] for w in g[v] if w in colors}),len(g[v]),v))
        blocked={colors[w] for w in g[v] if w in colors}
        # Colors are interchangeable until introduced.
        for c in range(min(colors_count,max(colors.values(),default=-1)+2)):
            if c in blocked: continue
            colors[v]=c
            if dfs(): return True
            del colors[v]
        return False
    return dfs()

def analyze(D,a,b,k):
    forbidden={D-(a+b)*r for r in range(D//(a+b)+1)}
    rules=[0]*(D+1); pairs=[]
    for r in range(D//a+1):
        for s in range((D-a*r)//b+1):
            x=D-a*r-b*s; y=D-a*s-b*r
            if y<0: forbidden.add(x)
            else: rules[x]|=1<<y
            if r<s and y>=0: pairs.append((r,s,(1<<x)|(1<<y)))
    ban=sum(1<<x for x in forbidden); mask=(1<<(D+1))-1
    @lru_cache(None)
    def close(seed):
        if ban&1: return None
        M=1; todo=(seed|rules[0])&~1
        while todo:
            if todo&ban: return None
            bit=todo&-todo; todo^=bit; i=bit.bit_length()-1
            M|=bit; todo|=((M<<i)|rules[i])&mask&~M
        return M
    if close(0) is None: return (0,0,None)
    seed_for={(r,s):m for r,s,m in pairs if close(m) is not None}
    U=frozenset(seed_for)
    def col(E): return colorable(E,k-1)
    if col(U): return (0,0,None)
    nodes=0
    def seed(E):
        m=0
        for e in E: m|=seed_for[e]
        return m
    @lru_cache(None)
    def dfs(E):
        nonlocal nodes
        nodes+=1
        if col(E): return None
        M=close(seed(E))
        if M is not None: return M
        # Find a minimal non-(k-1)-colorable edge subgraph H.
        H=set(E)
        for e in sorted(E):
            H.remove(e)
            if col(H): H.add(e)
        M=close(seed(H))
        if M is not None: return M
        # Extract a smaller infeasible edge set F within H.
        F=set(H)
        for e in sorted(H):
            F.remove(e)
            if close(seed(F)) is not None: F.add(e)
        assert F and close(seed(F)) is None
        # Any admissible graph omits at least one edge of F.
        for e in sorted(F):
            M=dfs(E-{e})
            if M is not None: return M
        return None
    M=dfs(U)
    return (1,nodes,M)

def directed_edges(D,a,b,gens):
    M={0}
    for n in range(1,D+1):
        if any(n-g in M for g in gens): M.add(n)
    return {(r,s) for r in range(D//a+1) for s in range(D//b+1) if D-a*r-b*s in M}

def main(k):
    exp=EXPECTED[k]; lower=[0,0,0]
    for D in range(1,6*k*(k-1)):
        checked=hard=nodes=0; found=None
        for a in range(1,D):
            for b in range(a+1,D+1):
                # Residue coloring and minimum degree in a critical subgraph.
                if (a+b)//gcd(a,b)<k or (k-1)*b+(k-2)*a>D: continue
                checked+=1
                h,n,M=analyze(D,a,b,k);hard+=h;nodes+=n
                if M is not None:
                    gens=[i for i in range(1,D+1) if (M>>i)&1]
                    gen=[]
                    for g in gens:
                        if not any((M>>i)&1 and (M>>(g-i))&1 for i in range(1,g)): gen.append(g)
                    q=gcd(*gen)
                    if q>1: gen.append((D+1)*q+1)
                    E=directed_edges(D,a,b,gen)
                    assert all(r!=s and (s,r) in E for r,s in E)
                    assert not colorable({(r,s) for r,s in E if r<s},k-1) and gcd(*gen)==1
                    found=(D,a,b,gen,E);break
            if found: break
        if found:
            assert (D,*lower,checked,hard,nodes)==exp,(k,D,lower,checked,hard,nodes)
            assert (a,b)==(2*k,2*(k+1))
            clique={(r,s) for r in range(k) for s in range(k) if r!=s}
            assert found[4]==clique
            assert gen==sorted(D-a*r-b*s for r,s in clique)
            print("PASS",k,"first D",D,"lower",lower,"witness",[checked,hard,nodes],"generators",gen,flush=True)
            return
        assert D<exp[0],(k,D)
        lower=[x+y for x,y in zip(lower,[checked,hard,nodes])]
    raise AssertionError("no witness within theoretical upper bound")

if __name__=="__main__":
    import sys
    for k in ([int(x) for x in sys.argv[1:]] or sorted(EXPECTED)): main(k)
