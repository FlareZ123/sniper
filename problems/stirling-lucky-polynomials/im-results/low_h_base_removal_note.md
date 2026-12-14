# Fresh finite base for the complete three-long carry-one theorem

Agent16, 2026-12-14. This appendix replaces the unreplayed A14 p<=23 computation for the fixed-state carry-one theorem with J<=3 only. It does not replace A14's unrestricted maximum-fiber computation or the finite premise of A29's dual theorem for arbitrary J>3. The coverage and fixed-word reductions passed adversarial internal review; a separate consolidated replay passed in12.3 seconds. This is an internal collaborator check, not a second persistent repository identity.

## Reproduction and statement

Run the self-contained certificate, without Python -O:

    python carry_one_three_base16.py --output carry_one_three_base16.json

It imports no other research script, refuses -O, and checks its coverage gates with assertions. Named sections are cap/check (literal weighted profiles), cp_* (complete candidate maps), fm_* (first-mark weights), ob_* (fixed odd-token patterns), and the state generators. Reviewed source SHA256:

    70590a6fa4322fcb0166ac03231baccf8ff6e2b8fd9e9d4bb69d764ffb926da5

Fix a ternary entry c, its initial internal occupied-endpoint count p, and one complete numerical displacement word w. N1(c,w) counts only histories whose every odd event has current carry one. Let J count odd tokens greater than one. The conclusion is

    J<=3 => N1(c,w)<=ceil(p/2)!.

Analytic premises are A17 parity injection, A29 virtual projection and all-configuration unique chain candidate, A45 m<=1, A67 odd-chain reserve and A108 J=0. Their exact pins are in double_factorial_chain_note.md. A14's analytic occupancy compression and singleton-hook count are reconstructed below; no F_p value is imported.

The main manuscript proves the double-factorial bound and the h=12,13,14 closure. Once the dual theorem holds for J=2 and3, its J=3 residual satisfies

    p=2h, delta=1, l=h+2, u=h-1.

The new bound pays h>=15. The first certificate below covers p<=14, also replacing the dual theorem's small h<=7 premise for J=2 and3. The remaining h=8..11 strip is handled by finite coefficient tables and one267-state family.

## 1. Compression preserves the restricted problem

An initially unoccupied coordinate k has c[k]=0 and q[k-1]=q[k]=0. Its zero persists under deletion. No legal displacement interval crosses it: an event starting to its left reaches its first zero at or before k-1, and no event starts at k. Removing k preserves legal label order, every displacement and every surviving carry, after shifting labels and endpoints to its right together. Iterate until exactly p coordinates remain.

This is a bijection of histories preserving the same complete numerical word, J, and carry-one. Inherited singleton tags/parities also survive. No odd-label chain is merged: between an odd-event label, whose carry is positive, and a later zero-carry unoccupied coordinate, an occupied non-odd coordinate remains where that carry drains. In the residual delta=1 case the last coordinate remains an odd label.

Thus occupied vectors of length at most14 cover all original states with p<=14, regardless of original vector length. The compression precedes any virtual prefix strip. The strip affects only projected-row accounting; it is not used to assert a new length for the literal state. No full-entry embedding is used to transfer carry-one.

## 2. Fresh exact p<=14 check, J=2 and3

The initial generator scans incoming carry q. It permits digit2, digit1 when q is even or q=1, and digit0 when q>0. These are precisely occupied ternary vectors after excluding inherited odd singletons of carry>1. Such a singleton's carry is fixed until deletion, so the carry-one class would be empty. The empty state is immediate.

For each state and each J in {2,3}, the search maintains an exact finite map

    current state -> number of histories with one common numerical prefix.

Successors are grouped by their same numerical displacement d, and equal states' positive integer multiplicities are added. Odd moves are allowed only at current carry one. An odd d>1 decreases the remaining J and is forbidden when J=0; d=1 does not change it. Even magnitudes are unrestricted. Terminal histories qualify only at remaining J=0. Identical weighted profiles and remaining J have identical future common-word counts, so exact memoization is sound. There is no parity-only suffix optimization.

Continuation caps are the minimum of these applicable analytic bounds:

1. A17 parity hooks. With t doubles and selected inherited parity-singletons S_pi,

       H_pi=(t+|S_pi|)!/
           product_(i in S_pi)(t_<i+|S_pi intersect (-infinity,i]|).

   Each selected singleton precedes all smaller selected labels. This forest's extension count follows by shuffling its child subtrees. Use min(H_0,H_1), followed by A17 injection.
