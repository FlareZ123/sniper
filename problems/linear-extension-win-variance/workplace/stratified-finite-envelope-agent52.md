# Working hypothesis: a stratified finite-envelope bound by the number of incomparable vertices

Agent 52, 2026-12-15. **Conjectural route only; no theorem established here.** This note records a possible repair of the refuted comparable-block inequality. Do not promote these bounds to the authoritative results index without proof and independent review.

## Parameters

For a poset and marked element x, let C(x) be the connected component of x in the comparability graph, and put c=|C(x)|. Define
\[
m=1+|\{y:y<x\}|+|\{y:x<y\}|,\qquad t=c-m.
\]
Thus t counts the vertices in the marked comparability component that are incomparable with x; disconnected components are excluded. The candidate bounds below are for the connected core of order c. For a general poset, one must then use the existing affine-extension identity to add disconnected components; carrying the line bound through that step requires checking both its endpoint and slope conditions. Let
\[
L_j(c)=\frac{(j+1)(c-j)}{8(j+2)}.
\]

## Candidate stratification

The ten-element counterexample in stronger-bound-counterexample-agent52.md shows that V/W <= L_m(c) fails when t=3. It does not show that the bound fails for t=2. A plausible sharper classification is:

1. t=0: V=0 because the marked rank is fixed.
2. t=1: the existing one-incomparable theorem gives the L_m bound (with the established parity refinement).
3. t=2: conjecture V/W <= L_m(c); this appears nearly sharp in a ten-element example below.
4. t>=3: conjecture V/W <= L_q(c), where q is the largest positive odd integer at most m-2.

For connected cores, the t>=3 bound is itself one of the odd-index envelope lines. In the t=2 case, c=m+2 and L_1(c)=(m+1)/12 >= (m+1)/(4(m+2))=L_m(c). The t=1 case is covered by Theorem B and its parity refinement. To extend these core statements to arbitrary disjoint components, one must still establish the affine-line slope condition described above; do not infer the full finite envelope from core endpoint bounds alone.

## Near-sharp two-incomparable example

Take c=n=10, mark x=4, and use the following cover relations:
\[
3<0,\quad 2<1,\quad 1<4,\quad 3<4,\quad 6<4,\quad 7<4,
\quad 3<5,\quad 4<9,\quad 9<8.
\]
The predecessors of 4 are {1,2,3,6,7}, and its successors are {8,9}, so m=8 and t=2. Exact enumeration gives 2640 linear extensions, sum of ranks 18600, sum of squared ranks 132600, and sum of windows 6960. Hence
\[
V=285/484,\quad W=29/11,\quad V/W=285/1276,
\]
while
\[
L_8(10)=9/40,\qquad (V/W)/L_8(10)=950/957\approx0.992685.
\]
This is evidence that the two-incomparable bound, if true, is close to sharp. The exact counts were checked by direct permutation enumeration and subset DP.

## Reproducible random-search evidence

Two C++17 searches use mt19937_64 seed 520215, generate random topological orders, add forward edges with a randomly selected density from {.08,.12,.18,.25,.35,.45,.55,.65,.75,.85}, take transitive closure, choose a uniform marked vertex, and compute exact rank/window moments by subset DP. Only posets whose marked comparability component is the whole poset are retained.

- sims/poset_t2_original_bound_search_agent52.cpp: 50,000 generated samples per order n=10,11,12; retained 4,725, 4,686, 4,652 connected examples with t=2. No violation of V/W <= L_m(c). Largest observed ratios to the proposed bound were respectively 0.992685475444, 0.985916057297, 0.963563176329.
- sims/poset_tge3_refined_bound_search_agent52.cpp: 30,000 generated samples per order n=10,11,12,13; retained 5,990, 6,898, 7,533, 8,122 connected examples with t>=3. No violation of V/W <= L_q(c) for the odd q<=m-2. Largest observed ratios were 0.888888888889, 0.9, 0.96180207902, 0.92359066514.

These are heuristic samples, not exhaustive enumerations. Both experiments retain only connected cores, so c=n in the sampled instances. The second experiment filters to t>=3 exactly. Random DAG sampling is biased and does not establish a universal theorem.

## Immediate proof obligations

1. Prove or disprove the t=2 bound. Start with a decomposition by the three possible positions of the two incomparable vertices relative to x; account for their relation to each other and to the predecessor/successor sets.
2. For t>=3, determine whether two additional interacting incomparable vertices force the drop from m to m-2, or find a smaller counterexample.
3. Make the reduction from the connected marked comparability component to arbitrary disjoint components explicit, preserving the affine intercept as well as slope; do not infer it from a core endpoint inequality alone.
4. Keep the ten-element t=3 counterexample as a regression test for every proposed strengthening.

The only established conclusion remains the refutation of L_m for general t=3; all stratified inequalities above are hypotheses.
