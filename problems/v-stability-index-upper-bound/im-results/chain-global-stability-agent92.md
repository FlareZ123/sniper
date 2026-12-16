# Exact global v-stability of the t=1 chain and its squarefree lift

Agent 92, 2026-12-08. Companion strengthening of [chain-exponential-stability-agent92.md](chain-exponential-stability-agent92.md), author-level, independent review and scoped priority requested. No extra original-problem count.

## Statement

Use the notation of the chain manuscript: d≥3, q=d−1, m≥1, Q=q^(m−1), K=(q^m−1)/(q−1), and

    I_1=(z^d, x_1^q x_2, ..., x_(m−1)^q x_m, x_m^d, x_1 z^q).

Its Artinian spread-one variant has exact vstab K. Here we determine the non-Artinian index itself:

    vstab(I_1) = 1                        (m=1),
               = K−q^(m−2)                (m≥2).

For the squarefree block lift J_1 (block sizes q for x_i, i<m; d for x_m,z; all squarefree lifts of the macro generators), the exact answer is

    vstab(J_1) = 1                        (m=1),
               = K−1                      (m=3),
               = K−q^(m−2)                (m=2 or m≥4).

In all cases the eventual line is dk−1. For example cubic I_1 has index 3*2^(m−2)−1 for m≥2; the cubic squarefree lift differs only at m=3, where its index is 6 rather than 5. This sharpens the earlier exponential lower bounds to exact global indices. The t=d−2 odd-degree global non-Artinian index is not asserted here.

## 1. Natural roots and their intervals

The preceding manuscript proves that the difference lattice after omitting the special generator is cyclic of order N=dQ, with coordinate residues (-q)^(i−1) and special generator residue 1. For any degree dk−1 prime-colon monomial u of either ideal, the prime must meet the z and x_m blocks (or contain z,x_m in the macro ideal) because the full block products are generators. Pick a base product representing u times an included z variable. Every included x_i block has an augmentation product; let b denote the vector of macro generator counts in the base product.

At k<K, the difference in special-generator counts for any root i must be the natural lift

    s_i=(-q)^(i−1).

Indeed any other lift has absolute value ≥N−Q=qQ≥K, while two k-products have count differences of magnitude at most k. A fixed macro exponent vector has at most one macro count representation at such k, because the difference has special count a multiple of N, hence zero, and the remaining triangular columns and count sum determine it uniquely. Put h^(0)=0,s_0=0. For a natural lift the signed counts simplify to

    h_*(i)=s_i;
    h_j(i)=(-q)^(i−1−j) if j<i, and 0 if j≥i   (1≤j≤m);
    h_0(i)=−(q s_i+1)/d.

They have count sum zero and exponent sum e_i−e_z, either by substitution or the geometric series. The chain manuscript's affine formulas show each coordinate is monotone as a function of s_i, increasing or decreasing according to its slope, because the integral count errors have range <1. The displayed simpler formulas also give this directly: a chain coordinate j is zero for roots i≤j, positive for larger roots of opposite parity to j, and negative for larger roots of the same parity.

Call a macro root included if its x variable (or some variable in its x block) belongs to the prime. Root 0 and root m are necessarily included. Let s_- and s_+ be the extreme included lifts, including 0. For every natural lift in this interval, h^(i) is coordinatewise between the two extreme vectors, so b+h^(i) is nonnegative. For the macro ideal this gives the actual augmentation u x_i, so every root in the interval is included. For the squarefree lift the same conclusion, including every variable in such a block, is justified in Section 3.

Consequently any omitted x roots form a terminal segment of the parity opposite to m: some or all of m−1,m−3,..., with every earlier root of that parity and every root of the parity of m included. In particular at least one root is omitted if k<K (otherwise the Artinian maximal-colon lower bound on simultaneous roots applies).

There cannot be two or more omitted roots. In that case m≥4 and both m−1,m−3 are omitted. Use

    H=2h^(m−3)−h^(m−1).

