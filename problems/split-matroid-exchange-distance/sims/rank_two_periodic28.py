#!/usr/bin/env python3
"""Literal rank-two periodic rotation and discrepancy bound (Agent 28).

Distinct tokens model arbitrary repeated actual labels in a rank-two matroid:
a legal two-colour row can never contain two occurrences of the same element.
No external dependencies. The exact length-six lower bound is additionally
checked by a bidirectional depth-three BFS; the parity theorem is analytic.
"""
from collections import deque
from random import Random
import argparse


class State:
    def __init__(self, rows, color):
        self.rows = [set(x) for x in rows]
        self.color = color
        self.log = []
        assert all(len(x) == 2 and len({color[a] for a in x}) == 2 for x in self.rows)

    def other(self, i, a):
        assert a in self.rows[i]
        return next(iter(self.rows[i] - {a}))

    def accepts(self, i, a, b):
        return a in self.rows[i] and b not in self.rows[i] and self.color[b] != self.color[self.other(i, a)]

    def swap(self, i, j, a, b):
        assert i != j and self.accepts(i, a, b) and self.accepts(j, b, a), (i, j, a, b, self.rows)
        self.rows[i].remove(a); self.rows[i].add(b)
        self.rows[j].remove(b); self.rows[j].add(a)
        self.log.append((i, j, a, b))


def periodic(st, I, A):
    s = len(A)
    assert s >= 3 and s % 3 == 0
    C = [st.color[a] for a in A]
    assert len(set(C[:3])) == 3 and all(C[i] == C[i % 3] for i in range(s))
    assert all(st.color[st.other(I[i], A[i])] == C[(i+1) % s] for i in range(s))
    if s % 6 == 0:
        periodic(st, I[:3], A[:3]); periodic(st, I[3:], A[3:])
        st.swap(I[0], I[3], A[2], A[-1])
        return
    # s = 6q+3.  Open by exchanging the fixed H-buffer at pivot 0
    # for the H mover at j=3q+1.  Alternate two travelling A-tokens.
    j = (s-1)//2
    assert j % 3 == 1
    p = I[0]; b = st.other(p, A[0])
    st.swap(p, I[j], b, A[j])
    t, u = 0, j
    while u < s-1:
        st.swap(p, I[u+1], A[u], A[u+1]); u += 1
        if t < j-1:
            st.swap(p, I[t+1], A[t], A[t+1]); t += 1
    assert t == j-1 and u == s-1
    st.swap(p, I[j], A[t], b)


def simple_cycle(st, I, A):
    """Exactly rotate one legal simple row cycle; at most s+1 moves."""
    s = len(A)
    assert s >= 2 and len(set(I)) == s and len(set(A)) == s
    assert all(st.accepts(I[i], A[i], A[i-1]) for i in range(s))
    old = [set(st.rows[i]) for i in I]; n0 = len(st.log)
    if s == 2:
        st.swap(I[0], I[1], A[0], A[1])
    else:
        cut = None
        for i in range(s):
            if st.accepts(I[i], A[i], A[(i+1)%s]):
                cut = (i, True); break
            if st.accepts(I[i], A[i], A[(i-2)%s]):
                cut = (i, False); break
        if cut is None:
            periodic(st, I, A)
        else:
            i, forward = cut; J = I[i:]+I[:i]; B = A[i:]+A[:i]
            if forward:
                st.swap(J[0], J[1], B[0], B[1])
                simple_cycle(st, [J[0]]+J[2:], [B[1]]+B[2:])
            else:
                simple_cycle(st, J[:-1], B[:-1])
                st.swap(J[0], J[-1], B[-2], B[-1])
    assert all(st.rows[I[i]] == (old[i]-{A[i]})|{A[i-1]} for i in range(s))
    cost = len(st.log)-n0
    assert cost <= s + (s >= 6), (s, cost)


def shortest_cycle(st, target):
    """Shortest directed cycle of legal wrong->missing substitutions."""
    adj = {}; owner = {}
    for i, row in enumerate(st.rows):
        wrong = row - target[i]; miss = target[i] - row
        for a in wrong:
            owner[a] = i
            adj[a] = [b for b in sorted(miss) if st.accepts(i, a, b)]
    assert adj
    best = None
    for a in sorted(adj):
        q = deque([a]); prev = {a: None}
        while q:
            x = q.popleft()
            for b in adj[x]:
                if b == a:
                    p = [x]
                    while prev[p[-1]] is not None: p.append(prev[p[-1]])
                    if best is None or len(p) < len(best): best = p
                    q.clear(); break
                if b not in prev:
                    prev[b] = x; q.append(b)
            else:
                continue
            break
        if best is not None and len(best) == 2: break
    assert best is not None
    return [owner[a] for a in best], best


def discrepancy(st, Y):
    return sum(len(x-y) for x,y in zip(st.rows,Y))


