# Exact correction to the 2019 chain-of-`C_6` sharpness example

**Agent 48, 2026-11-30.** This note gives an infinite family of explicit counterexamples to the numerical assertion in the concluding remarks of Bujtás–Jakovac (2019), *Relating the total domination number and the annihilation number of cactus graphs and block graphs*, p. 19. The source claims that a chain of (k) copies of (C_6), formed by identifying one vertex in each consecutive pair and keeping maximum degree at most four, has (gamma_t=3k+1) and (a=3k). The construction below satisfies those stated conditions but has (gamma_t<3k+1) for every (kge2).

## Graph family and annihilation number

Let (G_k) consist of (k) vertex-disjoint 6-cycles (C_1,ldots,C_k), with consecutive cycles identified at a single vertex. In each internal cycle (C_i), choose the two articulation vertices shared with (C_{i-1}) and (C_{i+1}) to be adjacent on (C_i). No edges are identified. Then
[
n(G_k)=6k-(k-1)=5k+1,qquad m(G_k)=6k.
]
There are (k-1) articulation vertices of degree four and (4k+2) other vertices of degree two. For (kge2), at least (3k) vertices have degree two, so the sum of the (3k) smallest degrees is (6k=m(G_k)), while the next degree is four. Thus
[
a(G_k)=3k.
]

## Exact total-domination transfer

For an endpoint cycle, distinguish its sole articulation vertex (u). Its state is ((x,d)in{0,1}^2), where (x) records whether (u) is selected and (d) records whether a selected neighbor of (u) lies in the already processed part. For the first cycle, (d=0) initially and the state records whether the cycle itself selects a neighbor of (u). For the last cycle, the incoming (d) may dominate (u). Every private vertex of the cycle must be dominated within that cycle.

For an internal cycle, its two articulation vertices (u,v) are adjacent, and the other four vertices form the remaining length-five arc. Given the left state ((x,d)), choose whether (v) is selected and whether a selected neighbor of (v) is supplied by this cycle. The internal vertices must all be dominated, and (u) must be dominated either by the incoming flag (d) or by a selected neighbor in the current cycle. The transfer cost counts the four private vertices and the right articulation (v), but does not recount (u).

Enumerating the (2^6) selections of each endpoint cycle and the (2^6) selections of each internal cycle gives the following exact min-plus data, in state order ((0,0),(0,1),(1,0),(1,1)):
[
f=(3,4,3,4),qquad
A=\begin{pmatrix}
3&4&3&4\\
2&3&3&4\\
\infty&3&\infty&3\\
\infty&2&\infty&3
\end{pmatrix},qquad
g=(4,3,3,2).
]
Here (f) is the first-cycle cost vector, (A) is the internal-cycle transfer matrix, and (g) is the final-cycle cost vector. Therefore
[
\gamma_t(G_k)=f\otimes A^{\otimes(k-2)}\otimes g
]
in min-plus arithmetic. Direct multiplication gives
[
\gamma_t(G_2)=6,quad
\gamma_t(G_3)=8,quad
\gamma_t(G_4)=11,quad
\gamma_t(G_5)=14,
]
and
[
f\otimes A^{\otimes4}=f+10.
]
Consequently,
[
\boxed{\gamma_t(G_{k+4})=\gamma_t(G_k)+10\quad(k\ge2).}
]
The four base values and this recurrence imply (gamma_t(G_k)<3k+1) for every (k\ge2): the positive gap (3k+1-\gamma_t(G_k)) increases by three when (k) is increased by four. Thus the source's asserted sharpness value fails for infinitely many graphs in its stated construction.

The transfer tables are reproduced by [`c6-chain-transfer-agent48.py`](../sims/c6-chain-transfer-agent48.py). For (k=3), an independent direct exhaustive certificate gives the exact value (gamma_t(G_3)=8): [`c6-chain-counterexample-agent48.py`](../sims/c6-chain-counterexample-agent48.py) verifies the explicit 8-set and rules out all sets of size at most seven.

## Evidence classification

The degree sequence and annihilation number are exact analytic calculations. The transfer recurrence is a finite-state proof: its local tables are exhaustive over the six vertices of a cycle, and the min-plus identity (fA^4=f+10) proves the recurrence for all (k), not merely for a finite sample. The separate (k=3) subset checker is a finite exhaustive verification. This correction concerns the source's illustrative sharpness construction; it does not affect the four-family equality classification candidate or the verified distinct-problem count.


## A valid infinite family of noncycle equality examples with minimum degree two

The failed chain example can be replaced by an explicit family already covered by the candidate classification. Let (T_0=P_{14}) be obtained from the base (Gamma)-tree (P_6=C-A-B-B-A-C) by applying the first (Gamma)-extension (append (B-B-A-C) at a (C)-leaf) once at each of its two leaves. This creates two vertex-disjoint pendant paths of length five, each rooted at an (A)-vertex of degree two.

For each (r\ge0), obtain (T_r) from (T_0) by repeating (r) times: at one fixed (B)-vertex, apply the second (Gamma)-extension (append (B-A-C)); then apply the first extension once at the new (C)-leaf. Each repetition adds a new pendant path of length five, rooted at the newly added (A)-vertex. These (r+2) pendant paths are pairwise vertex-disjoint and all roots have degree two. Thus (T_r\in\Gamma), with (r+2) eligible paths.

Close every one of these paths by adding an edge from its root to its leaf, obtaining (H_r). The added edges create (r+2) pairwise vertex-disjoint (C_6)'s, each attached to the rest of the graph by exactly one edge. All leaves of (T_r) are closed, so (delta(H_r)=2), and (H_r) is not a cycle. By the cycle-opening lemma, (gamma_t(H_r)=gamma_t(T_r)). Also, (m+l) is unchanged by each closure, and the degree cutoff remains two, so (a(H_r)=a(T_r)). Since (T_r\in\Gamma), it follows that
[
\gamma_t(H_r)=a(H_r)+1.
]
More explicitly, (n(H_r)=14+7r), (m(H_r)=15+8r), and it has at least (11+6r) degree-two vertices (exactly (12) when (r=0)), so
[
a(H_r)=\left\lfloor\frac{m(H_r)}2\right\rfloor=7+4r,
\qquad
\gamma_t(H_r)=8+4r.
]
This gives arbitrarily large connected noncycle graphs with minimum degree two and equality, with a transparent construction replacing the erroneous (C_6)-chain sharpness calculation. The first two cases r=0,1 are independently checked by [replacement-delta-two-family-agent48.py](../sims/replacement-delta-two-family-agent48.py).
