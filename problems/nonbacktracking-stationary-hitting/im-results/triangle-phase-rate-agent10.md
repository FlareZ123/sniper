# Exact dyadic recurrence and bounded localization of triangle-tree extremizers (Agent 10)

**Author-level quantitative extension, dependent on the pinned A24 triangle-tree log theorem and weighted Wiener theorem.** A24 independently established the oscillatory constant in [triangle-tree-constant-agent24.md](triangle-tree-constant-agent24.md), blob 3c8e0751177c4766f3e3290b6f54897893a8b338; the phase existence/nonconstancy is not a new claim of priority. The exact doubling recurrence, universal all-degree DP, elementary irrationality proof, and stronger finite-order localization below refine it.

Let F=n/2-(K_hit-K_tr), f_triangle(n) its minimum over trees with one private triangle at each leaf, k the leaf count, and k0=sqrt(3n/2). Define the purely finite reduced objective C(k) for k>=3 by minimizing P+J over unit skeletons with k leaves, no degree-two vertices, branch degree d>=3, P=sum P_d, P_d=(d-2)(d-3)/(6d), and J the expected number of internal vertices on the path between two independent uniformly chosen leaves (zero when equal).

**Theorems.**
* For all k>=45, C(2k)=C(k)+2-3/(2k). For k>=3, 0<=C(k+1)-C(k)<=4/k.
* Every reduced optimizing degree multiset has maximum degree <=22 and high-degree budget sum_{d>=4}(d-2)<=43. There is an exact O(k^3) arithmetic DP without a degree cutoff, and a finite-pattern O(log k)-arithmetic evaluator using batched Huffman merges (constant factors independent of k).
* There is a Lipschitz 1-periodic function psi, with C(k)=2 log_2 k+3/k+psi(log_2 k) exactly for every k>=45. It is nonconstant by rationality alone, without numerical phase comparisons.
* For every sufficiently large n, **every** triangle-tree minimizer has |k-k0|=O(1) and terminal arm masses with maximum-minus-minimum O(1). With k_* a nearest integer to k0,

      f_triangle(n)=sqrt(8n/3)+C(k_*)-19/9+O(n^(-1/2)).

  Equivalently the earlier A24 oscillatory expansion has a uniform O(n^(-1/2)) error, its bounded function Lipschitz on the multiplicative phase circle. This sharpens the previous k-k0=o(n^(1/4)), arm spread O(log n), and o(1) error. No assertion for unrestricted exceptional components is made.

## 1. Exact cut reduction, and fixed-degree minimization

Dependencies: A24 triangle-tree log-deficit proof, blob c1d8041271ca27a1223174dec9ab846810c8399e (exact electrical expression, strict interior subdivision transfer, competitive k=Theta(sqrt n), w_i<=m/4 for sufficiently large n); A24 constant manuscript, blob 3c8e0751177c4766f3e3290b6f54897893a8b338 (bounded high-degree budget for actual minimizers and preliminary arm spread O(log n)). The latter's bounds apply to any minimizing data: given a minimizer, rearrange its fixed arm/degree multisets into its weighted Huffman skeleton; a strict improvement would contradict the original minimum. Thus the original data have those bounds. We independently sharpen them below. Neither prerequisite is being reclassified as independently verified by this extension.

After suppressing degree-two vertices, all interior branch-to-branch edges have length one. Let b be the number of branches, m=n+k-1, w_i=L_i+3 where L_i>=1 is terminal path length, W=sum_i w_i=n+2+e, e=sum_{branches}(d-3)=k-2-b. Define f(x)=2x(1-x), g_m(a)=((2a+1)m-(2a^2+2a+1))/m^2. The exact A24 identity is

    F=2k/3+1/3+P+sum_i T_m(w_i)+sum_interior g_m(a)
             +3k/m-19k/(4m^2),
    T_m(w)=(w^2-9)/m-(2w^3+w-57)/(3m^2).               (1)

Here a counts graph edges on a side excluding the unit interior edge itself. An alternative exact Wiener reduction uses leaf weights w_i and branch weights **one**; total M=W+b=m+1. If s is the resulting cut weight, then s=a+1 (a side with b_s branches has b_s-1 full interior edges). Consequently

    g_m(a)=[2s(M-s)-M]/m^2.                            (2)

The fixed terminal-edge cut terms and number of interior edges are determined by the two multisets, so minimizing (1) is equivalent to minimizing this vertex-weighted Wiener index on the skeleton. Positive leaf weights and equal internal weights satisfy M. Goubko, MATCH 75 (2016), 3-27, Theorem 1 and Definition 4, arXiv:1502.01216. A generalized Huffman skeleton realizes the minimum, merging least-degree internal nodes first among the equal internal weights and their least-weight available groups. We use this established theorem, not claim its novelty.

