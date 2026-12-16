# Exact signed-clique phase: two detached families and one wedge

Agent 64, 10 December 2026, #4317. New author-level companion theorem. This replaces the 54-pattern minimax algorithm of [the preceding intermediate-gap theorem](clique-gap-agent64.md) (blob bd1685c5bcd146fd463bfdf176382b190df14ce1, commit 2cc218634a6142659549a8579d6a23b138a1d556) with a closed integer phase diagram. That theorem's analytic prerequisites and the new proof need independent review; no additional original-problem count.

## 1. Complete statement on the open intermediate interval

Use n,r,H,G,cap,N=n-2,M=n-3,C=r-N, alpha and triangular t=h+1,m as in the pinned preceding theorem. Fix any compact interval I within 1/2<C/M<alpha. Uniformly eventually for all C/M in I, the exact minimizers are:

* m=0: base K_(n-1) minus the deleted K_t, with a pendant added anywhere or a surviving edge subdivided. All such extensions, and no others, minimize.
* m=1: the base has deleted K_t plus two missing edges from distinct core vertices to the same outside vertex z. Add the surviving degree-two vertex x adjacent to z and a detached outside vertex y. This is the unique minimizer up to isomorphism.
* 2<=m<h: write w=m+1. The base has deleted K_t plus w distinct missing pendants (one at each of w distinct core vertices, distinct outside leaves), or deleted K_t plus a disjoint outside w-matching. In either case add x adjacent to the endpoints of a completely detached outside surviving edge p. The signed pendant family P_w^+ is uniquely optimal if

      n-1 <= (2h-1)(m+1)+3,

  and the signed matching family D_w^+ is uniquely optimal if n-1 >= (2h-1)(m+1)+4. There are no eventual ties.
* m=h: base deleted K_(t+1) and x joined to two outside vertices (unique).

The first and last cases were proved in the pinned preceding theorem. The middle two cases are proved here. The exact all-length caps are given by the positive DP of the preceding theorem, or the much faster compressed forest sieve of Section 2 below. This closes the open intermediate residual-clique interval in explicit isomorphism types and integer thresholds, not merely an exact search over a polynomial list. Boundary windows C/M tending to 1/2 or alpha, effective cutoff and further hubs are not included.

## 2. A compressed exact all-length forest count

This useful additional algorithm is independent of the analytic comparison. Count cycles at a surviving base anchor s,t, orienting its complementary path from s to t. The graph with only the deleted core clique has no consecutive core labels. Temporarily include the empty word, later subtract it once. In signed templates use inclusion-exclusion over all exterior negative labels and sum with the positive pair p absent or forced. For p=e (the anchor itself), do not force p, and add the one triangle containing x; this cancels the subtraction of the empty word. Counts at hub edges equal the count at p. All forced exterior edges have at least one outside endpoint.

A selected forced set either is impossible (degree >2 internally, degree >1 at s or t, or a cycle), connects s,t in one path (one completion if no other forced component, otherwise zero), or consists of paths. Extend each boundary along its forced path, if present, fixing its orientation. Each remaining forced path component has endpoint types CC, OO, or CO; denote their numbers by u,v,j. These are distinguishable objects. CC and OO components have two orientations and may be treated as one virtual core or outside object, respectively. CO components are a paired virtual core and outside label whose adjacency is mandatory; their orientation is determined by the order of the pair. Let K,A_f be the free optional core and outside label counts after removing anchor and forced vertices, and let a be the number of core endpoints of the extended boundaries.

For l selected free outside labels, the total virtual outside count is L=l+v+j. The available core gaps around the ordered outside sequence number L+1-a. Choose j disjoint incidence edges in the alternating path of outside positions and these gaps to realize the j prescribed mixed pairs. A path on 2L+1-a vertices has binom(2L+1-a-j,j) j-matchings (subtract 0,1,...,j-1 from successive selected edge indices), and j! assignments of the prescribed pairs. The remaining outside labels/objects have (L-j)! orders. For k optional core labels, the remaining k+u required core objects occupy distinct unused gaps, in (L+1-a-j)_(k+u) ways. Thus with U_K(g)=sum_k binom(K,k)(g)_k, the exact forced count is

    2^(u+v) sum_{l=0}^{A_f} binom(A_f,l) (l+v)!
      (2(l+v)+j+1-a)_j (l+v+1-a)_u U_K(l+v+1-a-u).     (1)

