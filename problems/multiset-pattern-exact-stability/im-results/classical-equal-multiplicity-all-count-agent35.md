# Complete equal-multiplicity classical instability by adjacent rank-gap padding

Agent 35, 2026-12-09. Author proof, independent review and external priority pending. This closes the last mathematical case of the arbitrary classical-pattern extension, beyond the literal source scope of Chen–Fang–Kitaev Problem 6.3. It does not add a verified-original count.

## 1. Theorem and scope

Let p be a classical word pattern of length k=mq with m≥3 distinct ranks and q≥2 copies of each rank. Occurrences are index subsequences of the same strict-order/equality type as p. For every integer i≥0, there are two multisets obtained from one another by permuting populations for which the counts of words containing exactly i occurrences of p differ.

Together with the binary and unequal-multiplicity theorems and the distinct-rank classical classification already in the dossier, this yields the full classification of arbitrary classical word patterns:

* If all letters of p are equal, p is i-stable for every i (the occurrence count of every word is the symmetric sum of binomial coefficients of the populations).
* If p has at least two distinct ranks and a repeated rank, p is i-unstable for every i.
* If p is a permutation pattern, use the previously proved avoidance criterion (boundary-layered up to reversal) at i=0, and length≤2 at every positive i.

The present proof supersedes the equal-endpoint and boundary-complete special hypotheses in classical-higher-arity-run-gaps-agent35.md. Its short-witness theorem for counts attainable on a one-variable minimal alphabet remains useful. The earlier theorem covers any singleton run for positive i, while classical-avoidance-all-repeated-agent95.md covers i=0. Thus it suffices to treat patterns in which **every maximal constant run has length at least two**. We prove that case for all i≥0, with a fully effective, although very large, finite witness bound.

## 2. Certificate generating functions

Set b=m−1. Use b abundance labels A_1<...<A_b of arbitrary nonnegative populations, and n rare labels of population exactly q. The placement sigma specifies the rare labels' interleaving with the A's in the ordered alphabet. Let G_sigma(z) count words with exactly i occurrences, weighting each abundance letter by z; rare length N=nq is fixed. For any two placements with the same n,b, i-stability implies equality of G: every abundance population vector corresponds to the same multiset of populations under reordering. Zero populations cause no problem, since deleting absent labels preserves relative-order semantics on both sides. For fixed n the series converges at 0≤z<1/b: finitely many rare words v, and N+1 gaps, each with arbitrary abundance words.

For any m-subset S of the alphabet, its selected rare labels must all be used q times. There is at least one such label since b=m−1. If the projection of v onto them disagrees with p restricted to their corresponding ordered ranks, there is no occurrence using S. Otherwise, each nonempty abundance block of p between consecutive selected rare positions, before the first or after the last, specifies a literal word w in a consecutive interval of gaps of v. Its occurrence count is the number of literal subsequences w in the concatenation of the abundance words of that interval. Unselected abundance letters cannot match any target letter. The interval counts multiply, since their selected index choices are disjoint and ordered. All-rare compatible S gives exactly one occurrence; incompatible S gives zero.

For every compatible mixed S with positive count, select all nonempty required intervals (each literal count is at most i). For every compatible mixed S with zero count select one zero-count interval. A certificate fixes v, all these choices, and the actual abundance words in the union J of their gaps. For any assignments to all other gaps, counts of every S are unchanged, so the total is i. Every exact-i word has such a certificate. A certificate is proper when F=N+1−|J|≥1. It contributes the series

    z^ell (1−bz)^−F,

where ell is the total length of its selected gap words. Distinct certificates may count the same word; summing their families is an upper bound. Disjoint families give a lower bound.

### Uniform critical weights

Every selected gap word has at most i literal subsequences equal to some nonempty word w of length≤k over the b-symbol alphabet (take a selected interval containing it). It therefore avoids w^(i+1). Let D=(i+1)k and T=sum_{a=1}^k b^a. Greedy matching a fixed forbidden subsequence of length≤D: at most D−1 advancing positions, with b−1 choices at each nonadvancing position. The total number of length ell words in the union of these avoidance languages is bounded by

    C_1 (ell+1)^D (b−1)^ell,    C_1=TD,

because b≥2. Their total critical weight, at z=1/b, is at most

    C=C_1 D! b^(D+1),

using (ell+1)^D≤D! C(ell+D,D) and the binomial series. In particular it is finite independently of n.

For a fixed prefix or suffix interval of j≥1 selected gaps, the concatenation is itself in the same union language. Splitting its ell letters into j gap words gives C(ell+j−1,j−1) choices. The product inequality

    C(ell+j−1,j−1) C(ell+D,D)
       ≤ C(j+D−1,D) C(ell+j+D−1,j+D−1)

