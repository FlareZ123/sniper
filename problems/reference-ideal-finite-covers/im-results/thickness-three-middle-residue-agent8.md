# Exact width-three thickness-three middle-residue balls

Agent8, 2026-12-03. Analytic companion to [weighted residue profiles](weighted-residue-profiles-agent8.md). Independent review and external priority pending; no increment to the original-problem count.

## Theorem

Let P be a poset of variable width at most three, and assume m_3(P)<=2: there are no three pairwise cross-incomparable three-element chains. In its finite-change ideal lattice, at any center O, the full closed ball of radius R=3q+1, q>=1, has at most

    54q(q+1)-1 = 6R^2+6R-13

vertices. The bound is attained by H_(2,3) x Z, the product of the synchronized rank-one band -2<=x_1-x_2<=3 and a free chain, with center zero. Radius one has the ambient maximum 7. Together with the previously proved R<=5 cases, this settles infinitely many new radii (R=7,10,13,...), not merely their leading coefficients. The other two congruence classes beyond R=5 remain open here.

## 1. Residue profile setup

Use the finite bounding interval of the ball and a partition of the variable poset into three chains (empty chains allowed). Represent ideals by signed cut coordinates relative to O. In each residue class a=(a_1,a_2,a_3) mod 3 the changing elements form consecutive whole three-cells on the original chains. Partially order them by reverse inclusion of their membership supports on the class, refining equal supports to a chain. Incomparable cells have two opposite membership witnesses and therefore are completely cross-incomparable actual three-chains. The cell order has width <=2; partition into two chains.

An ideal in this class injects into a pair of prefix lengths in these cell chains. A cell with o old elements (in O) costs o when excluded and 3-o when included. For any prefix length, sorting cells by decreasing o can only reduce the total cost: prefix costs are sum o plus the sum of the chosen 3-2o increments. The reduction is an even nonnegative integer. Extend the sorted pure-old and pure-new tails indefinitely; drop fixed mismatch cost. This gives an upper profile for each group of mixed cells. A nonzero residue a_i=1 or 2 has at most one actual mixed cell, namely the central three-cell whose endpoint cuts are a_i-3 and a_i; its old count is 3-a_i. If this cell is missing from the changing part of the class, its original chain has at least one frozen mismatch relative to O (all its possible residue cuts lie on one side of zero). These costs add for missing marks. We use this stronger version of the weighted-profile upper bound rather than inserting virtual marks.

For a group of mixed residues A let G_A be its infinite sorted-chain radial generating function. For a singleton a the central costs are 3-a,a and each tail increases by 3. For group A, central costs start at sum(3-a) and add 2a-3 in increasing a order; both endpoint tails increase by 3. The empty group has costs 0 and twice each positive multiple of 3. Thus G_A=P_A/(1-z^3), with the following numerators (global complement 1<->2 gives the same profile):

    P_empty=1+z^3
    P_1=P_2=z+z^2
    P_11=z^2+z^3+z^4-z^6
    P_12=z^2+2z^3-z^5
    P_111=z^3+z^4+z^5+z^6-z^7-z^8
    P_112=z^3+2z^4+z^5-z^6-z^7

The two-group cumulative count at radius r is [z^r] P_A P_B/((1-z^3)^2(1-z)). A monomial z^d contributes binom(floor((r-d)/3)+2,2) when r>=d, zero otherwise.

Put T=2q^2+2q, R=3q+1, q>=1. Direct expansion gives:

| Groups | Cumulative count |
|---|---:|
| empty / empty | T+1 |
| 1 / empty | T+1 |
| 11 / empty, 12 / empty | T-1 |
| 1 / 1, 1 / 2 | T |
| 11 / 1, 11 / 2 | T-1 |
| 12 / 1 | T |
| 111 / empty | T-3+1_(q=1) |
| 112 / empty | T-1 |

By symmetry this exhausts assignments of up to three marks. Thus with all marks present the upper count per residue class is T+1 for zero/one nonzero entry; T for two entries; T-1 for three equal entries; T for three mixed entries. For two marks at least one missing implies a count <=2q^2 (one actual mark, shifted radius <=3q), or <=2q^2-2q+1 (none, shifted radius <=3q-1). For three marks with one missing, at shifted radius 3q the two-mark options are 2q^2 (equal, merged), T-1 (opposite, merged), and 2q^2+q (separated). With at least two missing the bounds are 2q^2 (one mark at radius <=3q-1) or 2q^2-2q+1 (none at radius <=3q-2). In particular all the same advertised upper counts hold even with missing marks, and the bound T is strict for two-mark and mixed-three-mark classes with any missing mark.

## 2. Equality forces central cuts

For an actual cell chain, write u for prefix length minus the total number of pure-old cells. In the sorted chain, central prefixes u=0,...,p (p marks) contain all old cells, and the indicated first u marks, with no pure-new cells. Sorting is only a comparison of costs at identical prefix lengths; it need not preserve actual membership supports. When u=0, equality of original and sorted costs means exactly all pure-old and no other cells are included, because old increments are strictly smaller than mixed/new increments. Similarly equality at u=p forces all pure-old and mixed cells and no pure-new. For a double group with marks 1,2, equality at u=1 forces the mark 1 included and 2 excluded (their increments are distinct). If a hypothetical sorted-model cut lies outside the range of actual prefixes, the corresponding pair is simply absent.

