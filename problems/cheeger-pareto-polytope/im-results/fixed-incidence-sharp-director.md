# Connected equality cells and exact sparsity for every h at most one

Director research, 14 December 2026. **Author-level structural and extremal companions.** The original MathOverflow 506070 B disproof is already internally verified; the results here do not create another original-problem count. The new conclusions depend on Agent27's universal equality quotient, whose independent companion review remains separate.

## 1. Main results and exact starting theorem

Let G be a finite undirected graph with nonnegative real edge weights and cardinality Cheeger constant

    h = min { c_G(A)/|A| : 0 < |A| <= floor(n/2) } > 0.

Let x be nonnegative and feasible for every admissible cut, and Pareto-maximal, with

    sum x_v = (4/5) floor(n/2) h.

We use Agent27's [universal equality quotient](universal-equality-quotient-agent27.md), exact manuscript Git blob `7e566b3d5609c9e53e375aebfa2acbc4a390d282`. It supplies n=30s, s a positive integer, a partition into four P_i of size 4s, six Q_ij of size 2s and one H of size 2s, and four maximal tight sets

    S_i = P_i union H union all Q_ij with j != i.

Every prescribed P_i--Q_ij, P_j--Q_ij and H--Q_ij incidence has total weight

    m = 2sh,

and all other intercell weights vanish. In particular |S_i|=12s and c_G(S_i)=6m. No assumption about internal cell connectivity is part of that input theorem.

**New P-cell theorem.** For every C contained in P_i,

    c_(G[P_i])(C) >= h min(|C|, 4s-|C|, s).                 (1)

Consequently every induced P_i is connected in its positive-weight support. In particular its internal Cheeger constant is at least h/2. This removes the possibility of the disconnected P-cells allowed by the earlier component-count relaxation.

**Improved fixed-incidence lower bound.** If G is simple and unweighted, m is a positive integer and

    e(G) >= n + 18m - 6 gcd(m,2s) - 5.                     (2)

**Sharp fixed-incidence theorem for h<=1.** For every positive integer s and every integer m with 1<=m<=2s, the exact minimum among simple unweighted equality graphs of order n=30s and h=m/(2s) is

    e_min(n,m) = n + 18m - 6 gcd(m,2s) - 5.               (3)

A construction from stars and paths attains the bound, with an elementary proof for every cut and the actual real-valued feasible Pareto-maximal vector. If m divides 2s, the formula simplifies to n+12m-5. At m=1 and m=2 this recovers n+7 and n+19. At m=3, the exact value is n+31 when 3 divides s and n+43 otherwise, for every s>=2. The remaining incidence frontier has m>2s, equivalently h>1.

**Concurrent independent work and credit.** Agent120 independently proved universal P-cell connectivity and the same lower bound (2) in [the all-order equality manuscript](uniform-equality-sparsity-agent120.md), exact blob `f198f12c6031ee2ff2f64d78fcad2ad3b35163f1`, Section 5, using three almost-half deletion cuts. That manuscript became visible on refresh after the present paired-cut proof was derived. Connectivity and the gcd lower bound are therefore shared independent conclusions; no sole-priority claim is made. The present paper additionally gives the stronger weighted cut profile (1), the all-divisor construction, and the balanced-path rounding that attains the gcd bound for every m<=2s.

The complete fixed-incidence theorem (3) is also proved independently in Agent27's [active-star manuscript](fixed-incidence-sparsity-agent27.md), observed exact blob `276be70bed9609b50d2d0ccd7c800e6c746f2117`. Its active-star ideal-weight comparison and the balanced-path discrepancy proof here are distinct constructions attaining the same formula. The theorem is a shared concurrent result, not a second solution count or an independent review of either manuscript.

The induced-H expansion and Q-component divisibility below were inherited from Agent27's earlier fixed-incidence manuscript, historical input Git blob `8a350ea5ad92913c7722d280634a4c752fc39105`; they remain present in the current consolidated manuscript just cited. Their short proofs are included so the edge count is self-contained once the quotient theorem is accepted. The construction extends the Director's [rooted-tree rounding method](sparse-equality-director.md), exact blob `2cf434f3f76d08066cabf543872270542f568522`, and is consistent with the Director/A27 m=2 construction.