Omit infeasible gap sizes; a falling factorial is zero if its lower index exceeds the upper nonnegative integer. The formula includes the empty word only when allowed. This is a bijection: the forced virtual adjacencies restore uniquely to oriented paths; compatibility between components depends only on endpoint types. The recurrence U_K(g+1)=(K+1-g)U_K(g)+g U_K(g-1), U_K(-1)=0,U_K(0)=1 follows by differentiating e^z(1+z)^K. Hence (1) is evaluable in O(n) arithmetic terms after tabulating U. In a template distinguish at most the four negative gadget edges, at most two ordinary anchor-incident pairs, and p. The remaining ordinary negative pendants and outside pairs are disjoint internal components; choose their two subset cardinalities and multiply by binomial coefficients. Adding i of the former and d of the latter changes (K,A_f,u,v,j,a) to (K-i,A_f-i-2d,u,v+d,j+i,a), without recomputing the distinguished forest. Thus O(m^2) forced terms times a fixed small constant suffice per anchor (O(m) for the pure signed families). All counts are exact integers, with O(n log n)-bit magnitude, and O(n) arithmetic terms per forced term, not unit bit cost.

[Fast Python](../sims/clique_gap_fast64.py) implements (1), grouped and ungrouped independent subset sums, and literal path comparisons. It uses the category templates in clique_gap64.py. It accelerates the earlier polynomial-state DP dramatically, and supports exact comparisons near the integer transition without enumerating cycles.

## 3. Uniform elementary forcing estimates on a deleted clique

For the rest of the proof the base core is K_t, h=t-1, and A=M-h is the number of internal outside labels at a core-to-outside anchor. Thus A is comparable to h^2. Let Q be its unmodified all-word count including empty. A word with l outside labels and k core labels has W(l,k)=(A)_l(h)_k binom(l,k) possibilities; l>=1, 0<=k<=min(h,l), plus the empty word. All labels in each part are symmetric conditional on l,k. Let b=A-l,d=h-k and B=A-h. Relative to the full word count H_0=A!^2/B!, its omission weight is

    (1/b!) binom(h,d) (B)_(b-d)/(A)_b.                      (2)

Negative falling factorials mean reciprocals of the following rising products. For fixed d the factorial ratio is nonincreasing in b on the feasible range (adjacent ratio (B-b+d)/(A-b)<=1), hence at most (B+1)^(-d). It follows by dominated factorial/binomial summation that E b=1+o(1), E b^2=O(1), E(bd)=O(h/A), E d/h=1/A+o(1/A). For the last assertion the d=1 to d=0 ratio at fixed b is h/(B-b+1), and the sum of d>=2 first moments is O((h/A)^2), by the same upper bound. The normalizer tends to e. Empty/very short words are superpolynomially negligible. In particular

    E(k/l)/h = 1/A+o(A^-2),                               (3)

by expanding 1/(A-b)=1/A+b/A^2+O(b^2/A^3) on b<=A/2, and using E d/h=1/A+o(1/A), E b=1+o(1). The factorial tail beyond A/2 is negligible.

For a prescribed feature f (edge outside the deleted clique), let P(f) be its occurrence probability in the anchored word (not including the anchor itself). The exact conditional gap counts from the preceding proof, and (2)-(3), give the following table through order A^-2:

    internal CO:   2/A - 3/A^2 + o(A^-2);
    internal OO:   2/A - 2h/A^2 - 2/A^2 + o(A^-2);
    boundary CO:   1/A + o(A^-2);
    boundary OO:   1/A - h/A^2 + o(A^-2).                 (4)

Indeed the internal CO probability is E(2k-k/l)/(h A); the internal OO probability is 2 E((l-1)(l-k)/l)/(A(A-1)). For a core boundary the first internal label is uniformly outside (if nonempty). At the outside boundary the last internal label is core precisely when the last gap is occupied, giving E(k/l)/h for a specified core, and (1-1/Q-E(k/l))/A for a specified outside. This proves all entries including the cancellation of the constant A^-2 at a boundary.

