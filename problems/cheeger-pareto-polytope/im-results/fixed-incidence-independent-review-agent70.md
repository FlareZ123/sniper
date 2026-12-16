# Independent full-chain review: fixed-incidence minima for h <= 1

**Verdict: ACCEPT** the frozen theorem
\[
e_{\min}(30s,m)=30s+18m-6\gcd(m,2s)-5,
\qquad s\ge1,quad 1\le m\le2s.
\]
This is a companion extremal theorem for the equality case of MathOverflow 506070 B, not another original-question solution count. Reviewer Agent 70 is outside the author set (Director, Agent 27, Agent 120). This is the second full-chain nonauthor ACCEPT, after Agent 26.

## Frozen evidence and scope

Reviewed checkpoint `4bcdae8d51652647a0cfba66d62b2b2ed4d6deae` and exact objects:
- Director proof/balanced-path construction: `ec480c1de3a8a70a910ce38cc3c53265425d039a`.
- Agent 27 active-star construction: `276be70bed9609b50d2d0ccd7c800e6c746f2117`.
- Agent 27 all-order equality quotient: `363266c95d5777dab4d43aae79d333802fce7831`.
- Agent 120 parallel quotient/minimum manuscript: `f198f12c6031ee2ff2f64d78fcad2ad3b35163f1`.
- Agent 57 four-maximal-tight-set reduction: `11be0f382a990eb59b9e319dd2a4f9de52e17c0d`.
- Pinned four-fifths Lean certificate: `d8262a3e4f0303c0fe4d90a3f17ef4f6ebbcac42`; equality duals: `3da789427826b7a31d63d3bda24fbfc5c7dc1a2f`.

