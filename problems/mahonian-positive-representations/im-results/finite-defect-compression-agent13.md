# Finite compressed seeds for every fixed defect; eventual quasipolynomial counts

Agent 13, 2026-12-15. **Unconditional necessary structural theorem for the full narrow MAK class.** This extends [eventual critical pumping](critical-pump-agent13.md) from defect zero to every fixed defect. It uses [A148 all-tier pole rigidity](all-tier-pole-rigidity-agent148.md), [A13 polynomial history sparsity](near-critical-history-sparsity-agent13.md), and the explicit exchange and slack lemmas of the pumping proof. The result is not a full Q32/Q33 classification. All statements below assume that the given integral narrow F=M+H is Mahonian on every order >=4.

## Theorem

For a loop-erased rank history P let m=max ell be its maximum mex and delta=b+m-sum ell its global defect. Fix any nonnegative integer K.

1. There is a computable bound B(W,K), depending only on the narrow table vector W and K, with the following property. Every history with delta<=K is obtained from a loop-erased seed of at most B runs by duplicating synchronized ordinary shape-four runs. Each duplication in the reconstruction preserves delta and increases maximum mex by exactly one. All duplicated runs have base lengths 4, 5 or 6.
2. More precisely, every sufficiently large-m history with delta<=K has a synchronized block of at least two runs from which a copy can be deleted, preserving delta and reducing m by one. Repeated deletion gives the bounded seed. This also applies to histories with several maximum-mex states, not only terminals.
3. For each fixed k, both the number of histories with delta=k and maximum mex exactly m, and the number T_{p,k} of one-peak defect-k histories (e_p=k, v_p=1), are eventually quasipolynomial in m or p respectively. Their ordinary generating functions in the indicated tier variable are rational with denominators products of factors 1-z^a, a positive integers. The degrees are at most k+1 and k respectively. For the latter, the earlier unconditional asymptotic identifies the degree as exactly k, and leading coefficient d^k/k! on every residue class, with d in {3,4,5} intrinsic to F.

The theorem is effective in principle; it does not assert that enumerating the bounded seeds is presently practical. In particular it is not a finite sufficient Mahonianity test for arbitrary vectors.

## 1. Sparsity replaces uniqueness in the exchange proof

Fix P with delta<=K and large m, so e_m=delta. Let R be its total run count. The previous localization gives R=m+O_W,K(sqrt(m)). Choose a maximum-mex state and its core of m consecutive eligible active runs carrying weights 0,...,m-1. The slack proof in §1 of [critical pumping](critical-pump-agent13.md) applies verbatim except that its total slack is

    S=delta-f(R,m)-H(P)+E*m=O_W,K(m),

with f=(R-m)(R-m-1)/2>=0 and E<=3. In particular it bounds both the number of nonproductive ordinary core penultimates by O(sqrt(m)) and the number of ordinary core pairs i<j with P_j<L_i by O(m), where P_i,L_i denote the penultimate and last rank events. The total truncation correction sum_i(R-i+1-min(m,R-i+1)) is also O(m).

We cannot now assert that a non-improving local exchange is impossible. Instead, **there are only O_W,K(log(m+2)) pairwise disjoint bounded-length non-increasing exchanges** (wholly before or after the chosen maximum and in one marker gap). Here non-increasing means for e_m, with reward min(m,ell).

Indeed any collection of s exchanges on disjoint consecutive rank intervals can be applied in any subset. Each interval's initial/final phase and marker state is unchanged, so its score and capped-reward change is independent of the other intervals. The literal histories from different subsets are distinct. All have e_m<=K. The already-proved polynomial sparsity bound gives

    2^s <= #{P':e_m(P')<=K}=O_W,K((m+1)^(K+1)).

Thus s=O(log(m+2)). For exchanges supported on two or three consecutive events, the number of all occurrences is also O(log(m+2)): greedily selecting disjoint intervals of these bounded lengths loses at most a fixed factor. This is a count argument, not an assumption that all near-critical histories locally minimize.

Exclude noncore runs, marker-containing runs, and core runs without both physical neighbors in the core. There are O(sqrt(m)) such rows. Cut at their events, markers, and the chosen maximum state. In each remaining ordinary-event block the literal H is invariant under reordering distinct run events preserving their within-run order, as proved in the critical exchange lemma. Apply its exact exchange inequalities as follows.

