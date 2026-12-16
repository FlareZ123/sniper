#!/usr/bin/env python3
"""Independent exact closure diagnostics for fixed-cardinality tangle witnesses."""
from itertools import combinations

def closure(adj, seeds):
    n = len(adj)
    blue = set(seeds)
    while True:
        rem = set(range(n)) - blue
        forces = set()
        while rem:
            todo = [rem.pop()]
            comp = set(todo)
            while todo:
                for v in adj[todo.pop()] & rem:
                    rem.remove(v)
                    comp.add(v)
                    todo.append(v)
            for b in blue:
                targets = adj[b] & comp
                if len(targets) == 1:
                    forces.update(targets)
        if not forces:
            return blue
        blue.update(forces)

def graph(theta, k, fixed_bw=False):
    assert theta >= 3 and k >= theta
    r, q = theta - 1, (theta + 1) // 2
    h = r - q + 1
    C, D = list(range(q)), list(range(q, q+r))
    a, b = q+r, q+r+1
    if theta == 3:
        extra = list(range(b+1, b+1+k-2))
        n = b+1+len(extra)
    elif fixed_bw and k > theta:
        w = b+1
        extra = list(range(w+1, w+1+k-theta))
        n = w+1+len(extra)
    else:
        extra = list(range(b+1, b+1+k-theta))
        n = b+1+len(extra)
    adj = [set() for _ in range(n)]
    def edge(u,v):
        assert u != v
        adj[u].add(v)
        adj[v].add(u)
    def clique(U):
        for u,v in combinations(U,2):
            edge(u,v)
    clique(C)
    for i,d in enumerate(D):
        for c in (C if i<h else C[i-h:i-h+2]):
            edge(c,d)
    if theta == 3:
        edge(D[0],a); edge(D[0],b); edge(D[1],a)
        for v in extra:
            edge(v,D[0]); edge(v,a); edge(v,b)
        seeds = {D[1],a,*extra}
    elif fixed_bw and k > theta:
        clique(D[2:]+[a,b])
        for d in D[:2]:
            edge(d,a); edge(d,b)
        edge(w,D[0]); edge(w,a); edge(w,b)
        for v in extra:
            edge(v,D[0]); edge(v,w)
        seeds = set(D[1:]+[a,b]+extra)
    else:
        clique(D[2:]+[a,b]+extra)
        for d in D[:2]:
            for v in [a,b]+extra:
                edge(d,v)
        seeds = set(D[1:]+[a,b]+extra)
    return adj, seeds, set(range(n))-set(C), C, D

def check_family(max_theta=18, extra_max=20):
    graphs=privacy=adds=0
    for theta in range(3,max_theta+1):
        for k in range(theta,theta+extra_max+1):
            for fixed in ([False,True] if theta>=4 and k>theta else [False]):
                adj,S,F,C,D=graph(theta,k,fixed)
                expected=k+(theta+1)//2+(2 if theta==3 or fixed else 1)
                assert len(adj)==expected and len(S)==k
                assert closure(adj,S)==(S if fixed else F), (theta,k,fixed,'closure')
                for s in S:
                    assert s not in closure(adj,S-{s}), (theta,k,fixed,'privacy',s)
                    privacy+=1
                for x in set(range(len(adj)))-S:
                    Sx=S|{x}
                    assert any(s in closure(adj,Sx-{s}) for s in Sx), (theta,k,fixed,'maximal',x)
                    adds+=1
                graphs+=1
    return graphs,privacy,adds

def exceptional_census(kmax=5):
    tested=irreducible=adds=0
    for k in range(3,kmax+1):
        n=k+3
        F=set(range(2,n)); D={2,3}
        E=list(combinations(sorted(F),2))
        for mask in range(1<<len(E)):
            adj=[set() for _ in range(n)]
            for u,v in [(0,1),(0,2),(0,3),(1,2),(1,3)]+[e for i,e in enumerate(E) if mask>>i&1]:
                adj[u].add(v); adj[v].add(u)
            seen={2}; stack=[2]
            while stack:
                v=stack.pop()
                for w in adj[v]&F-seen:
                    seen.add(w); stack.append(w)
            if seen!=F:
                continue
            tested+=1
            for w in F:
                S=F-{w}
                if any(s in closure(adj,S-{s}) for s in S):
                    continue
                irreducible+=1
                for x in (0,1):
                    Sx=S|{x}
                    assert all(s not in closure(adj,Sx-{s}) for s in Sx), (k,mask,w,x)
                    adds+=1
    return tested,irreducible,adds

if __name__=='__main__':
    print('family graph/privacy/addition checks:', *check_family())
    print('exceptional connected-F masks/irredundant sets/extensions:', *exceptional_census())
