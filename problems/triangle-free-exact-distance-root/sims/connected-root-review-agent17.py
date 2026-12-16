from itertools import combinations
from functools import lru_cache


def edge(x,y):
    return (min(x,y),max(x,y))


def pairs(group):
    return set(combinations(sorted(group),2))


def join(a,b):
    return {edge(x,y) for x in a for y in b}


def target(n,F,k,r=1):
    X=set(range(n)); U=set(range(n,n+r)); C=set(range(n+r,n+r+k))
    start=n+r+k
    L,B,E,R=[set(range(start+i*r,start+(i+1)*r)) for i in range(4)]
    D=C|L|R
    G=F|pairs(U)|pairs(D)|pairs(B)|pairs(E)|join(X,U)|join(U,B|E)|join(L,E)|join(R,B)
    return n+k+5*r,G,(X,U,C,L,B,E,R)


def clique_cover(n,F):
    if not F:return ()
    choices=[]
    for mask in range(1,1<<n):
        Q={i for i in range(n) if mask>>i&1}
        p=pairs(Q)
        if p and p<=F:choices.append((Q,frozenset(p)))
    @lru_cache(None)
    def solve(todo):
        if not todo:return ()
        e=min(todo)
        return min(((frozenset(Q),)+solve(todo-p) for Q,p in choices if e in p),key=len)
    return solve(frozenset(F))


def intended_root(groups,cover):
    X,U,C,L,B,E,R=groups
    H=join(U,C|L|R)|join(L,B)|join(B,E)|join(E,R)
    assert len(cover)<=len(C)
    for c,Q in zip(sorted(C),cover):H|=join({c},Q)
    return H


def adjacency(n,H):
    adj=[set() for _ in range(n)]
    for x,y in H:adj[x].add(y);adj[y].add(x)
    return adj


def square(n,H):
    adj=adjacency(n,H)
    assert not any(adj[x]&adj[y] for x,y in H)
    return set().union(*(pairs(a) for a in adj))


def exact_root_exists(n,G):
    # Exhaustive witness-pair branching over ALL complement edges, without using
    # the structural lemma. Every branch keeps the neighborhood-clique invariant.
    ga=adjacency(n,G)
    candidates={e:tuple(set(range(n))-{*e}-ga[e[0]]-ga[e[1]]) for e in G}
    @lru_cache(None)
    def search(state):
        h=[set(a) for a in state]
        missing=[(x,y) for x,y in G if not (h[x]&h[y])]
        if not missing:return True
        best=None
        for x,y in missing:
            options=[]
            for z in candidates[x,y]:
                if (h[x]-{z})<=ga[z] and (h[y]-{z})<=ga[z] and (h[z]-{x,y})<=ga[x]&ga[y]:
                    options.append(z)
            if not options:return False
            if best is None or len(options)<len(best[2]):best=x,y,options
        x,y,options=best
        for z in options:
            nxt=list(state)
            nxt[x]=state[x]|{z};nxt[y]=state[y]|{z};nxt[z]=state[z]|{x,y}
            if search(tuple(nxt)):return True
        return False
    return search(tuple(frozenset() for _ in range(n)))


def diameter(n,H):
    adj=adjacency(n,H);ans=0
    for u in range(n):
        seen={u};front={u};d=0
        while front:
            front=set().union(*(adj[v] for v in front))-seen
            if front:d+=1;seen|=front
        assert len(seen)==n
        ans=max(ans,d)
    return ans


def pad(n,F,s):
    Q=set(F);m=n
    for x in range(n):
        a={x}|set(range(m,m+s-1));m+=s-1
        b=set(range(m,m+s));m+=s
        Q|=join(a,b)
    return m,Q


def check():
    trials=yes=no=0
    # All no-isolate graphs through 5 vertices and k=1..4. Exact branching
    # does not assume the designated partition or forced 5-cycle.
    for n in range(2,6):
        ee=sorted(pairs(range(n)))
        for mask in range(1<<len(ee)):
            F={e for j,e in enumerate(ee) if mask>>j&1}
            if set().union(*(set(e) for e in F))!=set(range(n)):continue
            cov=clique_cover(n,F)
            for k in range(1,5):
                N,G,groups=target(n,F,k)
                truth=len(cov)<=k
                actual=exact_root_exists(N,G)
                assert actual==truth,(n,F,k,truth,actual)
                trials+=1;yes+=truth;no+=not truth
                if truth:
                    H=intended_root(groups,cov)
                    assert square(N,H)==G
                    assert diameter(N,G)==4 and diameter(N,H)<=4
    print('independent all-complement root decisions:',trials,'YES:',yes,'NO:',no,flush=True)
    robust=0
    for n in range(2,5):
        ee=sorted(pairs(range(n)))
        for mask in range(1<<len(ee)):
            F={e for j,e in enumerate(ee) if mask>>j&1}
            if set().union(*(set(e) for e in F))!=set(range(n)):continue
            cov=clique_cover(n,F)
            for r in range(1,5):
                s=max(2,r);m,Fp=pad(n,F,s)
                gadget=sorted(Fp-F);assert len(gadget)==n*s*s
                cover=list(cov)+[set(e) for e in gadget]
                K=len(cover);N,G,groups=target(m,Fp,K,r)
                H=intended_root(groups,cover)
                assert square(N,H)==G
                assert diameter(N,G)==diameter(N,H)==4
                adj=adjacency(N,H)
                X,U,C,L,B,E,R=groups
                assert len(U)==len(L)==len(B)==len(E)==len(R)==r and len(C)>=r
                assert all(len(adj[x]&C)>=r for x in X)
                robust+=1
    print('robust padded constructions:',robust,flush=True)


if __name__=='__main__':check()
