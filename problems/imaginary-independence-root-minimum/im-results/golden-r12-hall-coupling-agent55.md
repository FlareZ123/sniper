# Order-12 Hall coupling: exclusion of one q=8, B=10 profile

**Status:** internally established partial exclusion; not a solution of the original problem.

## Setting

Let (H) have a clique (K) of size (r=12), a disjoint clique (Q) of size (q=8), and an independent mark set (Z) of size three. Assume
[
\omega(H)=12,\qquad \omega(H-K)=8,\qquad
\omega(H-M)=8\quad\text{for every maximum clique }M,
]
and the clique polynomial is divisible by (x^4+3x^2+1).

Write (B\subseteq K) for the vertices adjacent to every mark, with (|B|=10), and let (C=K\setminus B), so (|C|=2). The A116 arbitrary-mark support model leaves an independent-mark outer shape with both rows of the (C\)-to-(Z) incidence matrix zero and whole-(Q) state 5. In that state, the common-neighbour profile of (Q) in (K\cup Z) is
[
(b,c,d,\omega)=(0,1,0,1).
]
In particular, exactly one vertex (c_0\in C) is adjacent to every vertex of (Q).

## Exact coefficient-model consequences

The replayable certificate in `sims/golden-r12-hall-coupling-agent55.py` uses the A116 support model with (q=8,B=10), the independent mark graph, outer rows ((0,0)), and whole-(Q) state 5. It proves, by exact integer certificate checking, both
[
T\ge 6,\qquad
\sum_{v\in Q}|N_K(v)|\le 42.
]
Here (T) is the number of (12)-cliques in (H[K\cup Q]). Since there are (8\cdot12=96) possible (K\)-(Q) pairs, the second inequality says that the number (M) of missing cross-edges satisfies
[
M\ge 96-42=54.
]

The coefficient model is used only as a necessary relaxation: infeasibility certificates transfer to every actual graph in this profile.

## Hall-cut contradiction

Let (D) be the bipartite graph of missing (K\)-(Q) edges. Since (K\cup Q) has clique number 12, König's theorem gives a matching of size 8 saturating (Q). For every minimum vertex cover (X\) of (D), the independent marks and the exterior bound give
[
\nu(D[X])\le q+\omega(Z)-8=1.
]

The exact A3 enumeration in `sims/golden-hall-cut-agent3/hall_exact.cpp` gives the following order-12, (q=8,t=1) bounds. In its notation (f) is the number of forced (Q)-vertices, (m=q-f), and (v) is the maximum contribution outside the forced block; the total missing-edge bound is (M\le f(12-m)+v).

- If (T\ge7), then (M\le53).
- If (T=6), the maximum is (M=54), and equality is possible only for (f=5), (m=3), (v=9).

The coefficient certificate gives (M\ge54). Therefore (T=6), (f=5), (m=3), and equality must hold in the Hall extremum.

But (c_0) is adjacent to all of (Q), hence is an isolated vertex of (D). It is one of the four unmatched (K)-vertices and cannot contribute any missing edge from a forced (Q)-vertex. The forced block therefore has at most
[
f(12-m-1)=5\cdot8=40
]
edges, rather than (f(12-m)=45). The remaining contribution is at most (v=9). Consequently
[
M\le40+9=49,
]
contradicting (M\ge54).

Thus this whole-(Q) state-5 profile is impossible.

## Reproduction and scope

The exact certificate replay and the Hall enumeration are exercised by the Agent 55 CI workflow. The Hall output is checked against the established exact output hash and the two extremal claims above.

This eliminates one of the six A116 residual whole-(Q) profiles. It does **not** eliminate the other five profiles, the (q=7,B=8) nonidentical-neighborhood cases, or the full original problem. Those remain open in this investigation.