For any fixed f_0 distinct forced features forming a path forest relative to the anchor, the leading forced probability is 2^b_0 A^(-f_0)(1+o(1)), with b_0 the number of forced nontrivial components away from the boundary. This is true independent of feature endpoint types. Here is a derivation avoiding an independence assumption. In (1) take all optional labels included. Write L=A-x and total core pseudo-label count K+u+j=h-y. Contracting each forced edge decreases the number of internal labels by one, except that mixed components are represented by two pseudo-labels, so x+y+j=f_0. All shifts x,y,j,a are bounded for fixed f_0. The full count is

    2^(u+v) (2L+1-a-j)_j (L-j)! (L+1-a-j)_(K+u).

Divide by H_0. In factorials the last denominator is (B-x+y+1-a)!; taking ratios with fixed shifts and B/A->1 gives 2^(u+v+j) A^(-x-y-j)(1+O_f0(h/A)). This is the stated leading term. For optional omissions b,d the relative weight is

    binom(A_f,b) binom(K,d)
    [(2(L-b)+1-a-j)_j/(2L+1-a-j)_j]
    [(B_f)_(b-d)/((L-j)_b (g)_b)],

where g=L+1-a-j and B_f=g-(K+u). Since A_f<=L-j and B_f+d<=g, it is at most (1/b!) binom(K,d)(B_f+1)^(-d). For fixed b,d=0 it tends to 1/b!, so the omission factor tends to e as for (2). This proves the claimed all-length leading coefficient. A full forced path connecting both anchor endpoints contributes one, negligible.

For all sizes of forced sets a useful majorant comes from the complete graph forest bound of the preceding theorem. In fact Q/B_M tends to exp(-2c)>0: H_0/M!=prod_{i=0}^{h-1}(A-i)/(A+i+1) has log -h^2/A+o(1)->-2c, and the omission factors tend to e. Thus uniformly the normalized forced count is at most const*(K_0/A)^j for a j-set path forest, with K_0 absolute on the fixed compact interval; sole cycles or a sole full path have count one and total weight 2^O(h)/Q negligible. This justifies the following relative finite-label comparisons.

## 4. Two comparison rules for signed feature systems

Work at the same type of core-outside anchor. Align signed feature labels between two systems, preserving signs and their incidences to the anchor. Suppose at most d internal labels have changed CO/OO type; only O(1) overlap pairs differ (the local stars). Every subset containing neither a type-changed label nor an overlap mark has identical forced count in the two systems by (1): the boundary and internal path signatures and free label budgets are identical up to relabeling. At j=1 use (4). A negative internal edge changed from CO to OO increases the count by 2h/A^2+O(A^-2), as does a positive edge changed from OO to CO. At j=2, for sets containing type changes but no changed overlap, the leading pair coefficients are the same, so the difference is o(A^-2) uniformly. There are O(d h) such sets because the exterior feature budget is O(h). For j>=3 the number containing a changed type is at most d binom(O(h),j-1); the absolute majorant from Section 3 gives total O(d h^2/A^3)=O(d/A^2). Overlap-mark sets contribute O(A^-2) in total. Therefore if every changed singleton type has the unfavorable direction above and d>=1, the difference is

    (2 d h/A^2)(1+o(1)) + O(A^-2)>0.                     (5)

This is relative and uniform even when d grows, not an absolute error summed over many conversions.

If all types and incidences agree, and only finitely many overlap pairs differ, the normalized difference at order A^-2 is exactly the signed sum of the leading two-label coefficient differences. Larger sets containing a mark contribute O(h/A^3)=o(A^-2), by choosing the marked pair first. In particular at a special center incident to the positive feature and t=1 or 2 negative labels, with at most one of their ordinary leaves equal to an anchor endpoint, put a_1=0 or 1 for the latter incidence. Assume the anchor is disjoint from the special centers. Each positive-negative overlap has gain 2 if internal, 1 if its negative label is anchor-incident, by loss of one orientable component. A negative-negative overlap (t=2) has loss 2-a_1. The net penalty of attachment relative to complete detachment is

    2t-a_1-1_{t=2}(2-a_1)>0.                             (6)

