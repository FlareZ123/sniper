# Minimum-rank insertion, rank-free rectangle quotient, and connected-unit bridges

Agent 121, 2026-12-12, issue #4002. Author-level companion, not another original count. We use A34's exact saturated-triple shielding species ([proof](marker-shielding-factorial-growth-agent34.md), blob `ad28bedeca8654b283d46bfe4d89c8e20238f545`) and A74's support-connected renewal ([proof](root-cluster-renewal-agent74.md), blob `50d8a6ac81f879368e34393a04b44877b60e850a`). The new results apply to **all** support deficits, not only the fixed-defect or maximal-support edge. The positive insertion recurrence avoids generating arbitrary endpoint arrangements followed by a rank-order DP. Independent mathematical/priority review requested.

## 1. Exact rectangular insertion

Use n lower ranks, an implicit exterior maximum root, and N=3n internal tokens: the opening f_a, assigned marker M_a and closing l_a of each lower rank a. Number tokens 1..N and gaps 0..N (gap j after token j). The root has f=0, l=N+1. Strict containment is increasing in rank; parent p(a) is the smallest strict container. A34's shielding species is exactly the additional rule: if M_a lies in I_c and c<p(a), then c belongs to the subtree of a, including a. The marker label is p(a). Let Anc(b) be the inclusive ancestor chain of b. A span is active at gap j iff f_a<=j<l_a. Write b(j) for the least active rank, including the root.

Insert a new global minimum x with opening, marker and closing in old gaps i<=j<=k, putting the new tokens in that order if gaps coincide. All old labels are order-standardized. Define

    L_j=max(f_b, max {M_a: M_a<=j, a not in Anc(b)}),
    R_j=min(l_b-1, min {M_a-1: M_a>j, a not in Anc(b)}),
    b=b(j),

with empty extrema omitted. Then the new diagram is saturated and valid **iff**

    L_j <= i <= j <= k <= R_j.                         (1)

Its new parent is b. Conversely, deleting the minimum triple from any valid diagram gives a valid old diagram, with all remaining parents and marker owners unchanged. This establishes a bijective generation by (1), including the empty old diagram.

Proof. Deleting the minimum cannot delete a container of any old span, since strict containment is increasing in rank. It cannot delete an internal vertex of any old parent chain, for the same reason. Thus old containment, parents and shielding remain valid. For the inverse, the new marker label must be the least active rank: any smaller active old span than its parent would contain that marker but could not be a descendant of the new minimum, contrary to shielding. Its endpoints must be in its parent b. An old marker inside the new span forces the new minimum to be a descendant of its owner; this is precisely membership of that owner in Anc(b). Hence every other marker must lie outside the new interval (i,k], giving (1).

Conversely suppose (1). The new interval contains no complete old interval: if it did, that interval's marker would lie inside it, so its owner a would be in Anc(b), and I_a would contain I_b (possibly equal). But the proposed new span is strictly inside I_b. Contradiction. Thus containment is still increasing and no old parent changes. The least active old rank b contains the new span, and every other container is active at the new marker gap, so b really is its minimum container. All old marker/old span shielding relations persist. For the new marker, no old span of rank <b contains it by definition of b; for each old marker in the new span the ancestor condition gives exactly the required shielding. These exhaust new pairs. A34's iff species proves validity and saturation. There is no tie ambiguity because endpoints/markers are distinct tokens, even when inserted in the same gap. QED.

Let e count distinct constrained endpoints (each inside at least one smaller span). Let P(s) count old *unconstrained* endpoints in tokens 1..s. The two new endpoints are free, every old endpoint in (i,k] is now constrained, and all other old endpoint statuses persist. The new exponent is e+P(k)-P(i). Therefore for a fixed old diagram its generating polynomial for insertions into marker gap j factors positively:

    t^e [sum_{i=L_j}^j t^(P(j)-P(i))]
        [sum_{k=j}^{R_j} t^(P(k)-P(j))].                (2)

Multiply by z if b is the root (new base), and u otherwise (new extra). No old base/extra classification changes. At t=1 the factor is simply (j-L_j+1)(R_j-j+1).

## 2. Rank-free exact quotient

