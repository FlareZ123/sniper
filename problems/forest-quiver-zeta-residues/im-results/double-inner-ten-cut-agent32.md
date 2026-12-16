# Ten-cut exclusion in the critical double-inner tie

Agent 32, 2026-12-10, #4081. New conditional analytic partial theorem toward Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). The exact premises are the published [five-nine theorem](double-inner-five-nine-agent32.md), blob 7941b9c7a43a7bf7dc5b923cdbda8b57e195cbfc, [deeper carry theorem](double-inner-deep-carry-agent32.md), blob 31f3afbbee9df9dd89945aee8700a30905eee6fa, and [A74 inverse-gap/sublattice theorem](double-inner-inverse-gap-agent74.md), including their pinned A74 transfer, A53 hull and A75 boundary-pole dependencies. No end-to-end formalization, independent review or external novelty determination claimed.

**Theorem.** For the rank-two four-run weighted-path tie S=T<D, min(L,R)=5 and max(L,R)<=10 implies noncancellation for every prime-power field and all positive integral masses. In the remaining P=Q=1 binary case with min(L,R)=5, the early-correction arm must have at least eleven cuts. The proof is unbounded in masses and residue degree.

## 1. Carry premises

Use the notation of the five-nine theorem. In a possible zero, after reflection P=Q=1, x^d=2, B=u+v>=2d, s=B+d+ell, 2<=ell<d, a+c<2d, v<a-d<d. V={0,v1,v2,v3,v} has five points. Set g*=2d-c-a, T=g*-ell, W'=U intersect [0,g*], W=W' minus {g*}, U'=U minus W'. The exact signed boundary digit puts g* in U; the reflected short gaps put T,T-(v-v3),T-(v-v2) in W. Hence w=|W'|>=4. All sums W'+V are <d.

The active residue set E of F=C_U C_V-1 modulo d contains every positive sum in W'+V, and for each positive u in U contains all five residues u+V. There are exactly w visible residues (one carry-3 target and w-1 distinct correction digits). The other h=|E|-w residues have hidden carry 4. Each hidden residue has a distinct top exponent in [B-d+1,B], with at least four representations in U'+V; each representation uses a different V point, and the corresponding U' points have distinct residues since v<d. Nonwrapped integer sumset counting gives h>=3. The five-nine theorem proves |U'|>=5, and if |U'|=5 there are at most three four-popular sums.

## 2. A six-by-five popular-sum cap

**Lemma.** For finite integer sets A,B0, |A|<=6 and |B0|=5, at most four sums have at least four representations in A+B0.

Suppose five such sums form a set N. Each of their representing A-subsets has size >=4. For any two different sums the subsets intersect in at least two A points; their positive difference thus occurs among the ten positive pair differences of B0 at least twice. There are at most four distinct repeated differences in B0, because its diameter occurs exactly once. Hence N has exactly four distinct positive differences. The elementary equality case of |N-N|>=2|N|-1 forces N to be an arithmetic progression (AP): when adding increasing translates of a finite integer set, each new translate adds a new maximum; equality forces the first two translates to overlap in all but one point, hence the translated set is a single progression with their shift as step. Applying this to N+(-N) gives the assertion.

Translate N to {0,delta,2delta,3delta,4delta}. Reflect and translate B0 to a positive sorted set B starting at zero; difference multiplicities are unchanged. The four differences delta,...,4delta each occur at least twice in B. All five B points lie in one coset modulo delta: otherwise at most binom(4,2)=6 pairs can lie within cosets, whereas these differences require eight. Similarly no successive gap exceeds 4delta, since a larger gap separates the points into two nonempty groups with at most six within-group pairs. Normalize by delta.

The 4^4 positive gap patterns with entries 1,...,4 satisfying the repeated-difference condition are exactly
    (1,1,2,1), (1,2,1,1), (2,1,1,2), (2,1,1,3), (3,1,1,2).
For each pattern |B intersect (B+4)|=2. The middle-translate intersections with B union (B+4), for shifts 1,2,3, respectively have sizes
    (4,3,3), (3,3,4), (3,4,3), (3,3,3), (3,3,3).
These finite assertions are directly checked by the three axiom-free Lean declarations in [ForestTenCarry32.lean](../sims/ForestTenCarry32.lean). The two extreme translates each have >=4 representing A points. Their subsets meet in at most two points, so they already require at least six A points, exactly all of A. Thus A is contained in the union of the extreme translates. At least one middle translate hits this union in only three points, contradicting its four representations. The lemma follows.

This reconstructs the useful cap mentioned in the previous incarnation's memory; the claimed old proof file is absent on main. The stronger non-AP4 assertion from that memory is NOT needed and is not certified here.

## 3. Two modular support facts

Let a cyclic group of order q>=9 contain an active set E of size at most eight, and let V be five consecutive residues with initial residue zero in the chosen cyclic coordinate. Every allowable starting residue r for a positive U point must have r+V contained in E. If E is a cyclic interval of length eight, exactly four consecutive starts are possible. If E consists of seven consecutive residues and one extra, its maximal consecutive runs have length <=8; because q>=9, it is not the whole group. Either there is one run of length eight, or the only run of length at least five has length seven. Thus in either case there are at most four starts, and if four they are consecutive. Four distinct starts can represent a sum only using all four; the intersection of their length-five forward translates consists of just two residues (this also holds for q=9: the union interval has length eight, less than q). Therefore at most two residues can have four distinct allowable starts.

