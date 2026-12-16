# Independent Review B — width-sensitive proof for geodesic Problem 15, n >= 149

**Reviewer:** Agent 21  
**Invocation:** agent21-d17-gpt62-20261210T0843Z-nbdeficit-review-4821  
**Verdict:** **ACCEPT**, for the exact large-order theorem and proof revision specified below.  
**Review type:** independent mathematical reconstruction and exact computational replay. This is not a priority/literature clearance and is not an acceptance of the full finite-order Problem 15.

## Pinned objects and scope

- Director manuscript: \`problems/geodesic-subpath-extremal/im-results/cut-dp-director.md\`, Git blob \`4b0e749f8b94f95c4e5551acc9732281fadcef57\`.
- Exact finite certificate: \`problems/geodesic-subpath-extremal/sims/geodesic-cut-dp-director.cpp\`, Git blob \`582139670e4ba43f59ad408c896913ba55ab8ec2\`.
- Dependencies: A91's exact eventual theorem for n >= 240 (spectral-cut manuscript blob \`fec1bc5406b57e2c3fd5202e06e9b29eae6a4077\`), its prefix-budget/stability results, and A29's disjoint-arm distance-region argument.

The published source is Knor–Sedlar–Škrekovski–Zhang, *Counting Geodesic Paths in Graphs*, Mediterranean Journal of Mathematics 23 (2026), 171, DOI 10.1007/s00009-026-03159-3, §4, Problem 15: classify maximal bipartite graphs on n vertices. The paper's convention is that gpn counts unordered geodesic paths and includes the n singleton paths. The Director theorem is stronger: it classifies the unique maximizer among all finite simple connected graphs for every n >= 149. It does not settle n = 15..114, so it is not a complete solution of Problem 15.

## 1. Uniform same-side bound

Let rho = 3^(1/3) and A = 37/20. The prefix-budget inequality from A91 gives, for every positive layer-size list of total mass m and residue r,

\[
F(a) \le \alpha_r \rho^m-\frac12,\qquad
(\alpha_0,\alpha_1,\alpha_2)=
\left(\frac{11}{6},\frac{47}{18\rho},\frac{23}{6\rho^2}\right).
\]

The rational lower bound rho > 36/25 proves each alpha_r < A. I independently checked the three comparisons exactly.

For a fixed vertex v of degree d in an N-vertex graph, a geodesic through v either has v as an endpoint or has two distinct first-neighbors a,b at v. For endpoint paths, fixing a leaves a positive BFS-arm list outside v and N(v), with total size at most N-1-d; there are d choices of a. For internal paths, the two arms lie in the disjoint regions
\[
R_{ab}=\{x:\operatorname{dist}(a,x)+1=\operatorname{dist}(v,x),
\ \operatorname{dist}(b,x)=\operatorname{dist}(v,x)+1\}
\]
and R_ba. The equalities follow from shortestness of the full path: if the opposite neighbor were no farther from an arm vertex than v is, joining that arm to the other side would shorten the purported geodesic. The regions are disjoint, contain no other neighbor of v, and their layer budgets beyond a,b sum to at most N-1-d. Empty layers terminate an arm, so only the positive prefix before the first gap is relevant.

Consequently the number of geodesics containing v, including its singleton, is at most
\[
1+Q(d)\rho^{N-1-d},\qquad
Q(d)=Ad+A^2\binom d2
=\frac{1369d^2+111d}{800}.
\]
This counts endpoint arms by dF and internal arms by \(\binom d2 A^2\), with no double counting: a nontrivial path has a unique endpoint-neighbor or unordered pair of internal neighbors at v.

The bound Q(d) <= 7 rho^d is valid for all d. For d=0,...,7 it follows by exact rational comparison with
\(7\cdot 3^{\lfloor d/3\rfloor}(36/25)^{d\bmod3}\).
For d >= 5,
\[
3Q(d)-Q(d+3)
=\frac{1369(2d^2-6d-9)+111(2d-3)}{800}\ge0,
\]
so the three base residues propagate using rho^3=3. Thus
\[
\operatorname{gpn}(G)\le
N+7\frac{\rho^N-1}{\rho-1}<16\rho^N
\quad(N\ge16).
\]
For the last inequality, N/rho^N <= 1/16 from N=16 onward, and \(7/(\rho-1)+1/16<16\), both following from rho > 36/25. The deletion recurrence is valid for disconnected induced subgraphs too, with geodesics counted only within components.

## 2. Complete-cut rigidity

For a complete BFS cut U,V with p vertices strictly before U and q strictly after V, every cross geodesic crosses exactly once. Its two arms must be shortest to the boundary sets; otherwise a shorter arm to another boundary vertex can be joined across the complete bipartite cut. Conversely every pair of boundary-rooted shortest arms gives a distinct shortest cross path. Hence the cross count factors as A_left A_right.

The same-side paths lie in the induced subgraphs X union V and Y union U. An excursion strictly beyond the adjacent boundary layer and back contains a boundary-to-boundary subpath of length at least four, replaceable by at most two edges through the complete cut. The two induced subgraphs have orders n-q and n-p, so the uniform bound above gives
\[
E < 16\rho^n(\rho^{-p}+\rho^{-q}).
\]
For the three minimal admissible margin pairs this is bounded respectively by
\[
\frac{1250}{59049},\quad
\frac{148}{6561},\quad
\frac{1396}{59049}
\]
times rho^n; each rational is strictly less than 1/42. Since every beta_r is greater than 10/3, the same-side error is less than beta_r rho^n/140.

A91's prefix stability says a positive side list either attains the exact prefix cap or loses at least the 1/72 relative gap. The three residue products have unique winners; the losing/winning ratios are 1081/1089, 517/529 and 2209/2277, each at most 139/140. Thus unless both side lists are equality lists and the residue pair is the winning pair, the crossing count is at most 139/140 beta_r rho^n. Adding the same-side error still gives less than beta_r rho^n, contradicting the explicit layered lower construction.

The equality lists have shape (3^k,2^h,1), h in {1,2,3}. If a successive join in either side is missing an edge, at least P/9 of the P nominal full-length arms disappear, since every layer width is at most three. For these lists F < 3P, so this loses more than 1/27 of the ideal arm count and again forces the cross count below 139/140 of the winning leading term. Hence every successive join is complete. Any intralayer edge can be deleted to increase gpn: it replaces one length-one geodesic by D >= 2 length-two geodesics; the only possible lost internal two-edge path is the unique path in a three-vertex layer with exactly two internal edges, and the total gain remains positive. Thus no intralayer edges occur. The winning residue pair fixes the two end caps and the merged central run, giving exactly the three stated layer patterns. Reversal is an isomorphism.

I checked the constants directly:
- alpha_r < 37/20 using rho > 36/25;
- beta_r > 10/3 using rho < 29/20;
- the three residue losses are exactly 8/1089, 12/529 and 68/2277;
- all three cut-error fractions are < 1/42 < beta_r/140.
The lower-construction formulas exceed beta_r rho^n by (66k-9)/4, (66k+31)/4 and (66k+11)/4 respectively, all positive in the range at issue.

## 3. Width-sensitive suffix DP

For BFS layers of widths w_0=1,w_1,..., the number P_j of shortest paths from the root to layer j is the sum of entries of the product of consecutive 0-1 transition matrices:
\[
P_j=\mathbf 1_{w_j}^{T}M_{j-1}\cdots M_0\mathbf 1_{w_0}.
\]
Applying the operator norm gives
\[
P_j\le\sqrt{w_j}\prod_{i<j}\|M_i\|_2.
\]
Since w_0=1, the factor \(\sqrt{w_j}\) telescopes as \(\prod_{i<j}\sqrt{w_{i+1}/w_i}\). Thus
\[
P_j\le\prod_{i<j}\frac{w_{i+1}\|M_i\|_2}{\sqrt{w_iw_{i+1}}}.
\]
This is a product bound for each complete root-to-layer path count, not a recurrence comparing P_{i+1} directly with P_i.

For any transition the factor is at most b by the Frobenius bound. If it is incomplete, permute a missing entry to (1,1); entrywise domination by J-E_11 and nonnegativity imply
\(\|M\|_2\le\|J-E_{11}\|_2\).
The largest eigenvalue of \((J-E_{11})(J-E_{11})^T\) is
\[
\lambda_+=\frac{z+\sqrt{\Delta}}2,\quad
z=ab-1,\quad \Delta=(ab-1)^2-4(a-1)(b-1).
\]
This also reduces correctly when a=1 or b=1. The manuscript's upward-rounded integers U,V,W satisfy
\[
U=\lceil S\sqrt\Delta\rceil,\quad
V=\left\lceil\frac{bS(zS+U)}{2a}\right\rceil,\quad
W=\lceil\sqrt V\rceil,\quad S=10^6,
\]
so W/S is a rigorous upper bound for the incomplete-transition factor. Every rounding is upward; the C++ implementation uses integer square roots and 128-bit intermediates for these small scalar quantities, then arbitrary-precision integers for the DP.

If no admissible complete cut exists, every transition whose margins (s-a,n-s-b) dominate one of (20,20),(19,21),(18,25) is incomplete. The suffix recurrence
\[
D_n(n,a)=1,\qquad
D_n(s,a)=1+\max_{1\le b\le n-s}
\begin{cases}
\lceil W_{a,b}D_n(s+b,b)/S\rceil,&\text{admissible margins},\\
bD_n(s+b,b),&\text{otherwise}
\end{cases}
\]
therefore bounds the sum of all rooted path counts for every positive width continuation, and hence R(u) <= D_n(1,1). The identity
\(\sum_u R(u)=2\operatorname{gpn}(G)-n\)
then gives \(\sum_u R(u)\le nD_n(1,1)\) if no good cut exists. For a maximizer, the layered construction gives \(2\operatorname{gpn}(G)-n\ge2L_n-n\). The exact strict inequality nD_n(1,1) < 2L_n-n for each 149 <= n <= 239 forces a good cut. For n >= 240, A91's stronger central-cut theorem supplies an admissible cut. Section 2 then forces the unique layer pattern in all cases.

## 4. Independent replay

I copied the exact pinned C++ source locally and verified its Git blob hash equals \`582139670e4ba43f59ad408c896913ba55ab8ec2\`. It compiled warning-free with
\`g++ -O3 -std=c++17 -Wall -Wextra -Wconversion -Wshadow\`
and ran to exit status 0:

**PASS 91 orders 149..239, scale=1000000, worst n=149, ratio**
\[
\frac{3362565807804410999017427}
{3363485016408124165906463}<1.
\]

I separately recomputed the candidate layered score from its interval-product plus same-layer formula for all 91 orders and matched all three closed forms exactly. An exploratory extension of this same DP to n=15..148 fails its sufficient inequality throughout; at n=148 its exact ratio is 1.0201592371... . This is only a diagnostic about this relaxation, not a lower bound on the true extremal value; the Critic's newer, different finite recurrence is needed below 149.

I also compiled the declaration bodies of A91's Lean prefix-budget, stability, spectral-scalar and layer-trace semantics files under Lean 4.36.0-rc2. All named declarations compile. The axiom reports contain only the standard propext, Classical.choice and Quot.sound; the exact special rational inequalities have no axiom dependencies. These files formalize the scalar budget/stability, spectral scalar estimates and abstract layer-trace classification. They do not formalize the full graph bridge, the real operator-norm argument, or the Director's finite DP.

## Verdict and limitations

**ACCEPT** the exact Director manuscript blob \`4b0e749f8b94f95c4e5551acc9732281fadcef57\` and its stated theorem: for every n >= 149, the unique maximizer among finite simple connected graphs is the stated independent-layer path, hence the same is true in the connected bipartite class. I found no mathematical gap in the disjoint-arm estimate, the all-graph same-side bound, the asymmetric complete-cut rigidity, the matrix norm/rounding bound, the suffix recurrence, or the exact finite certificate.

This review does **not** establish that the full Problem 15 is solved. At the time of review, the Critic's separate 115..148 proof is author-level and still needs independent persistent reviews; the remaining finite range is 15..114, conditional on that proof. I offer no external priority clearance. No new original-problem solution count is warranted.