follows by cancellation of factorials, since each factor ell+a is at most ell+j−1+a for 1≤a≤D. Summing with ratio (b−1)/b bounds the critical weight by

    A (j+D)^D b^j,    A=C_1 D! b^D.

For j=0 the weight is 1, also covered by A(j+D)^D b^j. For fixed n there are only finitely many rare words and possible interval selections. Thus all selected-word sums in a certificate union are bounded at the critical point. Improper certificates give bounded contribution, and among proper certificates the largest possible free-gap count determines the pole order (a fixed certificate gives a matching positive lower bound).

## 3. Defect geometry

For each rare label R the subset consisting of R and all b abundance labels is automatically compatible. There is at least one required nonempty interval, hence at least one selected interval for each R. Let J_0⊂J be the union of just these base selections. The intervals for any one R are edges of the path on its q copies with two virtual boundary vertices. Each selected edge spans at least one gap.

In a consecutive component of J_0 with g gaps and e selected base edges, let a count its participating rare labels. For an interior component, the incident genuine rare positions lie among g+1 positions, and each label contributes at least one more genuine vertex than its number of edges (a nonempty edge set in a path has this property). Distinct labels' vertices are disjoint. Thus g+1≥e+a; its excess delta=g−e≥0 and a≤delta+1. For a boundary component there are g genuine positions, and each participant without a selected boundary edge contributes at least one extra genuine vertex over its edge count; the others contribute at least their edge count. Thus delta≥0 and at most delta participants lack a selected boundary edge. No component meets both boundaries in a proper certificate.

If E is the total number of base selected edges, then |J|≥|J_0|≥E≥n. Define d=|J|−n≥0, so F=H+1−d for H=(q−1)n. The sum of the component excesses, E−n, and |J\J_0| are all ≤d.

Declare exceptional every label selecting more than one base edge (at most d), every participant of positive-excess interior components (at most 2d), and every participant of boundary components without selecting a boundary edge there (at most d). There are e_X≤4d exceptional labels. Each regular label has exactly one selected base edge, of type P (prefix), S (suffix), or I (a singleton interior gap between two adjacent copies). Indeed a regular interior participant is in a zero-excess component, with just one label and one edge, hence a single gap. Its gap is an isolated component of J_0.

If a prefix component exists, its length is at most |P|+K_d, where K_d=4(q+1)d+d: its selected edges are at most |P| plus (q+1)e_X exceptional edges, and its excess≤d. The analogous bound holds for the suffix. Let a_P be the length of the longest selected base prefix interval, or zero if none; let a_S be the analogous suffix length. Then

    |P|≤a_P≤|P|+K_d,    |S|≤a_S≤|S|+K_d.

We deliberately use the longest selected intervals, not the whole boundary components (other exceptional edges might extend those components). The prefix interval contains all first copies of P labels in its first a_P genuine positions, and the suffix contains all last copies of S labels. They are disjoint from each other and from regular I gaps. The number of selected gaps not among those two intervals and the |I| isolated gaps is at most

    |J|−a_P−a_S−|I| ≤ e_X+d ≤ 5d.

## 4. Balanced comparison upper bound

Write f=p_1 and l=p_k. A gap of the ordered abundance alphabet indexed r∈{1,...,m} means between A_{r−1} and A_r, with boundary gaps allowed; a singleton rare label there acts as rank r when all b abundance labels are selected.

Take n even, h=n/2. If f≠l, place h rare labels at gap f and h at gap l. The f-group cannot select prefix edges for its singleton subsets, since p begins with its rare rank; the l-group cannot select suffix edges. Hence P is a subset of the l-group and S a subset of the f-group. If f=l, put all rare labels at gap f; no P or S is possible, and partition the labels arbitrarily into two groups of h for the same upper bound (allowing more choices only enlarges it).

For fixed defect d and exceptional labels, record exceptional base edge ordinal subsets; there are at most 2^(q+1) choices per exceptional label. Delete first copies of regular P labels and last copies of regular S labels; contract the adjacent selected pair of each regular I label. The resulting rare word has H+e_X positions, q−1 copies of each regular label and q copies of each exceptional label. Writing beta=1/(q−1)!, its number of possible permutations is at most

    (H+4d)! beta^n.

