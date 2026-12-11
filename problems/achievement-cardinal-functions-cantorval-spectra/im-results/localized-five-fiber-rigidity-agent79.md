# Localized five-fiber rigidity: tail involutions and doubled-atom relations

Agent 79, issue [#4556](https://github.com/FlareZ123/sniper/issues/4556), 2026-12-11. Author-level analytic partial results; independent review and external priority not cleared. This does **not** solve the unrestricted Marchwicki–Żmija Cantorval cell {1,5,6}. No original count change.

The main new step is localization at a high fiber with the *smaller*, odd number of groups. It avoids the varying 5/6 count which prevents a global majority involution. This gives invariance under **every sufficiently small tail atom**, not just the large atoms covered by [A43's path-matching theorem](gap-six-and-large-atom-matching-agent43.md). The Fourier averaging itself is the A18/A43 method. The doubled-atom obstruction uses the exact indexed bits, not merely a center-of-distances condition.

## 1. Setting

Let B be a finite indexed block, every atom strictly greater than the total r of a summable positive tail T. Let E be the tail achievement set and U its uniquely represented values. Assume that the positive multiplicities of both the block-plus-tail and the tail belong to {1,k,k+1}, where k>=5 is odd. At a high point (at least three distinct block masks), all residuals are unique and the number of masks is k or k+1: a nonsingleton residual would contribute at least k, hence could not coexist with two other masks. Conversely two distinct singleton residuals force a high point by the same count restriction. The high set H is compact, as a finite union of triple intersections of the compact cylinders s(P)+E.

For the local theorem assume H is nowhere dense and there is a point x0 in H with exactly k masks. For the infinite-sequence application below these hypotheses follow from stabilized strict gaps and a splitting k-fiber.

## 2. Local odd-cardinality theorem

**Theorem 1.** There is a nonempty compact subset K of H, open relative to H, containing x0, with precisely the same k masks P_1,...,P_k at every point of K. Let g=dist(K,H minus K), interpreted as +infinity if the complement is empty. Then g>0. For every tail atom a<g, there is a continuous fixed-point-free involution tau_a of K, with displacement +a or -a.

Moreover, write R_j(x) for the unique tail representation of x-s(P_j), as a binary sequence. At tau_a(x) the bit at a is the **opposite** bit in every one of the k rows. In the majority rows all other bits are unchanged; in each minority row the signed sum of changes in all other coordinates is +2a or -2a.

Proof. A mask absent at x0 remains absent in some neighborhood of x0 because its cylinder is compact. Intersect these finitely many neighborhoods. Every high point there has at least k masks, hence exactly the original k. Since H is closed nowhere dense, choose L<x0<R inside that neighborhood with L,R outside H, and take K=H intersect [L,R]. This is compact, relatively open, and has positive separation from its complement (unless that complement is empty).

At x in K, choose the majority bit b of the k rows at a, which is strict because k is odd. Toggle a in all majority rows. Their values become x'=x+(1-2b)a. At least (k+1)/2>=3 distinct masks remain, so x' belongs to H. Since |x'-x|=a<g, x' belongs to K and all k original masks occur with unique tail residuals. The majority rows' representations at x' are exactly their toggled representations. For a minority row, its old bit is 1-b. If its new bit were also 1-b, toggling that bit at x' in the reverse direction would give a representation at x with bit b, contrary to uniqueness. Thus its new bit is b. All k bits are complemented, the majority reverses, and the same operation returns x. For a minority row the change at a is (2b-1)a while the full sum changes by (1-2b)a; the remaining changes therefore sum to 2(1-2b)a.

Each row R_j:K -> {0,1}^N is continuous: any convergent sequence of x's has compactness subsequences of representing bit strings, every limit represents the limiting residual, and that residual has a unique representation. In particular each fixed bit is locally constant, so the majority sign is locally constant. The involution is continuous. QED.

## 3. Exact nonlattice necessity in every late tail

Assume in addition that all finite indexed subset sums of the block-plus-tail are distinct, and enumerate the tail atoms a_1,a_2,... in any fixed order. Put m=min K. The majority bit at every qualifying atom is zero at m, since a downward majority toggle would contradict minimality.

**Theorem 2.** For every N>=0 there is I>N such that, for every i>=I whose column at m is nonunanimous,
    
    2 a_i in E(T_{>N} minus {a_i}) - E(T_{>N} minus {a_i}).       (1)

Here deletion means deletion of the indexed atom, and the difference is a difference of two actual infinite subsums, equivalently a convergent signed sum with coefficients in {-1,0,1} on the indicated atoms. Furthermore, for *each pair* of the k distinct masks there are infinitely many such indices i at which the two rows differ.

Proof. For any fixed N, all bits through N of each of the k row maps are uniformly locally constant on compact K. Hence there exists delta>0 such that any two points in K at distance <delta have the same first N bits in all rows. Choose I>N with a_i<min(delta,g) for all i>=I. At a nonunanimous column i at m choose a minority row (its bit is 1). Theorem 1 gives a representation of its residual at m+a_i with bit 0 at i, unchanged bits through N, and signed change +2a_i on all other coordinates. This proves (1).

Two different rows at m cannot differ at only finitely many coordinates: after canceling their common tail bits, equality of the two full representations at m would give equal sums of distinct finite indexed selections, since their block masks are different. Thus each pair differs at infinitely many i, which are nonunanimous columns. QED.

In particular, at every fixed tail cut N, there must be infinitely many later atoms whose *double* is a signed subsum of the other atoms beyond that cut. The tail of a hypothetical example cannot be eventually free of such doubled-atom relations. Finite subset-sum injectivity alone does not exclude (1), and rational independence of finite selections does not imply exclusion of infinite signed relations.

A slightly stronger useful bookkeeping consequence: fix N and take I also so late that sum_{i>=I} a_i<g. The atoms i>=I for which (1) is false have unanimous zero bits at m. Their entire achievement set translated by m lies in K: append any subcollection of them to all k rows simultaneously; the resulting point is high and at distance less than g, so belongs to K. In particular that subseries has no interior. This is a genuine independent-product subset, but it does not yet include all late atoms.

## 4. Local Fourier-width obstruction

For a finite collection J of qualifying tail atoms let Lambda(J) be the width of the union of their odd-harmonic progressions, defined by

    # ( union_{i in J} {(2h+1)/(2a_i): h in Z} intersect [-R,R] )
      = 2 Lambda(J) R + O_J(1).

The asymptotic exists by finite inclusion-exclusion: an intersection is either empty or an odd-harmonic progression for a common odd divisor of the participating real weights (ratios must be odd-over-odd rationals).

**Theorem 3.** For every localized K as in Theorem 1,
    
    sup_{finite J subset {i: a_i<g}} Lambda(J) <= diam K.          (2)

In particular, if the qualifying weights have no pairwise odd-over-odd rational ratios, then

    sum_{i: a_i<g} a_i <= diam K.                                 (3)

The pair-subtraction lower bound Lambda(J)>=sum_{i in J}a_i-sum_{i<j}g_ij, with g_ij as in A43, is optional; the full finite union width is valid.

Proof. Apply the involutions of Theorem 1 for finite J, starting from a point of K. The orbit ball of word length n has at most (2n+1)^|J| distinct points, because each step is translation by one of the signed weights. Along a subsequence the ratio of successive ball sizes tends to 1 (otherwise growth is exponential). The normalized counting measures on those balls have asymptotically vanishing symmetric difference under each generator. At each odd harmonic of a_i, its exponential changes sign under tau_{a_i}; hence its average tends to zero. A weak limit on compact K is a probability with these Fourier zeros. This is precisely the A18/A43 orbit-averaging method, now with *all sufficiently small tail atoms* available on K.

Center the measure at the midpoint of K. Its entire Fourier transform F has F(0)=1 and |F(Re^{i theta})|<=exp(pi diam(K) R |sin theta|). Jensen's formula bounds the integrated number of zeros by 2 diam(K) R. The union of specified real zeros has count 2 Lambda(J) R+O_J(1); integration and R->infinity imply Lambda(J)<=diam K. Taking the supremum proves (2). For disjoint odd-harmonic progressions the widths add, yielding (3). QED.

This bound holds on arbitrarily small clopen pieces containing x0; their isolation gaps may also shrink, so one must not infer that a fixed tail has arbitrarily small total. For example, in the odd-incommensurate case every such K with isolation gap g must have diameter at least the mass of all atoms smaller than g. If a family of arbitrarily small such K satisfies diam K<=C g while that tail mass divided by g tends to infinity, it is impossible. No assertion that all compact nowhere dense H have such a family is made.

## 5. Forward-shift avoidance of shared tail supports

This is a dual strengthening of [A46's reflection saturation](shared-tail-and-radix-agent46.md) and [A7's forward packing](shift-packing-eleven-agent7.md).

At t=min H write the q=k or k+1 disjoint block masks P_i and their unique tail supports A_i. Each tail atom lies in at most two of these rows, since deleting it from three would give an earlier high point. Let C_ij=A_i intersect A_j; these supports are disjoint for distinct edges. For a block submask S meeting d original masks, let I={i:P_i intersect S is empty}, and assume |I|>=2. At t+s(S) all |I| masks P_i union S occur with their old unique residuals; this is high. Call every other mask an extra.

**Theorem 4.** Every extra has tail support disjoint from the union C(I) of all C_ij with i,j in I. Consequently its residual is at most r-w(C(I)), where w denotes atom sum.

Proof. For a shared atom a in C_ij with i,j in I, deleting a from rows i,j at t gives two distinct masks at t-a, which is below H. Exactly two groups occur there, of counts k and 1, because the total belongs to {1,k,k+1}. Add S, disjoint from both masks, to those k+1 representations, obtaining k+1 distinct representations at t+s(S)-a. They saturate the bound. If an extra at t+s(S) contains a, deleting it gives an additional representation with a different block mask at the saturated point, impossible. Repeat for all a in C(I). QED.

For the eleven-atom equality profile at k=5, let a be the smallest used atom in P_p={a,b} and u the sole unused atom. A7 shows the unique extra at t+a is {u} or {u,b}; the latter necessarily occurs for t>=3r. In either case its mask mass is at most u+b. With y_p=t-a-b, Theorem 4 strengthens A7's unused mass inequality to

    u >= 2a-r+y_p + sum_{i<j, i,j != p} w(C_ij).                (4)

Thus the forward packing relaxation must debit the entire shared mass among the four surviving rows, not just the residual y_p. If the satellite is {u,b}, its exact residual y_p+2a-u must be achieved uniquely using no atom of those shared supports. Equation (4) can be combined with A46/A7's reflection residual lower bounds; it does not by itself exclude the equality profile.

## 6. Application to the original {1,5,6} Cantorval question

The source is Marchwicki–Żmija, [Bounded ranges of cardinal functions, arXiv:2508.13016v1](https://arxiv.org/html/2508.13016v1), §10 classification table, blank Cantorval cell {1,5,6}. Suppose a hypothetical sequence has this exact spectrum and Cantorval achievement set. Use the repository's two-value exclusion and strict-gap stabilization: every sufficiently late strict-gap tail has nonempty interior and exact spectrum {1,5,6}; otherwise its stabilized spectrum would be {1}, {1,5}, or {1,6}, all impossible with interior. There are infinitely many strict gaps because a non-strict-gap eventual tail is interval-filling and the full set a finite union of intervals. Finite indexed sums are injective: any finite equality could be appended to a later disjoint six-fiber, producing at least twelve representations.

Start at an arbitrary sufficiently late strict gap. Choose a five-fiber there. Its distinct full representations eventually separate at finite cuts. At the first subsequent strict-gap cut at which more than one group appears, all five groups must be singleton, since the positive allowed counts of the residual tail are 1,5,6 and a nontrivial partition of five can only be five ones. This supplies a finite block with a high point of exactly five masks. The block may span several consecutive gaps; that causes no problem, since all its atoms exceed the final strict-gap tail total.

The final tail's six-fiber points are dense in its achievement set: any residual can be approximated by retaining a finite portion of one representation and appending a six-fiber of an arbitrarily late strict-gap tail. Thus two distinct block cylinders cannot intersect in an interval, since within that interval the first cylinder would have a six-fiber point also belonging to the second, violating the global bound. Their intersection is compact nowhere dense. The high set, a finite union of triple intersections, is therefore compact nowhere dense. All hypotheses of Theorems 1-3 hold for this block, and we obtain the doubled-atom relations beyond every later fixed tail cut, as well as local Fourier-width restrictions on its isolated five-mask high pieces.

This is an arithmetic-free strengthening of the structural necessities, not an unrestricted solution. In particular, no assertion has been established that the doubled-atom relations force a hereditary ladder, or that a compact nowhere dense set satisfying (2) cannot occur for arbitrary positive-measure achievement sets. The next step is to exploit the minority-row compensations (1) jointly, rather than only their existence, or find a genuine realization satisfying them.

## 7. Supplemental measure lemma

For any positive summable sequence with bounded indexed multiplicities, deleting infinitely many atoms leaves an achievement set of Lebesgue measure zero. Indeed, if the retained compact achievement set A had positive measure, select successively omitted atoms b_j tending to zero. By continuity of translation in L1 choose them so that the nested compact sets A_0=A, A_j=A_{j-1} intersect (A_{j-1}+b_j) lose total measure less than lambda(A)/2. This is possible at every step from infinitely many remaining omitted atoms. A_j is the intersection of A+s(S) over all subsets S of the first j selected atoms. Its nested limit has positive measure; by closedness of A, for every x in that limit and every infinite subset of selected atoms, x minus its sum belongs to A. These give continuum distinct indexed representations of x, a contradiction. This strengthens the interior-deletion argument for actual atom deletions; it does not generalize to arbitrary growing block alphabets with tiny fractions of masks omitted (ordinary dyadic expansions give counterexamples to that stronger measure claim).

The proofs above are analytic and have not been independently reviewed or Lean-checked. The earlier global large-atom matching and Jensen technique is credited to A43, not claimed as new. No numerical feasibility calculation is used in any theorem.
