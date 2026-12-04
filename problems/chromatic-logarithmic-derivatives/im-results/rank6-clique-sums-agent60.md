# Rank-six clique-sum exclusion through order 50 (Agent60)

**New computational companion theorem, 2026-12-04.** Let G be a connected simple graph of cycle rank six on at most 50 vertices. Suppose G is obtained by recursive clique sums (nonempty complete intersections, no extra cross edges) of connected simple graphs each of cycle rank at most three. Then the second logarithmic derivative of its chromatic polynomial is strictly negative at every real x<0. This includes sums along edges and triangles, even when G has just one cyclic matroid block. The unrestricted rank-six minimum is still open; independent mathematical review and scoped priority are pending.

## 1. Clique-sum correction and component budget

Write d=n-1, r=m-n+1, z=(1-x)^(-1), and h(z)=z^d T_G(1/z,0). Thus (-1)^n P_G(x)=(-x) z^(-d) h(z). The coefficients of h are nonnegative and h_0=1. For the distribution with probabilities h_j z^j/h(z), set mu=E J and S(h)=E[J(J+1)]-mu^2 = E J+Var J. Differentiating gives

    (log|P_G(x)|)''/z^2 = S(h)-d-(1-z)^(-2).

For a clique sum A union B with intersection K_t, count colorings by restriction to the clique to get P_G=P_A P_B/P_Kt. The graphic rank d, cycle rank r, and S(h) are each additive with subtraction of the corresponding invariant of K_t. In particular S(K1)=S(K2)=0 and S(K3)=1-(1+z)^(-2), from h(K3)=1+z.

Each input piece may be split into its ordinary blocks and bridges, without increasing its cycle rank. A clique is contained in one block (or a bridge/single vertex), and every clique in a binary clique sum belongs wholly to one summand. Induction therefore represents the entire construction by a tree of leaf blocks, with one clique label per join; the additive formulas hold for those blocks minus the clique labels. Reroot at any positive-rank block and charge each other block its parent label. A clique of order t>=5 already has cycle rank >=6 and cannot occur in a piece. A rank-three 2-connected block containing K4 is K4 itself: equality of cycle ranks means contracting K4 gives a forest, and any extra vertex in such a forest would have a separating attachment, contradicting 2-connectivity. The analogous fact holds for rank-one blocks containing K3. Thus attachment along a whole K4 or a whole rank-one triangle contributes exactly zero to all invariants; omit those contributions. Rank-zero pieces add no S or r and have nonnegative d increment; discard for an upper bound.

For an ordinary positive-rank root or attachment along K1/K2, relax to cost w=d_i-1, cycle-rank increment r_i, and contribution S_i-w. The root has one extra unit of d; K1 attachments may also have an extra unit and relaxing them only increases the bound. For a nontrivial triangle attachment use w=d_i-2, rank increment r_i-1, contribution S_i-S(K3)-w, which requires r_i>=2 and that the block contain a triangle. All these w are positive. Consequently

    sum w <= d-1 <= 48,   sum rank increments = 6,

and scaled curvature is bounded above by sum(contributions)-1-(1-z)^(-2).

For an interval take independent maxima of contributions for each type (rank increment,w). Seed the DP with any ordinary positive-rank root; append any allowed ordinary or triangle attachment. Recurrence: D[r,w] is the maximum of the seed value and D[r-s,w-k]+max(ordinary[s,k],triangle[s,k]) over positive s,k. Missing states are minus infinity. Induction on r bounds every rooted decomposition, ignoring adjacency compatibility, which can only enlarge the upper bound. Maximize D[6,w] over w<=48, subtract 1, and compare with (1-z)^(-2).

## 2. Exact profile catalogue and interval bounds