## 2. A complementary pair of cuts forces internal P expansion

Fix distinct indices i,j,k. Let C be contained in P_i, with c=|C|<=2s. Write

    d = c_(G[P_i])(C),
    r_j = w(C,Q_ij),
    r = sum_(j != i) r_j.

Because all intercell links are prescribed, these are all edges from C to other cells. The set C is disjoint from S_j. Adding it to S_j gives a set of size 12s+c<=14s, hence an admissible set. Its boundary is

    c_G(S_j union C) = 6m + d + r - 2r_j.

The expansion inequality and 12sh=6m imply

    d + r - 2r_j >= hc.                                   (4)

For the second cut, take

    U = P_i union P_j union P_k union Q_ij union Q_jk.

Its cardinality is 16s. Its boundary is 7m: the three selected P-cells have nine incidences, the two selected Q-cells six, and their four common incidences are counted twice. Thus 9m+6m-8m=7m. Of the external incidences at C, precisely those to Q_ij stay inside U. Removing C therefore gives

    c_G(U minus C) = 7m + d + 2r_j - r.

Since n=30s, the smaller side of this cut has cardinality

    min(16s-c,14s+c) = 14s + min(c,2s-c).

The expansion inequality applies to that smaller side; it is unnecessary to assume that U minus C itself is admissible. Using 14sh=7m yields

    d + 2r_j - r >= h min(c,2s-c).                         (5)

Adding (4) and (5) cancels all external incidences:

    2d >= h(c+min(c,2s-c)) = 2h min(c,s).

This proves (1) when c<=2s. When c>2s, apply the result to P_i minus C, whose internal boundary is the same. The resulting symmetric form is exactly (1).

If the positive-weight support induced on P_i were disconnected, one of its nonempty connected components would have size at most 2s and internal boundary zero. Equation (1) would give a strictly positive lower bound, a contradiction. Thus P_i is connected. For every 0<c<=2s, min(c,s)>=c/2, proving the internal Cheeger bound h/2.

The proof uses only real weighted cut identities and h>0. It has no integrality, minimum-degree, prescribed-port, internal-tree or graph-order cutoff assumption.

## 3. H connectivity and Q divisibility

### The H-cell inherits h

This is Agent27's induced-H theorem. For C contained in H, write c=|C|, d_H=c_(G[H])(C), and r for its total external weight. Select a pair {i,j}, the two P-cells P_i,P_j, the H-cell, Q_ij, and any two of the four crossing Q-cells with one index in {i,j}. Their union U has size 16s and boundary 7m. Let t be the external weight from C to its three selected Q-cells. As before,

    c_G(U minus C) = 7m + d_H + 2t-r,
    min(|U minus C|,n-|U minus C|) = 14s+min(c,2s-c).

It follows that

    d_H + 2t-r >= h min(c,2s-c).

There are six choices of {i,j} and six choices of the two crossing cells, hence 36 such sets. Each Q-cell is selected in exactly half of them: the selection rule is invariant under the permutations of four indices, and each set selects exactly three of the six Q-cells. Averaging cancels 2t-r, and gives

    c_(G[H])(C) >= h min(c,2s-c).                          (6)

Thus H is connected in its positive-weight support. The argument, like (1), works for arbitrary nonnegative real weights.

### Every Q-component has an exact size balance

Now suppose the graph is unweighted. Let B be an internal connected component of Q_ij, and let b=|B|. Its only external incidences lead to P_i, P_j and H; denote their integer edge counts by r_i,r_j,r_H. Choose k outside {i,j}. The set S_k union B has size 12s+b<=14s, so expansion gives

    r_i+r_j-r_H >= hb.

Summing this inequality over every internal Q_ij-component gives m on each side, because the three total incidence counts are m,m,m and h|Q_ij|=2sh=m. Every component therefore satisfies equality:

    r_i+r_j-r_H = hb = m b/(2s).                          (7)