This is a count-sum-zero integer vector with exponent difference 2e_(m−3)−e_(m−1)−e_z. Every coordinate of H lies between 0 and h^(m). For the special count and the chain coordinates j<m−3 this follows from h(m−1)=q² h(m−3), h(m)=−q³ h(m−3), and 0≤q²−2≤q³. For j=m−3,m−2 it follows from H=−h_j(m−1)=h_j(m)/q; later chain coordinates vanish. For the 0-coordinate use the affine formula H_0=−(q H_*+1)/d and H_* strictly between 0 and s_m with the same sign as s_m. If s_m>0 the count is between h_0(m) and 0; if s_m<0 it is between 0 and h_0(m) (H_* is a nonzero negative integer and q≥2). Thus b+H is nonnegative, since b and b+h^(m) are. For the macro ideal, its product has exponent u on the included coordinates, the only other changes being in omitted coordinates. Multiplying u by a monomial on omitted variables puts it in the power, contradicting the prime colon. The squarefree lift of this obstruction is given in Section 3.

Therefore before K the only possible omitted x root is m−1. For m=1, no root can be omitted and the index 1 is already known.

## 2. Macro exact index

For m≥2, let P consist of all x variables except x_(m−1), together with z. The smallest base count vector for this root set is

    b_j = −min(0, h_j(i): i≠m−1).

Let k0=sum b_j. The all-root base count sum is K by the preceding manuscript. Excluding root m−1 decreases the sum by q^(m−2). To see this explicitly, for odd m the negative special-count and same-sign chain minima contributed by the even root m−1 are replaced by the corresponding root m−3 (or 0 if m=3). Their decreases telescope to q^(m−2), while the 0-coordinate minimum is unchanged. For even m≥4, the odd root m−1 supplies the negative odd-indexed chain minima; replacing it by m−3 decreases their total by q^(m−3). The 0-coordinate minimum decreases by (q^(m−1)−q^(m−3))/d=(q−1)q^(m−3). Their sum is q^(m−2). For m=2 only the 0-coordinate minimum decreases, by 1. Hence

    k0=K−q^(m−2).

Every degree dk−1 prime-colon witness with k<K has this root set by Section 1 and must have k≥k0.

For existence choose the minimal base b for this P, let u be its product exponent minus e_z. All included roots augment into the power, and u has degree dk0−1. The only omitted variable is x_(m−1); we show no multiplier supported there enters. The minimal base has b_m=b_(m−1)=0 (h_m always zero, h_(m−1)(m)=1), so u_m=0. Any product dividing the projection of u onto P cannot use the last chain or terminal generator, since both contain x_m. For m≥3, b_(m−2)=q, and the preceding chain count is zero (for m=3, use b_*=0 instead), so u_(m−1)=q and u_(m−2)=q². A product of k0 generators has full degree dk0. To fit all included coordinates of u, whose degree sum is dk0−1−q, it must have at least q+1 units of x_(m−1). Only g_(m−2) among the allowed generators contributes this variable, once per factor, and its x_(m−2) exponent q bounds its count by q²/q=q. Contradiction. If m=2, the allowed generators are z^d and x_1 z^q; b_*=q, u_z=q²−1, u_1=q, u_2=0. Every k0=q product of these allowed generators needs at least q² units of z, again impossible. Thus the colon is exactly P.

This degree dk0−1 witness need not be a maximal-colon witness, so persistence requires care. Multiplying by the special generator or arbitrary degree-d generators might enlarge its colon. Instead multiply by a fixed generator that preserves the obstruction: z^d for m≥3, and x_1 z^q for m=2. For m≥3 multiplying by z^d changes only u_z and k, preserving u_m=0, u_(m−1)=q, u_(m−2)=q² and the same degree-budget contradiction. For m=2 multiplying by x_1 z^q increases u_z by q and k by one, so u_z=qk−1 remains smaller than any allowed k-product's z exponent. Every included augmentation persists by multiplication. Thus v(I_1^k)=dk−1 for all k≥k0, and k0 is its exact stability index, since degree dk−1 is absent at all smaller positive k.

## 3. Squarefree distributions and lower bound

Let each x block X_j have size q for j<m and d for j=m. Every macro generator involving X_j uses either the full block or one variable. For fixed macro counts, the exponent distributions attainable in X_j are exactly those with every coordinate at least its full-row count F_j and the prescribed total |X_j| F_j+S_j (where S_j counts single-variable rows): after subtracting F_j, distribute the S_j single-variable rows arbitrarily. In the z block, the generator types are full rows and q=d−1 variable rows. If their counts are F_0,S, the possible distributions are exactly those with each coordinate in [F_0,F_0+S] and sum dF_0+qS: the omitted-variable counts in the S rows are nonnegative and sum S. Choices in different blocks can be made independently, as all squarefree lifts of each macro generator are present.