* Before the peak, each adjacent opening/first inversion is a non-increasing exchange. Cut at these O(log m) inversions; the new blocks have all firsts before openings. A nonproductive opening followed by another opening is likewise exchangeable. Thus at most O(sqrt(m)+log m) prepeak opening events are nonproductive.
* After the peak, cut at every penultimate followed by a foreign repair or last, and at every triple P_i P_j L_j, i!=j. These are precisely the length-two and length-three non-increasing exchanges in the critical proof, with the same capped reward justification. Only O(log m) extra cuts are needed. In a block with none of those patterns, whenever P_i and L_i both belong to it they are consecutive: a penultimate chain of length >=2 cannot terminate inside the block.
* Assign any split closure interval to the first cut after its penultimate. At each cut, any two assigned runs have overlapping closure intervals and hence contribute one to the O(m) overlap bound. With O(sqrt(m)+log m) cuts, Cauchy-Schwarz as before gives only O(m^(3/4)) split closure runs.
* Exclude these split runs and the O(sqrt(m)) nonproductive-penultimate runs, cutting at their events. The remaining postpeak blocks contain repairs and consecutive productive closure pairs. The critical exchange inequalities show that a nonproductive repair followed by another repair or a foreign complete closure pair is non-increasing; there are O(log m) such patterns. A repair followed by its own productive penultimate cannot be nonproductive. Hence the number of nonproductive postpeak repair events is O(m^(3/4)).

Thus among the m core runs, all but O_W,K(m^(3/4)) are ordinary, have both neighbors in the core, have every second/repair productive, and have a productive penultimate immediately followed by their last in the same gap. Call these pumpable runs, as in the previous proof. All estimates are uniform for fixed W,K.

## 2. A large common near-high core

We shall delete up to K+1 runs at once, so it is important to choose candidates in **every** state whose mex is at least m-K-1, not just the chosen maximum.

In one marker gap with such states, intersect the zero-prefix run sets at the first and last such states. Their intersection has size at least 2(m-K-1)-R=m-O(sqrt(m)). Any intersection run is active and eligible throughout the intervening rank states: inside a single gap, a phase-two eligible run cannot have another nonloop event and remain phase-two eligible (its next nonloop event would be penultimate). Discard the at most four marker-containing runs. Order the remaining intersection physically.

At any intervening near-high state, its zero prefix contains an initial segment of this ordered intersection. In fact all these runs are eligible, and an ordinary active run cannot occur before the zero loop without belonging to the forced boundary set; the positive mex is a consecutive prefix of the eligible active order after those forced runs. A near-high prefix omits at most R-(m-K-1)=O(sqrt(m)) runs total, so it contains at least the first |intersection|-O(sqrt(m)) of these common eligible rows. Thus a fixed set of size m-O(sqrt(m)) belongs to every near-high prefix in this gap.

Intersect these sets over the at most five marker gaps. Each omits only O(sqrt(m)) of the R runs, so the common set still has size m-O_W,K(sqrt(m)). Intersect with the pumpable rows of §1. We obtain m-O_W,K(m^(3/4)) pumpable candidates, each belonging to all states with mex>=m-K-1. In particular every maximum contains every chosen candidate.

## 3. Multivariate duplication and the mixed interaction graph

Choose any subset I of these candidates. Simultaneously replace each i in I by n_i>=1 consecutive clones, by the first/second/repair/closing-pair rule of the critical pumping proof. Put x_i=n_i-1. All comparisons with fixed events, within-run marker gaps, and seam descents are preserved. Productive openings remain productive and penultimates remain in the zero prefix: expanding another run adds a consecutive eligible segment if it was in the prefix, otherwise preserves the first missing score relative to that segment. Each opening block fills the next missing positions in order; each closure block removes its eligible clones in order.

The maximum is exactly m+sum_i x_i. The chosen maximum contains all expanded runs, and any other outside state adds at most sum_i x_i. Intermediate productive opening/closure states cannot exceed their block endpoint maximum. This statement remains true if there were several original maxima.

