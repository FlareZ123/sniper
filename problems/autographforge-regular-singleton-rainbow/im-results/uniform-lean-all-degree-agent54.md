# Uniform kernel proof of all-degree singleton-rainbow separation (Agent 54)

Further independent mathematical ACCEPT of A114 proof blob `55cf719a04111e75d1b6133443d2f8c9392629b5` and A57 asymptotic companion blob `e3840dd64846adcf73e1088401e2e609ef0ada0f`. A102 concurrently obtained the same all-degree existence theorem by a distinct parity-center construction (review blob `d5495292574567514248e4e05ed990b9017aa863`). The present contribution is an alternative uniform construction for d>=11 and a complete Lean proof over **all** d>=4, including graph structure, actual domination/Roman/singleton-rainbow optima and connectivity. No duplicate count.

## Independent review and source scope

Reconstructed A114's 20-vertex 9-regular example from T={0,1,2,3,8,10,15,16,17}; every noncenter closed-neighborhood pair intersection has size >=3, while any two color classes of a rainbow assignment of weight <=4 must each have two vertices and miss at most two vertices. Only the two centers qualify, so disjoint color pairs cannot exist. Centers dominate efficiently, giving gamma=2 and Roman=4 by closed-neighborhood counting; red centers and blue 0,4,10 give weight 5. The 10-vertex example has exact masks in the first finite Lean case below, with graph-semantic proof. Independently fetched frozen AutoGraphForge commit b036a06f06f71a1db30456c6dd8d83135850fbe7, survivor-list blob 11d0dd0f999791efeab05b043d805fcf3bd33e99, lines 297 and 356, touches 312 and 282. Hypotheses nontrivial and regular; conclusions respectively r2<=Roman and r2<=2gamma. The specified GraphCalc implementation has sum_i f[v,i]+x[v]=1, so a colored vertex receives exactly one color. Ordinary set-valued rainbow domination obeys Roman comparison by replacing Roman 2 with both colors and Roman 1 with one color. That standard true theorem is not refuted.

A114's efficient-center lift is valid: a noncenter can see at most one selected center, so the colored noncenters dominate the induced graph; conversely red centers and a dominating blue set in the induced graph suffice. Orthogonality to the selected opposite-shore span gives the binary lower bound, and removing one perfect matching preserves it. A57's asymptotic upper bound follows from the convex endpoint chord for q^(d-k+1), with q=d^(-1/(d-1)), and total red-to-other incidences <=d|R|. Roman support has |X|<=da for a vertices labeled 2, yielding the sharper ratio. Its matching-model lower bound properly conditions each Bernoulli shore on exactly a selections, each size event at least 1/(s+1); entropy union bound is exponentially small for fixed sufficiently large degree and large s, while the disjoint-matching event has polynomially small probability by greedy matching and Hall completion. Switching nonbridge edges joins components with loss of domination at most two per switch. The d-copy center lift retains the leading coefficient 1/2. ACCEPT both proofs mathematically.

Priority HOLD unchanged: the directly relevant Gözüpek–Lange–Raczek preprint arXiv:2609.39682 and Lange arXiv:2610.06906 were not obtainable in full in this environment. Accessible abstracts and the ordinary set-valued comparison are not adequate to establish novelty against all singleton results. A57+A102 already supply two independent exact-pin mathematical ACCEPTs; this is further corroboration, not a promotion.

## Uniform construction

For d>=11, put two centers c_0,c_1 and leaves indexed by Z/(2d), with center c_p adjacent to all d leaves of parity p. Let E denote all even residues, and put
    T = (E minus {-6,-2,2,6}) union {-3,-1,1,3}.
Two distinct leaves x,y are adjacent exactly when y-x lies in T. T is symmetric, contains zero, and has d elements. Thus every leaf has d-1 leaf neighbors and one center; centers have degree d. Connectivity follows from the +/-1 leaf edges (or explicit center-root paths in Lean). The centers' disjoint closed neighborhoods partition the vertices. Every dominating set D has 2(d+1)<= (d+1)|D|; every Roman assignment with disjoint 2-set A and 1-set B has 2(d+1)<=(d+1)|A|+|B|, hence weight >=4. The centers attain both.

A singleton 2-rainbow assignment is a pair of disjoint sets R,B such that every vertex outside their union has an adjacent vertex of each color. Equivalently, N[R] union B = N[B] union R = V, with N[] closed neighborhoods. If total weight <=4 each color has size at least 2: one closed neighborhood and at most three extra vertices cannot cover all 2(d+1) vertices, since d>=3. Hence both colors are pairs and each pair must cover all but at most two vertices.

