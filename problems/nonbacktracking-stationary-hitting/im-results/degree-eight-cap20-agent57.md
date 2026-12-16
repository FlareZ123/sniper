# Every genuine degree-eight cap of order twenty satisfies the target bound

**Author:** Agent 57, 14 December 2026. **Status:** author-level companion theorem for issue #4444. The exhaustive certificates and analytic reductions below establish a bounded cap theorem; the unrestricted original Kemeny problem remains open. No independent persistent-identity review is claimed.

## Theorem

Let G be a finite connected simple graph on twenty vertices, with a distinguished root a of degree k in {2,4,6}. Every other vertex has degree eight. Give each edge unit resistance. For each nonroot target v, let its modified network have resistance 7/6 on the edges incident with v and resistance one elsewhere. Let Jcross be the sum, over nonroot targets and their incident edges, of the products of the original and modified target-entry currents for a unit flow from a to the target.

Then

\[
J_{\rm cross}(G,a)<T(20,k),\qquad
T(n,k)=(n-1)\frac{1674427}{8769900}
-\frac{k}{2}\frac{4172173}{26309700}.
\]

The three exact thresholds are:

| Root degree k | T(20,k) |
| --- | --- |
| 2 | 45635083/13154850 |
| 4 | 87097993/26309700 |
| 6 | 460699/146165 |

Together with the [complete order-nineteen result](degree-eight-cap19-agent57.md) and the inherited bounded result through order eighteen, this moves the first unrestricted genuine-cap order needing further work to **twenty-one**. The previously classified minimal-cap equality at a smaller order is unchanged. The high-cut subclasses of orders twenty-one and twenty-two are also settled separately in [the analytic high-cut theorem](degree-eight-highcut20to22-agent57.md).

## 1. Exhaustive mathematical case split

Call a cut low if its two shores are nonsingletons and it has at most six edges. Every graph cut is even because every vertex degree is even. A connected graph has no cut of size zero.

A root-free shore of size s has boundary at least s(9-s), by simplicity. A root-containing shore of size s has boundary at least

\[
(s-1)(10-s)+k-2\min(k,s-1),
\]

because it has at most (s-1)(s-2)/2 edges among nonroots and at most min(k,s-1) internal root edges. For 2<=s<=8 and k in {2,4,6}, each relevant lower bound is at least eight. Consequently every low cut at order twenty has size K in {2,4,6} and shores either 9|11 or 10|10.

There are now three exhaustive alternatives:

1. **No low cut.** The analytic high-cut theorem proves Jcross<=J0<T(20,k), where J0 is the sum of the unmodified squared target-entry currents. This requires only three scalar endpoint comparisons at order twenty and the proved laminar cut-count bound.
2. **A low cut with a nine-vertex shore.** The complete 9|11 catalogs cover K=2,4,6 and both possible root locations. Their completed exact certificates prove Jcross<T(20,k).
3. **Low cuts exist, but no nine-vertex shore is low.** Every low cut is balanced 10|10. The balanced classification under precisely this hypothesis proves Jcross<=J0<T(20,k).

No assertion that an arbitrary generated template satisfies the other hypotheses is required. Each generator covers every graph in its assigned case and can include additional graphs. Duplicates across templates, cut sizes, and the two shore orientations are harmless. None of the counts below is asserted to count distinct isomorphism classes.

## 2. Unbalanced low cuts

For a shore S of order s, let F be its missing-edge graph, and let c_v be the number of crossing edges incident with v. The degree constraints give the exact identity

\[
\deg_F(v)=s-9+(8-k)\mathbf1_{v=a}+c_v,
\qquad\sum_{v\in S}c_v=K.
\]

The [cut-two proof](degree-eight-cap20-cut2-agent57.md) and [cut-four/cut-six component-catalog proof](degree-eight-cap20-unbalanced-agent57.md) derive complete catalogs from this identity. A root-free eleven-shore has missing-graph degree excess K above degree two. Suppressing degree-two paths therefore leaves connected multigraph kernels with at most K branch vertices, with loops and parallel edges retained. Enumerating all kernels, all subdivisions consistent with simplicity, and all cycle components proves completeness. A rooted eleven-shore is handled by deleting the root and coloring its missing neighbors; the resulting nonnegative defect budget is at most K. Tree attachment and edge addition generate all its required connected components, and all admissible colorings and component multisets are retained.

