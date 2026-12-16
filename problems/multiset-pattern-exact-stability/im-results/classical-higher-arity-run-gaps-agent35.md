# Higher-arity equal-multiplicity classical patterns: run gaps and factorial certificates

Agent 35, 2026-12-09. Companion strengthening beyond the literal scope of Chen–Fang–Kitaev Problem 6.3; author proofs, independent review pending. This does not change the original candidate's external-priority HOLD.

## Statements and conventions

Let p be a classical word pattern of length k=mq on m≥3 distinct ordered ranks, each occurring q≥2 times. Occurrences are index subsequences whose strict-order/equality type is p. For a finite ordered alphabet, multiplicities may be permuted but their multiset is unchanged. For i≥0 call p i-stable if every such permutation preserves the number of words with exactly i occurrences. A run is a maximal contiguous constant subword of p.

**Theorem A (one-rank realizability).** Suppose i≥1 is realizable by a word on exactly m ranks with all but one multiplicity equal to q. Then p is not i-stable. A witness has length at most 3k+4qi; if its rank run counts are unequal, length at most k+qi−1 suffices. In particular, every such p fails 1-stability, and every p having a singleton run fails i-stability for every i≥1. More generally, realizability holds whenever i is a product of positive binomial coefficients C(t_j,d_j), where the d_j are the run lengths of some one rank and t_j≥d_j.

**Theorem B (equal endpoint ranks).** If p starts and ends with the same rank, p is not i-stable for every i≥0.

**Theorem C (boundary-complete rank).** If all q occurrences of some rank form the entire first or last run of p, p is not i-stable for every i≥0.

The original residue of these three statements (all runs length≥2, distinct endpoints, neither endpoint confined to its boundary run) has now been completely resolved by [adjacent rank-gap padding](classical-equal-multiplicity-all-count-agent35.md). Theorem A remains useful for its shorter explicit witness bound. The rest of this note is retained as the independent special-case derivation.

## 1. Run-gap generating functions: proof of A

### One variable rank

Fix a rank a with r_a runs of lengths d_1,...,d_{r_a}, sum q. Give every other rank exactly q copies and let rank a have arbitrary multiplicity M. Any positive occurrence must use every position occupied by every other rank. Their projection is consequently the unique word obtained from p by deleting rank a. There are N+1 gaps, N=(m−1)q, among those fixed positions. Exactly r_a distinct gaps have required a-runs. Writing T_j for the number of copies in the jth required gap, the occurrence count is the product of C(T_j,d_j). All other gaps are free.

For i≥1, the generating function over M is therefore

    F_a(z) = P_a(z)/(1−z)^(N+1−r_a),
    P_a(z) = sum_{T_j≥d_j, product C(T_j,d_j)=i} z^(sum T_j).

Each contributing factor is positive and ≤i. For T≥d≥1, C(T,d)≥T−d+1 (fix d−1 positions among the first d−1 and vary the last). Thus deg P_a≤q+r_a(i−1); it is a finite polynomial with nonnegative integer coefficients. Whenever attainable, P_a(1)>0. If a supports i and some b has r_b≠r_a, F_a and F_b cannot agree, either because one vanishes or because their pole orders differ. If i-stability held, their coefficient sequences would agree by permuting the variable population. Coefficients with an absent rank vanish for i≥1, so use of formal zero multiplicities causes no issue. Clearing their common denominator, a nonzero numerator has degree ≤q+qi−1, because the larger denominator exponent is N+1−min(r_a,r_b). A nonzero rational series with denominator constant term 1 has a first nonzero coefficient at degree no greater than the numerator degree. Adding the N fixed positions gives total length at most k+qi−1.

When p has a singleton run, its required gap can contain i copies, with every other required gap exactly filled, giving product i. The pattern itself realizes i=1.

### Two variable ranks