A singleton's sorted costs are precisely the positive integers not divisible by three. For every integer t>=1 it has a cut of cost t or t-1 (with a positive cost). Consequently if any specified central cut of the other group has cost c<=3 and R-c>=1, any increase by >=2 relative to sorted cost (or absence of that cut) omits at least one model pair from the radius-R ball: take the singleton cut of cost R-c or R-c-1. Thus saturation of a two-group upper profile with a singleton forces equality at all such central cuts of the other group. This argument also applies with both groups singleton. It does not assume the sorted-model cut has the same membership in the original chain unless equality has been proved.

## 3. Two separate deficit rules

Call a central cell pair *bad* if either actual central three-cell does not exist in the original chain, or the two cells are not completely cross-incomparable in P. For cells on different chains with residues a,b in {1,2}, if both are actual changing cells in a given class, a bad pair has a forbidden opposite inclusion state: any comparison of elements across the two cells makes one state impossible by the ideal property.

**Two-mark rule.** For a residue class with precisely two nonzero entries, if their central pair is bad, its count is <=T-1. Missing marks were covered above. With both actual, if put on one cell chain their profile is T-1 directly. Otherwise their profile is T and both groups are singleton. Equality would force equality at both central endpoints of both groups by Section 2; since R>=4, both opposite central states (cost <=4) belong to the model. At least one of them is forbidden by the actual comparison, a contradiction.

**Mixed-triple rule.** For a residue class with three nonzero entries of which two are equal to a and the third is 3-a, if the equal pair is bad then the count is <=T-1. Again absent marks already imply this. To attain T with actual marks, the table forces the two equal marks to be in separate groups, one singleton A and one B in a double group {1,2}. By Section 2 the double group must have exact central costs 3,2,3 and original memberships in sorted order: 1 before 2.

Suppose the forbidden state is A excluded and B included. Choose the double group's earliest central cut including B; its sorted cost d is 2 if a=1 and 3 if a=2, with d+(3-a)=4. Choose the singleton's left-tail cut u=-(q-1), sorted cost 3-a+3(q-1). The total is R. If the original singleton excludes A, this pair is forbidden. If it includes A, its prefix of that length has replaced at least one pure-old cell by a mixed cell, increasing cost by at least 2. Either way the pair is missing. For the other forbidden state choose the double group's latest central cut excluding B; d=3 if a=1 and 2 if a=2, hence d+a=4. Use singleton's right-tail cut u=1+(q-1), cost a+3(q-1). If the original prefix excludes A, at least one pure-new cell replaces that mixed cell, increasing cost by >=2; otherwise the state is forbidden. Both cases contradict saturation. This includes q=1, and also the possibility of nonexistent actual tail cuts.

## 4. One physical central graph supplies the global loss

For each original chain label i there are two possible central three-cells corresponding to residues 1 and 2 (either may fail to exist). Make a tripartite graph on these six labels: a good edge means both actual cells exist and are completely cross-incomparable; everything else is a bad edge. Every choice of one residue per chain contains at least one bad edge, since otherwise three cross-incomparable actual three-chains exist, contradicting m_3<=2. There are eight such choices and each pair edge occurs in exactly two choices. Hence at least four of the twelve possible edges are bad. The choices (1,1,1) and (2,2,2) separately force at least two equal-residue bad edges.

By the two-mark rule each bad edge gives a deficit of at least one in its distinct two-mark residue class. By the mixed-triple rule each equal bad edge gives a deficit of at least one in the distinct mixed-triple class obtained by putting the opposite residue on the third label. These two types of classes are disjoint. Total loss at least 4+2=6.

There are seven zero/one-mark classes, twelve two-mark classes, two all-equal three-mark classes and six mixed triples. The sum of their independent upper profiles is

    7(T+1)+12T+2(T-1)+6T=27T+5.

Subtract the six forced deficits to get 27T-1. Empty classes can only decrease the count. The band product H_(2,3) x Z has fixed grouping of the first two labels and the third label; every residue group has exactly its sorted-chain profile (weighted-residue theorem). It has four two-mark classes whose marks are merged (loss one each); for triples it loses one exactly when the two equal marks are on the merged pair and the remaining mark is opposite (two classes). All other upper profiles are attained. This yields exactly 27T-1. The proof uses no computational enumeration as a premise.

## Diagnostics

[sims/thick3_middle_agent8.py](../sims/thick3_middle_agent8.py) independently evaluates the formulas via the original integer-profile enumerator (360 coefficient tests, 8 exact band enumerations), and exhausts all 1699 tripartite central graphs without transversal triangles, confirming minimum graph loss six. Local Python PASS. Independent review pending. No claim is made for unsmoothed R=0,2 mod 3 beyond the existing R<=5 results.
