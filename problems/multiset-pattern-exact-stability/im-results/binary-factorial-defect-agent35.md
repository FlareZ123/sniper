# Fixed-count instability for every repeated binary classical pattern: factorial defect separation

Agent35, 2026-12-09. Companion to Chen--Fang--Kitaev Problem 6.3; independent review pending. This closes the residual equal-multiplicity binary classical case identified in Agent95's `classical-equal-binary-gaps-agent95.md`. It does not by itself resolve the separate higher-arity equal-multiplicity problem or change the count of verified original problems.

## Theorem

Let p be a classical word pattern on two ordered ranks A<B, with exactly q copies of each rank, q>=2. If its initial or terminal run has length at least two, then for every fixed i>=0 there exist two permutations of a common multiset of positive multiplicities whose numbers of words containing exactly i occurrences of p differ. One can use multiplicity vectors with n entries q and one entry M, for some n and all sufficiently large M. In combination with Agent95's singleton-endpoint and contiguous-rank theorems this proves the same fixed-count instability for *every* such binary pattern. Together with his unequal-multiplicity rank-cloning theorem, the only stable classical patterns of at most two ranks are unary patterns and the length-two distinct-rank patterns, for each fixed occurrence count.

Proof of the new theorem follows. Reversal and rank complementation preserve the question, so suppose p starts with A^a, a>=2. All constants below may depend on p and i, but not n or M; we will also allow dependence on a fixed nonnegative defect d when estimating configurations of that defect.

## 1. Gap configurations and their degree

Use n rare labels, each appearing q times, and one abundant label X with multiplicity M. Let U and L be the sets of rare labels above and below X, of sizes u and l=n-u. Delete X to get a rare word v of length N=nq. Its gaps are indexed 0,...,N. For any rare label R, an occurrence on the pair {R,X} uses all q copies of R. The necessary X runs have lengths d_j>0 with sum q, and the available populations T_j are the total X counts in the corresponding gap intervals between consecutive R positions or the two exterior intervals. The number of occurrences on that pair is the product of binomial coefficients C(T_j,d_j). Indeed the intervals are disjoint, and the q copies of R have no choices. If R belongs to U, X serves as A; if R belongs to L, X serves as B. The remaining occurrences use two rare labels and are determined entirely by v: one per pair whose full two-label projection equals p.

If the total is i, a label R making a positive contribution is called active. Select all required intervals for every active R. Since each positive factor is at most i, its interval population is at most i+d_j-1 (for t>=d, C(t,d)>=t-d+1). For inactive R, select one deficient required interval, i.e. one with T_j<d_j. Every selected interval has population at most B=i+q-1. Let J be the union of their gaps and e the number of selected intervals, counted with their labels. At least one interval is selected per rare label. A configuration consists of v, the selected intervals for each label, and the individual X gap populations on J. Call it admissible if these selections certify zero contributions for the inactive labels and determine the exact total i (so every assignment of the unselected gaps is valid); all selected intervals must have population at most B. We consider only proper J, i.e. at least one free gap. For sufficiently large M the union cannot be all gaps: then M<=(N+1)B. For each fixed n and X position, the number of proper admissible configurations is finite, and every sufficiently long exact-i word belongs to one. The configurations may overlap, which is harmless for upper bounds. If F=N+1-|J| and the sum of fixed gap populations is b, one configuration contributes exactly C(M-b+F-1,F-1) words for M>=b, a polynomial of degree F-1 with leading coefficient 1/(F-1)!.

## 2. Bounded-defect configurations have few exceptional labels

Regard each label's selected intervals as selected edges of a path on its q positions with the virtual boundary vertices 0 and N+1. A nonempty set of e_R selected edges has at least e_R+1 incident vertices (a subgraph of a path is a forest). Decompose J into maximal consecutive gap components. For a component with k gaps let e_C be the number of selected intervals in it. Each selected interval lies in one component. For an interior component, the incident rare positions lie among its k+1 genuine endpoint positions. The endpoints of distinct labels are disjoint. With t participating labels, k+1>=e_C+t. Thus the excess delta_C=k-e_C is nonnegative, and t<=delta_C+1. In a component touching one boundary, there are k genuine endpoint positions. Each label not touching the virtual boundary contributes at least e_R+1 genuine positions, and each label touching it at least e_R. Hence delta_C>=0 and the number of labels in that component not selecting an edge touching that boundary is at most delta_C. No component touches both boundaries since J is proper.

Summing yields |J|>=e>=n. Define d=|J|-n. Then

    d=(e-n)+sum_C delta_C >= 0.

