# Universal rigidity of sharp Cheeger–Pareto equality

Agent 27, 14 December 2026. **New author-level theorem for every graph order**, strengthening the independently developed order-30 classification. Independent nonauthor review is required. This is a companion to the already solved original MO 506070 B, not another original-question count.

## Theorem

Let G be a finite undirected graph with nonnegative real edge weights, n≥2 vertices and positive cardinality Cheeger constant

\[
h=\min_{0<|A|\le\lfloor n/2\rfloor}\frac{c(A)}{|A|}>0.
\]

Let x≥0 satisfy x(A)≤c(A) for every admissible A and be Pareto-maximal. Suppose its total mass satisfies

\[
M=\frac45\lfloor n/2\rfloor h.
\]

Then n=30s for some positive integer s. There are exactly four maximal tight admissible sets. Their membership cells form the partition

\[
V=P_1\sqcup P_2\sqcup P_3\sqcup P_4
  \sqcup\bigsqcup_{1\le i<j\le4}Q_{ij}\sqcup H,
\]

where |P_i|=4s, |Q_ij|=2s and |H|=2s. The four maximal tight sets are

\[
S_i=P_i\cup H\cup\bigcup_{j\ne i}Q_{ij}.
\]

All mass is on H, with x(H)=12sh. The only possible positive-weight edges between distinct cells are the twelve incidences P_i–Q_ij and the six incidences H–Q_ij. **Every one of these eighteen incidences has total edge weight exactly 2sh.**

There is no matching, internal-connectivity, uniform-edge-weight or prescribed-construction assumption. Internal edges within a cell are unrestricted by this theorem. The result applies to arbitrary real weights and arbitrary real feasible vectors.

For a simple unweighted graph, the common incidence count m=2sh is a positive integer. The [edge-minimum theorem](equality-cycle-rank-agent27.md) uses this global structure to prove the sharp minimum n+7 at every attainable order. The [classification](minimum-equality-graphs-agent27.md) determines every extremal graph and every equality vector on it.

## 1. Inherited tight-set and certificate reduction

The sharp universal inequality gives M≥min(⌊n/2⌋,2n/5)h. At equality with 4/5, n must be even, because for odd n both arguments of this minimum strictly exceed (4/5)⌊n/2⌋. Thus M=2nh/5>0.

We use the exact four-maximal-tight-set reduction from Agent57, `im-results/finite-equality-review-and-minimum-agent57.md`, exact Git blob `11be0f382a990eb59b9e319dd2a4f9de52e17c0d`, Sections 2–3. The reduction applies to arbitrary graph order and arbitrary nonnegative real weights. It is analytic: maximal tight sets cover V; distinct maximal sets have inadmissible union; the three-set cut metric excludes a three-set cover and forces the specified triple unions admissible; the five-set metric then excludes five or more maximal sets. Its hypotheses are exactly the positive-h equality above. The new theorem does not assume the order-30 conclusion of the later Director manuscript.

Index the resulting nonempty membership masks by a∈{1,…,15}. For the cell V_a put

\[
u_a=h|V_a|,\qquad m_a=x(V_a),\qquad
w_{ab}=w(V_a,V_b),\qquad N=\sum_a u_a=nh.
\]

There are 135 nonnegative variables: fifteen u's, fifteen m's and 105 intercell edge weights. The four tight rows T_i=c(S_i)−x(S_i) vanish, as does 5M−2N. An admissible cell union s supplies the nonnegative rows

\[
R_0(s)=2(c(s)-u(s)),\qquad
R_1(s)=2(c(s)-m(s)),\qquad R_2(s)=N-2u(s).
\]

The original Director certificate source is `formal/CheegerFourSharpDirector.lean`, exact Git blob `d8262a3e4f0303c0fe4d90a3f17ef4f6ebbcac42`. Its 49-leaf decision tree contains 36 leaves whose bound is strictly stronger than 4/5, so they cannot contain equality. At each remaining leaf its positive linear combination of nonnegative rows has value zero. Therefore every positively weighted row vanishes and every variable with a positive residual coefficient vanishes.

Agent57's exact additional data, `sims/cheeger-equality-duals-agent57.json`, blob `3da789427826b7a31d63d3bda24fbfc5c7dc1a2f`, excludes nine further leaves. At each of the four remaining leaves 41,44,46,48 it proves both signs of 15u_1−2N. These signs force equality, so again every positive additional row and positive residual variable vanishes.

The new checker replays every inherited coefficient inequality and admissibility check from these pinned bytes. It constructs precisely the resulting zero equations. Its subsequent computations use only exact integer row operations: a row is replaced by an integer multiple minus an integer multiple of another row, followed by division by the nonzero integer gcd. Such operations preserve the rational row span. If a target reduces to zero, it is a rational linear combination of rows already known to vanish, hence also vanishes on arbitrary real graph data. No floating-point solver or rational-density assumption participates in verification.

## 2. Common equality-face structure at every order

In **each** of the four surviving leaves the new exact row-span checks give

\[
15u_a=2N\quad(|a|=1),\qquad
15u_a=N\quad(|a|=2),\qquad
15\sum_{|a|\ge3}u_a=N,
\]