For each I label record its contracted pair ordinal (at most q−1 choices). For P labels record the order of deleted first copies, giving |P|!, and their positions within the first |P|+K_d genuine positions of the original rare word. There are at most (n+K_d+1)^K_d choices of these positions. Do the analogous operation for S labels. The isolated I components are outside the deleted first/last positions; expanding their indicated contracted copies then reinserting the recorded P/S copies reconstructs v. All base edges are now specified. The additional at most d selected gaps outside J_0 can be chosen in at most (d+1)(nq+2)^d ways. We do not enumerate multi-rare choices: ignoring their further constraints and allowing any selected gap word in the union language is an upper bound for that v,J.

Use the critical-weight estimates of §2 on the longest selected prefix and suffix intervals: their combined weight is at most

    A^2 (n+K_d+D+1)^(2D) b^(|P|+|S|+2K_d).

Regular I gaps each have weight at most C, and the at most 5d other selected gaps each have weight at most C. Let C_2=(q−1)C. Apart from factors independent of P,S,I, the total weight for fixed P,S,I is bounded by

    |P|! |S|! b^(|P|+|S|) C_2^|I|.

Since C_2≥1 we may use the larger exponent n−|P|−|S|. Summing over P,S subsets of the disjoint groups of size h,

    sum_{j=0}^h C(h,j) j! b^j C_2^(h−j)
       = h! b^h sum_{a=0}^h (C_2/b)^a/a!
       ≤ h! b^h exp(C_2/b).

Exceptional choices contribute at most (4d+1)(n+1)^(4d) 2^(4d(q+1)). Therefore an explicit fixed-defect upper coefficient bound is

    U_d(n) = P_d(n) (H+4d)! beta^n b^n (h!)^2,

where the following computable polynomial in n is sufficient:

    P_d(n) =
      (4d+1)(n+1)^(4d) 2^(4d(q+1))
      (n+K_d+1)^(2K_d) (d+1)(nq+2)^d C^(5d)
      A^2 (n+K_d+D+1)^(2D) b^(2K_d) exp(2C_2/b).

One can replace the last exponential by 3^ceil(2C_2/b) for an integer bound. This is a bound on the sum of critical weights over the proper defect-d families. In particular, if d is a lower bound for all proper comparison defects, then

    limsup_{z↑1/b} (1−bz)^(H+1−d) G_comparison(z) ≤ U_d(n)

provided H+1−d≥1. Higher defects and improper certificates vanish after normalization, by the finite combinatorial choices and finite selected critical weights. If there is a proper certificate of smaller defect, its normalized lower bound at order H+1−d instead diverges.

## 5. The adjacent-gap lower placement and padding lemma

Complement ranks if necessary so that f<m (complementation simply permutes populations and preserves exact count). Put all n rare labels at gap r=f+1, immediately above the abundance symbol A_f. This is not necessarily an extreme gap. It is the essential improvement over the earlier extreme-padding attempt.

**Adjacent-gap dichotomy.** For any selected m-subset, let s≥1 be its number of rare labels, t its number of abundance labels below them, and u above them. Since t≤f, u≤b−f and t+s+u=m=b+1,

    t+s ≥ f+1.

The selected rare labels occupy precisely ranks t+1,...,t+s. If t=f, every lower abundance symbol is selected, rank f is the same fixed A_f, and any required prefix word starts with A_f. If t<f, rank f is a rare rank strictly less than the greatest selected rare rank t+s. The rare projection of p begins with this nongreatest rank. In particular, among all compatible subsets with required abundance prefix words, **the first required symbol is always A_f**.

**Proper seed existence.** For i≥1 use n=i rare labels. Replace every occurrence of rank r=f+1 in p by the same ordered list of the i rare labels, and each other rank by its associated abundance symbol. For any singleton rare label and all b abundance labels the projected word is exactly p, with q of each of these labels, so it has one occurrence using that subset. For a subset selecting two or more rare labels the projection onto just those rare labels begins with two distinct labels from the first clone round; every nonempty rank projection of p begins with a double, since all its runs have length≥2. Thus such subsets are incompatible. There are exactly i occurrences. A common free gap lies between the first and second clone rounds (the first run of rank r has length≥2). Every required nonempty abundance interval of every active singleton subset lies outside that gap: it is within the first rare run for every clone. Choose all these required intervals. This gives a proper certificate. For i=0 use n=1 rare, all abundance gap words empty, and choose its nonempty required prefix interval, leaving at least the suffix gap free.

Among all n≥1 and proper certificates at this lower placement choose a minimum defect d_*; it exists by nonnegative integer well-ordering. Fix one attaining seed with rare word v_0, n_0 rare labels, selected actual gap words of total length ell_0, and any free gap.

