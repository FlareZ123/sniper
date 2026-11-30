#!/usr/bin/env python3
"""Exact arithmetic regression for path-cover-coupling-agent18.md."""
from fractions import Fraction
from itertools import product
from collections import defaultdict
from math import prod

def pairs_for(weights):
    k = len(weights) - 1
    plus = [i for i in range(1, k+1) if weights[i] <= weights[i-1]]
    minus = [i for i in range(1, k+1) if weights[i] > weights[i-1]]
    if len(plus) >= 2 and len(minus) >= 2:
        return [(plus[0], plus[1]), (minus[0], minus[1])]
    for group in (plus, minus):
        for p, q in zip(group, group[1:]):
            if q == p+1:
                return [(p,q)]
    return []

def alpha(weights, d, pairs, plus):
    ans = Fraction(1)
    for p, q in pairs:
        bp = min(weights[p-1],weights[p])
        bq = min(weights[q-1],weights[q])
        m = min(bp,bq)
        rp = Fraction(bp, weights[p if plus else p-1])
        rq = Fraction(bq, weights[q if plus else q-1])
        ans *= 1-rp*rq*(1-Fraction(1,d-2*m+1))
    return ans

def compositions(t,k):
    if k == 1:
        yield (t,)
    else:
        for i in range(1,t-k+2):
            for rest in compositions(t-i,k-1):
                yield (i,)+rest

def check_graph(n,edges,weights,d,paths):
    assert sum(weights) < d
    inc = [[] for _ in range(n)]
    for i,(u,v) in enumerate(edges):
        inc[u].append(i)
        inc[v].append(i)
    p_data = []
    used = set()
    used_rows = set()
    for P in paths:
        E = [edges.index((u,v)) if (u,v) in edges else edges.index((v,u))
             for u,v in zip(P,P[1:])]
        assert not used.intersection(E)
        used.update(E)
        w = [weights[e] for e in E]
        ps = pairs_for(w)
        assert ps
        for p,q in ps:
            assert P[p] not in used_rows and P[q] not in used_rows
            used_rows.update([P[p],P[q]])
        aa,ab = alpha(w,d,ps,True),alpha(w,d,ps,False)
        assert aa+ab <= 1
        p_data.append((P,E,aa,ab))
    mass = defaultdict(Fraction)
    tuples = entered = 0
    for f in product(*[[-i-1]+inc[i] for i in range(n)]):
        if len(set(f)) < n:
            continue
        tuples += 1
        a = Fraction(1)
        for P,E,aa,ab in p_data:
            if all(f[P[i]] in (E[i-1],E[i]) for i in range(1,len(P)-1)):
                if f[P[0]] == E[0]:
                    assert all(f[P[i]] == E[i] for i in range(1,len(P)-1))
                    a *= aa
                    entered += 1
                elif f[P[-1]] == E[-1]:
                    assert all(f[P[i]] == E[i-1] for i in range(1,len(P)-1))
                    a *= ab
                    entered += 1
        mass[tuple(sorted(f))] += a
    assert max(mass.values()) <= 1
    return tuples,len(mass),entered

def occupancy(n,edges,w,d):
    s=[0]*n
    for (u,v),a in zip(edges,w):
        s[u]+=a
        s[v]+=a
    A=prod(Fraction(d-x,d) for x in s)
    x=[A/Fraction(d-y,d) for y in s]
    p1=sum(x)-n*A
    defect=sum(a*abs(x[u]-x[v]) for (u,v),a in zip(edges,w))
    slack=2*sum(w)+d*p1-2*d*(1-A)
    return defect-slack

def main():
    nvec=0
    for k in range(5,9):
        for total in range(k,20):
            for w in compositions(total,k):
                ps=pairs_for(w)
                assert ps and alpha(w,total+1,ps,True)+alpha(w,total+1,ps,False)<=1
                nvec+=1
    assert nvec == 164730
    print("exact path vectors:",nvec)
    edges=[(0,2),(2,3),(3,1),(0,4),(4,5),(5,1),(0,1)]
    w=[1,1,1,3,1,1,1]
    result=check_graph(6,edges,w,48,[[0,2,3,1],[0,4,5,1]])
    assert result == (610,593,84)
    print("theta-3:",result)
    edges2=[(0,2),(2,3),(3,4),(4,5),(5,1),(0,6),(6,7),(7,8),(8,9),(9,1),(0,1)]
    result=check_graph(10,edges2,[1,4,1,4,1,5,1,5,1,5,2],31,
                       [[0,2,3,4,5,1],[0,6,7,8,9,1]])
    assert result == (28657,28546,576)
    print("theta-5:",result)
    edges3=[(0,1),(1,2),(2,3),(3,0),(1,4),(4,5),(5,6),(6,1),(2,7)]
    result=check_graph(8,edges3,[1]*9,10,[[0,1,2,3],[1,4,5,6]])
    assert result == (3715,3623,433)
    print("shared-vertex:",result)
    deficit=occupancy(6,edges,w,48)
    assert deficit==Fraction(23915,15925248)>0
    print("exact occupancy deficit:",deficit)
    print("PASS")

if __name__=="__main__":
    main()
