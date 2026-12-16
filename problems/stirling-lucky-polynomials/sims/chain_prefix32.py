#!/usr/bin/env python3
"""Exact order-eight prefix certificate for the even-midpoint theorem.
Pure Python, standard library only.  The 16,587 rational edges are constructed
and independently checked, not imported from a numerical LP.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations

M = 8
L = M - 1

@lru_cache(None)
def steps(S):
    return [(tuple(sorted([p+2*(p>g) for p in S]+[g+1,g+2])[1:]),
             int(not S or g<S[0])) for g in range(2*len(S)+1)]


def row():
    """C[e][S] counts histories with e+1 lucky steps at order M."""
    D = {(): [1]}
    for n in range(1, M+1):
        E = defaultdict(lambda: [0]*(n+1))
        for S, v in D.items():
            for T, a in steps(S):
                for i, c in enumerate(v):
                    E[T][i+a] += c
        D = E
    return [Counter({S:v[e+1] for S,v in D.items() if v[e+1]})
            for e in range(M)]


@lru_cache(None)
def cost(d, D):
    c = F(1)
    for i in range(d):
        c *= F(M+i+D, M+i)
    return c


def construct(C):
    # Monotone edges, prioritized by maximum displacement, then total movement.
    states = list(C[-1])
    neighbors = {}
    for S in states:
        neighbors[S] = sorted((max(t-s for s,t in zip(S,T)),sum(T)-sum(S),T)
                              for T in states if all(s<=t for s,t in zip(S,T)))
    X = defaultdict(F)
    allocations, edges = {}, []
    for e in range(L,-1,-1):
        rnew = min(e,L-e)
        for S,a in C[e].items():
            rem = a-sum(X[r,S] for r in range(rnew+1))
            assert rem >= 0
            X[rnew,S] += rem
        allocations[e] = dict(X)
        if e == 0:
            break
        cap = {T:F(b) for T,b in C[e-1].items()}
        Y = defaultdict(F)
        todo = [(r,S,a) for (r,S),a in X.items() if r<e and a]
        # Later states first; at equal total height, prioritize larger deficit.
        todo.sort(key=lambda t:(sum(t[1]),-t[0]),reverse=True)
        for r,S,a in todo:
            for D,_,T in neighbors[S]:
                if cap.get(T,0)<=0:
                    continue
                w = cost(e-r-1,D)
                b = min(a,cap[T]/w)
                assert b>0
                cap[T] -= b*w
                Y[r,T] += b*w
                a -= b
                edges.append((e,r,S,T,b))
                if not a:
                    break
            assert a==0, (e,r,S,a)
        X = Y
    return allocations,edges


def replay(C,alloc,edges):
    # Verify a finite rational witness from scratch; no greedy correctness
    # assumption is used in the theorem.
    row_totals = [sum(x.values()) for x in C]
    assert row_totals == [5040,74424,355945,710425,620357,227207,32197,1430]
    assert len(C[-1]) == 1430 and sum(row_totals) == 2027025
    for e in range(M):
        V = defaultdict(F)
        for (r,S),v in alloc[e].items():
            assert 0<=r<=min(e,L-e) and v>=0
            V[S]+=v
        assert +Counter(V) == C[e]
    outgoing,incoming = defaultdict(F),defaultdict(F)
    for e,r,S,T,b in edges:
        assert 0<=r<e<=L and b>0
        assert len(S)==len(T)==M and all(s<=t for s,t in zip(S,T))
        D = max(t-s for s,t in zip(S,T))
        # Explicit product again: target mass required for every block-tail
        # defect d <= e-r-1.
        w = F(1)
        for i in range(e-r-1):
            w *= F(M+i+D,M+i)
        outgoing[e,r,S] += b
        incoming[e-1,r,T] += b*w
    for e in range(M):
        for (r,S),v in alloc[e].items():
            assert outgoing[e,r,S] == (v if r<e else 0)
    for (e,r,S),v in incoming.items():
        assert v <= alloc[e].get((r,S),0)
    for e,r,S in outgoing:
        assert (r,S) in alloc[e]
    assert sum(v for (r,S),v in alloc[3].items() if r==3)>0
    assert len(edges)==16587
    print('PASS: prefix row',row_totals)
    print('PASS: 1430 states,',len(edges),'positive rational transport edges')
    print('PASS: positive rank-3 residual on chain r=3')


def prefix(e,r):
    return (1,0)*r+(0,)*(L-e-r)+(1,)*(e-r)


def defect(w):
    h=0;d=0
    for a in w:
        h+=2*a-1
        d=max(d,-h)
    return d


def survivor(w):
    out=[]
    for i,a in enumerate(w):
        if a and defect(w[i+1:]+w[:i])==0:
            out.append(i)
    assert len(out)==1
    return out[0]


def check_virtual(maxN=6):
    """Finite diagnostics of the analytic singleton/defect argument."""
    count=0
    for N in range(maxN+1):
        for e in range(M):
            t=N+4-e
            if not 0<=t<=2*N:
                continue
            for inds in combinations(range(2*N),t):
                A=set(inds);w=tuple(int(i in A) for i in range(2*N))
                bd=max([0]+[2*i-2*sum(w[:2*i]) for i in range(1,N+1)])
                assert bd<=defect(w)<=bd+1
                for r in range(min(e,L-e)+1):
                    p=prefix(e,r);z=p+w;i=survivor(z)
                    assert (i<L)==(e-r>defect(w))
                    y=z[:i]+(0,)+z[i+1:]
                    if i<L:
                        assert bd<=e-r-1
                        assert y==prefix(e-1,r)+w
                    else:
                        assert y[:L]==p
                    rev=tuple(1-a for a in reversed(y))
                    assert len(y)-1-survivor(rev)==i
                    count+=1
    print('PASS:',count,'virtual singleton and block-defect diagnostics')


if __name__=='__main__':
    C=row();alloc,edges=construct(C);replay(C,alloc,edges);check_virtual()