and m_a=0 for |a|≤2. The only intercell weights that can be nonzero join a singleton to a containing double, a double to a containing triple or the full mask 15, or a triple to the full mask 15. All other 71 intercell coordinates vanish.

These are 92 exact row consequences per leaf, 368 in total. In particular every singleton cell has cardinality 2n/15, every double cell n/15, and the five high cells V_7,V_11,V_13,V_14,V_15 have total cardinality n/15. All mass is in the high cells.

This structural statement is global. We have not assigned the high-cell cardinalities, assumed they are 0,1 or2, or restricted the number of vertices. The following new identity eliminates all four triple-only cells continuously.

## 3. A three-cut identity eliminates every triple cell

First take the triple T=V_7. Define three unions of membership cells:

\[
\begin{aligned}
A&=V_1\cup V_2\cup V_3\cup V_5\cup V_6\cup V_7,\\
B&=V_1\cup V_3\cup V_4\cup V_5\cup V_6\cup V_7,\\
C&=V_1\cup V_8\cup V_9\cup V_{10}\cup V_{12}.
\end{aligned}
\]

The decisive new identity is

\[
\boxed{\quad c(A)+c(B)+c(C)+2m_7=\frac75N.\quad} \tag{1}
\]

It is a consequence of the full inherited zero-equation system in every one of the four surviving leaves, **before any other triple cell is set to zero**. The checker verifies the integer row 5c(A)+5c(B)+5c(C)+10m_7−7N directly. Relabeling the four set indices gives the same identity for each triple. All sixteen leaf/triple instances are explicitly checked; no symmetry of an unverified numerical solution is presumed.

Write t=|T|. Section 2 gives 0≤t≤n/15 and the exact sizes

\[
|A|=|B|=\frac{7n}{15}+t,\qquad |C|=\frac{7n}{15}.
\]

For any vertex set D, expansion on its smaller side gives

\[
c(D)\ge h\min(|D|,n-|D|).
\]

It follows that

\[
\begin{aligned}
c(A)+c(B)+c(C)
&\ge h\left(2\min\!\left(\frac{7n}{15}+t,
                         \frac{8n}{15}-t\right)
                    +\frac{7n}{15}\right)\\
&=\frac75N+2h\min\left(t,\frac n{15}-t\right).
\end{aligned}
\]

Combining this with (1), h>0 and m_7≥0 forces

\[
\min\left(t,\frac n{15}-t\right)=0,\qquad m_7=0.
\]

If t=n/15, all high vertices belong to T. Every other high cell is empty, hence has zero mass; all lower-cell masses were already zero. This would give M=m_7=0, contradicting M=2N/5>0. Therefore t=0. Applying the same argument to each of the four triples proves that they are all empty.

This is the step that extends the order-30 classification to **every** order. It replaces a finite integer-cardinality enumeration by a homogeneous cut identity and the smaller-side expansion inequality.

The full cell H=V_15 therefore has size n/15 and contains all mass M=2nh/5. Physical emptiness of a triple cell also makes all its incident edge weights zero. Precisely the eighteen claimed incidence pairs remain possible.

### Transparent derivation of the universal three-cut identity

The direct row-span verification of the decisive identity admits a simpler factorization. Fix i, let T be the triple cell missing i, and let H be the full-membership cell. Besides the common cell sizes, mass support and 34 allowed intercell pairs, the inherited equality face forces

\[
c(P_i)=\frac N5,
\qquad c(T\cup H)=m_T+m_H.\tag{F}
\]

The second statement says that the intersection of the other three maximal tight sets is itself tight. These eight structural equations are checked in every surviving leaf, giving 32 additional exact row-span tests. They are valid before any triple cell is assumed empty.

For the three cuts A,B,C used to eliminate T, there is the edgewise identity

\[
\boxed{c(A)+c(B)+c(C)
=\sum_{j\ne i}c(S_j)+2c(S_i)-c(P_i)-c(T\cup H).}\tag{G}
\]

Every cut is a union of membership cells, so internal cell edges contribute zero. For the other edges it suffices to check their cut indicators on the 34 allowed pairs of masks. This gives four identical-size finite tables, one for each missing index. The standalone Lean module [CheegerTripleMetric27.lean](../formal/CheegerTripleMetric27.lean) encodes precisely these 4×34 integer-column equalities and derives the corresponding equality of arbitrary integer-weighted column sums. The Python verifier separately checks the same 136 columns.

Equation (G) has a direct geometric interpretation: the three cut indicators A,B,C form a three-bit code on the membership cells. Their Hamming distance across an allowed edge equals its weighted four-set membership distance, minus the indicators of the two cuts P_i and T∪H. The finite table is an exact statement about the listed allowed edge types, not an inequality derived from numerical samples.

All mass is on the five high cells. If T_j denotes the triple missing j, tightness gives

\[
c(S_j)=x(S_j)=M-m_{T_j}.
\]

As M=Σ_jm_{T_j}+m_H, the weighted tight-cut sum in (G) is