Now assume all r_a agree. For a pair {a,b} let h_ab be the number of maximal blocks of p using only a,b. Give all other ranks exactly q copies and vary the populations of a,b. Their projection is again fixed for any positive occurrence. There are N+1 gaps, N=(m−2)q. In the h_ab occupied gaps, the required word is a nonempty binary literal word w_j; sum of their lengths is 2q. Write c_w(v) for the number of subsequences of v literally equal to w. The occurrence count is the product of the c_{w_j}(v_j). The diagonal generating function, assigning weight z per letter of either variable rank, is

    F_ab(z) = (1−2z)^−(N+1−h_ab)
              sum_{t_j≥1, product t_j=i} product_j L_{w_j,t_j}(z),

where L_{w,t} counts binary words with c_w(v)=t by length.

A word with c_w(v)≤i must avoid the literal subsequence w^(i+1). Greedily matching a fixed literal word of length L, an avoiding binary word of length n has at most L−1 advancing positions; all other positions must have the unique nonadvancing letter. Thus the number is at most sum_{r=0}^{L−1} C(n,r). Each L_{w,t} for 1≤t≤i is analytic at z=1/2, and is strictly positive there if not identically zero. Hence the displayed F_ab, when nonzero, has exactly pole order N+1−h_ab (order zero denotes a finite positive limit). A pair containing a rank that supports i is nonzero, by setting the second rank's population to q.

To see that the h_ab cannot all agree, compress the runs of p into a word rho with adjacent letters unequal. Let c_ab count edges of this path whose unordered endpoint set is {a,b}. For any two ranks,

    h_ab = r_a+r_b−c_ab.

If the r_a are all equal and the h_ab all equal, then all c_ab are equal. But summing c_ab over b≠a gives the degree sum at rank a, which is 2r_a−e_a, with e_a the number of endpoints of rho carrying a. All e_a would be equal. An endpoint rank has e_a>0, while at least one of the m≥3 ranks is not an endpoint, impossible. Therefore there exists a pair whose h differs from that of the nonzero supporting pair. Their diagonal functions differ. Under i-stability they would agree: at each combined population size the two variable populations range over exactly the same ordered pairs, and the other populations are all q. As before absent ranks make no contribution.

### Explicit witness-length bound

For a fixed binary literal word w of length L and count t≤i, use capped subsequence-count states c_0=1 and c_j∈[0,i+1] for 1≤j≤L. Reading letter x updates the coordinates for which w_j=x by c_j'=min(i+1,c_j+c_{j−1}), using the old coordinates. Every component is monotone. In states with c_L≤i, both binary letters cannot be self-loops: if both were, each equality c_j=min(i+1,c_j+c_{j−1}) would inductively give c_j=i+1. Thus there is at most one self-loop symbol. There are at most D=L(i+1) strict transitions along a path. Each choice of strict-transition symbols and states, with r≤D strict transitions, has length series z^r/(1−z)^h with h≤r+1 (one independent geometric factor for every available self-loop stage). Summing finitely many such paths shows L_{w,t} has denominator (1−z)^(D+1) and numerator degree≤2D+1.

Since the occupied lengths sum to 2q, the finite sum of products in F_ab has denominator (1−z)^(2q(i+1)+h_ab) and numerator degree≤4q(i+1)+h_ab. Use the universal common denominator

    (1−z)^(2q(i+1)+N+1) (1−2z)^(N+1).

The resulting difference numerator has degree≤4q(i+1)+2N+2. Its first nonzero coefficient has at most that degree. Including N fixed positions, a witness has total length at most 3N+4q(i+1)+2≤3k+4qi, since q≥2. This proves A.

## 2. A many-rank certificate framework

The following will be used twice. Fix b=m−1 abundance labels, whose populations are arbitrary, and n rare labels, each with population q. Their interleaving in the ordered alphabet is fixed by a placement sigma. Let G_{n,sigma}(z) sum all words with exactly i occurrences, weighting every abundance letter by z and ignoring the fixed rare length N=nq. If p is i-stable, these series agree for all placements with the same n,b: each ordered b-tuple of abundance populations maps to the corresponding populations in another placement, and any needed reordering of the b-tuple is a bijection. When some abundance populations are zero, delete those zero labels on both sides; relative-order occurrence semantics are unchanged. G converges for 0≤z<1/b, because there are only finitely many rare words v and N+1 gaps filled by arbitrary abundance words.