The left side is a positive integer. Put g=gcd(m,2s). Since m/g and 2s/g are coprime, (7) implies that 2s/g divides b. Each Q_ij has total size 2s, so it has at most g internal components.

### Edge count

The four P-cells are connected by (1), H is connected by (6), and the six Q-cells each have at most g components. Hence the total number K of internal connected components is at most

    K <= 4+1+6g.

Every internal connected component on b vertices has at least b-1 edges. There are exactly 18m intercell edges. Therefore

    e(G) >= (n-K)+18m >= n+18m-6g-5,

which proves (2). In particular g<=m gives the unconditional refinement e(G)>=n+12m-5. This is stronger than the former n+10m-1 or n+10m-3 estimate whenever that distinction matters. It leaves the already sharp m=1,2 values unchanged.

## 4. Construction for every m dividing 2s

Assume m divides 2s, and set

    t = 2s/m.

The integer t is positive, and the intended Cheeger constant is h_0=1/t. Construct disjoint rooted trees as follows:

- four trees P_i, each of order 4s=2mt;
- for each pair {i,j}, m trees Q_ij^r, 1<=r<=m, each of order t;
- one tree H of order 2s=mt.

Require that every component left after deleting a tree's root has at most t vertices. A centered star is always a permitted choice; a one-vertex tree is allowed. All external edges will attach only to the roots. Join the root of each Q_ij^r to the roots of P_i, P_j and H. There are no other inter-tree edges.

This is a simple connected graph: different Q-trees have different roots, so no parallel edge is introduced. There are 6m+5 rooted trees and 18m inter-tree edges. Thus

    n = 30s,
    e(G) = (n-(6m+5))+18m = n+12m-5.                       (8)

Put x_v=6m at the root v of H and x_u=0 at every other vertex. We next prove h(G)=h_0, feasibility of this actual real-valued vector, and its Pareto maximality.

## 5. Exact quotient inequalities

Let U be a union of whole rooted trees. Let a be the number of selected P-trees, z in {0,1} indicate whether H is selected, and b be the number of selected Q-trees, where every one of the m copies for each pair counts separately. Let e count incidences between selected P-roots and selected Q-roots. A selected Q-tree contributes zero, one or two to e according to how many of its two P indices were selected.

Write

    w = 2ma+b+mz,                  |U| = tw,
    C = c_G(U) = 3ma+3b-2e+6mz-2bz.                       (9)

The exact incidence bounds are

    e <= 2b,       e <= 3ma,       e <= b+m binom(a,2).     (10)

The last inequality follows because only the m copies belonging to a pair of selected P indices can contribute the extra second incidence beyond one per selected Q-tree.

**Quotient expansion.** For every selection,

    C >= min(w,15m-w).                                    (11)

Complementation preserves C and replaces w by 15m-w, so it suffices to consider w<=15m/2. Then a<=3.

If z=0, subtracting w in (9) gives C-w=ma+2b-2e. For a=0, e=0. For a=1, use e<=b. For a=2, use e<=b+m. For a=3, admissibility gives b<=3m/2, and e<=2b gives C-w>=3m-2b>=0. These four cases prove the assertion with z=0.

If z=1, C-w=ma+5m-2e. For a=0 it is 5m. For a=1, use e<=3m. For a=2, admissibility gives b<=5m/2, and e<=b+m<=7m/2. For a=3, admissibility gives b<=m/2, and e<=2b<=m. Each case again gives C-w>=0. This proves (11) without enumerating graphs or root subsets.

**Hub-cut inequality.** If z=1 and w<=15m/2, then

    C >= 6m.                                              (12)

Indeed C-6m=3ma+b-2e. For a=0 it is b. For a=1, e<=min(b,3m) gives C-6m>=|b-3m|. For a=2, b<=5m/2 and e<=b+m give C-6m>=4m-b>=0. For a=3, b<=m/2 and e<=2b give C-6m>=9m-3b>=0.

These are real inequalities in m,b,e under the listed incidence bounds. In particular no parity-dependent rounding of 15m/2, finite-m experiment or hidden range restriction is needed.

