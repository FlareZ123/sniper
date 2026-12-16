"""Finite diagnostics for the triangle-split reduction; standard library only."""
from collections import defaultdict
from itertools import product, combinations
from random import Random

STATES = {"O": [(0,0)], "U": [(1,0),(0,1)], "S": [(1,1)],
          "T": [(1,0),(0,1)], "F": [(1,1)]}

def check_local():
    feasible = tight = 0
    for types in product(STATES, repeat=3):
        for bits in product(*(STATES[t] for t in types)):
            ok = True
            for i,t in enumerate(types):
                nbr = (bits[(i-1)%3][1],bits[(i+1)%3][0])
                for j in range(2):
                    if (t in "OS" or (t=="U" and bits[i][j])) and not nbr[j]:
                        ok = False
            if not ok: continue
            feasible += 1
            cost = 3*sum(map(sum,bits))-2*(types.count("S")-types.count("T"))
            assert cost >= 10, (types,bits,cost)
            if cost == 10:
                tight += 1
                assert ''.join(sorted(types)) in ("SUU","OTT")
    return feasible,tight

def host(triples):
    g=defaultdict(set)
    for i,edge in enumerate(triples):
        for part,x in enumerate(edge):
            a=(part,x); b=(3,i)
            g[a].add(b); g[b].add(a)
    assert all(len(s)==3 for s in g.values())
    return dict(g)

def component_sets(g):
    remain=set(g)
    while remain:
        todo=[remain.pop()]; C=set(todo)
        while todo:
            for v in g[todo.pop()]:
                if v in remain:
                    remain.remove(v); C.add(v); todo.append(v)
        yield C

def matching(triples):
    # Exact-cover recursion on the uncovered element of smallest residual degree.
    edges=[frozenset(enumerate(t)) for t in triples]
    allv=frozenset.union(*edges)
    incident={v:[i for i,e in enumerate(edges) if v in e] for v in allv}
    def go(remain):
        if not remain: return []
        opts=min(([i for i in incident[v] if edges[i]<=remain] for v in remain),key=len)
        for i in opts:
            tail=go(remain-edges[i])
            if tail is not None: return [i]+tail
        return None
    return go(allv)

def connect(triples):
    parts=list(component_sets(host(triples)))
    if len(parts)==1: return list(triples)
    n=max(max(t) for t in triples)+1
    picked=[min(v[1] for v in C if v[0]==3) for C in parts]
    out=[t for i,t in enumerate(triples) if i not in picked]
    for j,i in enumerate(picked):
        x,y,z=triples[i]; a=n+j
        out.extend([(x,y,a),(a,a,z),(a,a,a)])
    k=len(parts)
    for j in range(k):
        a=n+j; b=n+(j+1)%k; c=n+k+j
        out.extend([(a,c,c),(c,a,c),(c,c,b),(c,c,c)])
    assert len(list(component_sets(host(out))))==1
    return out

def expand(Q):
    G=defaultdict(set)
    def add(a,b): G[a].add(b); G[b].add(a)
    for v,neighbors in Q.items():
        for e,f in combinations(sorted(neighbors),2):
            add((v,e,f),(v,f,e))
        for e in neighbors:
            for f in neighbors-{e}:
                for g in Q[e]-{v}:
                    add((v,e,f),(e,v,g))
    assert len(G)==6*len(Q) and all(len(s)==3 for s in G.values())
    assert all(not (G[u]&G[v]) for u in G for v in G[u])
    return dict(G)

def witness(Q,B):
    D=set()
    for v,N in Q.items():
        x,=N&B
        if v in B:
            D.update((v,e,x) for e in N-{x})
        else:
            D.update((v,x,f) for f in N-{x})
            D.update((v,e,x) for e in N-{x})
    G=expand(Q)
    assert 3*len(D)==10*len(Q)
    assert all(len(N&D)>=1+(v in D) for v,N in G.items())

def check_small_cuts(Q):
    G=expand(Q); V=list(G); ids={v:i for i,v in enumerate(V)}
    E=[(ids[u],ids[v]) for u in G for v in G[u] if ids[u]<ids[v]]
    n=len(V); allmask=(1<<n)-1
    adj=[sum(1<<ids[w] for w in G[v]) for v in V]
    count=0
    for k in (1,2,3):
        for cut in combinations(E,k):
            for a,b in cut: adj[a]^=1<<b; adj[b]^=1<<a
            seen=1; frontier=1
            while frontier:
                j=(frontier&-frontier).bit_length()-1
                frontier^=1<<j
                new=adj[j]&~seen; seen|=new; frontier|=new
            if seen!=allmask:
                assert min(seen.bit_count(),n-seen.bit_count())==1
                rest=allmask^seen
                front=rest&-rest; reached=front
                while front:
                    j=(front&-front).bit_length()-1; front^=1<<j
                    new=adj[j]&~reached&rest; reached|=new; front|=new
                assert reached==rest
            for a,b in cut: adj[a]^=1<<b; adj[b]^=1<<a
            count+=1
    return count

def main():
    print('Local feasible/tight configurations:',check_local())
    rng=Random(2512); yes=no=connectedness_tests=0; witnesses=0
    for r in range(1,7):
        for trial in range(60):
            rows=[list(range(r))*3 for _ in range(3)]
            for row in rows:rng.shuffle(row)
            T=list(zip(*rows))
            if trial%3==0:
                T=T+[tuple(x+r for x in t) for t in T]
            P=matching(T); U=connect(T); R=matching(U)
            assert (P is None)==(R is None)
            connectedness_tests+=1
            if R is None: no+=1
            else:
                yes+=1; Q=host(U)
                B={v for v in Q if v[0]==0}|{(3,i) for i in R}
                assert all(len(N&B)==1 for N in Q.values())
                witness(Q,B);witnesses+=1
    print('Connectedness and matching checks:',connectedness_tests,'YES',yes,'NO',no,'witnesses',witnesses)
    Q={v:set(range(4))-{v} for v in range(4)}
    P={v:set(range(3,6)) if v<3 else set(range(3)) for v in range(6)}
    print('Exhaustive size <=3 edge deletion sets:',sum(check_small_cuts(q) for q in (Q,P)))

if __name__=='__main__':main()