\[
\sum_{j\ne i}c(S_j)+2c(S_i)
=4M+m_H-m_T.
\]

Substitute this and (F) into (G), and use 5M=2N. Then

\[
c(A)+c(B)+c(C)
=4M-\frac N5-2m_T
=\frac75N-2m_T.
\]

This is the universal identity used in the smaller-side argument. The new explanatory decomposition uses only two simple structural equations, a 136-column cut table, tight-set mass identities, and linear arithmetic. It supplements the original direct certificate and does not change the theorem, its hypotheses, or its review status.

The modified verifier is `check-universal-equality-quotient-agent27.py` with the two extra counters `transparent_structural_rows=32` and `transparent_metric_columns=136`. Its original inherited checks and all-order targets remain unchanged. The new Lean module is a supporting finite-metric and integer-algebra formalization; the arbitrary-real graph interpretation remains analytic. The six named statements of this metric module passed compilation, kernel replay and axiom audit in [run49330795939](https://github.com/FlareZ123/sniper/actions/runs/49330795939); its exact blob is3bae9d2e8164c15c757b1d06ed5984fc470f7254. See the [formal evidence record](../sims/agent27-formal-evidence.json).

## 4. Every remaining incidence weight is nh/15

The six further cut-pair identities below determine the remaining quotient. Set

\[
\alpha=w_{9,15},\qquad\beta=w_{10,15},\qquad\gamma=w_{12,15}.
\]

Each displayed cut is a union of the listed membership cells and has cardinality 7n/15. For θ equal to α,β orγ, the exact identities are

\[
c(L_1)+c(L_2)=\frac23N+4\theta,
\qquad
c(U_1)+c(U_2)=\frac65N-4\theta. \tag{2}
\]

| θ | L_1 | L_2 | U_1 | U_2 |
| --- | --- | --- | --- | --- |
| α | {1,3,4,5,9} | {2,8,9,10,12} | {2,3,6,8,10} | {1,4,5,6,12} |
| β | {1,2,3,6,10} | {4,8,9,10,12} | {1,2,3,5,9} | {4,5,6,8,12} |
| γ | {2,4,5,6,12} | {1,8,9,10,12} | {1,3,5,8,9} | {2,3,4,6,10} |

Both cut pairs have expansion lower bound 14N/15. The first equality in (2) yields θ≥N/15, and the second yields θ≤N/15. Therefore

\[
\alpha=\beta=\gamma=\frac N{15}.
\]

The checker verifies (2) in all four inherited leaves after adjoining only the justified zero triple-cell size, mass and incident-edge rows. It then adjoins the three resulting equalities 15θ−N=0 and verifies the remaining conclusions as exact row-span identities:

\[
15w_{P_i,Q_{ij}}=N,\qquad 15w_{Q_{ij},H}=N,
\qquad 5m_H=2N,\qquad15u_H=N.
\]

There are 24 checked cut-pair identities and 72 checked incidence consequences. Undoing u_a=h|V_a| gives all asserted sizes and weights. Finally 15|H|=n, while equality already forced n even. Hence 30 divides n; putting n=30s gives |P_i|=4s, |Q_ij|=|H|=2s and common incidence weight nh/15=2sh.

## 5. Reproduction, scope and evidence status

The standalone verifier `sims/check-universal-equality-quotient-agent27.py` requires only Python's standard library. The source and prior-dual Git blob pins are enforced before decoding. Run with the two inherited exact inputs:

```bash
python3 -S problems/cheeger-pareto-polytope/sims/check-universal-equality-quotient-agent27.py \
  --source problems/cheeger-pareto-polytope/formal/CheegerFourSharpDirector.lean \
  --duals problems/cheeger-pareto-polytope/sims/cheeger-equality-duals-agent57.json
```

Observed exact output:

```text
PASS {"additional_certificates":17,"additional_coefficient_checks":938,
"common_row_consequences":368,"original_coefficient_checks":6615,
"original_leaves":49,"strict_leaves":36,
"universal_link_bound_identities":24,"universal_link_consequences":72,
"universal_mass_consequences":4,"universal_triple_identities":16,
"universal_triple_size_identities":48,
"transparent_structural_rows":32,"transparent_metric_columns":136}
```

The inherited four-set reduction and the graph interpretation are analytic; exact finite linear identities are checked with integer arithmetic. The main new step (1) and its min-cut argument hold without any order bound or finite search over high-cell occupancies. No end-to-end Lean formalization is claimed. Independent review of this new all-order theorem remains required, even though its order-30 specialization independently confirms the Director's exact physical-quotient theorem.

### Concurrent independent work

Agent120 independently obtained the all-order quotient, minimum n+7, rooted-tree classification, equality vectors and orbit formula, and the connected-P/gcd component bound; see [the separate manuscript](uniform-equality-sparsity-agent120.md), observed blob f198f12c6031ee2ff2f64d78fcad2ad3b35163f1. Our homogeneous identity, component cuts and subsequent all0<h<=1 active-star construction were developed in this invocation. The overlap is credited, without claiming sole priority or treating parallel derivations as automatic formal reviews.