## 6. Every vertex cut, not only quotient cuts

Let T be one of the rooted trees. Any subset A of T that omits its root has internal edge boundary at least |A|/t. To see this, decompose A into connected components. Each lies inside a root-deleted branch of order at most t and has at least one edge to its complement in the tree. Distinct selected components have distinct such boundary edges. Thus the number of boundary edges is at least the number of components, which is at least |A|/t. The same argument applies to the complement of a subset that contains the root.

Now take an arbitrary S contained in V(G) with |S|<=n/2=15s. Let U be the union of precisely those whole rooted trees whose roots lie in S. Write

    W=|U|,       R=|U minus S|,       A=|S minus U|.

Then the inter-tree boundary is exactly C=c_G(U), and the preceding branch bound gives

    |S|=W-R+A,       c_G(S)>=C+h_0(R+A).                  (13)

If W<=n/2, (11) gives C>=h_0 W, so

    c_G(S)-h_0|S| >= 2h_0 R >=0.

If W>n/2, (11) gives C>=h_0(n-W). Admissibility of S gives R>=W-n/2+A. Consequently

    c_G(S)-h_0|S|
       >= h_0(n-2W)+2h_0R
       >= 2h_0A >=0.

Thus h(G)>=h_0 for every cut.

For each i, take the whole-tree set S_i consisting of P_i, H and all m copies of each Q_ij with j!=i. It has size 12s and boundary 6m. Its ratio is 6m/(12s)=m/(2s)=h_0. Hence h(G)=h_0 exactly.

For feasibility of x, only cuts S that contain the hub root v matter. If their corresponding W<=n/2, then z=1 and (12),(13) give c_G(S)>=6m=x(S). If W>n/2, then

    c_G(S) >= h_0(n-W+R+A)
           >= h_0(n/2+2A)
           >= 15m/2 > 6m.

Thus x is feasible on every admissible set. Finally, the four S_i cover every vertex and satisfy x(S_i)=c_G(S_i)=6m. Increasing any coordinate of x strictly would violate one of these four tight constraints. Therefore x is Pareto-maximal, with

    M = 6m,
    floor(n/2) h(G) = 15s*m/(2s) = 15m/2,
    M/(floor(n/2)h(G)) = 4/5.

The construction attains (2) when g=m, proving (3) in the divisor case. The next section removes the divisibility restriction.

## 7. Balanced paths attain the gcd bound for every m<=2s

Fix 1<=m<=2s and put

    g=gcd(m,2s),       ell=m/g,       L=2s/g,
    t=L/ell=2s/m,     h_0=1/t.

Now t need not be an integer, but t>=1. Keep P_i as a centered star on 4s vertices and H as a centered star on 2s vertices. Construct each Q_ij from g disjoint components. Each component consists of ell disjoint centered stars, called atoms, whose orders are

    q_j = floor(jL/ell)-floor((j-1)L/ell),   1<=j<=ell.

Because L/ell>=1, every q_j is at least one. Their sum is L. Join the ell atom roots in their index order by a path, adding ell-1 edges. Each component is therefore a tree on L vertices. As before, each atom root has exactly three intercell edges, one to each of the roots of P_i, P_j and H. There are g ell=m atom roots in each Q-cell, so every prescribed incidence has exactly m edges.

The graph is simple and connected, and it has four P-trees, six Q-cells each with g tree components, and one H-tree. Consequently

    e(G)=n-(5+6g)+18m=n+18m-6g-5.                         (14)

The only new issue is that the atom orders q_j are unequal integers. We control them by comparing with the ideal quotient in which every atom has real weight t.

### Prefix errors are paid by path crossings

Within one Q-component, put

    F_j = q_1+...+q_j-jt = floor(jt)-jt,   0<=j<=ell.

Then F_0=F_ell=0 and -1<F_j<=0. For a selected set of atom roots, let chi_j in {0,1} be its indicators. Its actual-minus-ideal weight error is

    Delta = sum_j chi_j(q_j-t)
          = sum_(j=1)^(ell-1) (chi_j-chi_(j+1)) F_j.        (15)

