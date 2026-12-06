"""Literal constructive all-rank one-hole routing; Python 3, stdlib."""
from collections import Counter, defaultdict, deque
from itertools import combinations
import random


def route(source, target, P, lines, r):
    X = [set(B) for B in source]
    Y = [set(B) for B in target]
    k = len(X)
    P = set(P)
    lines = [set(H) for H in lines]
    assert r >= 2 and k >= 1
    assert all(not (P & H) for H in lines)
    assert all(len(H & J) <= r-2 for H, J in combinations(lines, 2))
    def valid(B):
        return len(B) == r and len(B & P) <= 1 and not any(B <= H for H in lines)
    assert all(valid(B) for B in X+Y)
    assert Counter(e for B in X for e in B) == Counter(e for B in Y for e in B)
    assert sum(not(B & P) for B in X) <= 1
    moves = []
    stats = Counter()
    def swap(i, a, j, b):
        assert i != j and a in X[i]-X[j] and b in X[j]-X[i]
        X[i] = X[i]-{a}|{b}
        X[j] = X[j]-{b}|{a}
        assert valid(X[i]) and valid(X[j])
        moves.append((i,a,j,b))
    # Match the symbols (one P element or None) by arbitrary occurrences.
    sym = lambda B: next(iter(B & P), None)
    q = defaultdict(deque)
    for i, B in enumerate(Y): q[sym(B)].append(i)
    pi = [q[sym(B)].popleft() for B in X]
    def cycles():
        seen=set(); result=[]
        for i in range(k):
            if i in seen: continue
            c=[]; j=i
            while j not in seen:
                seen.add(j); c.append(j); j=pi[j]
            assert j == i
            result.append(c)
        return result
    def symbol_swap(i,j,chosen=None):
        assert any(i in c and j in c for c in cycles())
        before=len(cycles())
        a,b=sym(X[i]),sym(X[j])
        if a is None or b is None:
            if b is None: i,j,a,b=j,i,b,a
            assert a is None and b is not None
            A=X[j]-P
            options=[x for x in X[i]-A if valid(A|{x})]
            assert options
            x=options[0] if chosen is None else chosen
            assert x in options
            swap(i,x,j,b)
            stats['hole_moves']+=1
        elif a != b:
            swap(i,a,j,b)
        pi[i],pi[j]=pi[j],pi[i]
        assert len(cycles()) == before+1
    initial_c=len(cycles())
    if any(not B&P for B in X):
        S=next(i for i,B in enumerate(X) if not B&P)
        R=next(i for i,B in enumerate(Y) if not B&P)
        if S != R:
            if initial_c == 1:
                stats['single_cycle']+=1
                A=X[R]-P
                a=next(x for x in Y[R]-A if valid(A|{x}))
                T=next(i for i,B in enumerate(X) if a in B)
                assert T != R
                if T != S:
                    symbol_swap(S,T)
                    S=T
                    stats['two_hole_moves']+=1
                symbol_swap(S,R,a)
                assert a in X[R]&Y[R]
            else:
                symbol_swap(S,R)
    # Hole, if any, now fixed. Sort remaining symbols by cycle-splitting.
    while True:
        i=next((i for i in range(k) if pi[i]!=i),None)
        if i is None: break
        symbol_swap(i,pi[i])
    assert all(sym(B)==sym(C) for B,C in zip(X,Y))
    p_cost=len(moves)
    assert p_cost <= k-initial_c
    def wrong(): return sum(len(B-C) for B,C in zip(X,Y))
    initial_W=wrong()
    ds=[len(B-C) for B,C in zip(X,Y)]
    # Shortest cycle in full allowed actual-label digraph.
    def shortest_cycle():
        adj=defaultdict(list)
        for i,(B,C) in enumerate(zip(X,Y)):
            for a in sorted(B-C):
                for b in sorted(C-B):
                    if valid(B-{a}|{b}): adj[a].append((i,a,b))
        best=None
        for a in sorted(adj):
            pred={a:None}; todo=deque([a])
            done=False
            while todo and not done:
                v=todo.popleft()
                for e in adj[v]:
                    w=e[2]
                    if w==a:
                        path=[e]; u=v
                        while u!=a:
                            f=pred[u]; path.append(f); u=f[1]
                        path.reverse()
                        if best is None or len(path)<len(best): best=path
                        done=True; break
                    if w not in pred: pred[w]=e; todo.append(w)
        assert best is not None
        return best
    def execute(arcs):
        s=len(arcs)
        assert s>=2 and len({a for i,a,b in arcs})==s
        assert all(arcs[j][2]==arcs[(j+1)%s][1] for j in range(s))
        by=defaultdict(list)
        for i,a,b in arcs:
            assert a in X[i] and b not in X[i]
            by[i].append((a,b))
        expected=[set(B) for B in X]
        for i,pairs in by.items():
            assert len(pairs)<=2 and (len(pairs)==1 or not X[i]&P)
            for n in range(1,len(pairs)+1):
                for subset in combinations(pairs,n):
                    B=X[i]-{a for a,b in subset}|{b for a,b in subset}
                    assert valid(B)
            expected[i]=X[i]-{a for a,b in pairs}|{b for a,b in pairs}
        before=len(moves)
        if s==2:
            i,a,b=arcs[0]; j,c,d=arcs[1]
            assert (a,b)==(d,c)
            swap(i,a,j,b)
        else:
            p=next(j for j,(i,a,b) in enumerate(arcs) if X[i]&P)
            arcs=arcs[p:]+arcs[:p]
            i,a,b=arcs[0]; c=arcs[2][1]
            # Split at a uniform occupied pivot. c is an interior label.
            A=[(i,a,c)]+arcs[2:]
            B=[(i,c,b),arcs[1]]
            if c in X[i]:
                stats['present_chords']+=1
                execute(B); execute(A)
            else:
                stats['absent_chords']+=1
                execute(A); execute(B)
        assert X==expected and len(moves)-before<=s-1
    C=0
    while X!=Y:
        old=wrong(); arcs=shortest_cycle()
        if len({i for i,a,b in arcs})<len(arcs): stats['double_cycles']+=1
        execute(arcs); C+=1
        assert wrong()==old-len(arcs)
    uniform_max=max((d for d,B in zip(ds,Y) if B&P),default=0)
    assert C>=uniform_max and len(moves)-p_cost<=initial_W-C
    assert len(moves)<=r*(k-1)
    stats['instances']+=1
    return moves,stats