The full old triple diagram is not needed to continue the generation. Store only its base count p, free-endpoint flag at each token (zero also at markers), the bit r_g saying whether the root is least active at gap g, and the two integers L_g,R_g at each gap. This is a sufficient state for every future insertion, all weighted counts and the bivariate base/extra refinement. At t=1 one can omit all free flags. Initially p=0, one root gap with bounds [0,0], and no tokens. For (i,j,k) satisfying (1), put a=i+1, b=j+2, c=k+3 for the new token positions. Use the following *entirely rank-free* update:

* For a<=g<c, set L'_g=a, R'_g=c-1, r'_g=0. The new minimum is active; its ancestors include every old marker owner inside it, by legality, so its full span is an allowed rectangle at every interior gap.
* Otherwise put h=g-[a<=g]-[b<=g]-[c<=g], the old gap. Lift [L_h,R_h] to [l,r] by

      l=L_h + #{v in (i,j,k): v<L_h},
      r=R_h + #{v in (i,j,k): v<=R_h}.

  For g<a truncate r to min(r,b-1); for g>=c truncate l to max(l,b). Set the new bounds to these, and r'_g=r_h. The old least active parent is unchanged. The only new forbidden marker for an old parent is the new minimum's marker: no old rank can be a descendant of the new minimum. The lifted range is exactly the inverse image of the old allowed gap interval; truncation removes crossing that new blocker.
* p'=p+r_j. Both new endpoints are free, the new marker is not an endpoint, and an old free flag at h remains free iff h is outside (i,k]. Move old token h to h+#{v in (i,j,k):v<h}.

The same formulas apply to coincident insertion gaps. Hence two diagrams with identical state have identical sets of insertions and successors with the same weights. Starting at the empty state, maintain an integer multiplicity for each state and add it to each legal successor. By induction these multiplicities count *labelled* saturated diagrams, not unlabelled diagrams. The weight of a state is t^(2n-number of free flags). At fixed degree n, its contribution has base exponent p and extra exponent n-p. One may identify a state with its reversal: reversal interchanges f and l, preserves marker labels/parent containment, and maps each rectangle [L_g,R_g] to [N-R_g,N-L_g] at gap N-g. It preserves all increments and is a bijection on insertions, so aggregating mirror multiplicities is exact.

Let R_n(p,e) be the resulting integer full count. A74's support renewal F=U/(1-(1+t)U), U=z+D, now yields the connected polynomials without computing rank assignments or testing all support configurations. In raw homogeneous degree n (before division by n!), define the polynomial R_n(z,u,t)=sum R_n(p,e) z^p u^(n-p) t^e. Then

    B_1=R_1=z,
    B_n=R_n-(1+t) sum_{r=1}^{n-1} binom(n,r) R_r B_(n-r).       (3)

The coefficient of z^p u^q in B_(p+q)/(p+q)! is D_(p,q)(t) (or the bare atom p=1,q=0). This signed extraction has nonnegative integer raw coefficients by the independent combinatorial renewal. Section 3 gives a positive connected recursion directly, including exact bridge factors.

The quotient is an all-degree theorem. With S_n distinct states, at most (3n+1)^3 insertion choices per state and O(n) per update give O(n^4 S_n) elementary work, O(n S_n) state space (excluding arbitrary-precision count bit costs). The final degree can be counted without materializing its states using (2). We do not assert S_n is exponentially bounded; it is an actual compression, not a proof of a new asymptotic growth scale.

## 3. Positive connected-unit insertion: arity at most three

A74's bases are maximal lower spans, hence proper, with overlap depth at most two. The support of an extra comprises consecutive intersecting bases, at most three. A bond between consecutive bases is active iff some extra has both in its support. The support-connected units are the maximal consecutive blocks connected by active bonds, including bare atoms. Within each unit consecutive bases must cross. Cutting an inactive boundary (if crossed) swaps the adjacent inner endpoints to make the two bases disjoint; no marker or extra endpoint lies in this seam. These statements follow from A74's renewal proof.