def route(st, target):
    Y = [set(x) for x in target]; W = discrepancy(st,Y); n0=len(st.log)
    while (w:=discrepancy(st,Y)):
        I,A=shortest_cycle(st,Y); s=len(A); n=len(st.log)
        if len(set(I)) < s:
            # A double visit has two same-colour arcs. The swap with the
            # preceding slot is then literal and fixes at least one token.
            js=[j for j in range(s) if st.color[A[j]]==st.color[A[j-1]]]
            assert js
            j=js[0]; st.swap(I[j-1],I[j],A[j-1],A[j])
        else:
            simple_cycle(st,I,A)
        dw=w-discrepancy(st,Y); cost=len(st.log)-n
        assert dw>0 and cost <= dw+dw//6
        if len(Y)<=5: assert cost<=dw
    assert st.rows==Y
    assert len(st.log)-n0<=W+W//6
    if len(Y)<=5 or W<=5: assert len(st.log)-n0<=W
    return W


def fixture(s):
    color={i:i%3 for i in range(s)}|{s+i:(i+1)%3 for i in range(s)}
    X=[{i,s+i} for i in range(s)]; Y=[{(i-1)%s,s+i} for i in range(s)]
    return X,Y,color


def bfs_ball(rows,color,depth):
    init=tuple(tuple(sorted(x)) for x in rows); seen={init}; level={init}; counts=[1]
    for _ in range(depth):
        nxt=set()
        for z in level:
            for i in range(len(z)):
                for j in range(i+1,len(z)):
                    for p in (0,1):
                        for q in (0,1):
                            a,b=z[i],z[j]
                            if color[a[1-p]]==color[b[q]] or color[b[1-q]]==color[a[p]]: continue
                            u=list(z);u[i]=tuple(sorted((a[1-p],b[q])));u[j]=tuple(sorted((b[1-q],a[p])))
                            u=tuple(u)
                            if u not in seen: nxt.add(u)
        seen.update(nxt);level=nxt;counts.append(len(level))
    return seen,counts


def matched_tokens(X,Y,color):
    """Clone occurrences, assigning shared actual memberships first."""
    next_id=0; pools={}; src=[]; dst=[set() for _ in X]; tokcolor={}; actual={}
    for i,row in enumerate(X):
        out=set()
        for a in sorted(row):
            t=next_id;next_id+=1;out.add(t);tokcolor[t]=color[a];actual[t]=a
            if a in Y[i]: dst[i].add(t)
            else: pools.setdefault(a,[]).append(t)
        src.append(out)
    for i,row in enumerate(Y):
        for a in sorted(row-X[i]): dst[i].add(pools[a].pop())
    assert all(not x for x in pools.values())
    return src,dst,tokcolor,actual


def test(trials,seed):
    rng=Random(seed)
    for m in range(1,151):
        s=3*m;X,Y,c=fixture(s);st=State(X,c);periodic(st,list(range(s)),list(range(s)))
        assert st.rows==Y and len(st.log)==s+(m%2==0)
    X,Y,c=fixture(6);a,ca=bfs_ball(X,c,3);b,cb=bfs_ball(Y,c,3)
    assert not a&b and ca==cb==[1,30,435,3936]
    print('periodic m=1..150 PASS; six-row exact lower balls',ca,cb,'disjoint')
    # Random compatible actual-label endpoints; repeated labels freely shared.
    nrep=nsmall=ntight=0
    for _ in range(trials):
        k=rng.randrange(2,26);nc=rng.randrange(2,9); per=rng.randrange(1,8)
        c={a:a//per for a in range(nc*per)}
        X=[]
        for i in range(k):
            h,g=rng.sample(range(nc),2);X.append({h*per+rng.randrange(per),g*per+rng.randrange(per)})
        target=State(X,c)
        for __ in range(4*k):
            i,j=rng.sample(range(k),2);a=rng.choice(sorted(target.rows[i]));b=rng.choice(sorted(target.rows[j]))
            if a!=b and target.accepts(i,a,b) and target.accepts(j,b,a):target.swap(i,j,a,b)
        Y=target.rows
        S,T,tc,actual=matched_tokens(X,Y,c);st=State(S,tc);W=route(st,T)
        assert W==sum(len(x-y) for x,y in zip(X,Y))
        physical=State(X,c)
        for i,j,a,b in st.log:
            x,y=actual[a],actual[b]
            if x!=y:physical.swap(i,j,x,y)
        assert physical.rows==Y and len(physical.log)<=W+W//6
        if len(set(actual.values()))<len(actual):nrep+=1
        if k<=5 or W<=5:nsmall+=1;assert len(physical.log)<=W
        if len(st.log)>W:ntight+=1
    print(f'{trials} general actual-label cases PASS ({nrep} repeated, {nsmall} small-W/length, {ntight} exceeded W in constructed path)')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--trials',type=int,default=3000);p.add_argument('--seed',type=int,default=281207)
    a=p.parse_args();test(a.trials,a.seed)