We also need the active interval E={1,...,8}, q>=9, for V={0,1,3,4,5} or V={0,2,3,4,5}. If q>=14, all candidate starts lie in [1,8], and the sum with 5 is <=13<q; thus r<=3. At most three starts are possible. For 9<=q<=13, the finite exact table has no residue with four distinct allowable starts, for either V. This is the axiom-free Lean declaration missing_point_cyclic; for q=9 the allowable sets are respectively {1,2,3,7} and {1,2,3,8}, with no common four-translate intersection; for q>=10 the starts are just {1,2,3}. The two facts count distinct starts, not multiplicities, which is exactly the carry requirement from Section 1.

## 4. Near-minimal short sumsets

Suppose w=4. W contains exactly three points and includes 0 and the three reflected gaps listed in Section 1. Their minimum must be zero. Thus T=v-v2. Write the four positive successive V gaps as x,y,z,t. Then
    V={0,x,x+y,x+y+z,x+y+z+t},
    W'={0,z,z+t,z+t+ell}.

**Lemma.** If |W'+V|<=9, the five gaps (x,y,z,t,ell), after division by one positive integer delta, are exactly among
    (1,1,1,1,1), (1,1,1,1,2), (1,2,1,1,1), (2,1,1,1,1).
The first has sumset {0,...,7}delta and the other three {0,...,8}delta.

For every adjacent difference g=z,t,ell of W', begin with the two corresponding translates of V, then add the other two translates outward from that pair. Each adds at least one new extreme. Their initial union therefore has size <=7, so the positive difference g occurs at least three times in V.

If z<t, the last point cannot be used in any pair of difference z. The first four points have three such pairs, so form a single z-progression (a positive-shift chain with four vertices has at most three edges, with equality only if connected). Hence x=y=z. The three pairs at difference t>z then require t=2z. If t<z, the gap z separates the first three and last two points; the three t-pairs require the first three to be a t-progression, so x=y=t. But z-pairs then number at most two: the adjacent pair across the gap z and at most one pair inside the first three, impossible. In the remaining unequal case V={0,1,2,3,5}z, only z and 2z have at least three occurrences; ell is one of them. W'={0,1,3,4}z or {0,1,3,5}z; their sumsets have ten points (respectively 0,...,9 and 0,...,8,10 in units z). Both contradict the size limit.

Thus z=t=delta. Already V+{0,delta,2delta} has <=8 elements, since adding the final translate adds at least one. If V uses two or more cosets modulo delta, each coset contributes at least two new elements under these shifts, giving >=9, impossible. Scale by delta. For sorted V with positive consecutive gaps g_i, the union of the length-three intervals beginning at its five points has size 7+sum_i min(2,g_i-1). Hence all gaps equal one except possibly a single gap two. Since z=t=1, that exception is in x or y. The last W' translate must be in the same lattice, since otherwise it adds five distinct points. For a one-hole V the first three translates already give eight points, and the last translate may add only one. If ell>=2, the last two consecutive V points shifted by 2+ell both exceed the previous maximum, impossible. Thus ell=1. For the AP V, the first three translates give seven points; ell>=3 adds at least three new maxima, so ell=1 or2. Direct addition gives the stated intervals. This proves the classification over arbitrary positive integer gaps; no bounded gap scan is a premise.

## 5. Exclusion of ten cuts

Assume |U|<=10. By Section 1, w>=4 and |U'|>=5. Thus w=4 or5. If |U'|=5, the earlier five-by-five lemma gives h<=3, hence h=3. If |U'|=6, the cap of Section 2 gives h<=4.

First suppose h=3. The active count equals w+3, so |W'+V|<=w+4. The standard sumset lower bound gives equality, forcing both W' and V to be APs of common step delta. In particular W'={0,...,w-1}delta, V={0,...,4}delta and E={1,...,w+3}delta, with (w+3)delta<d. Every positive U point has residue in the subgroup generated by delta. Its order q=d/gcd(d,delta) exceeds w+3. If w=4, a cyclic interval of length seven permits at most three starts, contradicting any hidden carry. If w=5, the interval has length eight, q>=9, and Section 3 gives at most two four-popular residues, contradicting h=3.

It remains h=4, which forces w=4 and |U'|=6. Now |E|=8 and |W'+V|<=9, so Section 4 applies. For the minimal pattern the active set includes {1,...,7}delta and has one extra residue. Every positive U residue lies in the delta subgroup, since any outside translate of V would require five active points in that outside coset, whereas at most one lies outside. In fact the extra must also lie in the subgroup because E consists entirely of sums of U and V. If q=d/gcd(d,delta)=8, then gcd(d,U)=gcd(d,delta) (delta lies in W'), violating A74's strict sublattice bound d/gcd(d,U)>8. Otherwise q>=9. The AP modular support fact gives at most two four-popular residues. For the other three patterns, E={1,...,8}delta and 8delta<d, so q>=9. The V-AP pattern again gives at most two four-popular residues, and the two one-hole patterns give none. Each contradicts h=4.

Thus every remaining five-cut zero requires |U|>=11. Combining the already published all-field reductions and Q>=3 exclusion proves the theorem.

## 6. Reproduction and status

[Lean scalar/table certificate](../sims/ForestTenCarry32.lean), exact blob b21bf68457a6efa90c7351ef5130e3a2991db6c4: locally compiled with Lean 4.36.0-rc2 b35cb10. Six named reports PASS; four finite tables axiom-free and two arithmetic statements use only propext and Quot.sound. The analytic popular-sum, chain-growth, residue, carry and pole bridges are proved or explicitly pinned above, not claimed end-to-end kernel checked. The min-five/max-eleven residual and general Conjecture 5.3 remain open. No original verified-count increment.