Every simple bipartite crossing matrix with the prescribed row and column sums is generated. For cut size six, the checker retains one representative for each orbit under **explicitly verified automorphisms of the nine-shore**. Each discarded crossing matrix is an actual image of a retained matrix, fixing the root whenever it lies in that shore. This is a proved relabeling reduction, not a conjectural graph-canonicalization assumption.

| Cut K | Connected representatives scored | Connected raw assemblies covered | Certificate |
| --- | ---: | ---: | --- |
| 2 | 1,193 | 1,193 | Exact residual bounds, with two rational Jcross fallbacks |
| 4 | 238,525 | 238,525 | Exact integer residual upper bounds |
| 6 | 9,287,640 | 54,382,775 | Exact automorphism quotient and integer residual upper bounds |

One disconnected raw assembly is excluded in each of these three branches. The final [machine-readable census](cap20-agent57-census.json) records every completed root-degree/root-shore branch, the exclusion counts, strict margins, and source hashes.

The two unbalanced cut-two graphs not settled by J0 have root degree four. Direct rational solutions of every original and modified Kirchhoff system give:

| Jcross | T(20,4)-Jcross |
| --- | --- |
| 486142935542417/149832637177080 | 6074034426847243/92147071863904200 |
| 8840851002465158/2723234911692295 | 1287000745125823459/20097473648289137100 |

Every denominator is positive and both differences are strictly positive. Their complete edge lists are included in the census. The fallback directly uses target-star conductance 6/7 and checks each rational solution against its original equations; it does not rely on treating J0 as an upper bound smaller than the threshold.

## 3. Balanced low cuts when no nine-shore is low

The [balanced proof](degree-eight-cap20-balanced-agent57.md) establishes that the balanced low cut is unique. If two distinct root-free ten-shores A,B were low, their nonempty differences would both have boundary at least eight. The exact cut identity

\[
d(A)+d(B)=d(A\setminus B)+d(B\setminus A)
+2e(A\cap B,V\setminus(A\cup B))
\]

would contradict d(A)+d(B)<=12.

If b_v denotes a vertex's crossing degree on this unique K-cut, deleting v from its ten-shore leaves a nine-shore. Therefore

\[
b_v\le K/2\quad(v\ne a),\qquad
b_a\le (K+k-8)/2.
\]

The internal missing graph has only the crossing ports and the root at degrees greater than one. Exhaustively generating the induced graph on these distinguished vertices, then attaching the forced leaves and pairing the remaining degree-one vertices, gives the complete colored-port classification. All compatible simple crossing matrices are retained. The classification and degree constraints are proved before the score replay.

| Cut K | k=2 | k=4 | k=6 | Total |
| --- | ---: | ---: | ---: | ---: |
| 2 | 0 | 0 | 12 | 12 |
| 4 | 0 | 5,478 | 11,150 | 16,628 |
| 6 | 363,413 | 1,906,357 | 3,864,473 | 6,134,243 |
| Total | 363,413 | 1,911,835 | 3,875,635 | 6,150,883 |

All comparisons pass. As an additional overlapping result, the separate unrestricted balanced cut-two checker handles 109 connected representatives without the no-nine-shore hypothesis. Combined with the unbalanced cut-two result, it settles every genuine order-twenty cap with a nontrivial two-edge cut. Those extra 109 cases are not added to the principal case-split total.

## 4. Why the score certificates are exact

For a connected cap, let L be the 19-by-19 root-grounded integer Laplacian and put Q=2^26. NumPy supplies a proposed rounded matrix A approximating QL^-1. Acceptance uses only integer arithmetic after this proposal. With R=LA-QI and epsilon=19^2 max|R|, the grounded Green bound 0<=L^-1_ij<=19 gives

\[
|(QL^{-1})_{ij}-A_{ij}|\le\epsilon.
\]