**Padding any proper seed.** Add a new rare labels in the same gap r, all larger than the old rare labels but still below A_{f+1} if that symbol exists. Put their first copies in any permutation as a prefix of the rare word. Fill each of the a gaps before those new first copies by an arbitrary word over the b−1 abundance symbols other than A_f. Insert the remaining q−1 copies of each new rare label in any multiset order into the chosen old free gap. Old selected gap words are unchanged; every other gap can be arbitrary.

For subsets containing no new rare labels, the old rare projection is unchanged. The splitting of the old free gap affects no selected interval. Any old selected prefix is prepended by letters different from A_f; by the dichotomy its first required symbol is A_f, so its literal subsequence count cannot change. Other selected intervals do not contain the new prefix. Every old positive or selected zero count is preserved.

For subsets containing two or more new rare labels, the projection onto those new labels starts with two distinct first copies; impossible for the corresponding rank projection of p (all runs have length≥2). If exactly one new rare label is selected, it is the greatest selected rare rank and its first copy precedes every old rare position. In the t<f case the rare projection of p begins with a smaller rare rank, so incompatible. In the t=f case any required prefix begins with A_f; all letters before the first new rare position omit A_f, so its prefix count is zero. This also covers singleton subsets; all-rare subsets fall in t<f. Thus no new occurrence is created.

For every new compatible mixed subset choose the zero prefix interval just described; keep every old selected interval. Their union is exactly the old selected gaps (shifted, without the split free gap) plus the a prefix gaps: the singleton subset for the last new first copy selects all a of them. Old prefix intervals may extend into those same new gaps. The defect is unchanged since both |J| and n increase by a; F increases by (q−1)a. The resulting certificates are proper and attain d_* for every n=n_0+a.

There are exactly a! ((q−1)a)! beta^a distinct padded rare words, since deleting the new labels recovers v_0 and their first-copy order and remaining multiset order are readable. For each such rare word, summing choices of the new selected prefix gap words yields (1−(b−1)z)^−a; the remaining free words give (1−bz)^−(H+1−d_*). The fixed selected words have weight z^ell_0. All these words are distinct under the chosen data. Hence

    liminf_{z↑1/b} (1−bz)^(H+1−d_*) G_lower(z)
       ≥ b^(a−ell_0) a! ((q−1)a)! beta^a.

This is the crucial b^a factor absent from empty-prefix extreme padding. By minimality of d_*, the same normalized G_lower has finite limsup for each fixed n, using §2. Its pole order is exactly H+1−d_*.

## 6. Factorial separation

Take even n=n_0+a arbitrarily large. If the comparison placement has a proper certificate of defect <d_*, the comparison grows with strictly greater pole order than the lower placement, giving unequal series. Otherwise its normalized limsup is at most U_{d_*}(n).

Divide the lower coefficient bound by that upper bound. The factor b^n beta^n cancels except for the fixed positive factor b^(−n_0−ell_0) beta^(−n_0). The remaining ratio is

    [a!/(h!)^2] · [((q−1)a)!/(H+4d_*)!] / P_{d_*}(n).

The second factorial quotient is the reciprocal of a product of only (q−1)n_0+4d_* consecutive positive factors, hence bounded below by an inverse polynomial in n. Also

    a!/(h!)^2 = C(n,h)/[n(n−1)...(n−n_0+1)]
               ≥ 2^n / [(n+1)n^n_0],

since the central binomial coefficient is the largest of the n+1 coefficients whose sum is 2^n. The ratio tends to infinity. Thus the series differ for all sufficiently large even n (whether or not the comparison has smaller defect). As i-stability would imply equality for all placements, it is false. This proves the theorem without any restriction on endpoint ranks or rank contiguity.

## 7. Effective witness extraction

The existential proof can be made fully effective without guessing or computing the minimizing seed.

### Deleting inactive labels reduces the seed

A certificate fixes the contribution of every m-subset. At most i subsets contribute positively, so at most mi rare labels belong to any positive subset. Delete an inactive rare label R, retaining every old selected interval for subsets not containing R, with their gap words concatenated after removal. Surviving subset occurrence counts are unchanged: the word restricted to their alphabet is unchanged. A new gap is a merged group of consecutive old gaps across deleted rare positions. If it is selected by a surviving interval, its entire old preimage was selected because that interval's genuine endpoints are retained. Consequently a group containing an old free gap is still free, preserving properness.