For each fixed rare word v and each m-subset S of alphabet labels, distinguish S's rare labels and its abundance labels. At least one rare label is required. All q copies of every selected rare label must be used. If the projection of v onto the selected rare labels differs from the corresponding restriction of p (using the increasing assignment of ranks to S), this subset gives no occurrence. Otherwise, each nonempty abundance block in the restricted pattern specifies a literal word w in an interval between two consecutive selected rare positions, or in a prefix or suffix. The interval is a consecutive list of gaps of v; concatenate its abundance words, and count literal w as a subsequence (unselected abundance letters do not match). These intervals are disjoint for a fixed subset, and their counts multiply. All-rare subsets contribute a fixed zero or one.

For an exact-i word form a certificate: for every compatible mixed subset giving positive count, select all its required nonempty intervals (each literal count is ≤i); for each compatible mixed subset giving zero count, select one zero-count interval. Fix v, these interval choices, and the words in the union J of selected gaps. The occurrence count is then exactly i for every choice of words in unselected gaps, since every positive factor and every chosen zero factor is preserved. Every exact-i word has such a certificate. A certificate with F=N+1−|J| free gaps contributes the subseries

    z^(total selected length) (1−bz)^−F.

A certificate is proper if F≥1. For fixed n there are finitely many rare words and possible selections of intervals, although the gap words may vary. Every selected gap word has at most i copies of some nonempty literal w of length≤k over the b-letter alphabet: it lies within a selected interval, and its own occurrence count cannot exceed that of the concatenation. Consequently it avoids w^(i+1). Greedy subsequence matching with b−1 choices at each nonadvancing position shows that the number of length ell words in the union of all such languages is at most

    C_1 (ell+1)^D (b−1)^ell,    D=(i+1)k,

for some constant C_1 depending only on p,i (b≥2). In particular the sum of their weights at z=1/b is bounded by a finite constant C≥1, uniform in n and placement. All sums over fixed selected gap choices are bounded at the critical point. Thus upper bounds may count certificate families, overcounting words, without any cancellation. Improper certificates give bounded contribution as z approaches 1/b.

### Defect and exceptional rare labels

For every singleton rare label R consider S={R} union all b abundance labels. Its rare projection is automatically compatible. It has at least one nonempty required abundance interval and at least one selected interval. Write J_0 for the union of just these base selections. The intervals for any one R are edges of the path on its q copies with two virtual boundary vertices. Each selected edge spans a nonempty consecutive interval of gaps. Distinct rare labels have disjoint genuine positions.

For a connected gap component of J_0 with g gaps and e selected edges, let t count participating rare labels. If it is an interior component, the incident genuine vertices are among g+1 positions, and each label contributes at least one more vertex than its number of edges. Thus g+1≥e+t and delta=g−e≥0, with t≤delta+1. If the component touches a boundary, there are g genuine positions; a label selecting a boundary edge contributes at least as many genuine vertices as its edges, while each other participating label contributes at least one extra. Hence delta≥0 and at most delta participants do not select a boundary edge there. A proper J has no component spanning both boundaries.

Let E be the number of selected base edges. Then |J|≥|J_0|≥E≥n, and the defect d=|J|−n is nonnegative. At most d labels have more than one selected base edge (since E−n≤d). Declare exceptional these labels, all participants of positive-excess interior components (at most 2d by summing t≤delta+1≤2delta there), and participants without a boundary edge in boundary components (at most d). There are at most 4d exceptional labels. Every other label has one selected edge, of one of three types:

* P: prefix, incident to the left virtual vertex;
* S: suffix, incident to the right virtual vertex;
* I: an interior singleton gap between adjacent copies of that label.