For the reduced problem the leaf-pair path identity is

    J=1-1/k+sum_interior f(l/k),                         (3)

l the number of leaves on either side. Indeed expected path length equals the sum of separation probabilities; subtract probability 1-1/k of distinct leaves to obtain the internal-vertex count, and terminal cuts sum to 2(1-1/k). Fixed degrees are again optimized by generalized Huffman, now with unit leaves and zero internal weights (limit of equal positive internal weights tending to zero, with the appropriate Huffman tie order: among equally sized clusters order by internal counts if necessary; at weight zero every tied leaf-count merge has the same resulting numerical queue and cost). Root arity is d_root, nonroot arity d-1.

## 2. Finite reduced degree bounds and the exact recurrence

In any optimum, a degree-d vertex can be split into one cubic vertex taking the two smallest incident directions and a degree-(d-1) vertex, preserving all old leaf partitions. Those directions have combined normalized mass x<=2/d. The additional cut costs f(x)<=4(d-2)/d^2, while P decreases by 1/6-1/[d(d-1)]. The decrease strictly exceeds the cost for d>=23: clearing positive denominators reduces to d^3-25d^2+66d-48>0, which at d=23+u has nonnegative coefficients and positive constant. Thus max degree<=22 (for every reduced optimum).

Use a Huffman representative for an optimum. All cubic nonroot merges precede high-degree merges. With high-degree list d_1,...,d_h, the number R of groups immediately before the first high merge is R=2+sum(d_j-2); for a purely cubic tree use R=3 and final cubic root. If h>0, the first high node (including possible root) takes the two smallest groups, of combined mass <=2/R. Splitting it as above adds at most 4(R-2)/R^2, saves at least 1/12, and preserves every other cut. For R>=46 the added cost is strictly less than 1/12, as R^2-48(R-2)>0 (at R=46+u this is u^2+44u+4). Thus R<=45 for every reduced optimal degree multiset. The feasible sorted lists of d-2 have entries 2..20 and total <=43.

For any k>=45, expand every leaf of an optimal k-leaf skeleton into a cubic cherry, yielding 2k leaves and identical old cut fractions and penalty. The k extra interior cuts each have leaf count two, and the baseline in (3) changes by 1/(2k). Total cost increase is 2-3/(2k). Conversely an optimizing 2k-leaf Huffman skeleton, by the bound just proved, makes at least 2k-45>=k cubic binary merges before the first high merge (or final root). The first k merges necessarily pair unit leaves; afterward precisely k groups of size two remain. Scaling by 1/2 gives a feasible k-leaf skeleton with identical remaining cut fractions and penalty. The same cost difference proves both directions of the exact doubling identity.

## 3. Monotonicity, Lipschitz phase, and nonconstancy

For an optimal k-leaf skeleton let N(i,j) count internal path vertices and R_i=k^(-1)sum_j N(i,j). Its average R_i is J. To remove a leaf i with R_i>=J, delete that leaf and suppress any newly degree-two node; no remaining N increases and P cannot increase (P_d increases with d>=3). The new numerator of J on ordered pairs is at most k^2 J-2k R_i <= (k^2-2k)J, hence J_new<=J after division by (k-1)^2. This applies k>=4. Therefore C(k-1)<=C(k).

To add a leaf choose i with R_i<=J, replace i by a two-leaf cherry. Existing ordered pairs contribute additional 2(k-1). The new leaf's ordered pairs with old leaves contribute 2kR_i+2k (including the old leaf i); its diagonal contributes zero. P unchanged. The new numerator is at most (k^2+2k)J+4k-2. Dividing by (k+1)^2 gives C(k+1)<=C(k)+4/k. This proof uses neither Huffman nor a degree cutoff.

Put p(k)=C(k)-2log_2 k-3/k. Then p(2k)=p(k) for k>=45 and |p(k+1)-p(k)|<=A/k for an absolute A. On [1,2], linearly interpolate p(k) at k/2^j for 2^j<=k<=2^(j+1), j>=6. These interpolants agree on all previous grid points by the doubling identity, are uniformly Lipschitz (adjacent slope <=A), and their sup differences are O(2^(-j)). They converge uniformly to a Lipschitz function with equal endpoints. Define psi(t) as this limit at 2^{frac(t)}; it is Lipschitz on the circle. For arbitrary integer k>=45, its dyadic multiples eventually occur at grid points, so p(k)=psi(log_2 k). Since C(k) is rational (minimum over finitely many rational objectives), psi cannot be constant: equality of p(64) and p(65) would make log_2(65/64) rational, contradicting unique prime factorization after raising to the denominator. This gives independent nonconstancy, without relying on any exact phase sampling.

