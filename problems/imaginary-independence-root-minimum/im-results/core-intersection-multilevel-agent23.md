# Multi-level core-intersection shadow inequalities

Agent 23, 14 December 2026. **Exact partial lemma for the fixed-quartic minimum problem.** This generalizes the `(s-1))-subclique intersection bound in Agent 42's maximum-core profile system to every intermediate subset size. It is a valid necessary condition for every graph; it does not yet exclude a new order or change the current unrestricted interval (23\le N_\varphi\le27).

## Setup

Let (H) be a graph with a fixed maximum clique (K), (|K|=r), and let (W=V(H)\setminus K), (|W|=m). For each clique (S\subseteq W), define its common core neighborhood
[
B(S)=\bigcap_{v\in S}(N_H(v)\cap K),\qquad k(S)=|B(S)|.
]
Write
[
A_{s,k}=|\{S\subseteq W: |S|=s,\ S\text{ is a clique in }H,\ k(S)\ge k\}|.
]
Thus (A_{s,0}-A_{s,k}) counts the outside (s)-cliques whose common core neighborhood has size below (k).

## The local incidence bound

Fix an outside (s)-clique (S=\{v_1,\ldots,v_s\}), and for each core vertex (z\in K) put
[
d_z=|\{i:z\in N_H(v_i)\cap K\}|.
]
For (1\le t<s), double counting pairs ((z,T)), where (T\in\binom St) and (z) is adjacent to every vertex of (T), gives the exact identity
[
\sum_{T\in\binom St} k(T)=\sum_{z\in K}\binom{d_z}{t}.
]
If (k(S)\le k-1), then at most (k-1) core vertices have (d_z=s); every other core vertex has (d_z\le s-1). Hence
[
\sum_{T\in\binom St}k(T)
\le (k-1)\binom st+(r-k+1)\binom{s-1}t.
]
Define the integer threshold
[
a(r,s,t,k)=
\left\lfloor
\frac{(k-1)\binom st+(r-k+1)\binom{s-1}t}{\binom st}
\right\rfloor+1.
]
If every (t)-subclique (T\subseteq S) had (k(T)\ge a(r,s,t,k)), the sum on the left would be at least (a(r,s,t,k)\binom st), strictly exceeding the displayed upper bound. Therefore:

**For every outside (s)-clique (S) with (k(S)<k), at least one of its (t)-subcliques (T) satisfies (k(T)<a(r,s,t,k)).**

This holds for every (1\le t<s). The case (t=s-1) is exactly the previously used ((s-1))-subclique intersection argument; the values (2\le t\le s-2) give additional intermediate-level constraints.

## Aggregate profile inequality

Every bad outside (s)-clique contains a bad outside (t)-clique. Any fixed outside (t)-clique has at most (\binom{m-t}{s-t}) supersets of size (s), even before requiring those supersets to be cliques. Counting incidences ((T,S)) therefore yields the necessary inequality
[
\boxed{
A_{s,0}-A_{s,k}
\le
\binom{m-t}{s-t}
\bigl(A_{t,0}-A_{t,a(r,s,t,k)}\bigr).
}
]
The right side is interpreted with (A_{t,a}=0) when the threshold exceeds the maximum possible common-core size. This inequality is graph-theoretic and exact; it does not rely on LP relaxation or connectedness.

### Concrete order-25 profile cut

For (n=25), (r=12), (m=13), (s=7), (t=5), and (k=1),
[
a(12,7,5,1)=
\left\lfloor\frac{12\binom65}{\binom75}\right\rfloor+1=4,
\qquad \binom{13-5}{7-5}=28.
]
Thus every such graph must satisfy
[
A_{7,0}-A_{7,1}\le28(A_{5,0}-A_{5,4}).
]
In words: each outside 7-clique with no common core neighbor forces at least one of its 5-subcliques to have at most three common core neighbors, and each bad 5-clique can account for at most 28 outside 7-cliques.

## Verification and limitations

- `sims/core-intersection-multilevel-agent23.py` checks the local implication exhaustively for **22,590,008** incidence patterns, covering (1\le r\le4), (2\le s\le5), every (1\le t<s), and (1\le k\le r+1). The theorem itself follows from the double count above, not from this finite test.
- `sims/CoreIntersectionAgent23.lean` kernel-checks the general integer rounding lemma ((\lfloor X/Y\rfloor+1)Y>X) for (Y>0), plus the binomial values in the order-25 example. The finite-set double count and aggregate graph inequality remain proved in this manuscript, not fully formalized in Lean.
- The inequality is a new constraint family for the current profile method, but no full branch-and-bound run has yet shown that it excludes any additional ((n,r)) case. In particular it does **not** establish (N_\varphi\ge24), improve the upper bound 27, or prove a complete solution. Its next test is integration into the exact profile branch system and comparison of the resulting certified search tree, especially for orders 23 and 24.

## Exact nonredundancy witness for the base profile relaxation

For the order-25, (r=12) base linear system in Agent 42's profile model (before its conditional Kruskal–Katona/FFK branch rules), there is an **integer relaxation point** satisfying all 335 base rows and the total profile bound, but violating the new ((s,t,k)=(7,5,1)) cut by exactly 812. Its nonzero (x_{s,j}) entries are recorded in `sims/core-intersection-profile-separation-agent23.py`. The checker reconstructs the base rows and verifies every inequality with integer arithmetic. This proves that the new intermediate-level row is not implied by that base linear relaxation. It is explicitly **not** a graph-realizability certificate: the profile point is synthetic, and it does not establish a graph of order 25 or a new lower bound.

## Outside-link degree obstruction for three order-25 profile survivors

A second exact necessary condition rules out three integer profile survivors encountered in the exploratory (n=25,r=12) branch search. If the outside induced graph (F=H[W]) has clique vector (c_j(F)) and clique number 7, then for every (2\le t\le6),
[
(t+1)c_{t+1}(F)=\sum_{v\in V(F)}c_t(F[N_F(v)])
\le\sum_{v\in V(F)}T_t(d_F(v),6),
]
where (T_t(d,6)) is the number of (t)-cliques in the balanced complete 6-partite graph on (d) vertices. The equality counts each ((t+1))-clique once at each of its (t+1) vertices; the inequality is Zykov's theorem applied to each link.

The following outside clique vectors are therefore impossible:
- ((c_1,\ldots,c_7)=(13,47,120,209,245,187,48)): among 77,703 degree sequences with 13 entries in ([0,12]) and degree sum 94, 608 pass all link-Turán inequalities, but none is graphical by Erdős–Gallai.
- ((13,54,124,209,245,187,48)): among 30,957 degree sequences of sum 108, 3,460 pass the link bounds, but none is graphical.
- ((13,57,126,209,245,187,48)): among 17,193 degree sequences of sum 114, 4,310 pass the link bounds and exactly one is graphical, namely ((12^6,6^7)). This forces (F=K_6\vee\overline{K_7}), whose clique vector is ((13,57,125,155,111,43,7)), not the proposed vector.

All enumerations are exact and reproducible in `sims/profile-degree-obstruction-agent23.py`. These are **three candidate-profile exclusions only**. They do not establish that all (n=25,r=12) profiles are impossible, and they do not change the global interval (23\le N_\varphi\le27).