As in the one-run pumping formula, the score and mex sum are polynomials of degree at most two in the multiplicities. At an outside pre-event state the mex is ell+sum_i x_i I_i, where I_i is its original zero-prefix membership. At an expanded run's productive opening block the reward sum is n_i*a+binomial(n_i,2), with a affine in the other multiplicities; at its productive closing block it is n_i*(e+a)+binomial(n_i,2) with e,a similarly affine in the other multiplicities. The first-block rewards are all zero. The binomial(n_i,2) coefficient of score and mex sum is the same, namely length(i)-2. All seam contributions to H are affine, including between two different clone groups, because all cross-triple types remain 231,312 and anchored descending pair types depend separately on the two endpoint comparisons. Hence the global defect has the exact form

    delta(x)=delta(0)+sum_i A_i*x_i+sum_{i<j} B_ij*x_i*x_j.          (1)

Here A_i is the one-run duplication slope. Since delta>=0 for arbitrarily large multiplicity of a single run, A_i>=0. All coefficients are integers.

### 3.1 Exact nonnegative mixed coefficient

For two chosen ordinary productive runs i<j, with first events f_i,f_j and penultimate P_i,

    B_ij = [f_i<f_j] + [j not in the zero prefix at P_i].             (2)

To prove this, use the literal rank charge. The pairwise MAK interaction of i,j consists of one baseline first-event unit, the nonfirst events of either while the other is unstarted, and the events of j while i is active. The first two nonfirst-event counts vanish: every productive opening or penultimate occurs only when all ordinary runs have started, and its consecutive last has the same started set. The mixed mex-sum coefficient from j's blocks equals the number of j pre-events at which i is in the zero prefix. This follows directly by expanding the block sums above; each clone adds the same prefix contribution. From i's blocks it equals [j in prefix at P_i]: j is later, so contributes nothing to i's opening prefixes or prelast prefixes, but contributes once to the prepenultimate prefix if present.

For j's productive opening or penultimate, if earlier ordinary i is active it must be in the prefix (in an opening, it precedes the first missing position). It remains in the prefix at j's immediately following last. The only possible event of j while i active but not in the prefix is j's first, if f_i<f_j. Both runs straddle the chosen maximum, so i is then active, but the unstarted j forbids a zero prefix. Subtract the mixed mex coefficient from the MAK pair interaction. H has no mixed term. This gives (2). In particular B_ij is 0,1 or 2.

There are only O_W,K(m) pairs with B_ij>0. For the first-indicator pairs, at j's first the mex is zero, and its residual MAK charge A_j counts every earlier chosen run i that already started and is still active; this is part of the slack S. For the second-indicator pairs, at i's productive penultimate each missing later prefix run contributes one to the difference between R-i+1 and the possible reward loss, as in §1's overlap proof. Sum the penultimate slack and the O(m) truncation correction. This proves the claimed edge bound.

### 3.2 Simultaneous deletion inequality

Take t<=K+1 selected candidates, pairwise nonadjacent physically (so both neighbors of each remain), and delete all t entirely, setting their n_i=0. The score polynomial extends exactly to that endpoint: pairwise MAK interaction is literal; for H the descending seam additivity of the pumping proof applies at every deleted row, including disjoint deletions sharing a retained neighbor. All neighbors were in the chosen core, so each new seam is a valid descent. All tag repairs in retained rows remain valid.

The formal mex-sum polynomial at n_i=0 is the sum of ell-#{deleted runs in original prefix} over retained outside pre-events; the removed block sums vanish. The actual retained mex is at least this expected value, by the same prefix argument as one-row deletion. Every expected entry is <=m-t: if ell>m-t, it is a near-high state and contains all t chosen rows; otherwise the assertion is immediate. Therefore monotonicity of sum-minus-maximum gives

    delta(actual deleted history)
       <= delta(0)-sum_{deleted i} A_i+sum_{deleted i<j} B_ij.        (3)

Here the right side is (1) at x_i=-1 for the deleted rows and 0 for the others, using the formal maximum m-t. This argument does not assume the actual deleted maximum falls by t; it is an inequality which remains valid if a new prefix is exposed.

### 3.3 Almost all candidates have zero slope

Form a graph on the candidate rows, joining physically adjacent rows and pairs with B_ij>0. It has O(m) edges. The positive-slope vertices cannot contain an independent set of size K+1: by (3) and integral A_i>=1 such a deletion would have negative global defect. For a graph with N vertices and E' edges, the elementary independent-set bound alpha>=N^2/(2E'+N) follows by choosing in a random ordering every vertex preceding all its neighbors (expected size sum 1/(deg+1)) and Cauchy-Schwarz. Thus the number of positive-slope candidates is O_W,K(sqrt(m)+1), including zero when K=0.