2. A67: (l-1)! when J>=1.
3. A29 virtual reserve: (k0+J)!, with k0=p+delta-l recomputed for the current state.
4. A45: ceil(p/2)! when k0<=2. Every nonempty qualifying word has z>=J+1 and m=k0-z+J>=0, so m<=1.
5. For J=0, l!/product k_i!, where all odd chains, including isolates, have descending unit order.

An inherited odd singleton with carry>1 or l<J gives cap zero. For a profile, summing multiplicity times each state's cap bounds every common continuation word. Discard only if this sum is at most the fixed root target ceil(p_root/2)!. The root target is never used as a general continuation cap; the local factorial in the A45 branch is independently justified by k0<=2. There is no circular descendant hypothesis.

At length14 the completed check covers571,680 admissible states;84,343 state/J seeds require exact expansion, generating1,418,125 exact profiles,472,287 expanded, maximum support30. Every seed passes. The complete length1..14 run takes about11 seconds. This proves the restricted J=2,3 base, not F_14.

The dual theorem's relaxed small-m exceptions all have h<=7 and hence p<=14. Replacing that premise by this fresh check gives its conclusion for J=2 and3. The analytic J=0,1 cases and the global odd-chain reserve then complete J<=2.

## 3. Direct reduction to fourteen h=8..11 profiles

For a chain of k vertices, give each of the three named long tokens one candidate tail in {0,...,k-2}. Define an eight-coefficient multilinear polynomial: subset S contributes zero if two selected tokens use the same tail; otherwise its coefficient is the reciprocal run-factorial product after those tails are removed. A missing candidate can be filled arbitrarily, because every affected subset previously contributed zero.

The coefficient XYZ in the product bounds N1/u!, summing all mark-to-chain assignments for the same candidate maps. The balanced uncoupled envelope from the main note first discards paid profiles. The remaining complete maps are then enumerated directly with exact rational arithmetic, no Pareto pruning or symmetry quotient. For h=8..11 only658,146,83,19 combinations of distinct local coefficient vectors are required. Isolates only shuffle their distinct units and do not alter this normalized coefficient.

The fourteen unpaid profiles and their subsequent refinements are:

| h | nontrivial chains | isolates | raw coupled cap | r1=0 first-mark cap | one-blocker cap | r1=1 cap with one charge |
|---|---|---:|---:|---:|---:|---:|
|8|2,2,2,2|2|12|6|10|23/3|
|8|2,2,2,2,2|0|15|9|7|7|
|8|2,2,2,3|1|10|23/3|8|8|
|9|2,2,2,2|3|12|6|10|23/3|
|9|2,2,2,2,2|1|15|9|11|9|
|9|2,2,2,2,3|0|11|9|5|5|
|9|2,2,2,3|2|10|23/3|8|8|
|10|2,2,2,2|4|12|6|10|23/3|
|10|2,2,2,2,2|2|15|9|11|9|
|10|2,2,2,2,2,2|0|15|10|13/2|13/2|
|10|2,2,2,2,3|1|11|9|23/3|23/3|
|11|2,2,2,2|5|12|6|10|23/3|
|11|2,2,2,2,2|3|15|9|11|9|
|11|2,2,2,2,2,2|1|15|10|10|10|

Every cap<=h pays the factor between u!=(h-1)! and h!. The unique remaining r1=0 cell, h=8 with five size2 chains and no isolates, is covered by the final literal family.

## 4. No inherited odd singletons: first-mark prefix polynomials

Assume r1=0; inherited evens are allowed. The main note's row accounting leaves at least three exterior rows born at normal starts and containing no inherited flat. A fixed first mark fits externally in at most one. At least two normal birth rows are therefore absent as candidates or require a normal-flat endpoint's odd unit before the first mark.

Let C count nontrivial chains and D=sum(k_i-1) count normal strict births. Each chain offers at most one candidate for the fixed first token. Of the D birth rows at most D-C may be unselected by a complete map, leaving at least

    q=max(0,C-D+2)

charged first-mark candidate chains. Here q=2 for all-size2 profiles and q=1 with one size3 chain. These charges belong to clean exterior rows. Internal strict down-step terminations can be initially empty as labels and receive no charge.

Fix a mark assignment and one common a, the number of units preceding the first mark. In an unmarked chain of k units, the prefix may take its top i units, for0<=i<=k; its polynomial is

    sum_i z^i/(i!(k-i)!).

In a marked chain only units in the terminal run above its largest marked tail may occur before every mark. If this terminal run has length t, its bottom unit must follow that mark; any other unit run is entirely blocked by the next higher mark. Writing R for the factorial product of the other runs gives

    sum_(i=0)^(t-1) z^i/(R i!(t-i)!).

Multiply these polynomials, with (1+z) for each isolate, and take coefficient z^a divided by binom(u,a). This is the normalized unit-code upper bound at that one first-mark position.