def tests():
    rng=random.Random(210126)
    totals=Counter()
    # Random compatible endpoints obtained by valid literal swaps, with long
    # overlapping paving hyperedges, mixed actual repeats, and zero/one hole.
    for _ in range(6000):
        r=rng.randint(2,8); k=rng.randint(2,13)
        E=set(range(rng.randint(r+2,3*r+9)))
        P=set(range(len(E),len(E)+rng.randint(1,k+2)))
        lines=[]
        for _ in range(12):
            H=set(rng.sample(sorted(E),rng.randint(r,min(len(E)-1,r+4))))
            if all(len(H&J)<=r-2 for J in lines): lines.append(H)
        def valid(B):return len(B)==r and len(B&P)<=1 and not any(B<=H for H in lines)
        X=[set(rng.sample(sorted(E),r-1))|{rng.choice(sorted(P))} for _ in range(k)]
        if rng.randrange(5):
            while True:
                B=set(rng.sample(sorted(E),r))
                if valid(B):break
            X[rng.randrange(k)]=B
        Y=[set(B) for B in X]
        for _ in range(rng.randint(1,8*k)):
            i,j=rng.sample(range(k),2)
            a=sorted(Y[i]-Y[j]); b=sorted(Y[j]-Y[i])
            if not a or not b:continue
            x=rng.choice(a); y=rng.choice(b)
            U=Y[i]-{x}|{y}; V=Y[j]-{y}|{x}
            if valid(U) and valid(V): Y[i],Y[j]=U,V
        _,s=route(X,Y,P,lines,r);totals.update(s)
    # Sharp cyclic partitions: all literal labels distinct.
    for r in range(2,10):
        for k in range(2,15):
            X=[set(range(i*r,(i+1)*r)) for i in range(k)]
            P={i*r for i in range(k-1)}
            Y=X[-1:]+X[:-1]
            moves,s=route(X,Y,P,[],r)
            assert len(moves)==r*(k-1)
            totals.update(s);totals['sharp']+=1
    assert totals['double_cycles'] and totals['present_chords'] and totals['two_hole_moves']
    print('PASS',dict(sorted(totals.items())))

if __name__=='__main__':tests()