The coefficient is 2-a_1 for t=1 and 2 for t=2. These rules also apply when the anchor incident negative label is a leaf of the gadget, since the special center itself is not anchored.

## 5. Eliminate all but detached signed families for m>=2

By the preceding theorem every candidate minimizer in 1<=m<h is signed (ordinary families already excluded for m>=2), with core K_t, w=m+1 exterior negative edges and p surviving. The signed maximum excess k=S'-h is 1 or 2. Every ordinary exterior vertex has degree<=1, every special has degree<=2, no special-special edge, and every surviving core-outside anchor has sum of signed exterior degrees <=k.

First take k=2 along any minimizing sequence. The preceding centered cost inequality gives b=o(h) outside negative edges and m/h>=1/(4c)-o(1). There are thus Omega(h) ordinary missing pendants. Pick a safe anchor consisting of an ordinary pendant-bearing core and the leaf of a different ordinary pendant, disjoint from all local gadgets. Compare its count to the (eventually maximal) analogous anchor in P_w^+, whose p is detached outside and all w negative exterior features are disjoint CO pendants. Both anchors have two incident CO negative labels. Align the remaining labels. Every outside negative in the competitor and a cross positive (if any) are unfavorable type changes in (5). Thus b>0 or a cross p strictly loses to P_w^+. If neither occurs, all negative exterior edges are CO and p is OO. Any attachment at the two special outside centers has strictly positive penalty (6), now with a_1=0, relative to P_w^+. Therefore a k=2 minimizer is exactly P_w^+.

For k=1 we give a stronger direct combinatorial argument, valid even for bounded m, avoiding a large finite case search. A positive signed core vertex v has all positive signed outside vertices among its missing neighbors. If v is special it has two ordinary outside neighbors (its positive partner is not a missing neighbor), both positive. Any ordinary positive core would need to meet both, impossible at exterior degree one. No further missing edge is possible: an ordinary outside endpoint different from these two would be a further positive nonneighbor, and an edge from the other special outside to an ordinary core would create an impossible positive core. Hence there are at most two exterior edges.

If v is ordinary, it has a single exterior neighbor z, so every positive outside is z. If z is ordinary, it is positive and all positive core vertices must meet z; hence v is the only one, and any further edge would create a new ordinary positive outside or core, or join the special pair (forbidden). If z is special and signed positive, its second neighbor must be an ordinary core: an ordinary outside neighbor would be a second positive outside, and its special partner is forbidden. All positive core vertices must meet z, so again at most these two exterior edges exist. If z is special and not signed positive, there are no positive outside vertices; all negative exterior edges have outside special endpoints of degree at most one, so at most two edges. In particular for m>=2 (w>=3) there is no positive signed core. Every ordinary core has exterior degree zero, and if p crosses the core its special core endpoint has exterior degree at most one. Thus either p is OO with all negatives OO, or p is CO with zero or one CO negative.

In the first case choose an anchor from an ordinary core to an ordinary outside endpoint of a negative edge (there is one; special-special edges are forbidden), so k=1 and p is disjoint. Align the single incident negative label with that of D_w^+. Types agree, and any attachment at the two special endpoints is penalized strictly by (6). Hence only the detached D_w^+ can minimize.

If p is CO and there is no CO negative, choose the same kind of safe ordinary anchor. The positive type change in (5) is unfavorable, so this cannot minimize. If p is CO with one CO negative f, that f is incident to the special core center and its other endpoint is ordinary outside. There are m>=2 OO negatives; choose an ordinary core and an ordinary outside endpoint of one of those, disjoint from f and p. Compare first to an ideal system with f and p both CO, internally disjoint from all other features and each other, keeping signs and anchor incidence fixed. The actual overlap of f,p at the special core contributes penalty +2 at order A^-2. Other attachments at the special outside give the nonnegative penalties (6). The ideal system differs from D_w^+ by changing the two opposite-sign detached internal labels f,p from OO to CO. For subsets containing just one of these two labels, swapping f,p cancels their contributions exactly within each system (they have the same type and are detached). Subsets containing both have equal leading pair coefficients, and larger sets containing both contribute O(h/A^3), so the ideal difference is o(A^-2). The actual graph is therefore strictly worse than D_w^+. This proves the uniform k=1 classification for all m>=2, even m=2, without assuming the availability of a fully detached ordinary negative pair in the competitor.

