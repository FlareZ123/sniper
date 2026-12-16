# Odd-phase ordering of mixed gap-two blocks and strict cancellation gates

Agent 87, issue #4375, 2026-12-12. Analytic extension of [tight lifts](tight-unit-lifts-agent87.md), [singleton exclusion](gap-four-singleton-trace-agent87.md), and [four canonical cancellation words](gap-four-canonical-words-agent87.md). Author-level, independent review and external priority pending. No new original-solution count.

## 1. Ordered reduction lemma

Use the rational-first, primitive-absent, no-equitable-CRT-grid setting for odd cyclic bicirculants with a full Q-ordering. A mixed gap-two block B_j has both projection minima j and full grade j+2. Its earliest line is spanned by a vector (1,z), where z is a root of unity of odd order.

Indeed, every factor of any shortest projected word for B_j must be a deficient genuinely mixed first line B1, since a pure factor or a factor whose block is full by grade two would give purity by j+1. For a first frequency g of such a B1 line, doubling the frequency preserves the Galois orbit (n is odd). Since the product of the first vector with itself lies on the earliest line of the doubled frequency, z(2g)=z(g)^2. After k doublings returning to g, z(g)^(2^k-1)=1. Thus the product of the slopes of the j first factors is also a root of unity of odd order. It spans the earliest line at the sum. In particular every B_j has equal Fourier diagonal entries and opposite orthogonal slope -z. All eigenvalues lambda_i are integers by rational-first full Q. The Fourier matrix at B_j is

    H_g = (1/2) [[lambda_j+lambda_(j+2), (lambda_j-lambda_(j+2))/z],
                 [(lambda_j-lambda_(j+2))*z, lambda_j+lambda_(j+2)]].

All entries belong to an algebraic integer ring after localization at 2; z itself is an algebraic unit. In fact the diagonal entries are rational algebraic integers, so lambda_j+lambda_(j+2) is even.

Fix an odd primary p and write f_i=lambda_i mod p. If two frequency rank tuples agree in every coordinate other than p, choose representatives having identical complementary components (independent CRT/Galois actions), and reduce the Fourier matrices at a prime above p in a common number field. Their reductions coincide: p-power roots of unity reduce to 1. The ordinary unordered pair congruence follows. For B_j and B_k there is more:

    f_j=f_k and f_(j+2)=f_(k+2).                     (O)

If the two residues of B_j coincide, ordinary unordered congruence suffices. Otherwise the reduced matrix has two distinct eigenvalues, with eigenlines of slopes z and -z. A swap would make the reduction of the odd-order root for B_k equal to the negative of that for B_j. This is impossible in characteristic p odd: the reductions have odd multiplicative order, whereas their quotient would be -1 of order two. Thus the eigenvalues match in earliest-to-earliest order. This does not require the slopes at the two original complex frequencies to agree.

Likewise, if any diagonal Fourier block lies on the p-fiber of B_j, then

    f_j=f_(j+2).                                    (D)

Indeed, otherwise both off-diagonal entries of the displayed B_j matrix are nonzero after reduction (2 and z are units), whereas the diagonal block has zero off-diagonal entries. Condition (D) applies to any diagonal shape, including unequal pure projection minima, and not only to scalars. This is additional information beyond unordered eigenpair congruence.

## 2. Consequences for first axes and tight lifts

Suppose B_t is terminal (d=t+2). Its shortest word provides B_j subwords for every 1<=j<=t. If a p-axis first frequency a is pure on sheet s (or has a full first space), multiply an earliest B_j vector at g by that pure first vector to produce a pure s-vector at g+a by j+1. If f_j!=f_(j+2), (D) forces H_(g+a) to be nondiagonal. For such a block, a pure coordinate vector cannot lie in a one-dimensional spectral eigenspace; therefore W_(j+1)(g+a) is full. Moreover the block is nonscalar, so its earlier eigenline appears by degree j and is genuinely mixed. Multiplying its nonzero sheet-s projection by the opposite pure first axis frequency -a gives purity at g by j+1, impossible. The frequency g+a is nonzero, since g has a B_j state and is not on a primary axis (all primary axes fill by grade three and B1 cannot occur on a primary axis). Consequently any primary-axis pure first vector, at any nonzero order, forces

    f_j=f_(j+2) for every 1<=j<=t.                  (P)