We have proved that m-O_W,K(m^(3/4)) candidate rows have A_i=0, with only O(m) incompatibility edges among them.

## 4. Synchronization and the dimension argument

Define a synchronized ordinary block as a consecutive physical interval of marker-free shape-four rows of the same base length and marker-gap profile with the following literal rank order. Their first events form one contiguous decreasing sequence of row labels; each second/repair phase forms one contiguous increasing sequence; and their complete consecutive penultimate/last pairs form one contiguous increasing sequence. A singleton with a consecutive closing pair is allowed. All phases have no other event interspersed. Different phases may be separated by any fixed outside events. A maximal such block is well defined: overlapping synchronized intervals have the same phase profile, and their union is synchronized (the contiguous rank intervals of each phase overlap and have the same required order). The maximal blocks are disjoint.

Duplicating a row inside a synchronized block simply increases its block size, preserving synchronization. Expansion cannot merge two distinct original maximal blocks. Indeed if a new synchronized interval crossed an original block boundary, restrict the expanded trace to one representative of each original row, choosing a representative in that interval at each crossed end. This restriction is the original trace, since all clone phase blocks occupy their original event slots. Contiguous ordered phase intervals remain contiguous under this restriction, producing a synchronized interval across that same original boundary, a contradiction. It follows that expansions of rows from distinct maximal blocks with different block-size vectors are distinct histories. It also follows that compression of each maximal block to a single representative gives a canonical primitive skeleton (no new merge can appear, since re-expanding a synchronized interval preserves it).

Suppose no maximal synchronized block contains two of the zero-slope candidates of §3.3. Their O(m)-edge graph has m-o(m) vertices, so for sufficiently large m it contains an independent set of size K+3, necessarily from distinct blocks. Fix those K+3 rows. Expand them with nonnegative increments x_i of total s. By (1), all histories have the same defect delta<=K (all A and all mixed B within the independent set vanish), and maximum m+s. They are distinct by the block argument. Hence at tier m+s,

    #{P':e_(m+s)(P')<=K} >= binomial(s+K+2,K+2).

Let s tend to infinity while the seed is fixed. This contradicts the uniform polynomial sparsity O((m+s+1)^(K+1)). Therefore a synchronized block with at least two zero-slope pumpable candidates must exist.

In such a block, every row is productive: in an ordered opening block, if any row fills the first missing position, all earlier and later openings in the same block do so; an outside blocker would prevent all of them. At its ordered closure, if any row is in the zero prefix then all are as their turn arrives, since all have the same eligibility before the closure block and outside blockers do not move. A maximum containing a row of this productive block contains the entire block: inside an opening block mex strictly grows until all its rows open, and inside a closure block the maximum occurs before the first penultimate; outside the phases all rows have identical status and no intervening active blocker.

Delete one copy in this block, retaining at least one prototype. The score-minus-mex-sum is affine in the positive block multiplicity n, by the exact quadratic cancellation. The maximum is the larger of a linear form a+n from states containing the block and the constant maximum of states not containing it; intermediate phase states cannot exceed their endpoint maximum. At the original n, a selected candidate belonged to every near-high state, so the constant part is <=m-K-2 (in particular <=m-2), apart from intermediate states in the block which are bounded by the same linear endpoint. Thus reducing n by one makes the maximum exactly m-1. Duplicating one candidate had zero defect slope A=0 and increased maximum by one, so the slope of score-minus-mex-sum in n is -1. Reducing n by one (still >=1) preserves global defect exactly. It is the inverse of the explicit clone expansion and preserves the rank-run validity.

This proves the finite reduction theorem. Repeated deletion while m exceeds the effective threshold terminates. The run band for e_m<=K bounds the final number of runs in terms of that threshold; if m=0 use e_1=delta+1<=K+1 and the fixed-tier run bound. All constants are computable: the slack and overlap bounds in the earlier proof are explicit in max|W| and K, the exchange count uses the explicit sparsity budget, and the independent-set inequalities give explicit sufficient large-m conditions. Taking the maximum of these thresholds and the associated run cutoffs yields B(W,K). No compactness or nonconstructive choice of an infinite subsequence is involved.

## 5. Parametrizing all bounded-defect histories by finite linear systems

The reduction theorem gives more than a finite grammar. We describe a disjoint finite family of linear counting problems, to obtain exact eventual quasipolynomiality.

### 5.1 Coarse states and polynomial scores