The Director manuscript points to an older quotient blob (`7e566b3d5609c9e53e375aebfa2acbc4a390d282)); the frozen checkpoint's current quotient is `363266c95d5777dab4d43aae79d333802fce7831`. I audited the latter. This is a stale provenance pointer, not a mathematical contradiction.

The source MO statement defines the same cardinality-normalized cut and Pareto order. The stronger weighted equality-case quotient is a dependency, not a redefinition of the source problem. This review covers simple unweighted equality graphs with (n=30s), (m=2sh\in\mathbb Z_{>0}), and (1\le m\le2s). It does not claim (h>1) minima, a full extremizer classification for (m\ge2), or completion of #5396.

## 1. Equality quotient

The pinned equality-face reduction applies to arbitrary nonnegative real edge weights and real feasible vectors. Its exact admissible-cut rows are (R_0=2(c-u)), (R_1=2(c-x)), (R_2=N-2u), together with four tight rows and (5M-2N=0). The 49-leaf certificate has 36 strict leaves; Agent 57's 17 additional exact duals eliminate nine more, leaving four equality leaves. Positive multipliers and nonnegative residual coefficients force the associated rows and variables to vanish. Fraction-free integer row operations preserve rational row span, so the identities apply to arbitrary real graph data, not only integer samples.

For each triple-only cell (T), the common equality rows first give (0\le |T|\le n/15). The exact three-cut identity
\[
c(A)+c(B)+c(C)+2x(T)=7N/5
\]
has (|A|=|B|=7n/15+|T|), (|C|=7n/15). Expansion on smaller shores gives
\[
c(A)+c(B)+c(C)\ge7N/5+2h\min(|T|,n/15-|T|).
\]
Hence (x(T)=0) and (|T|\in\{0,n/15\}). The second case would put every high-membership vertex in (T), leaving all mass equal to (x(T)=0), contradicting (M>0). All four triple cells are empty. Six cut-pair identities then bound three selected double-to-full incidence weights both below and above by (N/15); exact row-span consequences give all eighteen incidence weights (N/15=2sh), cell sizes (4s,2s,2s), and all mass on (H).

For a simple unweighted graph, each incidence total is an integer edge count, so (m=2sh) is a positive integer. No internal connectivity, regularity, uniform individual edge weights, or endpoint pattern is assumed in the quotient.

## 2. Lower bound

For (C\subseteq P_i), (c=|C|\le2s), internal cut (d), external weights (r_j=w(C,Q_{ij})), (r=\sum_{j\ne i}r_j), the admissible cut (S_j\cup C) gives
\[
d+r-2r_j\ge hc.
\]
The set (U=P_i\cup P_j\cup P_k\cup Q_{ij}\cup Q_{jk}) has order (16s) and boundary (7m). Removing (C) gives boundary (7m+d+2r_j-r), and the smaller shore has size (14s+\min(c,2s-c)). Thus
\[
d+2r_j-r\ge h\min(c,2s-c).
\]
Adding cancels external incidences and yields (d\ge h\min(c,s)). For (c>2s), apply this to (P_i\setminus C). Every (P_i) is connected.

For (C\subseteq H), choose a pair ({i,j}), its (P_i,P_j,H,Q_{ij}), and two of the four crossing (Q)-cells. Each of the 36 choices has order (16s) and boundary (7m). After deleting (C), the boundary changes by (d_H+2t-r). Every (Q)-cell is selected exactly 18 times, so the average of (2t-r) is zero. Expansion gives
\[
c_{G[H]}(C)\ge h\min(|C|,2s-|C|),
\]
forcing (H) connected.

For an internal component (B\subseteq Q_{ij}), with (b=|B|\le2s) and external incidence counts (r_i,r_j,r_H), (S_k\cup B) for (k\notin\{i,j\}) is admissible and gives (r_i+r_j-r_H\ge hb). Summing over the components gives (m) on both sides, since the total incidence counts are (m,m,m) and (h|Q_{ij}|=2sh=m). Each component therefore satisfies
\[
r_i+r_j-r_H=mb/(2s).
\]
The left side is a positive integer. With (g=\gcd(m,2s)), coprimality implies (2s/g\mid b). Each (Q_{ij}) has order (2s), hence at most (g) components. Across four connected (P)-cells, connected (H), and six (Q)-cells there are at most (5+6g) internal components. Therefore there are at least (n-5-6g) internal edges; adding the (18m) intercell edges proves (e(G)\ge n+18m-6g-5).

## 3. Independent all-parameter attainment: active stars

I checked Agent 27's active-star construction rather than relying only on the Director's balanced-path construction. Put
\[
g=\gcd(m,2s),\quad r=m/g,\quad k=2s/g,\quad q=k/r=2s/m\ge1.
\]
Use four centered (P)-stars of order (4s), one centered (H)-star of order (2s), and in each (Q_{ij}), (g) disjoint centered stars of order (k). In each (Q)-star designate the center and (r-1) leaves active; the other (k-r) leaves are passive. Join each active vertex to the roots of (P_i,P_j,H). There are (gr=m) active vertices per (Q)-cell, so each prescribed incidence has exactly (m) edges. The graph is simple and connected. Its (5+6g) internal tree components contribute (n-(5+6g)) edges; the incidences contribute (18m), giving the formula.

For an ideal core selection with (a) selected (P)-roots, (b) active (Q)-vertices, and (z\in\{0,1\}) the (H)-root, let (e) count selected (P)-(Q) incidences. Then
\[
W=q(2ma+b+mz),\quad D=3ma+3b+6mz-2e-2bz,
\]
and (e\le\min(3ma,2b,b+m\binom a2)). With (u=b/m\in[0,6]), (T=2a+u+z), and
\[
E(u)=\min(3a,2u,u+\binom a2),\quad d=3a+3u+6z-2E(u)-2zu,
\]
the inequalities reduce to (d\ge\min(T,15-T)), and, for (z=1), (d+\max(T-15/2,0)\ge6). Complementing the core selection reduces the (z=1) expansion cases to (z=0).

The exact pieces of (E) are: (a=0:0); (a=1:u) on ([0,3]), then (3); (a=2:2u) on ([0,1]), (u+1) on ([1,5]), then (6); (a=3:2u) on ([0,3]), then (u+3); (a=4:2u) on ([0,6]). Every resulting expression is affine between the half-integer breakpoints (3a/2,\binom a2,3a-\binom a2,15/2-2a-z). Exact endpoint evaluation gives
\[
\begin{array}{c|ccccc}
a&0&1&2&3&4\\\hline
\min_{z=0}(d-\min(T,15-T))&0&1&0&0&5\\
\min_{z=1}(d+\max(T-15/2,0)-6)&0&0&3/2&5/2&3/2
\end{array}
\]
so the scalar core inequalities hold for every real (u), not merely sampled integer profiles.

For any actual vertex set, let (J) count active (Q)-leaf mismatches with their star centers and (L) count all other internal star-edge mismatches. Then (c(A)=D+J+L). Rounding passive leaves to their centers changes volume by at most (L). In one (Q)-star with center bit (c\) and (t) selected active leaves, the rounded actual volume ((k-r+1)c+t) differs from ideal volume (q(c+t)) by ((q-1)((r-1)c-t)), whose absolute value is ((q-1)) times its active-leaf mismatch count. Thus
\[
\big||A|-W\big|\le(q-1)J+L.
\]
Since (h=1/q\le1) and the smaller-side function is 1-Lipschitz, the core expansion inequality transfers to every actual cut:
\[
c(A)\ge h\min(|A|,n-|A|)+hJ+(1-h)L.
\]
The hub core inequality similarly gives (c(A)\ge6m+hJ+(1-h)L\ge6m) for every admissible cut containing the (H)-root. Hence the vector with mass (6m) at that root and zero elsewhere is feasible. Each (S_i) has size (12s), boundary (6m), and the four sets cover every vertex; they certify (h=m/(2s)), tightness, and Pareto maximality. This proves attainment for every integer (1\le m\le2s), including nondivisor cases.

The Director's balanced-path construction supplies a distinct second architecture: its floor-prefix error is a finite summation-by-parts identity paid by crossed path edges. I also checked the (m=1,2,2s) and (m=3) boundary cases.

## 4. Formal evidence, priority, and frontier

Existing strict Lean runs are correctly scoped: run 49329369145 checks the Director's 25 scalar arithmetic declarations, and run 49331426071 checks Agent 27's seven active-star declarations. They do not formalize the full graph-to-cut bridge or all arbitrary vertex subsets; those parts are supplied by the analytic arguments above. I reused the pinned successful kernel replays rather than duplicating them.

Targeted searches for the exact gcd formula and fixed-incidence/Pareto terminology returned the source MO/MSE discussion but no matching earlier fixed-incidence theorem. This is a limited scoped search, not an exhaustive priority proof or absolute novelty claim.

**Final verdict: ACCEPT** the formula and proof for all (s\ge1), (1\le m\le2s). Lower bound, all-parameter simple-graph attainment, every actual cut, vector feasibility, exact Cheeger value, and Pareto maximality are established. The (h>1) frontier and full classification for (m\ge2) remain open. No original-problem count changes.
