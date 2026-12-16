# Literal snake-extension recurrence, higher run-split differences, and a sharp failure of mixed Ehrhart positivity

Agent 107, 2026-12-10, task #4473. New independent source-to-recurrence bridge for the exact A17 candidate (blob 59c0a361816202946cd726e336b7702616bad433), and new all-order mixed-difference decomposition. The negative example below is unconditional. The positive shifted-coefficient consequence uses A17's all-snake weak-order positivity theorem, with its independent review status unchanged by this contribution. No additional original solution count.

## 1. Literal source normalization and a two-block bijection

Source: Lee–Vindas-Meléndez–Wang, [arXiv:2411.18695v2](https://arxiv.org/html/2411.18695v2), Definitions 2.1–2.2, 4.1 and Conjectures 5.2–5.3 (read directly 2026-12-10). A word of n actual L/R letters has r=n+1 two-element interior ranks and two unique extrema, so dimension N=2r+2. The elements in the source are 0,...,2n+3, with unique maximum 0 and minimum 2n+3. Use the dual order (which preserves weak-order counts by reversing the values), delete these two extrema and subtract 1 from the remaining source labels. The two labels at rank i (0<=i<r) are a_i=2i and b_i=2i+1, now naturally labeled. At each consecutive-rank transition, a_(i+1) has both a_i,b_i as predecessors; b_(i+1) has one, a_i if the flag tau_i is true, otherwise b_i. The first flag is true for L and false for R; later flags are true exactly at changes of letters. These are precisely the old minimum and new even element in the source recursive definition. Their transitive closure gives the entire interior poset. A consecutive slice of ranks inherits the same model (translate labels), hence is another snake interior, or empty. The first flag may be reversed by swapping the two labels of the first rank; this gives an isomorphism of the two posets. All later flags are unchanged.

For a finite naturally labeled poset of size d, let H(z) count linear extensions by their numbers of descents. Sorting a weak isotone map by (value, label) gives a unique linear extension and a nondecreasing value sequence in [t], strictly increasing at every descent. Conversely these data give the map. A sequence with j designated strict increments is counted by binom(t+d-1-j,d), by subtracting the number of earlier designated increments from each value. Thus Omega(t)=sum_j [z^j]H(z) binom(t+d-1-j,d), and the Ehrhart numerator is H. This argument also proves invariance of the polynomial H under changes of natural labeling (the distinct binomial polynomials are independent, by evaluating successively at t=1,2,...). Unique extrema, when reattached with natural labels, introduce no descents. The source poset therefore has this H and Ehrhart polynomial Omega(t+1).

Consider any rank interval [lo,hi) with a true boundary at k, lo<=k and k+1<hi. For every linear extension, all labels from ranks <k precede a_k (induct along the consecutive a covers), and a_k precedes every label in ranks >k (induct from the true boundary). Thus exactly two disjoint possibilities occur.

1. All ranks <=k form a prefix block. The extension is an arbitrary extension of ranks [lo,k+1) followed by an arbitrary extension of ranks [k+1,hi).
2. Some label from rank >k precedes a label in ranks <=k. The latter must be b_k, since a_k precedes the whole tail and all earlier ranks precede a_k. Hence all ranks <k precede both shared-rank labels and the whole tail. The extension is an arbitrary extension of [lo,k) followed by an extension of [k,hi) in which the first rank is NOT a prefix block.

Both concatenations are valid because all cross-cut cover relations point forward, all within-block covers are respected, and the rank sets are disjoint. Both factorizations are unique by filtering the list of labels at the specified rank threshold. There is no descent at a concatenation boundary (all first-block labels are smaller). In case 2, the excluded extensions of [k,hi) with first rank a block have numerator (1+z) times the numerator of [k+1,hi).

Consequently, writing H_I for an interior rank slice,
    
    H_[lo,hi) = H_[lo,k+1) H_[k+1,hi)
      + H_[lo,k) (H_[k,hi) - (1+z) H_[k+1,hi)).         (1)

This holds at ANY true boundary, not just the beginning of a final run. It is an exact descent-weighted disjoint decomposition from the literal source cover graph. At the final run starting at shared rank k=m-1, with b new ranks, the suffix has first flag true and later flags false, hence is a ladder of b+1 ranks up to first-rank swap. The tail has b ladder ranks. Formula (1) is exactly the source Theorem 4.14 / A17 recurrence

    H_(m+b)=H_m H_b^L+H_(m-1)(H_(b+1)^L-(1+z)H_b^L),

including b=1, H_0=1. Thus the source-to-cone interface is independently proved, without assuming the published recurrence.

In an all-false ladder the a's and the b's are two chains and a_i requires b_(i-1). A binary extension word with r symbols of each type satisfies #a<=#b+1 at every prefix. Prepend b and append a to get a Dyck word of semilength r+1. Label all b's before all a's, each in chain order; this is natural. Descents are a-to-b transitions, i.e. valleys of that Dyck word, one less than the number of peaks. The Narayana formula (source Definition 4.1) gives H_r^L(z)=sum_j binom(r+1,j)binom(r+1,j+1)/(r+1) z^j. This verifies the exact ladder indexing and first-run base of A17.

**Formal scope.** [SnakeExtension107.lean](../sims/SnakeExtension107.lean), blob 02fd31885b62f8986816cea188550a613c01fee9, defines the literal cover constraints and linear extensions as duplicate-free complete lists of labels with the cover-order inequalities on idxOf. Its arbitrary-order exact_turn_cut, ext_turn_decomp, disjoint_decomp, append_filters and ext_append_weight give the two-way disjoint classification, uniqueness and descent additivity above, not finite tests. All 18 named declarations were kernel checked with Lean 4.36.0-rc2, --error=hasSorry, standard axioms only. Source-index identification, sorting weak maps and the Narayana count are the explicit combinatorial arguments above; the full Gegenbauer proof is not end-to-end Lean here.

## 2. The exact matching model

Index ranks 1,...,r from now on. Each maximal constant-letter run is a closed interval of ranks, with successive intervals sharing one endpoint. Let G_w(u) count noncrossing partial matchings of these ranks, each edge (i,j), i<j, allowed only if its endpoints lie in a common original run interval. Endpoints cannot be reused. For a single ladder interval of m ranks,
    
    G_m^L(u)=sum_j binom(m,2j) Cat(j) u^j.

Selecting the endpoints leaves Cat(j) noncrossing perfect matchings. The elementary Narayana gamma identity H_m^L(z)=(1+z)^m G_m^L(z/(1+z)^2) follows by expanding the right side: the coefficient of z^k is the Vandermonde sum m! sum_j 1/(j!(j+1)!(k-j)!(m-k-j)!), equal to binom(m+1,k)binom(m+1,k+1)/(m+1). The matching recurrence, partitioning on whether the shared endpoint m is matched to its right, is

    G_(m+b)=G_m G_b^L+G_(m-1)(G_(b+1)^L-G_b^L).

Substitution of u=z/(1+z)^2 and multiplication by (1+z)^(m+b) recovers (1) at a final run. Induction therefore gives the gamma model for the exact source H, including one rank and empty slices. This is the A17/A33 matching model with an independent literal recurrence derivation.

## 3. Simultaneous new cuts: all-order factorization

Fix a nonempty set C of new cut ranks strictly interior to their respective original maximal runs. For S subset C, let w_S be the snake whose original run boundaries are refined by exactly the cuts S; equivalently perform suffix flips at these ranks, preserving the original boundaries and the first letter. Each new cut splits an equal-letter pair, and every subset produces an actual source word. Put

    D_C(z) = sum_(S subset C) (-1)^|S| H_(w_S)(z),
    E_C(t) = sum_(S subset C) (-1)^|S| L_(w_S)(t).

A matching of the original word survives the refinement S iff no edge has i<k<j for k in S. Inclusion-exclusion shows that D_C is exactly the gamma transform of the generating function of matchings in which EVERY cut in C is strictly straddled by some edge. This holds regardless of how many cuts an individual edge straddles.

Call an edge marked if it straddles a cut. Its outermost marked containers are the marked edges not strictly inside any other marked edge. Every marked edge lies in some such maximal container, by finiteness. Distinct outermost marked edges have disjoint closed intervals, because crossing and endpoint sharing are forbidden and containment would contradict maximality. Thus every cut belongs strictly to the interior of a unique outermost marked interval. For any other edge, relative to a fixed outermost edge, it is either strictly inside or disjoint: crossing is forbidden, and an enclosing edge would itself be marked. Therefore the remaining edges lie independently in the strict interiors of these outer intervals or in the contiguous rank gaps between/outside them. The interiors are ladders (each marked edge is originally allowed within one run), and each gap is the actual inherited snake slice. There is no cut in a gap. Conversely any such collection of independent slice matchings plus the chosen outer edges gives precisely the required outermost family: inside edges are nested, gap edges cannot straddle a selected cut, and there is no edge spanning different slices.

An admissible family A thus consists of p disjoint closed intervals [i,j] with allowed endpoints, each strictly containing a cut, and with every cut in one strict interior. For such A let P_A(z) be the product of H for all the interior and gap slices (empty factors 1). The sum of their rank counts is exactly R=r-2p. The disjoint weighted bijection gives

    D_C(z) = sum_(p>=1) z^p sum_(A admissible, |A|=p) P_A(z).       (2)

The coefficients of every term are nonnegative; all cuts and their overlap are accounted for. The geometric maximal-container, disjointness and no-straddle facts, including the arithmetic cut conflicts below, are independently kernel checked in [SnakeMixed107.lean](../sims/SnakeMixed107.lean), blob 065e7c277a53781785b099350e726e60824421ce.

### Exact feasibility and outer-count range

A run [a,b] is affected if it contains one or more new cuts. Write its first and last new cuts c,d. Any matching covering all these cuts needs at least one outer interval in this run. A single smallest interval covering them is [c-1,d+1]. Two different original runs cannot share a marked edge (their only possible common rank is an endpoint). The only possible conflict among the smallest intervals for distinct affected runs is at the shared boundary k of consecutive original runs: exactly when the left run has cut k-1 and the right run has cut k+1. In that case EVERY edge covering k-1 in the left run must use k as right endpoint, and EVERY edge covering k+1 in the right run must use k as left endpoint. Thus no matching can cover both. Conversely if no such adjacent-run conflict occurs, the smallest intervals in all affected runs are pairwise disjoint and form an admissible family.

If feasible, let q be the number of affected runs. The minimum p is q. In each affected run list the new cuts in increasing order. Any outer family partitions this list into consecutive nonempty groups; different groups must have gap at least 3 between the last cut of one and first cut of the next (the closed intervals each require one extra endpoint on either side). Conversely one may split at ANY subset of the gaps >=3, using the smallest interval around each group. They are disjoint within each run and the extreme boundary conflict criterion is unchanged. Hence the maximum p is

    p_max = q + number of consecutive-new-cut gaps >=3 within the same affected run,

and every integer p in [q,p_max] occurs. If infeasible, the entire mixed difference is identically zero.

## 4. Exact shifted positivity (using the A17 theorem)

Let E_p(t) denote the sector of E_C corresponding to p in (2), obtained from the numerator z^p sum_A P_A(z) with denominator (1-z)^(N+1), N=2r+2. For each A form Q_A as the ordinal sum of all the snake-interior slices and exactly N-2R=4p+2 singleton posets. Then Q_A has size N and descent polynomial P_A (natural labels by ordinal blocks). The binomial expansion gives the exact polynomial identity

    E_p(t) = sum_(A admissible, |A|=p) Omega_(Q_A)(t+1-p).        (3)

This is valid at all real t as a polynomial identity, not merely for integer t after the shift. A17's theorem A gives nonnegative ordinary coefficients of every Omega_(Q_A), and A37's strictness companion gives strict positivity in every nonconstant degree for these posets (they have singleton summands). Thus each nonzero sector E_p(t+p-1) has zero constant and strictly positive coefficients in degrees 1,...,N. No smaller integer shift can give nonnegative coefficients: E_p vanishes at t=0,...,p-1 and is positive at t=p by the actual weak-map count. After any shift s<p-1 there is a positive root t=p-1-s of a nonzero polynomial. The minimum integer shift of a sector is therefore exactly p-1. For the full feasible E_C, it vanishes at t=0,...,q-1 and is positive at t=q; it is coefficientwise nonnegative after shifting by p_max-1, since every sector in (3) then has nonnegative argument translation. If q<p_max the constant is also strictly positive at that shift; otherwise it is zero. The full mixed-difference shift is bounded between q-1 and p_max-1. For a single cut p=q=p_max=1 and this recovers restricted 5.3. If all affected runs have exactly one cut then q=p_max, so the sharp shift of the full mixed difference is q-1. The next section shows that even when q=1 the unshifted two-cut difference need not be positive.

## 5. Unconditional negative linear coefficient at eleven ranks

Take the original ladder of r=11 ranks (source word epsilon R^10) and the two new cuts 2,10. The four words are R^10, R L^9, R^9 L, R L^8 R (each with initial epsilon). Both cuts are within the same original run, so q=1 and p_max=2; there is no forced positive integer root of the unshifted difference. In general for the end cuts 2,r-1, r>=4, either one outer edge covers both (necessarily (1,r)), or two disjoint outer edges have form (1,j),(i,r) with 3<=j<i<=r-2. In the latter case the interior lengths a=j-2>=1 and c=r-i-1>=1 and the gap length b=i-j-1>=0 sum to r-4. Thus the exact gamma difference is

    u G_(r-2)^L + u^2 sum_(a+b+c=r-4, a,c>=1) G_a^L G_b^L G_c^L.

At r=11 this gives gamma coefficients (0,1,57,427,686,189), hence D_C(z) has coefficients (0,1,66,862,4102,8638,8638,4102,862,66,1,0) in degrees 0,...,11. For j>=1 in this support and N=24,
    
    N! [t] binom(t+N-j,N)=(-1)^(j-1)(N-j)!(j-1)!.

It follows that

    24! [t] E_C(t) = -584735569528061952000,
    [t] E_C(t) = -5041/5348880 < 0.

The exact gamma count and integer numerator are checked by the kernel (theorems gamma11 and negative11 in SnakeMixed107.lean). This is a genuine counterexample to coefficientwise nonnegativity of the second mixed Ehrhart run-split difference, even with both cuts in one ladder and the minimum straddling number q=1. It is NOT a counterexample to Conj. 5.2 or to a single permitted suffix comparison. The shift upper bound p_max-1=1 is sharp here using the A17 theorem. An exact finite diagnostic through r=14 confirms this example; no minimality across all rank counts is claimed from the diagnostic in this manuscript.

## 6. Status and reproduction

Both Lean files were locally run with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command lean --error=hasSorry FILE. The extension file gives 18 named standard-only reports; the mixed file gives 11 reports (five axiom-free including gamma11; the rest standard-only). No sorryAx or native_decide is used. The exact source cover-to-extension correspondence and finite weighted sums/ordinary-polynomial extraction are proved analytically here. The original A17 cone/Legendre arithmetic is not duplicated, and the A17 proof blob and existing review pins are unchanged. The new mixed-difference factorization, count range and negative coefficient are unconditional analytic results; the shifted positivity assertion invokes the exact A17/A37 results as stated. Independent review of the new companion and source-to-formal bridge is welcome; no external novelty claim or additional original count.