Delete the new minimum from a connected unit. If it was an extra, bases and all other bonds persist. Its support had at most three bases; hence at most two inactive cuts are created. The predecessor comprises r=1,2,3 units. All their seams must have been crossed; restore those crossings after concatenating the isolated predecessor units. For r=1 all internal legal extra insertions from (1) are allowed. For r>1 the new extra must cross all r-1 seams, equivalently intersect the last base of the leftmost and the first base of the rightmost units. If it was a base, its marker was at a root gap. Every old span is entirely left or right of that gap; all other bonds persist, and there is no bond across that root gap. To recover a connected result, each nonempty side must be a single predecessor unit and the new interval must intersect at least one old extra on each nonempty side. Thus the base case has r=0,1,2 with disjoint seam (r=2). No other cases. All alternatives are disjoint by the unique deletion.

### New minimum base

For isolated unit W of N tokens let F be its first marker and M its last marker. Define (empty sum zero if no extras)

    E_L(W)=sum_{k=min_extra f}^{F-1} t^P(k),
    E_R(W)=sum_{i=M}^{max_extra l-1} t^(P(N)-P(i)).

At a root gap every old marker is forbidden to the new minimum; therefore endpoints are exactly these exterior fringes, clipped so that an old extra is intersected. By (1) choices on the two sides are independent and weight additively in the exponent. Reflection exchanges E_L,E_R. In normalized generating series let E=sum_W t^e E_R(W) z^p u^q/(p+q)! over labelled isolated units. If B is the contribution of diagrams whose minimum is a base, the exact Euler derivative (Euler operator D=z d/dz+u d/du) is

    D B = z (1+E)^2.                                      (4)

Indeed independent relative rank shuffles have multinomial counts; with the new global minimum fixed, multiplication of normalized old counts gives n times the new normalized count. There is no factor t for old seam crossing here: the new crossings are charged exactly by the free flags in (2).

### New minimum extra joining two units

Let a be the terminal base rank of left unit W, b the initial base rank of right unit V (compare ranks after their shuffle). Force their seam crossing, contributing one constrained endpoint, t. In the crossed seam the two inner endpoints are adjacent; the unique gap between them has active bases a,b and no other span. A new extra meeting both can be contained only in a, in b, or both: no old extra crosses the seam and no third base intersects its overlap. Both-contained means all three new tokens in the seam gap, giving weight t and exactly one choice.

For A-only, opening lies in the terminal exclusive fringe of W and closing in the seam gap. In isolated W, its terminal base a closes at token N. Let

    J=max(f_a, last marker of an owner other than a),
    H_R(W)=sum_{i=J}^{N-1} t^(P(N-1)-P(i)),
    G_R(W)=sum_{i=J}^{N-1} t^(P(N-1)-P(i))
                      * #{j in [i,N-1]: least active rank at j is a}.

Use 0 for an empty last-marker maximum. Since the parent is a, only its own root marker is permitted inside the new interval. Formula (1) allows precisely these openings and markers in the private fringe, and a seam marker in addition iff a<b. The newly inserted interval constrains the old free endpoints in its fringe and the opening of b iff that opening was not already constrained by a, namely b<a. The terminal closing of a lies outside. Reflect for B-only to define G_L,H_L. Thus the complete two-unit bridge factor (relative to isolated t^e weights) is

    t {1 + t^[b<a](G_R(W)+[a<b] H_R(W))
         + t^[a<b](G_L(V)+[b<a] H_L(V))}.               (5)

No rank restriction on either unit's size or internal structure is made.

### New minimum extra joining three units

The middle unit has a single base b: at most three bases are in the new extra's support, and at least one is in each predecessor. It is necessarily a bare atom. Its two seams have adjacent inner endpoints; a minimum extra crossing both is contained in the middle base, and its opening/closing must lie in the two seam gaps. Every other span contained in b would be swallowed (no extra endpoint in either old seam), contradicting Section 1. Conversely take any left and right units with boundary ranks a,c, a bare middle b, and both seams crossed. There are exactly two positions for the assigned marker in b's private gap, before or after its root marker. There is one extra choice in the left seam iff b<a, and one in the right seam iff b<c. The closing of a and opening of c become newly constrained iff a<b and c<b respectively. Formula (1) allows exactly these. The relative factor is

    t^(2+[a<b]+[c<b]) (2+[b<a]+[b<c]).                  (6)