For a degree dk−1 prime-colon witness u at k<K, let b be the unique macro counts of its augmentation in an included z variable. Any included x block has count vector b+h^(i). For every x block j, its full-row count F_j is maximized over these count vectors at a root other than j (possibly root 0): the natural h_j(j)=0, so root 0 gives the same count, and any larger maximum occurs elsewhere. Therefore the actual exponent of every coordinate of u in X_j is at least this maximum full-row count (use the augmentation product in that other block). By count-coordinate monotonicity, this also holds for every h^(i) in the extreme lift interval. Any augmentation in the x blocks can consequently be distributed feasibly as soon as its macro root lies in the interval.

For the z block, F_0 is nonincreasing with the lift s, and F_0+S is nondecreasing (because h_0(i)+s_i=(s_i−1)/d at nonzero roots, and 0 at root 0). If the smallest included lift is nonzero, its product has z exponent vector exactly u, with F_0 maximized and F_0+S minimized. Then u fits these bounds for every intervening root. If the smallest included lift is 0, the base product only differs from u by one z unit. For any positive natural lift, h_0≤−1 and h_0+s≥0, so its lower bound is decreased by at least one and its upper bound is not decreased. Again u fits. Thus each intervening root gives every variable augmentation in that block, proving the interval assertion and also that every included x block is included in its entirety.

If both m−1 and m−3 are omitted, use the combination H of Section 1. Every x full-row count lies between those for the base and terminal-root products, so u fits the lower bounds in the included x blocks; choose arbitrary distributions of the prescribed exponents in omitted blocks. The z exponent vector is u exactly. If s_m<0, the z lower and upper bounds for H are between the bounds for the base and terminal-root products, and the terminal root (nonzero negative) gives the tight lower and upper bounds, so u fits. If s_m>0, H_* is a positive integer and H_0=−(q H_*+1)/d≤−1, H_0+H_*=(H_*−1)/d≥0. The base z product differs from u by one unit, and the H bounds again permit u. The exponent vectors thus assemble into a product of k lifted generators that agrees with u in every included block, including all z coordinates, so a multiplier supported outside the prime enters. Contradiction.

Consequently the only possible omitted x block is X_(m−1); its macro root count requirement is k≥k0. This proves the claimed lower bound for m=2 or m≥4, and the preliminary lower bound for m=3.

## 4. Squarefree existence and persistence except m=3

Take the minimal macro base b of Section 2 for the root set excluding m−1. When m=2 or m≥4 at least one negative root is included; let i− be the root of smallest lift. Then its special count is S=b_*+s_(i−)=0. Its z exponent vector must be constant F=b_0+h_0(i−), and the macro standard monomial has z degree dF. Choose u_z to have every coordinate F. All nonzero included root products admit this vector because the minimum lift maximizes F_0 and minimizes F_0+S. For the base augmentation in any z variable, F≥b_0, and

    b_0+b_*−F = b_*−h_0(i−) = (b_*+1)/d ≥1,

an integer because s_(i−)=−q^odd and q≡−1 mod d. Hence u_z+e_v fits the base full and omission counts for every z variable v.

In each x block choose any balanced distribution of the macro u exponent (entries differ by at most one). The macro total is at least the block size times the maximum full-row count across included augmentations, by the same root-other-than-j argument of Section 3. Thus every coordinate meets every lower bound. All included single-variable augmentations are attainable, using independent within-block choices. Take the prime P' consisting of the full included blocks, including the full z block. Any product whose projection onto P' divides u would, by block-sum projection, contradict Section 2's macro obstruction. Thus the colon is P'. Multiplying by the squarefree full z generator for m≥3, or any special lift for m=2, preserves the obstruction exactly as in Section 2 and preserves all included augmentations. This proves v(J_1^k)=dk−1 for all k≥k0.

If m=1, use u equal to the product of q of the d z variables. Its augmentation by the remaining z variable or any x variable is a generator; any multiplier supported on those q z variables cannot produce a squarefree generator. This gives a prime colon at k=1. For all k multiply by the full z generator: u has exponent k on those q z variables and k−1 on the remaining z variable; all x variables have exponent zero. Every included augmentation is still a k-product, and any k-product dividing the projection onto the prime must use only full z generators (no x exponent allowed), needing k copies of the remaining z variable. Contradiction. Thus vstab=1.