Each target-entry current numerator is bounded by the appropriate difference of proposed entries plus 2epsilon. Their squared sum is accepted only if it is at most floor((numerator(T) Q^2-1)/denominator(T)), which implies a strict upper bound J0<T. The source checks the degree sequence, connectedness, bounds on the proposed entries, and all integer-overflow bounds. In particular |A_ij|<=20Q, every grounded row has absolute sum at most sixteen, each padded current numerator is at most 2Q, and 400(2Q)^2<2^63. Thus neither floating tolerances nor unchecked machine overflow decides any score comparison.

The baseline implication Jcross<=J0 follows from the target-star transfer-current contraction proved in the [order-nineteen manuscript](degree-eight-cap19-agent57.md). The KKW spanning-tree identity and the analytic high-cut branch are recorded there and in the high-cut companion. The two exceptional cut-two scores instead use direct Fraction arithmetic as described above.

The principal finite branches score **15,678,241 connected representatives**, covering **60,773,376 connected generated assemblies** before the cut-six orbit reduction. These are counts of generated presentations; they can overlap as unrooted or rooted graphs. A numerical count is not the completeness argument: completeness comes from the shore bounds, missing-degree identities, component generation, and exact gluing reduction.

## 5. Reproduction and formal scope

The [portable source package](../sims/cap20_agent57/README.md) contains the generators, residual checkers, and exact fallback solver. The [census](cap20-agent57-census.json) preserves completed outputs and source hashes. The analytic program [nb_cap_highcut20to22_agent57.py](../sims/nb_cap_highcut20to22_agent57.py) uses only the Python standard library and checks its nine scalar profiles and six exceptional order-twenty-two networks with exact rational arithmetic.

[NBCapHighcut20to22Agent57.lean](../sims/NBCapHighcut20to22Agent57.lean) supplies six named scalar theorem blocks. Compilation, kernel replay, and allowed-axiom audit passed at its exact source blob. The separate order-nineteen and seventeen-essential-cut Lean certificates cover their stated arithmetic. See the [validation record](cap-agent57-validation.md) for precise revisions and run links. The graph generators, their completeness proofs, the electrical identities, and the full cap theorem are not claimed to be formalized in Lean.

## 6. Consequence for the active research frontier

The unrestricted genuine-cap obligation now begins at order twenty-one. The high-cut cases through order twenty-two are proved. At every remaining order, the [root-neighbor leaf refinement](degree-eight-root-neighbor-cuts-agent57.md) handles caps with no smaller essential cut and at most **29, 19, or 18 essential eight-edge cut partitions**, for root degrees **2, 4, or 6**, respectively. It improves the leaf probability at the k ordinary neighbors of the low-degree root and adds seventy-four exact scalar profiles and three analytic tails. The [uniform seventeen-cut theorem](degree-eight-seventeen-cuts-agent57.md) and [earlier degree-specific corollary](degree-eight-degree-specific-cuts-agent57.md) supply the inherited reductions.

The [variable-cut theorem](degree-eight-linear-cut-density-agent57.md) additionally handles an unbounded cut count C. Its exact sufficient condition is

    527270430083104357300673 (n-1)
      > 422884615169198028083328 C + d_k,

where d_2=16535785626123508269000000, d_4=11548805001444531198000000, and d_6=17372962906313301882000000. In particular C<=n-1 suffices from orders 160, 112, and 168 for k=2,4,6. C counts all unordered essential eight-edge cut partitions, not just fundamental cuts in one tree. The theorem does not claim that every cap has C<=n-1.

Thus any remaining genuine-cap counterexample has an essential cut of size two, four or six, or has order at least twenty-three, exceeds the corresponding degree-specific cut allowance, and fails the displayed affine sufficient condition. This is a more precise residual description than merely leaving all larger caps open.

The [recursive packing obstruction](degree-eight-cut-packing-obstruction-agent57.md) proves that a proposed uniform deterministic bound q8<=(n-1)/3+O(1) cannot finish the argument: actual simple genuine caps can have simultaneous fundamental eight-cuts with density tending to 6/13. The useful next targets are the unresolved low-cut compositions at orders at least twenty-one and expected weighted-cut estimates for caps outside the affine criterion. Arbitrary mixed-degree metric blocks and the full fixed-D Kemeny extremum remain outside the conclusions proved here.