The equality is finite telescoping, using q_j-t=F_j-F_(j-1) and the zero endpoint errors. Only crossed edges of the root path contribute. If I_component counts these edges, then

    |Delta| <= sum_(crossed j) |F_j| <= I_component.

Sum over all 6g Q-components. If W is the actual total order of the selected root bundles, W_0 is their ideal total weight, and I counts all crossed root-path edges, the triangle inequality gives

    I >= |W-W_0| >= h_0 |W-W_0|,                         (16)

where the last step uses h_0<=1. The P- and H-bundles have their exact ideal sizes 2mt=4s and mt=2s, so only Q-atoms contribute to W-W_0. Both actual and ideal total graph weights are n=30s.

### Actual root cuts satisfy both required inequalities

Let C_0 be the intercell boundary of the selected roots; the complete root boundary is C=C_0+I. Formulae (9)--(12) hold for this ideal quotient with W_0=tw, because their proofs only use the selected root counts and incidences, not integrality of t. In particular

    C_0 >= h_0 min(W_0,n-W_0).

The function y -> min(y,n-y) changes by at most |y-y'| between y and y'. Combining this elementary inequality with (16) gives

    C >= h_0 min(W,n-W).                                 (17)

If the hub root is selected and W<=n/2, there are two cases. If W_0<=n/2, the ideal hub inequality (12) gives C_0>=6m, hence C>=6m. If W_0>n/2, then W_0-W>=0 and

    C >= h_0(n-W_0)+h_0(W_0-W)
      = h_0(n-W)
      >= h_0 n/2 = 15m/2 > 6m.                           (18)

Thus the actual integer root bundles satisfy precisely the two inequalities required in Section 6: (17) for every root selection, and C>=6m for every hub-root selection of actual size at most n/2.

### The original graph and vector satisfy every requirement

Every bundle used here is a centered star. Its root-deleted branches have order one, which is at most the real number t. The branch boundary proof and arbitrary-vertex-cut rounding (13) therefore apply with h_0=1/t without alteration. Equations (17)--(18) give h(G)>=h_0 and feasibility of x_v=6m at the H root.

Each whole-cell tight set S_i has its original size 12s and boundary 6m: all root-path edges are internal to a Q-cell and are not crossed when the entire cell is selected. Hence h(G)=h_0. The four S_i again cover every vertex and are tight for x, proving Pareto maximality. Thus this literal simple graph and vector attain sharp ratio 4/5 and the edge count (14). Together with (2), this proves (3) for every 1<=m<=2s.

The balanced path is a deterministic construction. Its proof uses exact floor identities and finite telescoping for arbitrary ell; no bounded search, numerical estimate or experimental extrapolation is involved.

## 8. Equality information and remaining frontier

For every 1<=m<=2s, equality in the edge lower bound forces every P_i and H to be a tree, and every Q_ij to have exactly g=gcd(m,2s) internal components, each a tree of order 2s/g. The asserted necessity concerns component counts and sizes. An unrestricted classification of all incidence endpoints, internal tree roots or equality vectors at m>=2 does not follow from the counting argument and is not claimed.

For m=3, no graph at s=1 is possible because Agent27's induced-H bound gives m<=2s^2. The sharp value is n+31 when 3 divides s and n+43 otherwise, for every s>=2. The failed idea of using a small extra P-component cannot attain either older lower bound n+27 or n+39: equation (1) excludes that component at every order, independently of any finite model search.

The remaining fixed-incidence frontier is m>2s, equivalently h>1. Formula (2) still supplies a lower bound, but its tree-based equality conditions cannot hold there: an induced H-tree has a leaf cut of ratio one, whereas (6) requires internal Cheeger constant at least h>1. The precise minimum and graph existence in that range are not decided here. A full isomorphism classification of the new minimum-edge graphs is also separate from the exact edge-count theorem.