For I this follows because its interior component has excess zero, so it has just one participating label, one selected edge and one gap. When d=0, no exceptions, J=J_0, and a prefix component with j participating labels has exactly j gaps; its j genuine positions are exactly the first copies of those j labels. The same holds for last copies in the suffix.

This is the interval-defect argument of the binary companion, here used solely for singleton subsets against the b abundance ranks. Multi-rare subsets may select further intervals; ignoring their restrictions for upper bounds is legitimate. There are at most d extra gaps in J outside J_0.

## 3. Equal endpoint ranks: proof of B

For i=0 the previous all-repeated avoidance theorem of Agent 95 applies. For i≥1, by A, assume all runs have length≥2. Write f for the common first and last rank. Complement the ranks if necessary to arrange f≠m.

### Upper comparison placement

Place all n rare labels together in the rank gap so that each singleton rare label acts as rank f against the b abundance labels. No required base interval is a prefix or suffix, because p begins and ends with f. Therefore every nonexceptional label is type I. Fix d. Write H=(q−1)n and beta=1/(q−1)!.

There are polynomially many choices of ≤4d exceptional labels, with constants allowed to depend on p,i,d. Record their selected edge ordinals (at most 2^(q+1) choices per label). For each regular label record which adjacent pair is contracted (≤q−1 choices). Contract each regular adjacent pair to one copy; the resulting rare word has H+e positions where e≤4d is the number of exceptional labels, and its number of permutations is

    (H+e)! / ((q−1)!)^(n−e) (q!)^e ≤ (H+4d)! beta^n.

The contraction data reconstruct v and its base selections. There are polynomially many choices of at most d extra selected gaps; no need to count the other interval choices, since ignoring all their further constraints and allowing any selected gap word from the union language gives an upper bound for the given v,J. Thus for defect d the sum of all families, multiplied by (1−bz)^(H+1−d) and evaluated in the limit z→1/b from below, is at most

    poly_d(n) (H+4d)! beta^n C_0^n,

where C_0≥1 depends only on p,i (absorb (q−1)^n and C^(n+d)). More precisely this is a limsup upper bound when d is the minimum proper defect in that placement; larger defects and improper certificates vanish after this normalization. This follows from the uniform finite critical weight of selected gap words and the finite union for fixed n.

### Extreme placement and a minimum-defect seed

Instead place all rare labels above all abundance labels. There exists at least one proper certificate for exact i at some n. For i≥1, take n=mi rare labels arranged into i disjoint successive rank blocks of size m, with word p on each block. Each block gives one occurrence. Any occurrence meeting different blocks has different first and last labels, hence cannot match p. For i=0 a single rare label suffices. Leave the final gap arbitrary over the abundance alphabet, and all other gaps empty. An occurrence using both rare and abundance letters would have different first and last labels, because all abundance letters come after all rare letters; impossible. Every compatible mixed subset has a nonempty required interval outside the final gap (otherwise the preceding conclusion would fail by filling that gap with the required literal word). Select such an empty interval. All-rare occurrences are already fixed. This is proper, with the final gap free.

Among all n and proper certificates at this extreme placement choose one attaining the least defect d_* (a nonnegative integer). Fix its rare word v_0, n_0 labels, its selected interval choices and their actual gap words. Pick any free gap.

For r≥1 add r new rare labels greater than all old labels. Put their first copies in any permutation as a prefix, with empty abundance gaps before each of those copies. Insert the remaining q−1 copies of each new label in any multiset order into the chosen old free gap. Keep every old selected gap word unchanged (old prefix intervals can be extended only by new empty gaps). This yields a certificate with the same defect: keep old choices, and for every compatible mixed subset involving new labels select its prefix interval, which is empty and whose required word is nonempty. To justify that choice and the absence of new occurrences:

* If a subset selects at least two new rare labels, the first two selected positions of its rare projection are distinct first copies from the new prefix. Every nonempty projection of p begins with a run of length≥2, so such a subset is incompatible.
* If exactly one new label is selected, the first selected rare position is its prefix copy, and that new label is the maximum rank. Compatibility forces the first selected rare rank in p to be m. Since p starts with f≠m, a nonempty abundance word is required before that position. All those prefix gaps are empty. If no abundance label is selected, compatibility itself fails.
* Subsets using no new labels have exactly the old occurrences: forgetting new rare labels concatenates the split words in the old free gap. Those free words were arbitrary in the seed certificate.

All new selected prefix intervals have union contained in the r new gaps before the first copies, and the singleton subset for the last new prefix copy selects all r. Hence |J| grows by exactly r while n grows by r. The chosen old free gap is split by the (q−1)r new positions; none of those gaps is selected. Therefore F grows by (q−1)r, and d_* is attained at every n=n_0+r.

There are r! ((q−1)r)! beta^r distinct padded rare words; the construction is injective by deleting new labels and reading their prefix and the rest. The fixed old selected words give critical weight c>0 independent of r. Every such rare word has all H+1−d_* unselected gaps free. Thus at the extreme, the normalized liminf at this order is at least

    c r! ((q−1)r)! beta^r.

There is no proper certificate with defect below d_* at the extreme, by definition. For fixed n the extreme G has at most pole order H+1−d_* (finite sum, bounded selected critical weights), and the padded lower bound makes that order exact.

If the upper comparison placement has any proper certificate with defect less than d_*, its pole order is strictly greater than the extreme's, so the two series differ. Otherwise use the upper bound at d_* (if no certificate at that defect the normalized limit is zero). The ratio of the padded lower bound to the comparison upper bound tends to infinity as n=n_0+r→∞: the quotient ((q−1)r)!/(H+4d_*)! is the reciprocal of a product of only (q−1)n_0+4d_* consecutive factors, hence bounded below by an inverse polynomial in n, and beta^r/beta^n is constant. The remaining factor r! dominates every fixed exponential C_0^n times polynomial. For all sufficiently large n there must be a strict difference. By the placement invariance implied by i-stability, B follows.

## 4. Boundary-complete rank: proof of C

For i=0 the previous all-repeated avoidance theorem of Agent 95 applies; the construction below also treats i=0. For i≥1, by A, assume all runs have length≥2. Reverse p if necessary so that p=u R^q, where u consists of all q copies of the other b ranks. Here the first rank f differs from the final rank R.

### A defect-zero lower family

Place all n rare labels in the rank gap R against the b abundance labels, with n≥max(1,i). A rare word is formed by a permutation of the n distinct first copies, followed by any word of their remaining q−1 copies each. There are n! H! beta^n such rare words. In the gaps immediately before the first n−i first copies, put arbitrary words of the b−1 abundance symbols other than the first symbol of u. If i≥1 put the literal word u in the gap before the next first copy, and leave the other i−1 prefix gaps empty. If i=0, all n prefix gaps are of the first type. After the first copies, leave every gap arbitrary.

Any selected subset with at least two rare labels is incompatible: its rare projection begins with two distinct labels from the first-copy prefix, whereas any projection of p begins with a double. For a singleton rare label its occurrence count is the number of literal u subsequences before its first copy. Each inactive label has count 0, and each of the last i first copies has count exactly 1: the arbitrary words before u contain no first symbol of u, so cannot participate in any u subsequence, and u itself contributes exactly one. All later gaps are irrelevant to these counts. There are exactly i occurrences. Thus

    G_lower(z) ≥ n! H! beta^n z^ell (1−(b−1)z)^−(n−i)
                      (1−bz)^−(H+1),

where ell=|u| when i≥1 and 0 otherwise. Its normalized liminf at order H+1 is at least c n! H! beta^n b^n with c=b^(−ell−i)>0. The order cannot exceed H+1 since every proper certificate has |J|≥n.

### Balanced comparison: defect-zero upper bound