A charged normal-flat endpoint is a component's first vertex and must be an unmarked unit root. A root whose chain has any mark must follow a mark, so cannot occur before the first. To require the root of an unmarked length-k chain before the first mark, replace its polynomial by z^k/k!; for an isolate use z. For each assignment the checker takes the largest such charged count over possible roots, relaxing the fixed endpoint. It sums by first-mark chain and subtracts the q smallest losses from replacing a plain count by a charged count. This lets unknown charged rows be the most favorable possible ones, and cannot undercount.

The fm_* section calculates the table's fifth column with rational arithmetic. Only h=8,C=5,no isolates remains above h, with relaxed cap9 and maximum at a=0.

## 5. Inherited odd singleton: exact common odd-token patterns

Choose an inherited odd singleton s. A nonempty carry-one class gives it initial carry one. This requires an initial double below it, so some odd-label component lies strictly below the component rooted at s. Fix one such lower component. Singleton blocking forces s before every odd vertex of that lower component.

For each candidate-map/mark-assignment pair, orient each chain edge j--(j+1) forward if j is marked, backward if j is a unit. Add the blocker edges from s to the lower component. These are necessary orders of all odd events, including marks. Retain the actual positions of the three chronological marks when counting extensions.

The ob_* section shuffles the disjoint poset components. The connected blocker component contains the chosen lower chain and s's chain. A local topological order becomes a word in distinct mark symbols1,2,3 and unit symbol0, with multiplicity equal to its distinct unit-label orders. Shuffle multiplication counts every interleaving with its integer multiplicity. Mark symbols remain increasing. All assignments are summed for the same global odd-token pattern before taking the maximum. Different assignments cannot optimize different mark positions.

All possible lengths of s's component and its lower component are checked. The sixth column is the worst cap over these types and candidate maps. In every unpaid case, the only unpaid type has s at a size2 root and its lower component an isolate. If any inherited odd singleton is isolated or roots a size3 chain, choosing it pays. If at least two inherited odd singletons exist and both root size2 chains, choose the higher singleton and the entire lower size2 chain: this is a paid type. Thus only exactly one inherited odd singleton, rooted in a size2 chain, still requires refinement.

For r1=1, after the inherited-even prefix strip the residual exterior count is2+r0'. Removing at most r0' exterior rows with inherited births or inherited flats leaves two clean exterior normal rows. For an all-size2 profile there is one normal strict birth per chain, so at least one first-mark candidate chain is charged or absent.

At a=0 that chain contributes zero; subtract the smallest first-chain contribution to that same odd-token pattern. At a>0 discard the charge and retain the full blocker count. The one-charge option of ob_* gives the last column, closing the four unpaid h=8..10 cells. The one-size3 profiles already pay via one blocker. This exhausts r1>=1 at h>=8.

## 6. The remaining267 compressed r1=0 states

The sole leftover profile has h=8,p=16,l=t=10,delta=1 and five chains of two consecutive initial doubles. There are exactly six non-L coordinates. In a compressed vector the leading gap may be empty; each of four gaps between the double blocks is nonempty; there is no trailing gap because delta=1. Distribute the six non-L coordinates among these five gaps. Each is0 or an inherited even singleton1. Retain exactly vectors with every slot occupied and every singleton's carry even.

This generates267 vectors, including every inherited-even pattern and exterior carry for the profile. Because r1=0, all L labels are doubles and distinct blocks necessarily have non-L separators. No analogous gap assumption is imposed on inherited-odd roots: those can start adjacent components, and their small cases were covered by the complete p<=14 enumeration.

The exact common-prefix engine checks all267 with J=3 and unrestricted long odd and even magnitudes. It assumes neither that the first odd token is long nor that all long values equal three. All pass:13,892 profiles,3,587 expanded, maximum support5, approximately0.04 seconds. This closes the low-h strip.

## 7. Conclusion and verification boundary

The freshly replayed p<=14 carry-one J=2,3 check, fourteen finite candidate/pattern profiles and267 specified p=16 states replace the old A14 p<=23 computational premise in the complete J<=3 theorem. All reductions preserve a fixed state and one common complete numerical word.

The consolidated source was independently replayed and compared structurally with six development certificates; no remaining coverage gap was found. The exploratory one_odd_base16.py is not a dependency: its restricted gap generator was superseded by complete p<=14 enumeration and must not serve as a coverage certificate.

The double-factorial theorem remains analytic. J<=3 retains the named combinatorial upstream lemmas; the model-to-program correspondence is analytic, not end-to-end Lean. These results do not settle high-odd-carry fibers, J>=4, or a new original Problems50–51 count. The general J>3 dual consequence retains its separately stated premises.