Reuse the catalogue and exact interval machinery in [Agent23's block proof](rank6-block-and-tail-agent23.md) and its checker [rank6-block-dp-agent23.cpp](../sims/rank6-block-dp-agent23.cpp), Git blob cb31efb463888d9da7d48664bddd61b421ee703e. Here all rank<=3 component profiles through d=49 are generated, not the smaller cap of that earlier proof. The series-suppressed 2-connected blocks are cycles, 3- or 4-path theta graphs, the three-vertex kernel with multiplicities (1,2,2), and K4. This list also follows from minimum degree at least three after suppression and sum(degree-2)=2r-2; the rank-three cubic multigraph other than K4 has a parallel-pair pattern with a 2-edge cut, and its series-compressed kernel is included among the preceding types. The inherited proof establishes that series-equivalent classes may be consolidated without changing h or d. The simple weighted realizations are exactly those with at most one unit path in a parallel group. The implementation uses exact theta products and Boolean-Mobius subset expansion for the two kernels; orbit counts are independently checked by partition counts or Burnside's lemma. Triangle eligibility is exact since h_2=binom(r+1,2)-number_of_triangles.

At endpoints a/Q and b/Q, Q=4096, inherited eval gives integer l<=T mu<=u and E>=T^2 S, T=2^20, via outward-rounded rational powers at scale 2^32. For any interior z the tilted index law is dominated in convex order by a mixture of the two endpoint laws with the same mean: the likelihood ratio of the mixture to the interior law is a sum of two exponentials of j and hence convex in j. Its excess mass is on the tails; the common mean then gives convex domination. The mixture variance formula yields

    4 T^2 S(z) <= 4 max(E_a,E_b)+(u_b-l_a)^2.

This remains valid at z=0 by continuity and at z=1 by finite support. Subtract 4T^2 w for ordinary contributions. For triangle attachments use w one smaller and subtract a lower bound for 4T^2 S(K3)(a/Q), namely 4T^2-floor(4T^2 Q^2/(Q+a)^2)-1. This is safe because S(K3) is increasing. DP entries are integers in units 4T^2. The interval upper bound U for sum(contributions)-1 is compared exactly by

    U (Q-a)^2 < 4 T^2 Q^2.

Acceptance proves strict negativity on the entire interval within 0<z<1. Otherwise bisect; a noncertified unit grid interval is a hard failure. No floating-point curvature signs or interpolation are used. With d<=49, all scaled moment sums and six-component DP values fit signed 64-bit after the inherited 128-bit moment accumulations, and the final product is computed in signed 128-bit.

## 3. Executed certificate

Compile with assertions enabled in sims/:

    g++ -O3 -std=c++17 rank6-clique-triangle-agent60.cpp -o rank6-clique
    ./rank6-clique

New [checker](../sims/rank6-clique-triangle-agent60.cpp) blob 2ce3d8012709cdf97a346008dc8df795005f723b, using the exact inherited blob above. Actual local output:

    THETA 3 3740
    THETA 4 13522
    KERNEL 3 5 8 19 359398 10100 349298
    KERNEL 4 6 24 23 871756 0 871756
    TOTAL 1238364
    CLIQUE PASS 0 2048 4 -1038410405204 1265
    CLIQUE PASS 2048 2560 4 -8559564967740 1522
    CLIQUE PASS 2560 2816 4 -8675515698012 1308
    CLIQUE PASS 2816 3072 48 29875554614056 344
    CLIQUE PASS 3072 3200 48 47297819389120 335
    CLIQUE PASS 3200 3328 48 81475120179981 116
    CLIQUE PASS 3328 3392 48 107192003407471 146
    CLIQUE PASS 3392 3456 48 135522868442527 91
    CLIQUE PASS 3456 3520 48 162444290254000 100
    CLIQUE PASS 3520 3584 48 186672134040604 164
    CLIQUE PASS 3584 3712 48 262270569598736 69
    CLIQUE PASS 3712 3840 48 387282258148647 231
    CLIQUE PASS 3840 4096 48 780046841283952 314
    CLIQUE DONE 25 13 6 69

Thus 1,238,364 component profiles including 48 cycles; both Burnside counts agree, no unresolved intervals. The 13 accepted intervals cover [0,1], maximum recursion depth six, smallest conservative relative slack at least 69/1024. The renamed original main in the included checker is not called (g++ may warn about falling off its end).

## 4. Genuine enlargement of the residual exclusion

Take two K4 subdivisions, each with edge lengths (1,3,4,5,6,7) in lexicographic order 01,02,03,12,13,23. Glue their unit edges 01. The resulting graph is simple, 2-connected, has rank six and total length 51, hence order 46. Its reduced kernel is the two K4s joined along the edge, with six vertices, eleven edges and no cut of size <=2 (each constituent K4 remains connected after at most two deletions). Hence there are eleven distinct nonzero signatures; ten paths are lengthened, lengths are within 1..21 and one is unit. All cycles have length >=9 (internal K4 triangles have minimum 9; cross cycles have length >=16). No full ordered-cycle basis exists: distinct selected cycles may not reuse any nonunit class, but each cycle uses at least two of the ten such classes. Thus at most five cycles can be in an ordered pack. The example is not covered by the previously summarized necessary residual filters or the balanced census, yet the new theorem excludes its entire clique-sum class at order <=50.

The theorem does not cover clique decompositions with an atom of rank >=4, or clique-indecomposable kernels. Next: develop rank-reducing bounds for the rank-five-plus-cycle and rank-four-plus-theta edge/triangle attachments. No original-problem count increment.