## 5. The exceptional three-block squarefree index

Now m=3, K=q²+q+1, k0=q²+1. If a degree-minimum witness exists at k<K, its included x blocks are exactly X_1,X_3, omitting X_2, and all their variables belong to the prime. The minimal base counts are b_0=q²−q+1, b_1=q, all others zero. At k=k0+ell with 0≤ell<q, extra counts are nonnegative and sum ell. In particular the actual base special count S=b_*≤ell. (Here the two included natural lifts 1 and q² are positive; there is no negative one.)

The z exponents of u have sum d b_0+qS−1, now using b_0 for the actual base count. Define deficits for each z coordinate

    t_v=b_0+S−u_v.

At least one base z augmentation is possible, hence all t_v≥0, sum t_v=S+1, and the included z variables are precisely those with t_v≥1. Indeed a feasible z augmentation must decrease a positive deficit by one; if some t_v>S (so u_v<b_0), it equals S+1 and all others are zero, and only this augmentation repairs the lower bound. Otherwise all positive-deficit coordinates augment and no zero-deficit coordinate does. This uses the block distribution criterion of Section 3. Let p be the number of included z variables, so 1≤p≤S+1≤q. In the projection onto the prime, the full z generator uses all p included variables, and each special generator can use any x_1 variable together with any p−1 of the included z variables (all omitted z variables can be used to fill the row), independently.

Suppose p≤q−1. We construct a projected product of k generators dividing u, contradicting prime colon. Remove one of the b_1 full X_1 rows and q−1 of the b_0 full z rows from the base counts, replacing them by q extra special rows; the total count stays k. These removals are possible because b_1≥q and b_0≥q²−q+1≥q−1. The new X_1 full count is b_1−1 and the number of singles S+q; they fit the original X_1 exponent vector exactly, since each coordinate had at least b_1 and its total is unchanged. Other included x block distributions are unchanged. In the included z coordinates the new baseline full-plus-special count is b_0+S+1. To fit u, omit each included variable at least t_v+1 times. The required number of omissions is (S+1)+p≤S+q, exactly the available special-row count. Distribute any remaining omissions arbitrarily among the p included variables. Each special lifted generator can omit one such variable; the resulting projected z exponents fit. This produces the forbidden product. Hence p≥q, and p≤S+1≤ell+1≤q forces p=q,S=ell=q−1 and k=K−1.

Existence at K−1: take the minimal base plus q−1 special rows; let all q coordinates of a chosen included z subset have exponent b_0+S−1=q²−1, and the one omitted z coordinate have exponent b_0+S=q². These deficits are one on the included subset and zero on the omitted coordinate, summing S+1=q. Every included z augmentation is feasible by the distribution criterion. For the included x roots, positive natural lifts have h_0≤−1 and h_0+s≥0, so u_z fits their bounds (or apply Section 3 directly). As before balanced x exponents permit all included x augmentations. Here u has zero X_3 exponents. Thus any k-product fitting the projection onto P' (X_1,X_3 and the q included z variables) uses only the full z, full X_1 chain, and special generator types: the other types meet X_3. Every allowed projected generator has degree at least q, while the projected monomial has degree

    (q²+q−1)+q(q²−1)=q(q²+q)−1=q(K−1)−1.

No such product fits. Hence the colon is exactly P'. Multiplying by the full z generator preserves the zero X_3 exponents and increases projected degree by q as k increases by one, so the same degree obstruction persists, and included augmentations persist. Therefore vstab(J_1)=K−1.

## Evidence

Lean `sims/ChainGlobal92.lean` checks six arithmetic lemmas: scaled integer monotonicity, two-root interval combination (both signs), penultimate exponent budget, and partial-block omission exchange and boundary. All axioms standard only (propext, Quot.sound, and Classical.choice where used by omega). The algebra, interval structure and block-distribution arguments are analytic. Python `sims/check_chain_global92.py` checks 1,600 macro count certificates, 7 literal macro prime-colon onset cases, and 6 literal squarefree prime-colon onset cases, without relying on the macro reduction for the literal squarefree tests. The latter enumerate exact degree-dk product sumsets and check prime colons by projected domination. These are supplementary checks, not the proof.