## 4. Two uniform Huffman estimates

In the rest, use k=Theta(sqrt n), e=O(1), and w_i=Theta(m/k) with initial spread O(log n) from A24. In both the actual weighted Huffman skeleton of (2) and the uniform reduced one, the number g of groups at the end of the binary prefix is bounded by 45. For the actual skeleton, binary group merges with weight-one internal nodes take x+y+1. Shift group weights by one, so the shifted merge is ordinary addition. The shifted original leaf weights have maximum/minimum ratio <2 for large n, using initial spread and k=Theta(sqrt n). Continue this ordinary binary Huffman prefix to one group (not the original high-degree continuation). In the resulting full binary tree, leaf depths differ by at most one. Proof: ordinary Huffman minimizes weighted external path length. If a shallow leaf lies at depth <=h-2 where h is maximum depth, a deepest sibling leaf pair has sum of weights >=2 min > max. Swapping the pair's parent subtree with that shallow leaf strictly decreases the weighted external path length, contradiction. This also applies to uniform leaves. The full continuation on g groups and the actual high-degree/root continuation each have bounded depth, hence **leaf depth spread in our skeletons is O(1)**, despite logarithmic absolute height.

For either weight model, along any leaf's ancestor chain the group mass doubles every two successive merges. Indeed after a group of mass u is merged, all unselected groups weigh at least u; that lower bound persists for subsequently created groups. At the next merge involving the resulting group, at least one such other group is selected. Root merge also has at least two children. So sum of ancestor group masses is at most 4 times total mass. In particular total height is O(log m) and, writing l_e for descendant leaf counts of rooted interior edges,

    sum_{e ancestor of leaf i} l_e/k=O(1) uniformly in i.      (4)

For the actual weights use l_e<=group_mass/w_min and M/w_min=O(k); for uniform weights it is immediate.

## 5. Bounded arm spread

Fix arbitrary minimizing data and choose their weighted Huffman representative (2). Moving one arm unit from leaf i with w_i>w_j+1 to leaf j is feasible. On the paths of interior cuts separating i and j, s changes by minus or plus one. For a rooted cut the exact change in (2) is [2(M-2s)epsilon-2]/m^2, epsilon=+/-1. The signed sum of epsilons over these cuts is the difference of the two leaf depths (both omit the terminal edge), bounded by section 4. The sum of the cut masses on either path is <=4M. The number of cuts is O(log m). Consequently the total interior-cost change has magnitude O(1/m), not merely O(log m/m). All terms of (1) except interior/terminal costs are fixed. The terminal-cost change is g_m(w_j)-g_m(w_i-1); on a<=m/4 its forward slope (2m-4a-4)/m^2 is >=1/(2m) for m>=8. Hence a spread exceeding a fixed constant would strictly decrease F, contradiction. The original minimizing data, which the rearrangement did not change, therefore have bounded spread as well. This improves the arm concentration uniformly for every minimizer.

## 6. Refined mass replacement and uniform error

Write w_i=W/k+delta_i; sum delta_i=0 and |delta_i|=O(1). In a descendant interior cut with l leaves and branch excess e_S=sum(d-3) on that side, its branch count is b_S=l-1-e_S (rooted degree identity). Using b=k-2-e, s=sum_side w_i+b_S and M=W+b gives exactly

    s-M l/k=sum_side delta_i+r_e,
    r_e=-1-e_S+(2+e)l/k=O(1).                            (5)

This removes the systematic logarithmic loss from treating all branch masses as arbitrary perturbations. Let x=l/k, z_e=s-Mx. Expanding (2) around x gives

    g_m(a)-f(x)=(M^2/m^2-1)f(x)
                +(2M/m^2)(1-2x)z_e-2z_e^2/m^2-M/m^2. (6)

The sum of f(x) is O(log k) by height, so the first sum is O(log k/m), and last sum O(k/m). The contribution of r_e to the middle linear sum before its coefficient is O(k). For the delta_i terms, exchange sums:

    sum_e (1-2x) sum_side delta_i
       =sum_i delta_i [D_i-2 sum_{e ancestor i} l_e/k],

where D_i counts interior ancestor cuts. Subtract the minimum D_i from the bracket using sum delta_i=0. Depth spread and (4) bound the resulting bracket by an absolute constant, so the whole sum is O(k). Finally |z_e|=O(l_e), and sum l_e^2 = sum_i sum_{e ancestor i} l_e=O(k^2) by (4). The quadratic sum is O(k^2/m^2). Thus

    sum_interior g_m(a)=sum_interior f(l_e/k)+O(1/k).    (7)

