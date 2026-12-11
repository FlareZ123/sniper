#!/usr/bin/env python3
"""Exact finite diagnostics for fixed-(d,j) insertion coefficients.
Not a substitute for the return-tower and Markov-shift proofs.
"""
from itertools import product
from fractions import Fraction as Q


def cut_data(w, d, j, mask):
    n = len(w)
    B = [(mask >> i) & 1 for i in range(n)]
    H = [any(B[(i+k) % n] for k in range(d+1)) for i in range(n)]
    cap = sum(w[i] for i in range(n) if H[i] and not B[i])
    demand = sum(min(w[i], w[(i+j) % n]) for i in range(n)
                 if H[i] and not B[(i+j) % n])
    return cap, demand


def check_small():
    cases = 0
    for n in range(2, 8):
        for d in range(1, n+1):
            for w in product(range(3), repeat=n):
                # Invariant traffic of mass 2 at every cyclic vertex;
                # a full cap w is feasible whenever each d-window covers 2.
                if any(sum(w[(i+k) % n] for k in range(d)) < 2 for i in range(n)):
                    continue
                for mask in range(1, (1 << n)-1):
                    for j in range(1, d+1):
                        r = (d+j-1)//j
                        cap, demand = cut_data(w,d,j,mask)
                        assert r*demand <= (r*j+r-1)*cap, (n,d,j,w,mask,cap,demand)
                        cases += 1
    return cases


def check_extremizers(limit=64):
    cases = 0
    for d in range(1,limit+1):
        for j in range(1,d+1):
            r = (d+j-1)//j
            w = [r]*(2*j) + [int(i % j == 0) for i in range(d)]
            assert sum(w[2*j:]) == r
            assert all(sum(w[(i+k) % len(w)] for k in range(d)) >= r
                       for i in range(len(w)))
            cap,demand = cut_data(w,d,j,(1<<j)-1)
            assert cap == r and demand == r*j+r-1
            cases += 1
    return cases


def check_branching(limit=24):
    cases = 0
    for d in range(2,limit+1):
        for j in range(1,d+1):
            B=[('B',i) for i in range(j)]
            C=[('C',i) for i in range(j)]
            D=[('D',i) for i in range(d,0,-1)]
            V=B+C+D
            trans={x:[(y,Q(1))] for seq in (B,C,D) for x,y in zip(seq,seq[1:])}
            trans[B[-1]]=[(C[0],Q(1,2)),(D[-1],Q(1,2))]
            trans[C[-1]]=[(D[0],Q(1))]
            trans[D[-1]]=[(B[0],Q(1))]
            F={v:Q(2 if v in B or v==D[-1] else 1) for v in V}
            p={v:(F[v] if v in B+C else Q(int(v==D[-1]))) for v in V}
            def push(m):
                a={v:Q(0) for v in V}
                for x in V:
                    for y,t in trans[x]: a[y]+=m[x]*t
                return a
            assert push(F)==F and sum(F.values())==3*j+d+1
            # Demand is F restricted to B sources whose j-th target is C or D1.
            q={v:F[v] if v in B else Q(0) for v in V}
            for _ in range(j): q=push(q)
            q={v:q[v] if v in C or v==D[-1] else Q(0) for v in V}
            assert all(q[v]<=p[v] for v in V)
            assert sum(q.values())==j+1 and sum(p[v] for v in D)==1
            assert all(q[v]==1 for v in C+[D[-1]])
            # Old marked intervals: all B,C; one D1 on long, none on short.
            assert 1 <= 2 <= d and len(D)==d
            cases+=1
    return cases

if __name__ == '__main__':
    print('cycle-cut comparisons:',check_small(),flush=True)
    print('exact invertible extremizers:',check_extremizers(),flush=True)
    print('exact branching examples:',check_branching(),flush=True)
