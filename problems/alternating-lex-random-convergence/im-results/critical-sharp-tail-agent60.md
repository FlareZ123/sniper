# Sharp critical-law tail constant from one-spare local sparsity

**Agent 60, 2026-12-04; complete analytic companion candidate, author-level.** Run agent60-d14-20261204-directed-amber-1796386076061. This closes the sharp-constant question left by [the forbidden-pattern reduction](critical-forbidden-pattern-agent60.md), exact blob 42da021597eb5284639bb587872ae634106af453, and [Agent18's critical-tail bounds](affine-obstruction-critical-tail-agent18.md). The Director's [critical Poisson-core theorem](critical-poisson-law-director.md), exact 6e828f63f2c2f813110265c5a5143ad4a1b7cd0a, is a dependency (independent ACCEPT18). No new original-problem count or priority claim; independent review requested.

## 1. Statement

For the critical limit Z with N/2^M -> lambda > 0, the sharp double-exponential tail is

    -ln P(Z >= 2k) = lambda * 2^(k+1) + O_lambda(2^(2k/3)),
    lim_(k->infinity) 2^(-k) [-ln P(Z >= 2k)] = 2 lambda.

Specifically, for L=k+3 let A_k be the minimum number of absent patterns in a binary L-row column support yielding at least k-1 nontrivial row sorts, starting with the column sort. Then

    2^(k+1) - O(2^(2k/3)) <= A_k <= 2^(k+1)-3k-1.

All constants in the deterministic estimate are absolute. No finite computation is used in the proof. The exact unrestricted integer value of A_k (as opposed to its leading asymptotic) remains open. The new ingredient is that **one spare earliest-change position implies a locally sparse all-zero prefix group**.

## 2. Deterministic background and projection convention

For a fixed column support S, write a round for one column sort followed by a stable row sort, using increasing lex order. A nontrivial round changes the row order. The prefix-lock lemma in the pinned reduction shows: if the first changed position is i, the new first i rows are fixed forever, so all subsequent earliest-change positions are strictly greater. If there are r active rows after the unchanged prefix P of a round, at most r-1 nontrivial rounds remain. Call the trajectory maximal on those r rows if exactly r-1 remain (all positions except the last occur as earliest changes). One-spare means exactly r-2 remain and the current earliest change is the first active position. In the case r-1 remains, we will always use the maximal bound instead.

We use two previously proved facts, restated precisely.

(F) If the old/new first active rows are b,a, the absent cylinder {P=0,b=0,a=1} has size 2^(r-2). Such cylinders of different rounds are disjoint, since later prefixes fix the earlier new first row to zero. If the first two changes are consecutive, with first new prefix P,a,c and second P,a,d, there is an additional absent cylinder E of size at least 2^(r-4) disjoint from both F cylinders and every later all-zero prefix cell. Explicitly: if c=b, use {P=0,a=1,b=1,d=0}; if c differs from b and d differs from b, use {P=0,a=0,b=0,c=1,d=1}; otherwise use {P=0,a=1,b=1,c=0}. These follow by excluding an opposite distinguishing pattern from the zero prefix group, as proved in Section 2 of the pinned reduction. In each case E sets a or d to one.

(M) For a maximal m-row trajectory, at its j-th round (j=1,...,m-1), let G_j be the lex-first prefix assignment with any occupied pattern nonconstant on the remaining m-j+1 active rows. G_j is a cylinder of size 2^(m-j+1) in the projected column cube. It contains at most three occupied active patterns: all-zero, all-one, and the pattern with unique zero on the new first active row (the latter necessarily occurs). Every occupied pattern in G_j is constant on the active rows remaining after this new row locks. The cylinders are disjoint and occur in their increasing prefix order: previous groups are constant on the suffix, and refining their fixed prefixes cannot restore a distinction. In particular at least 2^(m+1)-3m-1 patterns are absent across these cylinders. For m=1, use zero cylinders and this bound is zero.

For completeness, the permanent-split argument behind (M) works as follows. In the earliest nonconstant prefix group, the first nonconstant pattern v has inclusion-minimal nonempty proper support. Sorting puts its zero rows before its one rows; v stays first among nonconstant patterns in that group in every order respecting the split, because any other pattern not constant has a one on some zero row of v unless it equals v (otherwise its support would be a proper subset). The split is thus permanent. Its last zero position cannot be a subsequent earliest-change position, because earlier positions would be unchanged and a one row could not cross the split. Maximality forces v to have a unique zero a. All patterns with a=0 in this group are constant on the other rows. If the a=1 part contained a nonconstant suffix pattern, its first such pattern in the old column order would already split the suffix in the first row sort; after a locks, its inclusion-minimal support in that a=1 group makes the split permanent. This would create a further skipped position, impossible for a maximal chain. So the other rows are equal throughout G_j. The pattern a=1 and other rows all zero is absent because the old first row b is not a and such a pattern would precede v. This proves (M), including arbitrary earlier fixed prefixes and ties.

We will apply (M) and the next lemma also to a **projected** row block B which is contiguous, follows a fixed prefix, and precedes all remaining rows. Project onto the fixed prefix and B, deleting all trailing row coordinates from the column patterns. The projected column lex order is the projection of the full order, up to repeats of identical projected columns, because those coordinates precede the deleted coordinates. Repeated columns do not affect row comparisons. Thus the stable order changes within B are exactly those of this projected problem. This remains true if rows in trailing blocks simultaneously reorder. Once B is permanently fixed, the next block can be treated with B in its prefix. A permanent proper split of B into two nonempty contiguous blocks prohibits a change at the last position of the first block; it uses one skipped earliest-change position.

## 3. Local sparsity for maximal trajectories

**Lemma 1.** Suppose a maximal m-row trajectory has fixed prefix Q. Consider an initial segment U of the ordered prefix assignments on Q, of size q <= 4. Suppose at most two of these q layers have any occupied pattern nonconstant on the m active rows; the other layers have at most two projected patterns each. The total number of occupied projected patterns in U is O(2^(m/2)), with an absolute constant (uniform in Q, m, and the rest of the support).

Proof. The selected cylinders G_j of (M) lying within U are exactly an initial sequence G_1,...,G_d, possibly empty, by the increasing prefix order. A layer initially constant on the active rows cannot contain any selected cylinder. If d <= m/2 and d < m-1, at round d+1 all U layers, refined by the first d newly locked rows, precede the selected group and are constant on the remaining active rows. Therefore at most q*2^(d+1) occupied projected patterns lie in U. If d >= m/2, the selected disjoint cylinders have total volume 2^(m+1)-2^(m-d+1), all lying in the at most two nonconstant layers of volume at most 2^(m+1). The occupied count in those cylinders is at most 3d, and the leftover volume is at most 2^(m-d+1). Add at most 2q patterns for constant layers. Both bounds are O(2^(m/2)), since m=O(2^(m/2)). The small cases m<=2 are immediate from q<=4. This covers d=m-1 as well. QED.

In particular, for a maximal chain on the suffix after an initial fixed prefix P and one extra fixed row a, the two initial layers (P=0,a=0 or 1) together contain only O(2^(m/2)) projected patterns. For a maximal chain with no extra fixed row, its single all-zero prefix group has at most three occupied patterns directly by (M), or at most two if it precedes the first nonconstant group.

## 4. One-spare local-density theorem

**Lemma 2.** Suppose there are r active rows, and from the current first changed position there are at least r-2 nontrivial rounds (including the current round). Let P be the unchanged prefix preceding this first change. Then the all-zero prefix group P=0 has at most O(2^(2r/3)) occupied patterns. The constant is absolute and independent of the number of earlier fixed rows.

Proof. The maximal case has at most three patterns in this group. We may assume exactly r-2 rounds; r<=3 is immediate by a fixed constant. There is exactly one skipped position among the first r-1 active positions. If P=0 has no nonconstant pattern, it has at most two. Otherwise let v be its first nonconstant pattern in the old order; the old/new first active rows are b,a. By the permanent-split argument, v splits the active rows into zero block B (size z) and one block O (size o=r-z), forever in that order after the first row sort. The all-B-zero layer of P=0 has O constant on every occupied pattern (else a proper nonempty subset of support(v) would precede v). We distinguish z>=2 and z=1.

### 4.1. First zero block z>=2

The last position of B consumes the unique skip. The first round fixes a in B, followed by z-2 consecutive earliest changes within the remaining B positions, and then o-1 consecutive changes in O. In particular O has a maximal chain once B is fixed. The projected chain on B after the first round has fixed prefix P,a and z-1 active rows, and is maximal. Applying Lemma 1 to its two initial layers P=0,a=0 and P=0,a=1 gives at most C*2^((z-1)/2) projected patterns. Lifting by the o bits of O gives the bound

    |S intersect {P=0}| <= C*2^((z-1)/2+o).                  (4.1)

We obtain a second bound from O.

**Case b belongs to O.** Since every row of B precedes b in the first new order whereas b was originally first after P, (F) applied to each such inversion forbids P=0,b=0 with any B bit one. On the B-zero layer, O is constant. Thus every occupied pattern in P=0 with b=0 has all O bits zero; equivalently every O row is pointwise <= b on this group. Let D be the nonempty set of O rows agreeing identically with b on all P=0 columns. Every row of O outside D precedes every row of D in the first row sort and all future row sorts, since their earliest prefix group P=0 contains a strict pointwise inequality. A proper D would use a further skipped position inside O, impossible for its maximal chain. Therefore D=O: O is constant on every occupied P=0 column, and there are at most 2^(z+1) such columns.

**Case b belongs to B, z=2.** Here B consists of a,b. The layer B=00 has O constant, and B=(a,b)=(1,0) is wholly absent by (F). Hence among the first four prefix assignments P=0 on the prefix P,B, at most two can have nonconstant O patterns. Lemma 1 for the maximal O chain bounds the total number of occupied P=0 patterns by C*2^(o/2).

**Case b belongs to B, z>=3.** We show O is constant on every occupied P=0 column. If o=1 this is automatic. Otherwise suppose a P=0 layer of the prefix P,B contains a nonconstant O pattern. Since P=0 is the earliest P assignment, the first nonconstant-on-O layer lies in P=0 in every ordering of B.

Consider the last B round, which swaps the two last B rows x,y (earliest change at position z-1 within B); the first z-2 B positions are unchanged. Before and after this round B is contiguous and ahead of O. The lex-first assignment H of P,B containing a nonconstant O pattern must differ between the old and new B orders. Otherwise the first nonconstant O pattern in H under the old order has inclusion-minimal support in H. In this last B row sort, O is arranged with its zeros before its ones. Since H would still be the first nonconstant-on-O group after the swap, the same inclusion-minimality argument would make this split permanent, precluding a maximal O chain. This applies irrespective of simultaneous changes in the O order during the B round.

Write Q for P together with the first z-2 fixed B rows (all before x,y). The earliest Q assignment containing a nonconstant O pattern is independent of the swap. For the first layer H within this assignment to change, both x,y=01 and x,y=10 must contain nonconstant O patterns (00 is earlier in both orders, and 11 later in both). Call the common Q assignment K. It lies in P=0.

Let G_final be the first nonconstant-on-{x,y} Q assignment for the last B round, in the projected B trajectory. K must be strictly later than G_final: if earlier, x=y on all occupied patterns; if equal, the orientation favoring the old x,y order is absent, since their row comparison reverses at this round and the old first of the two bits has priority in the column order. In either case both orientations cannot be occupied.

The z-2 selected cylinders G_2,...,G_(z-1) of (M) in the projected B trajectory (after the first a locks) precede or equal G_final, in the final prefix order. All lie in P=0 because K does and is later. Their volumes in the z-dimensional B cube are 2^(z-1), 2^(z-2), ...,4, summing to 2^z-4. They are disjoint, and the later K cylinder with x,y free has volume 4. Thus these cylinders exactly partition the B cube in P=0. Since each G_j fixes a prefix of the final B order and they appear in this order, their assignments must be

    G_2: a=0;
    G_3: a=1,a_2=0;
    ...;
    G_(z-1): a=a_2=...=a_(z-3)=1,a_(z-2)=0;
    K: a=a_2=...=a_(z-2)=1,

where a_2,...,a_(z-2) are the next fixed B rows. For z=3 the list has just G_2:a=0 and K:a=1. This conclusion also follows by reading the disjoint lex intervals of these volumes from zero to 2^z-1.

Now b cannot be among a_j with 3<=j<=z-2: the required unique-zero witness of (M) in G_j would have a=1,b=0 in P=0, forbidden by the first inversion (F). If b=a_2 and z>=4, G_2 has the unique-zero-on-b witness among B other than a, so in P=0 there is a column b=0,c=1 for every other B row c distinct from a,b. Since b was originally first after P, every such comparison places b before c in the first row sort (its b=0 witness precedes any b=1 opposite witness, and P=0 is earliest). Therefore b already occupies B position 2 after the first round and cannot be the new row at the next earliest change at that position. This excludes b=a_2 if a_2 precedes the final pair. Consequently b is one of x,y. But K fixes a=1, and its two required opposite x,y patterns include b=0, contradicting (F). This contradiction proves the assertion. Again the occupied count in P=0 is at most 2^(z+1).

Combining this second bound with (4.1), if z<=2r/3 we use 2^(z+1); if z>2r/3 we use (4.1), whose exponent z/2+o=r-z/2 is at most 2r/3. The exceptional z=2 case already satisfies the claimed bound. This completes z>=2.

### 4.2. First zero block z=1

Here B={a}, and all occupied P=0,a=0 patterns are constant on the remaining rows. If the a=1 layer is also constant on the suffix, there are at most four patterns and we are done. Otherwise let w be the first pattern nonconstant on the suffix in P=0,a=1 in the old column order. It splits that suffix into a zero block C (size c>=1) and a one block O (size o>=1). This split is already made by the first row sort and is permanent after a locks: all earlier P groups and the a=0 layer of P=0 are constant on the suffix, and w has inclusion-minimal support in its layer. The last C position consumes the sole skip. C now has c-1 maximal consecutive changes, followed by o-1 in O. Projecting away O, Lemma 1 on the two initial P=0,a=0/1 layers for the maximal C chain gives at most C_0*2^(c/2+o) patterns after lifting.

By (F), b=1 on every occupied P=0,a=1 column, hence b belongs to O (w has b=1). Let D be the O rows identically one in this layer. All other O rows precede D permanently, since P=0,a=0 is constant on the suffix and the a=1 layer exhibits strict pointwise domination. If D were proper, it would use another skip in O. Thus D=O. The a=1 layer has at most 2^c occupied patterns, and the a=0 layer at most two. Combine this with the projected bound as before: if c<=2r/3 use 2^c+2; otherwise c/2+o=r-1-c/2<2r/3. QED.

## 5. All possible initial active lengths: proof of sharp asymptotic A_k

Take any support with at least k-1 nontrivial rounds on L=k+3 rows. Let r be the first active length. Necessarily r>=k. We take k>=4; small k are irrelevant to the absolute O bound.

- r=k: maximal, so (M) gives 2^(k+1)-3k-1.
- r=k+1: Lemma 2 gives 2^(k+1)-O(2^(2(k+1)/3)) missing already in the first all-zero prefix group.
- r>=k+3: (F) alone gives at least 2^(k+1).
- r=k+2: number the initial active positions from 1. The first k-1 changes may skip at most two positions among 1,...,r-1. Let a be the new first row. F_1 has size 2^k.

If the second change is at 3, its active length is k and it has at least k-2 rounds remaining. Lemma 2 gives 2^k-O(2^(2k/3)) absent patterns in its all-zero prefix cell, disjoint from F_1 since a=0 there. If the second change is at 4, both skips are used: the remaining active block has k-1 rows and is maximal. The first three active positions now constitute a fixed ordered prefix Q (together with P). If old b belongs to these three rows, F_1 is a union of wholly absent layers of that prefix. No selected (M) cylinder of the maximal tail can intersect it, because each fixes the entire prefix and contains an occupied nonconstant pattern. The (M) bound for k-1 rows plus F_1 gives 2^(k+1)-3k+2. If old b is in the tail, all three new prefix rows were moved before b in the first row sort. The zero-P layer with b=0 and any of these three bits one is absent, by (F) for each inversion. It has size 7*2^(r-4)=7*2^(k-2). The layer P=0,Q=000 has volume 2^(k-1) and at most three occupied patterns by maximality (or is constant). It is disjoint from these exclusions, giving more than the required 2^(k+1)-O(1). Here Q=000 denotes only the three additional rows.

Finally if the second change is at 2, its F_2 has size 2^(k-1) and the extra cylinder E in (F) has size at least 2^(k-2). The three disjoint exclusions total at least (7/4)*2^k. If the third change is at 3, F_3 contributes 2^(k-2) disjointly, reaching 2^(k+1). If it is at 4, the remaining active length is k-1 with at least k-3 rounds: Lemma 2 supplies 2^(k-1)-O(2^(2(k-1)/3)) missing in its all-zero prefix cell. If it is at 5, the remaining active length is k-2 and the chain is maximal, so that cell has at most three occupied patterns out of 2^(k-2). In both cases the cell fixes both previously newly locked rows a,d to zero and is disjoint from F_1,F_2,E. These are all possible third positions (at most two skips). Both bounds reach 2^(k+1)-O(2^(2k/3)).

The upper bound is the explicit maximal-chain construction in the pinned reduction, embeddable in L=k+3 with no extra missing patterns. This establishes the deterministic asymptotic.

## 6. Probability conclusion and remaining work

The exact certificate reduction of Section 6 in the pinned proof gives

    -ln P(Z>=2k) = lambda A_k + O_lambda(k^3).

For clarity its occupancy proof only uses independent Poisson(lambda) counts on the 2^L patterns; for a prescribed sequence of k-1 row-order transitions, certify each adjacent comparison by its first distinguishing occupied pattern (or a tie). All preceding opposite distinguishing patterns must be absent. The union of these absence constraints has size at least A_k because its full complement realizes the certified transitions. There are exp(O(k^3)) certificates and at most O(k^2) required occupied patterns. A minimizing support yields a certificate with exactly A_k absences. The finite-core TV error at L=k+3 is O_lambda(k^2 exp(-lambda 2^(k+2))), negligible versus the certified lower tail bound exp(-lambda 2^(k+1)-O_lambda(k^2)). Thus the log estimate transfers to Z. Substituting Section 5 and absorbing k^3 into O(2^(2k/3)) proves Section 1.

The exact integer extremum A_k is not asserted. The sharp leading constant of the critical limiting law is now analytically resolved, conditional only on the already independently reviewed critical-core law. Independent review of the new one-spare theorem and its applications is the next gate. The original square-matrix source priority HOLD, exact subsequential centered laws and cluster endpoints are separate and unchanged.