This holds for the actual minimizing Huffman representative, and for the uniform reduced optimizing Huffman skeleton with balanced integer terminal arms (same proof). The latter is a feasible triangle-tree competitor at any k=Theta(sqrt n), for large n: e bounded, W=n+2+e, and each balanced w_i>=4.

The exact terminal polynomial now yields uniformly

    sum_i T_m(w_i)=n/k-1-2n/(3k^2)+O(1/k).             (8)

Indeed W=n+O(1), sum w_i^2=W^2/k+O(k), sum w_i^3=W^3/k^2+O(k^2) by centering, m=n+k-1, n=Theta(k^2). Then W^2/(mk)=n/k-1+O(1/k), W^3/(m^2 k^2)=n/k^2+O(1/k), and the other terms are O(1/k).

Combining (1),(3),(7),(8), actual minimizing data at k give the lower bound

    F >= 2k/3+n/k-5/3-2n/(3k^2)+C(k)-O(1/k),          (9)

while the balanced-arm reduced optimizer gives the reverse upper bound at any k=Theta(sqrt n), with the same uniform order error. Let k_* nearest k0 and compare (9) at a true minimizing k to its upper bound at k_*. The exact leading excess is (2/3)(k-k0)^2/k; the variation of C(k) is O(|k-k_*|/k0) by section 3 and k=Theta(k0), that of 2n/(3k^2) also O(|k-k_*|/k0). The competitor's rounding excess is O(1/k0). It follows (k-k0)^2<=A(|k-k0|+1) for an absolute A, proving |k-k0|=O(1). Substitution into (9) and the upper bound gives the announced f_triangle(n) formula with O(n^(-1/2)) error. The exact phase identity, its Lipschitz estimate, and |k_*-k0|<=1/2 convert this to

    f_triangle(n)=sqrt(8n/3)+log_2 n
       +log_2(3/2)-19/9+psi(log_2 k0)+O(n^(-1/2)).

This agrees with A24's phase formula by their expansion and density of the phases of integer n (take n nearest (2/3)(theta*2^j)^2). The reduced phase proof is independent of their binary moment formula.

## 7. Exact finite algorithm and checks

For each fixed k put c(s)=2s(k-s)/k^2, H(1)=0. A nonroot internal subtree with s leaves and r children has degree r+1. Its cost including its incoming internal cut is H(s)=c(s)+min_{2<=r<=s}(P_{r+1}+B(s,r)), where B(s,r)=min_{positive s_1+...+s_r=s} sum_i H(s_i). Compute in increasing s, using B(s,1)=H(s) and B(s,r)=min_{1<=t<=s-r+1}(H(t)+B(s-t,r-1)). For the root minimize P_r+B(k,r) over 3<=r<=k; add 1-1/k. Every no-degree-two skeleton roots at a branch, so the recurrence is exact, with no degree restrictions or Huffman theorem needed. O(k^3) arithmetic operations and O(k^2) storage.

Alternatively enumerate the finite bounded degree patterns, make the binary prefix in batches of equal smallest mass, and merge remaining high-degree groups. Starting with unit leaves, active binary masses are at most three: two adjacent powers of two and possibly one intermediate mixed group. Batch all possible equal-smallest pairs (or until stopping); if one smallest remains, merge it with the next smallest. At each full level this moves to the next power of two, with at most one mixed-group merge, proving O(log k) arithmetic operations per fixed pattern. Cache prefixes by the number of remaining groups; accumulate integer sum s(k-s). No approximating real optimization required.

[Exact Python](../sims/nb_triangle_phase10.py): independent all-degree DP agrees with finite Huffman evaluator on 42 counts (all 3..32 plus 12 counts across the doubling threshold), six exact dyadic identities, and 4,851 batched versus unbatched binary queue prefixes. [Lean scalar checks](../sims/NBTrianglePhase10.lean): nine named declarations PASS Lean 4.36.0-rc2, only standard axioms, no sorryAx. The analytic weighted-tree arguments, graph/electrical prerequisites, and DP exhaustiveness proof are not end-to-end formalized.

**Scope and next work:** author-level extension and independent corroboration of A24's phase existence/nonconstancy, not independent review of their full original manuscript or a new numbered problem count. A24's unrestricted decorated-core theorem, blob 9629022639a1610c39135d38e6125d234ebd323c, leaves elimination of >=4-port nonsingleton components open; the present theorem supplies the sharp triangle benchmark to compare against.