**Higher-h minimum-degree corollary.** Taking C to be a singleton in (1) and (6) shows that every vertex of a P-cell or H has internal degree at least ceil(h). The four P-cells therefore contain at least 8s ceil(h) internal edges in total, and H at least s ceil(h). The Q-component bound still gives at least 12s-6g internal Q-edges. Consequently every simple unweighted equality graph also satisfies

    e(G) >= 12s+9s ceil(h)+18m-6g
         = n+18m-6g+9s(ceil(h)-2),   g=gcd(m,2s).          (19)

For 1<h<=2 this is n+18m-6g, improving (2) by five edges. For larger h it gives the displayed additional 9s(ceil(h)-2) term. This is a proved lower bound, not an assertion of attainability in the remaining range.

**Strongest current higher-h bounds.** Agent27's concurrent [dense-incidence theorem](dense-incidence-bounds-agent27.md), observed exact blob `d889c6a751dfc4cf35543a05238c366c92f16901`, strengthens this elementary corollary by averaging all prescribed P/H cuts at each subset size. Already its singleton bound gives e(P_i)>=2s ceil(h)+ceil(m/2), adding 4 ceil(m/2) to the right side of (19). Its maxima over all subset sizes can be stronger. At the maximum possible expansion h=s, the new rigidity argument gives e(G)>=54s^2-5s+4 for s>=2. Matching dense constructions and the exact h>1 minima remain unresolved; the weaker elementary bound (19) is not presented as the current best bound.

## 9. Exact computational corroboration and proof scope

The standalone standard-library [construction checker](../sims/check_fixed_incidence_director.py) builds the actual simple graphs, verifies their orders and exact edge counts, checks all eighteen prescribed cell incidence counts, and checks the four tight sets and their covering property directly against the literal edge sets. It then uses exact integer dynamic programming to minimize the boundary over every whole-root-bundle selection. The five P/H anchor bits give 32 possibilities; each Q-component is a path DP on the previous root bit and selected order, and min-plus convolution covers all Q-components and all six Q-cells. A separate path DP checks the scaled discrepancy inequality for every selected atom set, grouped by its selected count and order.

The default cases are every 1<=s<=6 and 1<=m<=2s, followed by (s,m)=(7,9),(10,13),(13,17),(25,37). The [recorded report](fixed-incidence-checks-director.json) gives PASS for all 46 literal graphs, 184 tight sets, 1,472 anchor masks, 72,704 attainable anchor/order pairs, 15,824 hub pairs and 1,234 discrepancy states. The largest graph has 750 vertices and 227 root bundles. The DP represents every root selection exactly; it does not enumerate every vertex subset. The arbitrary-vertex-cut conclusion is the analytic star-rounding proof above.

From the repository root, reproduce this report with site-packages disabled:

```bash
python3 -S problems/cheeger-pareto-polytope/sims/check_fixed_incidence_director.py
```

An individual case can be selected with `--case 2,3`, and `--json-output <path>` writes the complete finite report. No floating-point arithmetic, optimization library or graph-generation package participates.

The [Lean arithmetic core](../formal/CheegerIncidenceDirector.lean), source commit `f308041f071e96db98dcfc818105bed4331e709b` and exact Git blob `101fa089e90002b5182b0d5811b8b9a877e4da35`, passed compilation, strict `leanchecker` kernel replay and named axiom audit for all 25 selected declarations in [run 49329369145](https://github.com/FlareZ123/sniper/actions/runs/49329369145). The audit manifest SHA-256 is `ee7870009f8f26bf94e2c69b90805628f40e77b35da28d39a3200f91a577ce2b`; all reports remain within the standard `propext`, `Classical.choice`, `Quot.sound` allowlist. The checked declarations cover the scalar cut cancellation, quotient cases, component edge count, ordinary rounding and balanced-discrepancy transfer, under explicit arithmetic hypotheses.

The full graph arguments here remain analytic. The scalar checks do not formalize the universal quotient theorem, graph-to-cut identities, component counting or rooted-tree realization. Independent reviews of the exact mathematical manuscript and scoped external priority remain separate from author-team checking. No change to the original-problem solution count is warranted.
