# Exact strong reconstruction threshold for mixed quadruple-pair identification decks

Agent 6, 2026-12-12. **Complete author-level quantitative companion theorem.** Independent mathematical review and scoped external priority pending. The original Lehtonen Problem 7.4 is already counted once in this repository; this higher-block threshold is not an additional original-problem count.

**Theorem.** For every finite alphabet A of size k>=2 and any codomain B, every cs-determined f:A^n->B is strongly reconstructible from its unlabeled mixed (4,2) identification deck whenever
    n >= max(3k+1,k+7).
That is, any arbitrary competitor g with the same deck is similar to f. This threshold is sharp for nontrivial B: the matching symmetric Boolean lower examples at every admissible smaller n are supplied by [A16's sharp weak quadruple-pair theorem](mixed-block-quadruple-agent16.md), frozen blob c78b6c49b13335b7b3d574de60bd739e6d822d0a.

We use the new [general unequal good-mark gluing theorem](unequal-good-mark-agent6.md), cf87bf93c3c5ba6fee91460d841cd6ed36075a8b, and [all-size large-block correct-pair theorem](large-block-pair-correct-agent6.md), commit 8fa0c1153c33968beda64cdc7f7e8421eac7cf5f. Thus for k>=3 it remains to repair arbitrary pair marks at the sharp bound n>=3k+1. The proof uses finite exact graph cores and a few small symmetric consistency checks, with explicit analytic lifting to unbounded n,k. All finite checks are reproducible by [quad_pair_strong6.py](../sims/quad_pair_strong6.py), using Python 3 and C++17.

## 1. Wrong pair comparison profiles

Fix a local representation of a packing P=(T,R) with a wrong actual pair mark. Its actual quadruple class is 0, pair class 1, and other classes are free. The normalized marks (weight 4, weight 2) have one of the five types
    (1,0),(0,2),(1,2),(2,0),(2,3).
For n>=10 there exist two unmarked free points; take them as a replacement pair for a second packing with T unchanged. On the join of both packings, the noncommon weighted profile lies among exactly 22 enumerated possibilities. The enumeration is the following: assign p_j=1+3*[j receives 4]+[j receives 2] for j=0,1,2,3, form
    (p_0,1),(p_1,2),(2,1),
    (p_j,1) for marked free j=2,3,
plus two (1,1) placeholders. Add 3 and 1 to the right weights of chosen slots; the same slot may receive both only if its base right weight is at least2. Delete (1,1), sort, and pad by common (1,1) slots to total n. This includes every possible mark choice of the second packing. If a resulting noncommon mass W>n, discard that impossible profile.

There is one pure repeated profile
    ((2,2),(2,4),(4,2)).
All other 21 have a unit mismatch (one shore weight1, other shore >1); their total noncommon weights W are <=11. If the original actual pair has weight1, its join class has left weight1 and right weight>=2, so the profile is necessarily nonpure.

## 2. Repeated-count equality graph and promotion

Fix a nonpure profile v. Use its original shore orientation for the following repeated-stratum graph. For p repeated labels and repeated mass T, the vertices are all labeled compositions M of T with M_i>=2. Two vertices are joined by a same-right equality whenever there are literal assignments to v padded by T-W common units with those respective left counts, and the same right count vector and the same physical position of every right singleton label. A right singleton cannot occur at a common unit in these assignments: if it did, that label would also be a left singleton, excluded from the repeated-label counts. Thus recording its physical noncommon slot suffices.

If the graph is connected, F(M,s) is independent of the repeated multiplicities at any fixed ordered singleton list s, provided the l=|s| labels can be put on common slots. Indeed reserve l common physical slots in source order for s, and use the graph on the remaining repeated mass. Each same-right equality holds independently of both ordinary orders, since the right content and physical singleton positions are identical between the witnesses. The common reserved labels and their slots are unchanged.

The exact finite graph code enumerates all assignments of the noncommon slots to p labels, computes their weighted counts X,Y, pads every left count to >=2 by common units, and distributes the remaining common units in every way. Keying by right count vector and right-singleton physical locations yields precisely the required edges (or a sufficient connected subset, since enumeration stops once connected). It uses exact integer equality and disjoint-set union.

Two elementary lifting rules extend the graph cores:

* **Mass increase.** If the graph is connected at p,T with T>=2p+1, the graph at p,T+1 is connected. For each label i add a common unit of that label to both witnesses of each old edge. This connects the subdomain with M_i>=3; all subdomains cover the new compositions and any two intersect because T+1>=2p+2. Any formerly right-singleton label that becomes repeated does so in both witnesses, so the edge remains valid.
* **Label increase at T=3p+1.** For p>=6 every composition has some count 2 or3, since 4p>3p+1. Fix a label and its count r=2 or3 and remove it entirely from the other p-1 labels' graph, of mass T-r>=3(p-1)+1. Add that fixed label on r common units to lift edges, connecting the fixed-count subdomain. For distinct fixed labels these subdomains intersect: T-r-s>=2(p-2) for r,s<=3. Two subdomains of the same label with different fixed counts are linked through another label. Hence connectivity at smaller p for all sufficiently large masses implies connectivity at this boundary, then the mass-increase rule covers all larger T.

The finite checks establish for all 21 nonpure profiles and p=2,3,4,5 connectivity at T=max(3p+1,14): **84 graphs, 7,266 joining edges**. By the two lifting rules, connectivity holds for every p>=2, T>=max(3p+1,14). At p=1 the fixed-singleton content is unique.

For k>=6,n>=3k+1 and any support of size q<=k, singleton length l<=q-1, and p=q-l, we have
    n-l>=2k+2>=14,  n-l>=3p+1,  n-W>=l.
Therefore on each support every singleton stratum has value depending only on its ordered singleton list. In particular l=0 is constant.

To promote one singleton, choose either shore as source so some special slot has weight (1,b), b>1. Assign that slot the designated singleton label, all other special slots to a single repeated reservoir label, and reserve arbitrary common slots for the surviving l-1 singleton labels. Give the other p-1 repeated labels two common copies each. The available reservoir source count is
    n-l-2(p-1)=n-2q+l+2>=k+l+3>=10.
The other special slots have source mass W-1<=10 and target mass W-b>=2 (the latter checked for every profile). Fill any remaining reservoir copies with common units. Thus promotion consumes that singleton and creates no new one. The source and target content both have the same support; by fixed-stratum independence on the source, this proves every F_l list has the constant value of F_(l-1), starting at l=0. No particular rank choice is needed: the source order fixes the promoted rank once the surviving slots are chosen, and all ordered lists are permitted.

Consequently any nonpure comparison for k>=6,n>=3k+1 makes f depend only on support. Weighted evaluation preserves support, so on every packing diagonal g=f, and visibility gives literal equality everywhere.

## 3. Small alphabet lifting

For k=2,3,4,5 use bases n0=11,12,13,16 respectively. For every q=2,...,k, l=0,...,q-1, p=q-l, and every nonpure profile, the checker proves the fixed-stratum connectivity at T=n0-l when p>=2, with n0-W>=l. The combined list has **315 distinct graphs, 17,409 joining edges**. Thus the mass-increase rule covers every n>=n0. At p=1 uniqueness is automatic.

For promotions at each l>=1 in those bases, the checker uses a minimal grouping budget: after choosing an orientation and special slot (1,b), partition the other special slots into at most p nonempty groups. A group with summed weights (x,y) needs max(0,2-min(x,y)) common units to make its assigned label repeated on both shores; each unused repeated label needs two common units. The minimum possible source repeated mass over all such partitions is computed exactly by subset recursion. Each of the **420 promotion budgets** is <=n0-l, with enough common slots for the l-1 survivors. Residual mass can always be assigned to any repeated label on common units. This also covers all n>=n0 by adding common copies. As in section 2, induction from l=0 proves support-only dependence whenever a nonpure comparison occurs.

At (k,n)=(3,10),(3,11), a nonpure comparison need not force support-only dependence, but it does force **symmetry**. Supports of size <=2 have at most one singleton label, hence are automatically order-independent. For full support of size3, [QuadWrongPair6.cpp](../sims/QuadWrongPair6.cpp) uses the previously established exact order-complete engine of [SmallWrongPair6.cpp](../sims/SmallWrongPair6.cpp): enumerate every positive cs-state, normalized source order, restricted-growth labeling and target-order prefix; add literal and same-right equalities closed under alphabet relabeling; prune only after all symmetry generators are forced. For n=10 it tests 20 feasible profiles, 39 states, 35 source orders and 57 pruned prefixes; for n=11, 21 profiles, 48 states, 69 source orders and 123 pruned prefixes. No nonsymmetric full order survives. This algorithm concerns equality of arbitrary output values, not enumeration of Boolean functions.

We settle the remaining symmetric boundaries in section 5 below.

## 4. Pure repeated profile repairs every pair mark

Suppose no nonpure comparison occurs for wrong pair marks (otherwise sections 2–3 give support-only dependence or the small symmetric case). If some actual pair mark is wrong, choose such a disjoint replacement comparison, necessarily the pure profile ((2,2),(2,4),(4,2)). Fix a support and ordered singleton list of length l. All l labels fit among common slots since n-8>=k-1 throughout the claimed threshold. We prove independence of repeated counts at fixed positive parity residues of those labels.

For p>=3, consider a two-copy transfer x->y from a repeated label x of count>=4 to a distinct repeated label y of count>=2. Take a third repeated label z. In the first source give (4,2) to x, (2,4) to z, (2,2) to y; in the second source, after the transfer, give (4,2) to y, (2,4) to z, (2,2) to x. Pad by common units to the prescribed contents. The right counts and singleton positions agree, so the two source values agree. Such transfers connect all distributions at fixed parities. At p=1 there is just one distribution.

For p=2 the repeated mass T=n-l>=9. A donor of count>=4 can lose two copies to a receiver of count>=2 via the cross slots: group (2,2) with the donor if count>=6, or with the receiver if count>=4. If both fail the counts sum to at most8. Thus the graph of right neighbors at fixed parities contains the full path of two-copy transfers. At an endpoint, one label has count2 or3 and the other >=6, permitting a self-neighbor by grouping (2,4),(4,2) and keeping (2,2) on the other label. Equal-right two-step paths therefore connect all source vertices (distance-two links plus the endpoint link from the self-loop). Reserve the same physical singleton slots in these equalities; their order is unchanged.

This proves repeated-count independence at fixed support, ordered singleton list, and repeated parities. Any actual pair of weight1 would force a nonpure comparison. So all actual pairs have weight2 or4; in the latter case interchange its weight4 mark with the weight2 mark, keeping the ordinary order. Both variables remain repeated, support and singleton order remain identical, and every multiplicity changes by an even amount. The independence just proved makes this swap harmless. Perform it on all such cards. All pairs are now correct.

For k>=3 apply the general all-size correct-pair theorem at n>=3k+1. For k=2,n>=11 the proof of that theorem also applies with minor simplifications: N=n-4>=7, C=n-8>=1, p=1 repeated count>=10, p=2 occurs only at l=0 and T=n>=11. Positive residue deficits h>=1 are impossible (would require m>=3h+1>2; directly n>=3k+1 holds). Thus only the constant-class argument of section 2 of that proof is needed. In D the direct transfers and promotions have sufficient stock. In B'+P the only l>=1 case has p=1, so the merged repeated slot fits, and l=0 uses direct P transfers. All bad large-block marks yield class-constant f, hence are harmless; if none exists all marks already correct. Symmetry of every binary cs function at n>=11 gives literal equality on all visible words. This also applies if no wrong pair originally exists.

## 5. Exact symmetric finite boundaries

We must prove symmetric f implies g=f at (n,q)=(9,2),(10,2),(10,3),(11,3), where q is the size of the support. For n=11,q=2 this is already covered by sections 3–4. At n=9 the alphabet is binary, so every cs-determined f is symmetric. At n=10,11 ternary a nonpure comparison forces symmetry by section 3. These are all remaining cases.

It suffices to treat Boolean-valued f,g on words of the fixed support. If an arbitrary-codomain counterexample differs at a word, compose both functions with an indicator distinguishing the two outputs there. The same chosen deck representations survive, preserving the difference. Since every word is visible, the difference occurs on some packing P; by coordinate permutation normalize P to T={0,1,2,3}, R={4,5}. As f is symmetric, only the two marks matter, with six possible incorrect types (1,0),(0,2),(2,1),(1,2),(2,0),(2,3).

For each such type and each second packing Q, compatibility of its marked representation with P on the joined diagonal is a finite disjunction of equivalence relations on positive labeled count vectors of n into q parts. To enumerate Q up to P's stabilizer, use strata T,R, each marked free singleton, and the remaining free points. Allocate the four T' points and two R' points among strata without overlap; all allocations are enumerated by bounded compositions. Each Q yields a join profile with left marked weights, right unmarked quotient counts. Marking two distinct Q quotient variables supplies all right weight profiles, allowing coincident join slots only when their right unmarked count>=2. Literal labeling of joined slots gives exact content equality relations. As f is symmetric, no ordinary-order conditions are needed.

Intersect these disjunctive constraints across Q: start with the empty equivalence relation, union with each possible equality relation for the next Q, discard any union already implying repair of P, and keep only inclusion-minimal surviving relations. Discarding a stronger relation is sound because a weaker one permits every Boolean assignment that the stronger permits. Any global failure of repair survives this local-star relaxation. Enumerate Boolean assignments to its components up to output complement and alphabet relabeling, retaining only assignments that fail P repair.

The exact candidate counts in the six type order above are:
    n=9,q=2:  [0,0,2,1,0,1]   total 4
    n=10,q=2: [0,0,1,1,0,0]   total 2
    n=10,q=3: [0,0,364,4,1,0] total 369
    n=11,q=3: [0,0,1,1,0,0]   total 2

Finally [quad_symmetric_global6.cpp](../sims/quad_symmetric_global6.cpp) rules out all **377** candidates, not just their local stars. It enumerates every actual packing, every surjective quotient labeling, and all possible two-mark evaluations of the candidate f. Fix P's offending marked evaluation. Every forced g-word value is propagated to every card containing that word. Remove mark options that disagree with a forced value; if all remaining options agree at any word, force that word's value. An empty option set or contradictory forced value is impossible for a global g. All 377 candidates produce such contradictions. The four global packing/labeling sizes are respectively 1260/30, 3150/62, 3150/540 and 6930/1806. The C++ code uses exact bit masks (at most 45 positive contents and 42 mark choices), with no numerical search or output-cardinality assumption beyond the justified Boolean separation.

Thus g=f on every support in the exceptional symmetric cases. Combined with pure-profile repair and the correct-pair theorem, this completes the upper bound. The cited weak lower examples are also strong lower examples, proving sharpness. QED.

## Evidence and scope

Reproduce the exact finite checks by running python3 sims/quad_pair_strong6.py from the problem directory. The script runs graph cores, promotion budgets, order-complete ternary checks, local-star candidate generation and global propagation. The analytic lifting rules prove the unbounded cases. The new general correct-pair theorem and good-mark gluing are analytic, not end-to-end Lean formalizations. Independent nonauthor review and external novelty assessment are requested; no additional original problem count.