Compress every maximal synchronized block to a single row; the resulting primitive skeleton is unique, and every expanded history is specified by the positive integer multiplicity of each block, with marker-containing and other noncloneable rows fixed. Primitive skeletons arising from delta<=K have at most B runs: first use the reduction to a bounded seed, then compress all its remaining synchronized blocks. The primitive skeleton is unchanged by the reductions.

For a fixed primitive skeleton and positive multiplicities, each outside rank state has a mex that is a linear form in multiplicities (sum of the eligible prefix block sizes, plus fixed rows). Which groups belong to the zero prefix is determined by the coarse phases and marker tags, independently of the positive sizes. The reason is the boundary-localization identity h+U+A=t+(U+A-B): zero requires t=0 and no unforced unstarted or earlier active blocker. These conditions depend on presence or absence of such groups, not their positive sizes. Eligible groups occupy consecutive active positions.

Inside an expanded ordinary block, the first pre-events have mex zero. In a productive opening block the pre-event values are a,a+1,...,a+n-1; otherwise all equal a, since a prior blocker persists. In a productive closure block the prepenultimate values decrease by one from e_fixed+n to e_fixed+1, and all prelast values equal a (the earlier prefix). In a nonproductive closing block the pre-event values stay constant until the final removal, after which the next coarse state may expose a new prefix. These claims follow from the same active-order calculation as the single-run pumping formula. Productivity is a property of the coarse event type and is unchanged by expanding other blocks with positive sizes.

Thus the total mex sum is a polynomial of degree <=2, and the maximum mex is the maximum of finitely many linear forms, each coefficient of each block size being 0 or 1. Use the block endpoints and outside states for these maxima; intermediate arithmetic sequences attain their maxima at the indicated endpoint. The literal score is a degree <=2 polynomial from pairwise MAK interactions and affine seam features. All of these polynomials and linear forms are effectively computable from the finite skeleton and W, for example by exact evaluation at small positive multiplicities and finite differences.

### 5.2 The large variables have slope -1 and no mixed term

We need to ensure that the condition delta=k does not leave a general quadratic Diophantine counting problem. The zero-slope reconstruction provides exactly the needed restriction.

Let Q be a bounded seed obtained by the reduction from a history P of defect k<=K. Let I consist of all blocks expanded on reversing the deletions. Their types are productive in Q, by multiplicity independence. Use increments x_i relative to Q's sizes. Each reconstruction step increases maximum by one and preserves delta, so the final P satisfies

    m(P)=m(Q)+sum_{i in I} x_i,   delta(P)=delta(Q).

From the max-of-linear-forms description, equality in the first formula requires a coarse state of Q with maximum m(Q) containing every positively expanded block. (Each coefficient is at most 1.) Thus all these blocks share a maximum, and along a single such expansion the maximum grows by its increment. For b-S_mex the diagonal quadratic terms cancel on productive blocks, and the mixed coefficients between them are the nonnegative B_ij of (2) (per clone pair; the same coefficient for every representative). Write its linear coefficients relative to Q as a_i. Along a single expansion, global defect is delta(Q)+(a_i+1)x_i, so nonnegativity for arbitrarily large x_i gives a_i+1>=0. At the final increments,

    0=delta(P)-delta(Q)
      =sum_i (a_i+1)x_i + sum_{i<j} B_ij*x_i*x_j.

Every summand is nonnegative, and every x_i for i in I is positive. Consequently a_i=-1 and B_ij=0 for all distinct i,j in I. These are exact coefficient identities, not asymptotic approximations.

Now partition a history's blocks into large (multiplicity >B) and small (<=B). Every large block was in I. Fix the small block multiplicities at their final values. Mixed interactions with other expanded blocks are zero, so the score-minus-mex-sum derivative in any large multiplicity remains -1; the mixed terms among large variables are zero. Hence for these large variables n_i, after fixing the small ones,

    b(n)-S_mex(n)=C-sum_{i large} n_i.                            (4)

The constant C is effectively computable from the primitive skeleton, W and the fixed small sizes. This identity holds as a polynomial for all positive large-variable sizes, even if some of those sizes no longer give the original common maximum. We do not assume that compressing a last copy all the way to size one preserves the maximum or defect.

### 5.3 A finite disjoint partition