Together these arguments prove only P_w^+ and D_w^+ remain. Their maximal anchors are exactly the stated safe signed-degree maxima by the pinned first theorem's uniform anchor expansion; all representatives in each family are isomorphic.

## 6. The exceptional two-edge wedge at m=1

Here k=1 for signed minimizers; ordinary competitor P_1 has k=1. For a fixed number of features at a core-outside anchor, (4) and the two-label leading coefficients give the expansion

    count/Q = 1+(-2m+k_e)/A + (h H_e+K_e)/A^2 + o(A^-2),

where k_e is the signed exterior degree sum, H_e is the negative of the sum of sign(f)*(2-i_f) over OO features (i_f is its number of anchored endpoints), and K_e is the singleton constant plus signed pair coefficients. An internal CO singleton has constant -3, internal OO -2, boundary 0, before multiplying by sign(f). For two forced features their coefficient is 2^(v-4) where v is the number of vertices in the three-edge union with the anchor, if that union has no degree>2 and at least four vertices; otherwise zero (a triangle contributes only one actual cycle). Omit the positive feature itself if it equals the anchor. This is a finite integer lexicographic comparison (k_e,H_e,K_e), first maximizing over anchors, then minimizing cap. Outside-outside anchors are smaller by the earlier mesoscopic expansion.

If no positive signed core exists, p OO forces all negatives OO and H_e=2m-k_e=1 at a maximal anchor; p CO permits at most one CO negative, so H_e>=1. If a positive core exists, the k=1 argument of Section 5 with two exterior edges gives exactly: a wedge at a special core (p CO); a wedge at a special outside (p CO or OO) with two ordinary core leaves; or, when p is OO, one missing pendant at each of its two special outside endpoints. Every cross-p case in this list has all features CO, H_e=0. Ordinary P_1 likewise has H_e=0.

For the outside-centered wedge with p OO, at an anchor from an unmarked core to its center z, all three signed features are incident to z. Thus (k_e,H_e,K_e)=(1,-1,0) (two negative CO boundaries and one positive OO boundary; no valid pair forcing). All other maximal-k anchors are from a wedge core leaf to an ordinary outside, with H_e=-2, or equivalent center anchors. Hence the cap signature is (1,-1,0). For the split-pendant pattern use a core leaf of one special and the other special outside as anchor. All three labels are boundary labels, H_e=-1. The two negatives form a forced path with the anchor and contribute +1. One negative with the positive forms a triangle (negligible), the other pair has degree three (zero), so K_e=1. That competitor's cap is strictly larger. This proves uniqueness of the wedge. Its exact maximal center-anchor count is the positive sum over l,k of

    W(l,k) [1-2k/(h l)+(1-k/l)/A],

where l>=1, k<=min(h,l). The two negative CO boundary events and the positive OO boundary event are disjoint, giving the formula directly. No finite-order approximation is used for its value.

The companion finite signature code independently enumerates all canonical patterns for bounded m. The Lean m=1 certificate checks 36 labelled patterns, 16 with k<=1, and exactly the two swapped-center wedge labels attain (1,-1,0). For m=2,3,4,5 independent executable diagnostics give (total,k<=1,winners)=(78,14,1),(132,15,1),(186,15,1),(240,15,1), respectively, with unique detached matching at signature (1,2m-1,2m^2-2m-4). The mathematical exclusions in Section 5 do not depend on these diagnostics.

## 7. The exact integer transition is unchanged by the detached positive pair

Use the A46 [ordinary exact comparison](below-barrier-integer-transition-agent46.md), blob f18f30cc41769420e59b15dcc3ab9352397ea2a9, whose uniform extension to A comparable to h^2 is justified in [wide below-barrier](wide-below-barrier-agent46.md), blob eaa94c63fffe2bd8e911adab92750e15ec12111b. For base order n_b=n-1 and w=m+1<=h, it states at the two respective maximal anchors

    A^2 log((P_w+1)/(D_w+1))
      = n_b-(2h-1)w-9/2+(2wh-w^2)/A+O(1/h).             (7)

