"""Exact diagnostics for the wide-block split construction (stdlib only).
The infinite lower-bound proof needs none of these finite tests.
"""
from fractions import Fraction
from itertools import product
from math import comb


def mul(p, q):
    z = [0] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            z[i+j] += a*b
    return z


def graph(a, b, sa, sb, edges, K, pad=0):
    blocks = [[], []]
    N = 0
    for side, (w, counts) in enumerate(((a, sa), (b, sb))):
        for s in counts:
            site = []
            for _ in range(s):
                site.append(((1 << w)-1) << N)
                N += w
            blocks[side].append(site)
    clauses = [u | v for i, j in edges for u in blocks[0][i]
               for v in blocks[1][j] for _ in range(K)]
    E = len(clauses)
    n = N + E + pad
    clique = ((1 << N)-1) | (((1 << pad)-1) << (N+E))
    closed = [clique if clique >> v & 1 else 1 << v for v in range(n)]
    for j, mask in enumerate(clauses):
        c = N+j
        closed[c] |= mask
        for v in range(N):
            if mask >> v & 1:
                closed[v] |= 1 << c
    return blocks, clauses, N, E, closed


def brute(closed):
    n = len(closed)
    ans = [0] * (n+1)
    for mask in range(1 << n):
        if all(mask & z for z in closed):
            ans[mask.bit_count()] += 1
    return ans


def pattern(a,b,sa,sb,edges,K,epsilon=Fraction(1,2)):
    blocks, clauses, N, E, _ = graph(a,b,sa,sb,edges,K)
    flat = [(side,i,mask) for side in range(2)
            for i,site in enumerate(blocks[side]) for mask in site]
    ans = [0]*(N+E+1)
    weights = [Fraction(0)]*4
    for bits in product((0,1), repeat=len(flat)):
        ks = [[0]*len(sa),[0]*len(sb)]
        empty = 0
        p = [1]
        weight = Fraction(1)
        for (side,i,mask), bit in zip(flat,bits):
            w = a if side==0 else b
            if bit:
                ks[side][i] += 1
                empty |= mask
                weight /= (1<<w)-1
            else:
                p = mul(p,[0]+[comb(w,j) for j in range(1,w+1)])
        F = K*sum(ks[0][i]*ks[1][j] for i,j in edges)
        assert F == sum(z & empty == z for z in clauses)
        weight /= 1<<F
        p = mul(p,[0]*F+[comb(E-F,j) for j in range(E-F+1)])
        for j,c in enumerate(p):
            ans[j] += c
        phase = sum((1<<side) for side in range(2)
                    if sum(k>0 for k in ks[side]) >= epsilon*len(ks[side]))
        weights[phase] += weight
    common = 2**E * (2**a-1)**sum(sa) * (2**b-1)**sum(sb)
    assert sum(ans) == common*sum(weights)
    return ans, weights, N, E


def main():
    cases = 0
    padding = 0
    changes = 0
    # Full direct domination enumeration in small connected split graphs.
    for a,b in [(1,1),(1,2),(2,2),(1,3)]:
        for sa,sb,edges in [([1],[1],[(0,0)]),([2],[1],[(0,0)]),
                            ([1],[2],[(0,0)]),([1,1],[1,1],[(0,0),(0,1),(1,0),(1,1)]),
                            ([1,1],[1,1],[(0,0),(1,1)])]:
            for K in (1,2):
                p, w, N, E = pattern(a,b,sa,sb,edges,K)
                if N+E > 18:
                    continue
                assert p == brute(graph(a,b,sa,sb,edges,K)[-1])
                cases += 1
                for R in (1,2):
                    if N+E+R > 18:
                        continue
                    pp = mul(p,[comb(R,j) for j in range(R+1)])
                    pp[E] -= 1
                    assert pp == brute(graph(a,b,sa,sb,edges,K,R)[-1])
                    padding += 1
    # Exact unnormalized and normalized phase-change bounds under one addition.
    for a,b in [(1,1),(1,2),(2,3)]:
        for K in (1,2,3):
            for sa,sb,edges in [([1],[1],[(0,0)]),([2,1],[1,2],[(0,0),(0,1),(1,1)]),
                                ([1,1],[1,1],[(0,0),(0,1),(1,0),(1,1)])]:
                _, w, _, _ = pattern(a,b,sa,sb,edges,K)
                Z = sum(w)
                rho = Fraction(1,(1<<b)-1)
                for j in range(len(sb)):
                    sb2 = sb.copy(); sb2[j] += 1
                    _, w2, _, _ = pattern(a,b,sa,sb2,edges,K)
                    Z2 = sum(w2)
                    assert Z <= Z2 <= (1+rho)*Z
                    for x,y in zip(w,w2):
                        assert x <= y <= x+rho*Z
                        assert abs(x/Z-y/Z2) <= rho
                        changes += 1
    print(f'PASS {cases} full graph polynomial enumerations, {padding} padding identities, {changes} exact phase-change inequalities')


if __name__ == '__main__':
    main()