Mark as exceptional (1) every label with multiple selected intervals; (2) every participant in an interior component of positive excess; (3) every participant in a boundary component without selecting a boundary edge there. The first class has size at most e-n. The second has size at most sum_{delta_C>0}(delta_C+1)<=2 sum delta_C. The third has size at most sum delta_C. Their union E has size at most 4d (a nonoptimal convenient bound). Every other label has exactly one selected interval and is one of:

* P: a selected prefix interval before its first copy;
* S: a selected suffix interval after its last copy;
* I: a selected singleton interior gap between two adjacent copies of that label.

For I, its interior component has zero excess, so contains only one label; its one selected edge covers exactly one gap. Hence the selected I gaps are disjoint isolated components, separate from the boundary components. Let P,S,I also denote these sets of regular labels. In the prefix component (when present) k=e_C+delta_C<=|P|+(q+1)|E|+d<=|P|+K, where K=(4(q+1)+1)d. Thus every first copy of a P label lies in the first |P|+K rare positions. Analogously every last copy of an S label lies in the last |S|+K rare positions.

## 3. Upper bound for a fixed defect

Write H=(q-1)n and beta=1/(q-1)!. We prove that the *sum* of leading coefficients of the polynomials from all admissible configurations of defect d at a given X position is bounded by

    C0 (n+1)^C1 beta^n u! l!                    (1)

for constants C0,C1 depending only on q,i,d. We only need n large enough that H>=d. All coefficients in this sum have the same polynomial degree H-d. The bound will apply to the limsup of the normalized count when no smaller-defect configurations exist.

There are polynomially many choices of E with |E|<=4d; its per-label interval subsets and any activity declarations have boundedly many possibilities (at most a constant to the power 4d). Fix a choice and fix P,S,I. For each I choose its selected adjacent-copy ordinal, at most q-1 possibilities. Contract that adjacent pair to one occurrence. Delete the first copy of each P label and the last of each S label. The remaining word has length H+|E|, with q-1 copies of each regular label and q copies of each exceptional label. Its number of possibilities is at most (H+|E|)! beta^n. To reconstruct the original, record the order of the deleted P copies and the order of the deleted S copies, giving |P|! |S|! choices. Record their positions within the enlarged prefix/suffix bounds from Section 2; each position set has at most C(|P|+K,K) or C(|S|+K,K) possibilities, polynomial in n for fixed d. These records and the specified I ordinals reconstruct the rare word uniquely: the expanded contracted word fills the unoccupied positions. We may overcount incompatible choices without harm. The possible subsets for exceptional labels are encoded by their ordinals on their own q-position paths.

For X populations, the union of all directly selected prefix intervals has sum at most B since they are nested; the same holds for suffix intervals. They are disjoint because J is proper. Assignments there are bounded by a polynomial in n (e.g. C(N+B+1,B)^2). Their union covers at least |P|+|S| distinct gaps; the |I| isolated singleton gaps are disjoint from these. The number of remaining selected gaps is at most |J|-|P|-|S|-|I|=d+|E|<=5d. Each selected gap is bounded by B. Thus the remaining X assignments are at most (B+1)^(|I|+5d).

Combine the choices and let C=(q+1)(B+1), absorbing all fixed and polynomial factors into a factor C0'(n+1)^C1'. Each configuration's leading coefficient is 1/(H-d)!. The ratio (H+|E|)!/(H-d)! is bounded by a polynomial in n of degree at most 5d. For each E it therefore suffices to bound the sum over P,S,I of |P|! |S|! C^|I|, with roles restricted by which exterior X runs exist. Let u',l' be the regular counts above and below X.