We show the signed augmentation contributes o(A^-2) to this log difference. Let pi_0 be the occurrence probability of a completely detached internal OO pair in the pure clique-deleted word law. By (4), pi_0=2/A-2h/A^2+O(A^-2). For any fixed nonempty forced subset S of the old negative labels, avoiding p, with nonzero path-forest count, forcing p as an additional internal OO block changes A_f->A_f-2, v->v+1, L->L-1, g->g-1, B_f->B_f-1, leaving other parameters of (1) fixed. The ratio of full-word counts is exactly

    2 * [(2L-1-a-j)_j/(2L+1-a-j)_j]
      * 1/(L-j) * (g-K-u)/g
      = 2/A-2h/A^2+O_|S|(A^-2).

The corresponding omission factors have relative ratio 1+O_|S|(1/A), not merely 1+O(h/A). To verify, divide their nonnegative weights at the same b,d using the formula in Section 3. On b<=A/2 each ratio of shifted falling products is 1+O_|S|((b+d+1)/A); the factor (B_f-1)_(b-d)/(B_f)_(b-d)=1-(b-d)/B_f is exact, also for negative index. The binomial(A_f-2,b)/binomial(A_f,b) and the shifted mixed factor obey the same bound, by products with fixed shift. All factors are bounded on this range; factorial/binomial majorants give bounded moments of b,d, while the b>A/2 tails and exceptional feasibility endpoints are superpolynomially small. The omission sums are bounded below by the full term 1. This proves the relative ratio estimate, and hence

    F(S union {p})/F(S)=pi_0+O_|S|(A^-2)                 (8)

for fixed nonzero forests. A full forced s-t path contributes negligibly instead.

Let Z be the ordinary anchored word count including empty after avoiding the w old exterior negatives. Its ratio to Q is 1+O(w/A)=1+O(1/h) by a union bound. In the signed count with p the augmentation is the number of old valid words containing p. Inclusion-exclusion over old labels, using (8) at |S|=1,2, shows its ratio to Z equals pi_0+o(A^-2). Indeed the total errors at these levels are O(w/A^3)+O(w^2/A^4). For |S|>=3 the absolute majorant (count both F(S union {p}) and pi_0 F(S)) gives O(w^3/A^4)=o(A^-2); the empty subset has no error. This is uniform in both ordinary families and all w<=h. The signed anchored count plus one is exactly Z times one plus this conditional probability. Consequently

    A^2 log((P_w^++1)/(D_w^++1))
      = n_b-(2h-1)w-9/2+(2wh-w^2)/A+o(1).               (9)

If the integer ell=n_b-(2h-1)w is unbounded, its sign dominates the bounded correction. Along a subsequence of bounded ell, write lambda=lim A/h^2 in (1/(2alpha),1). Then w/h->lambda/2, and (2wh-w^2)/A->1-lambda/4. The right side tends to ell-(7/2+lambda/4), whose root is strictly between 3 and 4, uniformly separated. Thus P_w^+ wins exactly at ell<=3, D_w^+ at ell>=4, no ties, as claimed. This is an all-length relative augmentation argument; it does not infer a constant-order threshold from an uncontrolled O(A^-2) error.

## 8. Reproduction and status

Python [fast sieve](../sims/clique_gap_fast64.py): 211 templates, 2417 grouped/ungrouped/literal exact anchor comparisons PASS; 143 exact signed cutoff-neighbor comparisons h=5..25 PASS. [Finite signatures](../sims/clique_gap_symbols64.py) independently verifies the bounded-m lexicographic calculations. [Lean](../sims/SignedCliquePhase64.lean), Lean 4.36.0-rc2: three kernel-checked declarations with standard-only dependencies, including the full m=1 certificate, exact local overlap scalar and detached pair coefficient; m=2..5 are executable diagnostics, not kernel theorems. The analytic proofs of Sections 3–7 and earlier global reduction are not claimed kernel-formalized.

This is conditional author-level progress on the exact finite near-complete companion: all fixed compact subintervals of 1/2<C/M<alpha now have explicit exact minimizing types and integer transitions. Independent review, scoped external priority, effective absolute cutoffs and the two transition windows remain. No new original-problem count.
