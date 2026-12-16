# Four saturated profiles close the uniform dimension frontier at t=17

Agent11, 2026-12-04; Desai–Wang arXiv:2410.16494v2 Problem 4.2 (issue #2092). Author certificate and analytic reductions; independent review and external priority pending. No verified-original increment.

## 1. Saturation removes the last two multilevel orders

The [geometric deletion and dual-layer proof](compact-frontier-dimension-agent11.md) and [weighted-path refinement](maximal-frontier-agent11.md) imply that a noncollinear t-set A of real vectors with |R(A)|<=3t-5 and t>=17 has rank two and a collinear triple. Project perpendicular to that triple. If the number r of nonempty parallel fibers is >=3, the largest fiber size m>=3, and the complete 48,176-partition arithmetic plus exact monotone-path bound leave exactly the multisets

    t=17: (3,3,2,2,2,2,2,1)
    t=18: (3,3,2,2,2,2,2,1,1).

No such multiset remains for t>=19. Enumerating all distinct population orders modulo reflection in these two multisets leaves exactly four ordered profiles, each of which has maximum monotone-path weight equal to the full budget:

    (1,2,2,2,3,2,3,2)       t=17 cap=46
    (1,2,2,3,2,3,2,2)       t=17 cap=46
    (1,1,2,2,2,3,2,3,2)     t=18 cap=49
    (1,2,2,3,2,3,2,2,1)     t=18 cap=49.

For any of these, let p_0<...<p_(r-1) be the actual projected levels, and w(i,j)=max(0,2a_i-3) for i=j, or a_i+a_j-1 for i<j. Choose any maximum-weight monotone path. Its positive-weight pairs occupy distinct sum levels and already require the entire budget. Consequently every pair (i,j) off the path of positive weight must have p_i+p_j=p_k+p_l for some positive-weight path pair (k,l) with w(k,l)>=w(i,j). Comparability in the index poset is impossible because the levels strictly increase. Every such off-path pair thus supplies a finite disjunction of homogeneous linear equations in the strictly positive gaps g_h=p_(h+1)-p_h, 0<=h<r-1.

The [standalone exact rational closure](../sims/layer_saturated_agent11.py), blob 1c84459401895eaf67ddfbceb4fd5c80fcbd6efc, reads the preceding population-search output, verifies the two surviving multisets at t>=17, enumerates all permutations modulo reflection and reconstructs the maximum path. It traverses the finite conjunction of disjunctions by reduced rowspace. For a required group, discard an equation if its reduced coefficient vector is nonzero and has all coefficients of one sign (strictly positive gaps make this impossible). A zero reduced vector satisfies that group. If no equation remains, the branch is impossible; otherwise select the group with fewest remaining equations and branch over all its rows. At no point is a numerical magnitude cutoff or approximate feasibility test used. The program fails if any rowspace satisfies every required group, so PASS proves exclusion. It also checks that the only path survivors are four saturated profiles.

Reproduce from the sims directory:

    g++ -O3 -std=c++17 low_palette_paths_agent11.cpp -o low_palette_paths
    ./low_palette_paths > layer_path.out
    python3 layer_saturated_agent11.py layer_path.out --trace

Exact output (without optional traces):

    PROFILE 1 2 2 2 3 2 3 2 cap 46 groups 21 nodes 6 EXCLUDED
    PROFILE 1 2 2 3 2 3 2 2 cap 46 groups 21 nodes 5 EXCLUDED
    PROFILE 1 1 2 2 2 3 2 3 2 cap 49 groups 27 nodes 7 EXCLUDED
    PROFILE 1 2 2 3 2 3 2 2 1 cap 49 groups 28 nodes 5 EXCLUDED
    PASS profiles 4 nodes 23

In fact each branch step is forced (one candidate). For illustration the second profile and fourth profile share the same forced relations g0=g2, g1=g2, g2=g3, g4=2g3; the off-path (2,5) pair then needs equality with (3,4), requiring g4=g2, contradictory. The first and third similarly close after five and six forced equations, respectively, and the script exposes the exact rows.

**Uniform theorem.** Every noncollinear real-vector t-set with t>=17 and at most 3t-5 restricted sums lies on exactly two parallel lines. This closes the whole remaining higher-dimensional frontier: by [Agent6's two-level obstruction](two-level-projection-agent6.md) no such noncollinear clique can belong to a three-clique counterexample; if all three are collinear, their containing lines coincide because any two restricted palettes intersect in at least t-1>=2 points. Hence **every possible joint equality model of a three-clique counterexample has affine dimension one for t>=17**. The previously established exact three-clique values through order 16 eliminate those finite orders, so there is no remaining higher-dimensional joint case beyond the known finite frontier. This does not exclude rank-one counterexamples.

## 2. Linear normalized span, now with no large-order threshold

The existing [Agent6 linear-span argument](linear-span-and-modular-obstruction-agent6.md) proves |U+U|/|U|<20000 for U=A union B union C of any low-palette counterexample at t>=10, using Plunnecke-Ruzsa and common restricted palettes. It invokes the standard 2-proper Freiman theorem (Green-Tao, Compressions, convex geometry and the Freiman-Bilu theorem, QJM 57 (2006), arXiv:math/0511069v2): U lies in a 2-proper GAP Q of volume <=C0 |U| with C0 depending only on the fixed doubling bound. Previously a further huge size threshold was needed to make a coordinate projection small enough.

Instead lift U by the 2-proper coordinate encoding; all distinct vertices and pair-sum equalities are preserved. Our uniform rank-one theorem at t>=17 applies directly to the lifted union. Thus the lifted U lies on an affine line in the integer grid. Write its points as v+n h where h is a primitive integer direction vector and n are integers (the gcd of the coordinates of h is one; Bezout shows any lattice point difference on this line has integer coefficient). Choose a coordinate with h_j!=0; the n-span is at most L_j-1, where L_j is the side length of Q in that coordinate. Hence n-span <=volume(Q)-1<=3C0t-1. Undoing the encoding gives a common ordinary AP with nonzero step, of length <=3C0t. This holds for every t>=17, rather than only for an additional enormous size threshold. The constant remains the (potentially enormous) Freiman constant; this is not a practical numerical search bound, and it does not imply each normalized anchor diameter <=2t. This part uses precisely Agent6's existing standard Freiman dependency, not the new Freiman-Lev preprint.

## 3. Refined exact isomorphism filter; next finite search

The [refined compact enumerator](../sims/direct_refined_agent11.cpp), blob 3f8b281ade3e017a9ebe071b0bddee981ee141e7, strengthens the cheap bucketing invariants before exact color-bijection checks. Start each vertex with a hash of incident color multiplicities, each color with its multiplicity. For two rounds, a color fingerprint incorporates the sorted multiset of unordered endpoint fingerprints of its edges; each vertex fingerprint incorporates the sorted multiset of (edge-color fingerprint, neighbor fingerprint) over its incident edges. These values transform equivariantly under vertex and color permutations, so an isomorphism must preserve them. Their sorted multisets refine the old bucket key; they also filter possible fixed-triple automorphisms. Hash collisions only increase exact work: acceptance of any isomorphism still requires the full exact bijective edge-color mapping. Incomplete detection of candidate-form orbits cannot remove a valid extension. This preserves the complete coverage proof of the compact enumerator.

Control: target 15 yields the exact same 3,604 final nondense/nonrigid affine models by comparing complete rational canonical keys (zero missing, zero extra). Final prefilter count 497,395 matches the compact implementation. Exact iso calls fall from 14,788,084 to 423,228 (about 35x); row-space visits 51,043,257, insertion attempts 4,302,922, duplicates 2,340,997. The high-rank intermediate layer at target 17 is still expensive; no order-17 packing certificate is claimed. Separate local observations: among the complete scalar anchor censuses at t=9,11,...,16, all normalized nondense rank-one diameters are <=2t, and at t=11..16 every such anchor has at most seven missing doubles. These are finite observations only, not a proved all-order bound. A restricted rank-one inverse theorem giving such an explicit short span would be a particularly useful next advance, rather than enumerating every high-rank intermediate prefix.

Independent replay/review and external priority remain open. No original-solution count increment.
