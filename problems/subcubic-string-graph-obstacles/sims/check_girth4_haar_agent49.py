#!/usr/bin/env python3
"""Independent finite diagnostic for the all-order girth-four Haar matching theorem.
Requires networkx. Edges are (even label, odd label, internal block or -1).
No finite result is used in the analytic proof.
Run --suite necklace-small, necklace-five, progression or all (default).
"""
from collections import Counter
from itertools import product
import argparse
import networkx as nx


def necklace(n, twist):
    E = lambda i, a: 2 * i + a
    O = lambda i, a: 2*n + 2*i + a
    return ([(E(i,a), O(i,b), i) for i in range(n)
             for a,b in product(range(2), repeat=2)] +
            [(E(i,a), O((i+1)%n, a^(twist if i==n-1 else 0)), -1)
             for i in range(n) for a in range(2)])


def progression(m):
    return [(i, m+(i+d)%m, int(d==0)) for i in range(m) for d in (-1,0,1)]


def matchings(edges, n):
    out = [[] for _ in range(n)]
    for i,j,c in edges:
        out[i].append((j,c))
    def go(i, used, chosen):
        if i == n:
            yield tuple(chosen)
            return
        yield from go(i+1, used, chosen)
        for j,c in out[i]:
            b = 1 << (j-n)
            if not used & b:
                chosen.append((i,j,c))
                yield from go(i+1, used|b, chosen)
                chosen.pop()
    yield from go(0,0,[])


def planar(edges, n, matching):
    label = list(range(2*n))
    for i,j,_ in matching:
        label[j] = i
    q = nx.Graph()
    q.add_nodes_from(set(label))
    q.add_edges_from((label[i],label[j]) for i,j,_ in edges if label[i]!=label[j])
    return nx.check_planarity(q)[0]


def neck_prediction(n, twist, matching):
    if n == 2:
        return True
    if n == 3 and len(matching) == 2*n and all(c==-1 for _,_,c in matching):
        return True
    internal = {c: (i%2)^((j-2*n)%2) for i,j,c in matching if c>=0}
    return len(internal)==n and (sum(internal.values())%2)==twist


def neck_polynomial(n):
    # States 0=both internal, 1=free rail 0, 2=free rail 1.
    coeff = Counter()
    for states in product(range(3), repeat=n):
        base = n + states.count(0)
        eligible = sum(a==b and a!=0 for a,b in zip(states, states[1:]+states[:1]))
        from math import comb
        for k in range(eligible+1):
            coeff[base+k] += (1 << (n-1))*comb(eligible,k)
    if n==3:
        coeff[2*n] += 1
    return coeff


def add(a,b):
    c=Counter(a); c.update(b);return +c


def mul(a,b):
    c=Counter()
    for i,u in a.items():
        for j,v in b.items():c[i+j]+=u*v
    return +c


def ladder_polynomial(m):
    # State masks: incoming, outgoing occupied rail ports; seam twists iff m odd.
    z=Counter(); one=Counter({0:1}); T=[]
    for a in range(4):
        row=[]
        for b in range(4):
            row.append(z if a&b else Counter({0:1,1:1}) if a==b==0 else Counter({b.bit_count():1}))
        T.append(row)
    R=[[one if a==b else z for b in range(4)] for a in range(4)]
    for _ in range(m):
        S=[[Counter() for _ in range(4)] for _ in range(4)]
        for a,b,c in product(range(4),repeat=3):S[a][c].update(mul(R[a][b],T[b][c]))
        R=S
    swap=lambda a: ((a&1)<<1)|((a&2)>>1)
    coeff=Counter()
    for a in range(4): coeff.update(R[a][swap(a) if m%2 else a])
    return coeff


def cycle_polynomial(n):
    # Path with n vertices: P_n=P_(n-1)+x P_(n-2). Cycle C_n=P_n+x P_(n-2).
    P=[Counter({0:1}),Counter({0:1})]
    for _ in range(2,n+1):P.append(add(P[-1],mul(Counter({1:1}),P[-2])))
    return add(P[n],mul(Counter({1:1}),P[n-2]))


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--suite',choices=('all','necklace-small','necklace-five','progression'),default='all')
    suite=parser.parse_args().suite
    total=0
    cases=[]
    if suite in ('all','necklace-small'):
        cases.extend(product(range(2,5),(0,1)))
    if suite in ('all','necklace-five'):
        cases.append((5,0))
    for n,twist in cases:
        edges=necklace(n,twist); hist=Counter(); checked=0
        for M in matchings(edges,2*n):
            ok=planar(edges,2*n,M)
            assert ok==neck_prediction(n,twist,M),(n,twist,M,ok)
            checked+=1
            if ok:hist[len(M)]+=1
        if n>=3:assert hist==neck_polynomial(n),(n,twist,hist)
        else:assert hist==Counter({0:1,1:12,2:42,3:44,4:9})
        print('necklace',n,twist,checked,sorted(hist.items()),flush=True)
        total+=checked
    if suite in ('all','progression'):
        for m in range(3,10):
            edges=progression(m); hist=Counter(); allhist=Counter(); checked=0
            for M in matchings(edges,m):
                ok=planar(edges,m,M)
                pred=m%2==0 or (bool(M) if m==3 else any(c==1 for _,_,c in M))
                assert ok==pred,(m,M,ok)
                checked+=1; allhist[len(M)]+=1
                if ok:hist[len(M)]+=1
            assert allhist==ladder_polynomial(m),(m,allhist,ladder_polynomial(m))
            assert hist==(allhist if m%2==0 else allhist-Counter({0:1}) if m==3 else allhist-cycle_polynomial(2*m))
            print('progression',m,checked,sorted(hist.items()),flush=True)
            total+=checked
    print('PASS',total,'matching quotients')


if __name__=='__main__':main()