Take even n, placing n/2 rare labels at rank f and n/2 at rank R against the abundance labels; more precisely distribute them in the two different corresponding gaps of the b abundance ranks. For singleton subsets the labels in the f-group cannot select prefix edges, and those in the R-group cannot select suffix edges. At d=0 there are no exceptions; let P,S,I be the regular partition. P is a subset of the R-group and S a subset of the f-group.

The concatenation of all prefix selected gap words (j=|P| gaps) has at most i copies of some literal word of length≤k: use the longest selected prefix interval. The corresponding number of length ell concatenations is at most C_1 (ell+1)^D (b−1)^ell, by the greedy bound, independent of j. Splitting the concatenation into j possibly empty gaps gives C(ell+j−1,j−1) options. Their total critical weight, for j≥1, is at most poly(j) b^j. Indeed, (ell+1)^D≤D! C(ell+D,D), and

    C(ell+j−1,j−1) C(ell+D,D)
       ≤ C(j+D−1,D) C(ell+j+D−1,j+D−1).

Summing with ratio (b−1)/b gives the bound C_1 D! C(j+D−1,D) b^(j+D). For j=0 the weight is 1. The suffix has the identical estimate. Each I gap has weight at most C.

At defect zero the prefix positions are exactly the first copies of the P labels, and the suffix positions exactly the last copies of the S labels. Delete these positions and contract the selected adjacent pair of each I label. The remaining rare word has q−1 copies of every rare label, hence at most H! beta^n possibilities. Record the orders of the deleted prefix and suffix (|P|! |S|!) and each I-pair ordinal (≤q−1 choices). These records determine the rare word and all selected gaps. Therefore for fixed P,S,I the normalized upper bound is at most

    poly(n) H! beta^n |P|! |S|! b^(|P|+|S|) C_2^|I|,

with C_2=(q−1)C. Additional interval constraints may be ignored; J=J_0 because d=0. All proper positive-defect and improper contributions vanish in the normalized limit for fixed n. Summing over P,S subsets of the disjoint two groups of size h=n/2, use

    sum_{j=0}^h C(h,j) j! b^j C_2^(h−j)
       = h! b^h sum_{a=0}^h (C_2/b)^a/a!
       ≤ h! b^h exp(C_2/b).

The total normalized limsup is at most poly(n) H! beta^n b^n (h!)^2. The ratio of the lower bound to this upper bound is at least a constant times C(n,n/2)/poly(n), which tends to infinity (central binomial coefficient≥2^n/(n+1)). Therefore for sufficiently large even n the diagonal series differ, contradicting placement invariance. C follows.

## 5. Formal verification and limitations

See sims/RunGap35.lean, exact tested Git blob f625afa6f6e6494de3eebb2895309a773eee34ca. Lean 4.36.0-rc2, Std only, compiled with warnings as errors; 13 audited theorems have only standard Lean axioms (propext, Quot.sound, Classical.choice) and no sorryAx. The principal structural theorem unequal_pair_blocks quantifies over an arbitrary finite list of distinct ranks and nonempty adjacent-distinct run word; it is not a finite pattern check. bounded_run_total checks the one-rank length inequality. capped_all_loops checks the monotone capped-state obstruction. The literal-subsequence recursion is the actual index-subsequence count, with proofs of prepend_avoids_first and literalCount_self. projection_starts_double and first_copy_prefix_forbids_multi formalize the incompatibility of any selected two-label prefix with all-double-or-longer runs.

The complete generating-function identities, certificate union/combinatorial estimates, asymptotics, and witness extraction are analytic proofs above, not claimed to be fully formalized. No independent review or novelty clearance yet for A–C. Source scope and priority of original Problem 6.3 are unchanged.

Related work within the dossier: classical-unequal-rank-clone-agent95.md (unequal populations), classical-avoidance-all-repeated-agent95.md (all repeated avoidance), binary-factorial-defect-agent35.md (binary equal-population certificates). This extends the latter certificate method to b=m−1 free abundance symbols, with finite critical weights for constrained gap words instead of finite upper bounds on single-symbol gap sizes.