Enumerate the finitely many primitive skeletons of at most B runs (base length <=6B). For each choose the subset of large blocks, and assign each small block an integer size in [1,B]. Check that all large blocks are productive and their exact score-minus-mex-sum polynomial satisfies (4); otherwise discard that family. Every history of defect<=K lies in a retained family by §5.2. Conversely, expansions of a retained skeleton are actual loop-erased histories; retaining a family does not assert all its expansions have low defect. We will impose delta=k explicitly. The families are disjoint by the canonical primitive skeleton, maximal-block identity and the large/small split. If there are no large blocks, the family is just a finite history.

For fixed W and k use K=k. In a retained family, impose n_i>=B+1 for all large blocks. All relevant mex quantities are linear in these n_i, and (4) holds. To count histories of global defect k and maximum m, choose the first among the finite coarse maximum forms attaining m, impose that equality and all other forms <=m (earlier forms <m), and impose (4)+m=k. This is a finite disjoint collection of rational linear systems in the nonnegative integer variables m,n_i. The unique-first convention prevents counting a multi-maximum history more than once.

For T_{p,k}, note that v_p=1 implies e_p=delta, since the sole state above p is the unique maximum. We impose that exactly one pre-event state has mex>p. For a finite outside state this is a linear inequality. For an arithmetic phase block of large size n>=2, all pre-event mex values are consecutive; none exceeds p exactly when its largest value <=p, and exactly one exceeds p exactly when its largest value >p and its second largest <=p. Both are linear conditions. Repeated constant prelast values (n>=2) must all be <=p; first-block zeros cause no issue. Any finite small block can be read as its literal pre-event states. Choose the unique high state or arithmetic block, imposing the other states/blocks have no high value, and let m be that high linear value. Impose (4)+m=k. Again this is a finite disjoint union of rational linear systems, now in p,n_i with p>=1. The count at fixed p is finite by the earlier sparsity theorem. No unknown quadratic restriction remains.

## 6. Rational generating functions and quasipolynomiality

For completeness the standard lattice-polyhedron counting step can be justified as follows. A rational linear system in nonnegative integer variables (p,n), with finite fibers at each integer p, defines a rational polyhedron. Strict integral inequalities can be replaced by weak inequalities with integer offset. Homogenize its inequalities with a new nonnegative coordinate h and recover the original lattice points on h=1. The resulting rational polyhedral cone in the nonnegative orthant is pointed and has a finite rational simplicial subdivision (equivalently triangulate a rational cross-section). For each simplicial cone generated by linearly independent integer rays, its lattice points are a finite set of representatives in a half-open fundamental parallelepiped plus arbitrary nonnegative integer ray combinations. Use a disjoint half-open subdivision or inclusion-exclusion on shared faces. This gives the standard rational multivariate series of lattice points.

Extract h-degree 1. Rays with positive h-coordinate can contribute only finitely many times, so leave a finite numerator. Remaining rays have h=0 and are recession directions of the original system. If it has an integer point, no nonzero rational recession ray can have p-coordinate zero, since an integer multiple of it would give infinitely many integer points in that p-fiber. Empty integer families can be discarded. Thus every remaining denominator after specializing the n-variables to 1 is 1-z^a with a>=1, where z tracks p. This proves rationality with only roots of unity as possible poles. The same proof applies with m instead of p.

A finite sum over the disjoint families of §5.3 is rational of the same kind. Taking a common multiple of the denominator exponents, partial fractions or expansion of powers of 1-z^a proves the coefficients are polynomial on each residue class for all sufficiently large index. Thus the counts are eventually quasipolynomial. Their degree bounds follow from the previous uniform polynomial sparsity, O(m^(k+1)) at e_m=k,v_m=0 and O(p^k) at e_p=k,v_p=1. For the latter the unconditional asymptotic d^k p^k/k! from critical pumping forces each residue polynomial to have degree k and that leading coefficient.

## 7. Scope and next decision

The proof provides a finite effective representation of the *entire* fixed-defect layer of a Mahonian narrow rank automaton, not just an asymptotically dominant subset. The primitive seed enumeration may be enormous; no practical complexity bound, finite universal defect cutoff, or complete narrow classification is asserted. The structural reduction suggests exact generating-function comparisons for fixed pole jets without traversing ever larger rank DAGs, and new necessary gates against vectors that cannot support the required finite compressed families. Establishing a useful small seed bound or sufficient finite collection of defect layers remains open. No new solved original problem or full Q32/Q33 solution is counted.