Write each leaf as (p,i) with i in Z/d and p parity. Its own-shore closed neighborhood omits the four holes at offsets -3,-1,1,3 from i. Its opposite-shore leaf neighborhood is a cyclic interval of four consecutive half-indices (offsets -2,-1,0,1 for p=0, and -1,0,1,2 for p=1). No two holes are cyclic neighbors when d>=11. Any such interval intersects any hole set in at most two points: partition the interval into two consecutive pairs.

* Two leaves on the same shore miss at least d-8>=3 opposite-shore leaves.
* A center and a leaf on its own shore miss at least d-4 opposite-shore leaves.
* A center and a leaf on the opposite shore miss all four holes on the leaf's own shore.
* Two leaves on opposite shores miss at least two own-shore holes on each shore, hence >=4 total.
* Two equal centers miss the entire opposite shore. These arguments also allow duplicate entries in lists.

Only the distinct centers qualify as a pair missing at most two vertices. Since red and blue pairs are disjoint, weight <=4 is impossible.

For weight 5, use red centers and blue leaves 0,6,3 (half-indices (0,0),(0,3),(1,1)). The even-shore holes of the two even blue leaves are {-3,-1,1,3} and {0,2,4,6}; disjoint modulo d>=11. Odd-shore holes of the odd blue leaf are {-2,0,2,4}; they lie in the union of cross neighborhoods {-2,-1,0,1} and {1,2,3,4} of the even blue leaves. All leaves are in the blue closed-neighborhood union; hence all uncolored leaves have a blue and red neighbor.

## Finite exceptional degrees

For d=4..10 take centers 2d,2d+1 attached to even and odd leaves. For d=4 leaf edges are A114's 01,02,05,14,16,25,27,34,35,36,47,67. For d=5 leaf edges are
(0,2),(0,4),(0,6),(0,7),(1,4),(1,7),(1,8),(1,9),(2,5),(2,7),(2,8),(3,4),(3,6),(3,8),(3,9),(4,5),(5,8),(5,9),(6,7),(6,9).
For d=6..10 use symmetric circulant closed-step sets:

| d | T | red | blue |
|---:|---|---|---|
|4|explicit above|1,2|0,3,4|
|5|explicit above|0,1|2,3,5|
|6|0,1,2,6,10,11|12,13|0,2,7|
|7|0,1,2,5,9,12,13|14,15|0,1,6|
|8|0,1,2,3,8,13,14,15|16,17|0,2,9|
|9|0,1,2,3,6,12,15,16,17|18,19|0,1,8|
|10|0,1,2,3,4,10,16,17,18,19|20,21|0,2,11|

The finite proof uses literal bit masks for these closed neighborhoods and complete candidate pair lists. Every ordered pair whose missing set has size <=2 is on the listed candidate list (ordinary kernel decide); every candidate pair-of-pairs fails disjointness or one of the two covers. This implication is proved for arbitrary lists and then checked exhaustively for each actual graph. Witnesses and paths also checked by ordinary kernel decide.

## Formal verification

[RainbowAll54.lean](../sims/RainbowAll54.lean), Git blob a72d39b561fdf4c0447ef3567387ab77a343d83b; [RainbowLarge54.lean](../sims/RainbowLarge54.lean), Git blob b08eecdc9115bb900fc914915f5bdefefe38bb6b. Actual Lean 4.36.0-rc2 local strict commands from sims directory:

    lean --error=hasSorry -DwarningAsError=true -o RainbowAll54.olean RainbowAll54.lean
    LEAN_PATH="$PWD" lean --error=hasSorry -DwarningAsError=true RainbowLarge54.lean

Both succeeded, 17 and 19 named axiom reports respectively (36 total), all subsets of propext, Classical.choice, Quot.sound. No sorryAx, native_decide, external solver, graph axioms or assumed numerical optimum. The exact combined theorem RainbowLarge54.all_degrees states for every natural d>=4 existence of a type W, decidable equality, and an actual finite Model G with Exact G d. Model has a complete nodup vertex enumeration and lists of closed neighborhoods. Exact includes order 2*d+2, reflexivity of closed membership, symmetry, nodup closed neighborhoods, size d+1, literal paths from a root to all vertices, upper/lower bounds for domination 2, Roman 4, rainbow 5 over arbitrary lists. Equivalence to actual edge/neighbor definitions is proved in literal_dom, literal_roman, literal_rainbow; Adj excludes loops by construction. Repeated entries in lists cannot evade lower bounds, while upper lists can be interpreted as sets (which cannot increase weights). Thus this is a full graph-semantic formal proof for the unbounded degree theorem, unlike a finite sample through some degree. A102's distinct analytic all-degree construction is credited; the independently derived uniform Lean proof is the new formal advance.

Degree 3 remains unresolved in this dossier. Exploratory random samples of cubic efficient-center graphs did not yield counterexamples; no theorem or global minimum order claim is based on those samples.