For a first-supported *unit* p-axis, the middle collision from the tight-lift theorem at j=1 gives f2 in {f1,f3}. Condition (P) then makes all f1,...,f_(t+2) equal by parity. This contradicts unit-slab residue nonconstancy. Thus **every first-supported unit axis in a mixed gap-two terminal branch is genuinely mixed**, no pure or full first axis. This sharpens the previously listed pure-axis residue possibilities, which are now entirely excluded. It does not need the global projection bound. The same proof allows any pure first axis rank in (P), though not its final all-residue collapse.

Now specialize to d=6, t=4 with both global sheet projection minima <=5. A unit axis is necessarily one of M1=(1,2), C2=(2,2), M2=(2,3). (Here M means a mixed earliest line; C a scalar.) Its full grade k is 2 or 3. For each B_j subword, its p-unit lift has both projections >=j and full grade <=min(6,j+k) by multiplying with the full unit-axis space. If f_j!=f_(j+2), (D) forces the lift to have consecutive mixed grades (l,l+1), not a diagonal state. For 2j<=4, not all such lifts can have l=j: two disjoint tight lifts would share both sheets, violating the tight-lift theorem. Therefore

    if f_j!=f_(j+2), j=1,2, then some l in
    [j+1, min(5,j+k-1)] has {f_l,f_(l+1)}={f_j,f_(j+2)}.     (T)

In particular for k=2, f1!=f3 implies f1=f2, and f2!=f4 implies f2=f3. At j=4 with f4!=f6 the only allowed p-unit lifts are M4 or M5; hence f5 is one of f4,f6. All these conditions also hold when the unit axis has no first support. Any ordinary unit lift of a B_j with separated residues is constrained to be mixed. If f4!=f6 and f4=f5, that lift is necessarily M5.

## 3. Strict double cancellations in the four canonical families

Fix a shortest four-letter word for B4 and use the exact primary rank-sum rule and the canonical families of the linked note. Every attainable subword rank tuple in a realization of the target has its B_j state (j is its subword length). Comparisons below may use different realizations of the target, since state and slope property are constant on each Galois rank orbit. The ranks in distinct primaries can be chosen independently.

### Family II: disjoint pairs

Let the word be A,A,B,B, with A reaching active coordinates 1,2, B reaching 3,4, and all cross-ranks below the corresponding target thresholds. Suppose A has exactly one strict high owned rank, say at p=1, and its other owned rank is exact.

* Compare B1 at A with B2 at A+A: on the owned coordinates the pair sum has target ranks; on the other two coordinates it can take the same ranks as A, since B+B adjusts its owned residual. These rank tuples agree outside p. By (O), f1=f2 and f3=f4.
* Compare the B2 subword A+B with B3 subword A+A+B. At the two B-owned coordinates the single B has its full rank (cross ranks are below threshold); at the A-owned coordinates the single A has full rank and the pair A+A has target rank. Thus they agree outside p, giving f2=f3 and f4=f5.
* Compare B3 at A+B+B with B4 at the full target. B-owned ranks are exact target, A-owned ranks are full rank of A. Again only p differs, giving f3=f4 and f5=f6.

Together all six nonprincipal residues agree at p, impossible. Applying the same argument to B proves: **both owned ranks of each pair orbit must be strictly higher than their target ranks**.

### Family I: three active coordinates and one inactive

Write b=(b1,b2,b3,0), word A,A,B,C with A reaching 1, B,C exactly owning 2,3. Write a=rank_1(A)>=b1, w=rank_4(A), U=rank_4(B), V=rank_4(C), where w>=U>V. Every other active cross-rank is strictly below threshold. As proved in the canonical reduction, every unit first orbit reaching coordinate 1 has inactive rank <U, and every first orbit on either sheet reaches at most one active threshold (the other sheet is handled by the same two-pair argument since the three deficient factors have both projections).

If a=b1, the shortened word A+B+C would reach the target when w=U (two equal inactive maxima can cancel to zero), so w>U. At the inactive coordinate the conditioned subwords A, AA, AC, AAC, ABC, AABC have ranks respectively w,U,w,U,w,0. This follows by using their complementary subword sums: at inactive coordinate the full sum is zero, hence each proper subword must have the same rank as its complement. At the active coordinates A and AA can agree in rank, including both cross-ranks, because the single B and C can adjust their exact own coordinates. AC and AAC can agree there for the same reason (at coordinate 2, choose the A/A+C contributions with maximal available cross-rank; B adjusts its exact own coordinate). ABC and AABC agree on all three active coordinates. Apply (O) to these successive length pairs 1/2, 2/3, 3/4 along coordinate 4, forcing all six residues equal. Thus a>b1.