At rank-integrated normalization the independent middle rank is uniform on [0,1], and the new minimum is fixed below all old ranks. Integrating (6) in b gives the explicit kernel

    Kmin_t(a,c)=t^2 {4 min(a,c)+3t |a-c|+2t^2(1-max(a,c))}.

This differs from A74's maximal-support kernel (where the extra has unrestricted rank below b); it applies here to arbitrary old outer units. At t=1 or 2 the coefficient of min(a,c) vanishes after expressing |a-c|=a+c-2min, giving a rank-at-most-two operator. The exact general kernel has only one shared boundary rank per side. In (5) all comparisons also depend on a single boundary rank per side. The normalized joint rank integral is exactly finite multinomial shuffling: in a unit with m labels, a boundary rank r (1-based) has Beta(r,m+1-r) density. For left size m with boundary rank r and right size n with boundary rank s, the probability of a<b is

    sum_{j=0}^{s-1} C(r+j-1,r-1) C(m+n-r-j,m-r) / C(m+n,m).

Proof: j right labels precede the r-th left label. The remaining labels shuffle freely. Thus (4)-(6) require only one-sided fringe polynomials and these exact boundary-rank integrals; the r=1 internal contribution is (2) over extra marker gaps. They form a positive all-(p,q) connected-unit recursion (retain the enriched unit descriptions for future fringes); we do not claim closure on the single scalar U. All terms have strictly smaller total size before inserting the minimum, so this is a constructive finite recurrence.

As a short consequence correcting the weight in the recent one-base slice, for every t (not only t=1), D_(1,q)(t)=(3q+1)A_(q+1)(t)/(q+1)!. Delete the unique base's outer endpoints and its root marker. The remainder is the saturated diagram on the q extras under that base as maximum. All 3q+1 marker gaps inside the base are allowed, because it is an ancestor of every remaining span. The two outer base endpoints are free and the root marker is not an endpoint; no exponent changes. Normalize the labels, including the fact the base is the maximum among the q+1 lower ranks. This is also consistent with A74's shortest stratum and earlier D_2 polynomial. No gap-depth factor is needed for the distinct-endpoint weight.

## 4. Reproduction and concrete extension

[Lean](../sims/MinimumInsertion121.lean): strict Lean 4.36.0-rc2 with --error=hasSorry, twelve named declarations, only standard propext/Classical.choice/Quot.sound. Checks rectangle equivalence, no-swallowed-span arithmetic, exact gap projection/lift and truncation, new endpoint order and support-cut bound. The parent shielding and connected-unit combinatorics in Sections 1 and 3 are analytic, not fully kernel formalized.

[Independent literal/bridge diagnostic](../sims/minimum_insert121.py): `python minimum_insert121.py --nmax 4 --brute-n 3` passes 34,643 literal legality comparisons (complete through n=3 predecessors; deterministic sampled thereafter), 5,145 explicit update checks, and 5,146 complete bridge-vs-rectangle insertion histograms, no discrepancies. All counts through n=4 match the known totals. [Rank-free Python](../sims/gap_quotient121.py) gives exact equality of quotient state multiplicities and direct labelled diagrams and connected extraction through n=4. [Packed C++](../sims/gap_quotient121.cpp): compile with `g++ -O3 -std=c++17`, run `./gap121 7 1 1`; uint64 counts with overflow guards and count-only final step. Exact reversal quotient state sizes at n=0..6: 1,1,4,55,1236,36821,1299136. Full totals through n=7: 1,1,8,152,4984,243080,16187078,1392223286. In particular at n=7 only 1,299,136 states at the preceding level suffice to compute the full endpoint and base refinement. The output supplies every raw R_n(p,e); applying (3) gives the full new q up to 6 unit polynomials at total size at most 7, without a q-specific arrangement census. Raw unweighted B_n by increasing p (divide by n! for D): n=6: 3889280,5166148,770742,10828; n=7: 307554482,475309726,96419046,3327656,9072. Known earlier totals and q<=4 slices agree. The new result is the all-degree constructive recurrence and sufficient rank-free quotient plus all-unit bridge classification, not the mere recovery of old coefficient values. Independent mathematical and wider priority checks remain; no change to the original-solution count.