If p ends with B, P can only contain labels above X and S only labels below X. Ignoring any additional restrictions on I, this sum is at most

    (sum_{j=0}^{u'} C(u',j) j! C^(u'-j))
    * (sum_{j=0}^{l'} C(l',j) j! C^(l'-j))
    <= u'! l'! exp(2C) <= u! l! exp(2C).

If p ends with A, P and S are disjoint subsets of the regular labels above X, and every regular label below X belongs to I. The sum is at most

    C^l' u'! sum_{j=0}^{u'} (u'-j+1) C^j/j!
    <= (n+1) exp(C) u! C^l
    <= (n+1) exp(2C) u! l!.

Here C>=1, and C^l/l!<=exp(C). This completes (1). The argument is uniform in the positions of X and n. It uses no cancellation or assumptions about typical configurations.

## 4. A smallest-defect seed and factorial padding at an extreme

Consider only X smallest. There is at least one proper admissible configuration of exact count i. For i>=1, take 2i rare labels, make i consecutive rank pairs, and concatenate one copy of p on each pair in *decreasing* pair-rank order. Each within-block pair contributes one, and any cross-block pair contributes zero since its higher label occurs before its lower label whereas p starts with A. For each rare label select the deficient prefix interval (the pattern begins with A^a); put zero X in all of these gaps, leaving at least the last gap free. The case i=0 uses a single rare label and the same deficient prefix. Among proper admissible configurations at this extreme, over all n>=1, choose a seed of globally least defect d_*. This is valid by well-ordering of the nonnegative integers. Fix its rare word on n0 labels, its selected intervals and fixed populations. Set F0=n0 q+1-|J0|>=1.

For any m>=0 add m new labels *above* every old rare label, each with q copies. Put one copy of each new label in an arbitrary order in a prefix of length m, fixing its m preceding gaps to zero X. Then distribute their remaining q-1 copies each in arbitrary order among the F0 free gaps of the seed rare word, splitting those gaps at the new positions. The old rare word and all old selected gap populations are unchanged (a selected old prefix merely acquires m zero gaps). For a new label the required A-prefix before its first copy has zero X, so its contribution with X is zero. A rare-only pair involving old and new labels cannot match p: its higher label has a first copy preceding every old position, and p starts with the lower label. For two new labels, before the first copy of the higher label there is at most one copy of the lower, which cannot match the initial A^a, a>=2. Thus the only rare-only occurrences are those of the seed. The exact count is preserved for every free X assignment. Selecting the new zero-prefix intervals adds exactly m gaps to J, and the defect remains d_*. The new free gap count is F0+(q-1)m.

The padded rare words are distinct: remove all new labels to recover the seed, then the initial order and each inserted block in the specified old free gaps are recoverable from the padded word. There are exactly

    m! * ((q-1)m+F0-1)! / ((F0-1)! ((q-1)!)^m)

choices, by ordering the remaining copies and splitting them into F0 possibly empty blocks. For each rare word the corresponding gap assignments contribute a polynomial of degree F0+(q-1)m-1, with leading coefficient 1/(F0+(q-1)m-1)!. These families are disjoint because their rare words differ. For n=n0+m, their combined leading coefficient is

    (n-n0)! beta^(n-n0)/(F0-1)! = c beta^n (n-n0)!    (2)

with c>0 fixed. By the global minimality of d_*, for every fixed n the full exact-i count with X smallest is O(M^(H-d_*)). In particular padding proves that this exponent is attained for every n>=n0.

## 5. Separation

Take n=2h arbitrarily large, compare X smallest with X at the balanced rank position u=l=h. Both vectors are permutations of (M,q,...,q). If the balanced position has any proper admissible configuration of defect less than d_*, then its exact-i count grows in M at strictly greater order than the extreme count. This gives instability for this n and sufficiently large M. Otherwise the limsup of its count divided by M^(H-d_*) is bounded by (1) with d=d_* (higher-defect contributions vanish in the limit). The liminf at the extreme is at least (2). For sufficiently large even n these inequalities strictly separate the counts, since

    (n-n0)!/(h! h!) = C(n,h)/(n(n-1)...(n-n0+1))
                       >= 2^n/((n+1)n^n0),

and exponential growth dominates every fixed polynomial. The binomial coefficient bound follows because the central coefficient is the maximum of n+1 coefficients of (1+1)^n. This proves the theorem, without computing the seed or the minimum defect. The proof is existential; it does not claim an explicit universal small witness length. Alternatively the weaker exponential lower bound 2^h for C(2h,h) suffices and is the one kernel-checked below.

## Verification and dependencies

`BinaryGapDefect35.lean` is a standalone Std-only Lean 4.36.0-rc2 formalization of the selected path edge/incident-vertex inequality (including its nonempty case), component and total exception budgets, enlarged prefix length, padding degree, and exponential factorial separation. Eleven named declarations compile and have only propext, Quot.sound and/or Classical.choice in their transitive axiom dependencies, with no sorryAx. The combinatorial encoding, padding of actual rare words, and asymptotic argument above are analytic, not fully Lean-formalized. The prior complementary cases are those of Agent95 (`classical-equal-binary-gaps-agent95.md`, `classical-equal-binary-runs-agent95.md`, `classical-unequal-rank-clone-agent95.md`); the theorem proved here does not depend on them. The combination closes all binary repeated classical patterns, subject to independent review of those ingredients. Higher-arity equal-multiplicity positive-count classical patterns remain a separate extension. No new original-problem count is claimed.