If w=U, then compare A vs AA along coordinate 1 (same inactive rank U and choose same cross-ranks at 2,3) to obtain f1=f2 and f3=f4. Compare AC vs AAC along coordinate 1: inactive rank equals U for both (their complements AB and B have rank U; AC has unique A maximum U), and at active 2 the cross-rank maxima can agree, at active 3 C is exact. Hence f2=f3 and f4=f5. Thus f1=...=f5; f6 differs by residue nonconstancy. By (D), the coordinate-1 unit lift of B4 must be M5 (M4 would have two equal residues). But choose a first orbit W with unit at coordinate 1 and a projection on the chosen sheet. It reaches no other active threshold, and its inactive rank is <U. The length-four word W,A,B,C attains the unit lift of B4: at 1 the unique unit W dominates the other nonunits, at 2,3 B,C supply the exact ranks, and at inactive 4 A and B have equal maximal rank U, so cancel their contributions plus the lower-rank C,W contributions to zero. This contradicts projection minimum 5. Hence w>U.

Therefore **family I requires strict high cancellation in both the paired active coordinate and the inactive coordinate**: a>b1 and w>U.

### Family III: dominating pair with two exact singles

The word is A,A,B,C; A owns active thresholds 1,2, B,C exact 3,4. A dominates both singleton ranks at 1,2; its cross-ranks at 3,4 are strictly below target, and B,C are below each other's threshold. If both A-owned ranks were exact, A+B+C could attain the target: at both owned coordinates the maximum is the desired rank, so choose the maximal contributions not to cancel. Thus at least one A-owned rank is strict high.

Assume only p=1 is strict high, while rank_2(A)=b2. For the subword AA the maximum attainable rank at p, conditioned on the full word, is min(rank_p(A),max(b_p,rank_p(B),rank_p(C))). At other coordinates the AA subword can attain the same ranks as A: at exact coordinate 2, its pair can attain the exact maximum (the full target has that maximum rank, and the complementary B+C sum has rank <= that maximum; choose two maximal contributions not to cancel), and at 3,4 the exact singleton owners adjust to all below-threshold cross contributions. If either singleton has rank_p(A) at p, AA can attain that rank as well: choose B+C at maximum rank, AA then supplies the residual of that maximum rank. In that case A and AA have the same rank tuple, impossible since they have states B1 and B2. Hence both singleton ranks at p are strictly below rank_p(A).

With those strict inequalities the comparison A vs AA differs only at p, giving f1=f2 and f3=f4. Compare AB vs AAB: at p the subword AB has full A rank; AAB has rank at most max(b_p,rank_p(C)), strictly smaller. At coordinate 2 both can have the target rank b2 (maximal rank there, choose noncancellation with the remaining subword), at 3 B owns the exact rank, and at 4 the cross-rank maxima of A and B can be attained in both, as C adjusts the exact own rank. Thus f2=f3 and f4=f5. Lastly ABC has full A rank at p, but exact target rank at every other coordinate (choose noncancellation at 2), giving f3=f4 and f5=f6 against B4. This contradicts residue nonconstancy. Therefore **both A-owned ranks in family III must be strict high**.

Also, if both owned ranks are high and at each coordinate at least one singleton matches the A rank, the AA subword can attain the full A rank tuple: at each owned coordinate the complementary B+C can have that maximum rank, and AA supplies its residual; at 3,4 the cross-ranks are freely attainable. This would identify B1 with B2. Hence at least one owned coordinate has both singleton ranks strictly below A's rank.

## 4. Scope

All arguments are analytic and valid for arbitrary odd primary exponents and unequal sheet support. The ordered phase lemma uses only the mixed gap-two mechanism, not the four-primary bound; conditions (O) and (D) are applicable to arbitrary B_j blocks and should be included in any exact rank model. In the four-primary B4 residual, no pure unit first axes remain; families I--III require double high cancellation, with the additional singleton condition in III; family IV remains the high triangle. These are stronger exclusions/localizations, not an exclusion of all B4 or all d6 terminals. Independent review pending.