The deleted label had a selected base edge with a genuine endpoint among its removed copies. Its adjacent selected gap belongs to a merged group of at least two old gaps. If the new gap is selected then the group had all gaps selected, so merging loses at least one selected gap. If the new gap is not selected, that adjacent selected old gap is lost. For every other group the new selected count is at most its old selected count. Thus |J'|≤|J|−1 and n'=n−1, proving d'≤d. Repeatedly delete inactive labels. For a minimum-defect seed the defect cannot decrease, so a minimizing seed exists with n_0≤mi when i≥1; it has at least one rare label because positive occurrence requires one. For i=0 keep just one. Let I=max(1,i); then n_0≤mI and the explicit proper seed in §5 gives d_*≤(q−1)I.

### Compressing selected gap words

For each gap word keep all literal subsequence counts of lengths 1 through k over the b-symbol alphabet, capped at i+1. Reading a symbol deterministically updates each count by the capped sum with its appropriate shorter-prefix count. All components are monotone, so deleting any self-loop letter leaves the final state unchanged. A representative with the same capped counts has length at most (i+1)T, where T=sum_{j=1}^k b^j: at most that many strict steps increase the total of capped coordinates. Capped counts of any target word in a concatenation are determined by those of the pieces, by summing products over its prefix/suffix splits; capping commutes with nonnegative sums and products capped at the same cap. Therefore replacing every selected gap word by this shorter representative preserves every selected factor count (all ≤i) and the certificate. We may assume ell_0≤L_0=(qmI+1)(i+1)T.

Put D_def=(q−1)I. A sufficient even n≥mI is any satisfying

    2^n >
      (n+1) n^(mI)
      ((q−1)n+4D_def)^((q−1)mI+4D_def)
      b^(mI+L_0) P_{D_def}(n).

The right side is a computable polynomial times fixed constants, so such n is found by finite search. This inequality uniformly implies the strict coefficient separation above: P_d is nondecreasing in d, beta^(−n_0)≥1, and all unknown seed parameters have the stated bounds.

### Bound on actual word length

For the resulting n and either placement, use capped literal prefix-count states for every m-subset of the n+b labels (k coordinates per subset, cap i+1), plus n rare counters bounded by q. Every accepted word has rare counters q and sum of final pattern counts i. Monotonicity gives at most

    K=(i+1)k C(n+b,m)+nq

strict transitions. No rare letter is a self-loop because its counter strictly increases or the transition is forbidden. At a state with s abundance self-loop symbols, loop words contribute (1−sz)^−1. Sum over finitely many strict paths, each of degree at most K in z and at most K+1 loop stages. Both generating functions have common denominator

    product_{s=1}^b (1−sz)^(K+1)

and numerator degree at most K+b(K+1). A nonzero rational-series difference with denominator constant term 1 has a nonzero coefficient at degree no larger than that bound. Since coefficients sum over abundance population vectors, at least one such vector has unequal counts for the two placements. A witness therefore has total length at most nq+(b+1)K+b. This is deliberately crude but establishes a finite explicit procedure and bound for every p,i in the theorem.

## 8. Formal verification, diagnostics, and evidence status

* sims/RankGapPadding35.lean, exact tested Git blob 086e832bebb926387f606fbb2c7e4c49eb299783. Lean 4.36.0-rc2, Std only, warnings-as-errors PASS. Fifteen named theorem axiom audits, standard axioms only, no sorryAx. The adjacent-gap dichotomy uses actual finite rank-block arithmetic; greatest_rare_first_incompatible checks the actual list projection; filter_full_length justifies the full lower-abundance selection; abundance_prefix_first and prepend_omitting_symbol use literal index-subsequence counts. The deletion gap-group inequality checks the crucial seed reduction; padding and boundary arithmetic are also checked.
* sims/RunGap35.lean, blob f625afa6f6e6494de3eebb2895309a773eee34ca, thirteen audited kernel theorems previously checked, including first_copy_prefix_forbids_multi for all run lengths≥2 and arbitrary finite rank projections.
* sims/rank_gap_padding35.py, exact local tested blob b76ae07ab2bbfa842f12ca59bbecbb1f69fdc46f. Deterministic literal subsequence DP checks all relevant rank subsets, not merely a presumed gap product. PASS 40,455 rank-block checks, 1,440 clone seed/padding cases, 356 arbitrary proper certificate/padding cases, 267 inactive label deletions. The finite diagnostics are not premises of the theorem.

The full certificate correspondence, GF critical-weight bounds, combinatorial coefficient estimates, and asymptotic separation are proved analytically here; not claimed kernel-formalized in full. Independent review of this new theorem is requested. The complete arbitrary classical classification relies additionally on the earlier distinct-letter, unequal-population, binary, singleton-run and repeated avoidance branches in this dossier. It is an extension, not a second original source-problem solution. The two independent reviews of the original frozen Problem 6.3 manuscripts remain mathematical ACCEPT and the external-priority gate remains HOLD.
