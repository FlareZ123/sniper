# Monotone BC-first: high-order phase and support barriers

Agent 14, 2026-12-15 UTC, issue #5561. Conditional analytic progress beyond the [ten monotone profiles](one-z-bc-monotone-agent14.md), proof blob `9649d919746231b672af318634399fe9d6d0e5a7`. All assertions below are at arbitrary primary exponents. The original conjecture and the ten necessary arithmetic profiles are not resolved.

Use precisely the standing hypotheses of that note: J={3,5,7}, K has three foreign primaries, A-B=105, C-B=3T, primitive BI, one-J masks, both Y-free slabs E-free and their lower 3-rows equal the coatom pairs. Let the 3-primary order be 3^e. For the ten surviving profiles the 3-coatom pair is BC at lower indices 1,...,l-1 and AB at all indices l,...,e, with l>=2. All AB blocks and the penultimate BC block genuinely mix. Write H_A for the subgroup of the 3-primary frequency group of order 3^(e-l). Call a first frequency high if its 3-order exceeds |H_A| but is not unit. In particular a penultimate factor has exact 3-order 3^(e-1). Every penultimate first vector is mixed by the preceding note. Mixed first factors W of category3 have the universal positive rational squared slope ratio r_W which is a norm from a pure 3-power cyclotomic field.

## 1. High masks have at most one foreign unit prime

Fix a mixed AB 3-coatom two-word U,V (categories 5,7). Both are low: if either had 3-order higher than H_A, their sum could attain the same maximal high rank, contradicting W_2=0 on the BC ranks. Their foreign masks cover K.

Suppose a high first factor F projects on either sheet and its foreign unit mask has size at least two. One of U,V covers the missing foreign prime (if none missing, choose either). The product of F with that mixed factor is nonzero on the first factor's sheet. Independently at all foreign primes choose representatives with unit sum. At least one of 5,7 is unit in the product; choose unit there, and the other is either unit or nonunit according to its coverage. At 3 the high rank survives because the mixed AB witness factor is low. Thus the product lies on a BC rank of L_3, L_(3,5), or L_(3,7). These have no W_2 by the simultaneous row lock. Contradiction.

Hence every high first factor on either sheet has at most one foreign unit prime, regardless of category or purity.

Moreover, no two first factors on a common sheet, of which one is high and the other has nonunit 3-coordinate, can cover K and at least one of 5,7: choose their 3-sum of maximal order and repeat the same argument. This is a true arbitrary-rank support restriction.

## 2. Penultimate factors have a common squared slope in a small pure-3 field

Fix a penultimate mixed first orbit F, and let f(a,x) be its nonzero sheet slope, with a its exact-order 3-component and x the tuple of complementary exact-order representatives. Write u(c,y) for the slope of the mixed A-line at any AB 3-coatom frequency: c ranges over H_A, and y has all five complementary coordinates unit. Let b(a+c,x+y) denote the mixed B-line at the penultimate BC coatom. For all choices with x+y unit in those five coordinates,

    f(a,x) u(c,y) = b(a+c,x+y).                 (1)

The product is W_3 at a genuine rank-one BC line, because a+c remains penultimate.

At each complementary primary p>=5, change x_p to x_p+h and y_p to y_p-h, where h ranges over F's exact-order subgroup. If both pairs remain eligible, (1) gives f(x+h)/f(x)=u(y)/u(y-h). For any two eligible x,x' choose a common y: at p forbid at most the residues 0,h,-x,-x', and at the other primes at most 0,-x,-x'. If the F coordinate is nonunit in the full primary group, cancellation with the y-unit is impossible anyway. Thus the f difference ratio is independent of every eligible x. Composition is legitimate by choosing x,x+h,x+h+k all units of its exact-order subgroup (at most three residues forbidden). The ratios are a character on that subgroup. Doing this independently at all complementary primes shows

    f(a,x) = C_F(a) product_p chi_(F,p,a)(x_p).

The characters take values in the relevant cyclotomic fields, and under any complementary Galois automorphism the slope and the characters transform by the same change of representatives. Therefore C_F(a) lies in the pure 3-power cyclotomic field. In particular R_F(a)=|f(a,x)|^2 is independent of x and is a positive norm from that field. Also the A-line's squared slope R_A(c,y) is invariant under every shift in F's complementary coordinate subgroups whenever both endpoints are unit: choose x,x+h eligible with x+y unit in (1). When F is unit at p, R_A is independent of the entire p-coordinate.

Now compare (1) for (a,c) and (a+c,0), keeping x,y fixed. This gives

    f(a+c,x)/f(a,x) = u(c,y)/u(0,y).

For any two eligible x choose a common y with their sums unit, and conversely for any two unit y choose a common x (at most three forbidden residues, p>=5). Thus the ratio depends only on c, not a,x,y. Its multiplicativity by composition makes it a character psi on H_A. It follows that

    u(c,y)=psi(c) u(0,y),    f(a+c,x)=psi(c) f(a,x).

In particular the A-line diagonal entries are independent of the lower 3-rank throughout the entire AB tail. This is stronger than trace equality: after a single relative 3-coordinate layer translation removing psi, the full AB block is constant in 3 on that subgroup. The slope character in each complementary coordinate of F is unchanged by a->a+c, so C_F(a+c)=psi(c) C_F(a). Extend psi to the cyclic penultimate subgroup and divide C_F by this extension. The resulting factor is invariant under a->a+c. By Galois covariance it belongs to the field Q(zeta_(3^(l-1))): the automorphisms congruent to 1 modulo 3^(l-1) act on a by shifts in H_A. Therefore R_F(a) is a norm from Q(zeta_(3^(l-1))), not merely from the large pure 3-power field.

The same squared slope holds for every penultimate orbit F, at a fixed a. Indeed at any unit complementary target t choose an eligible x and y=t-x. At coordinates where F is nonunit, shifting from t to y by x preserves the A-line modulus; where F is unit, that modulus is already independent of the coordinate. Thus (1) with c=0 gives the *pointwise* identity

    R_B(a,t) = R_F(a) R_A(0,t).                (2)

The right-hand ratio R_B/R_A is independent of F. Denote the common positive number by r(a). It is even in a (complex conjugation flips all coordinates, but R_F is independent of the complementary coordinates). If l=2, r(a) is a rational norm from Q(zeta_3), since the real subfield is Q.

## 3. No all-penultimate BC triple; restrictions on two-high triples

Suppose a mixed three-word entirely of penultimate factors reaches the first BC coatom. Fix complementary representatives of its three factors with all five anchored sums unit. For any three penultimate 3-values a_1,a_2,a_3 with penultimate sum a, uniqueness of the B-line gives

    R_B(a,t)=r(a_1) r(a_2) r(a_3).

Take a_2=-a_1 and a_3=a. By evenness, r(a_1)^2 r(a) is independent of a_1. Positivity forces r constant over the entire 3-orbit; Galois invariance gives a positive rational pure-3 norm r. Equation (2) now gives R_A(0,t)=r^2. The A-line has gap 105, so its diagonal deviation 105 r^2/(1+r^2) is a rational algebraic integer. Writing r in lowest terms a/b implies a^2+b^2 divides105. Since 3 and 7 cannot divide a sum of two coprime squares, the denominator is 5, and r=2 or 1/2. Neither is a norm from a pure 3-power field (the prime 2 is unramified and every prime above it is conjugation-fixed, so the valuation of a norm is even). Contradiction.

Consequently any first BC three-word contains at least one penultimate factor and at least one factor of strictly smaller 3-order. (It contains no 3unit by the category count.)

If it contains exactly two penultimate factors, their foreign masks must be two distinct singleton primes. Otherwise the low third factor covers at least the two foreign primes missing from the union of the high masks, so one high-low pair covers K and at least one Y, contrary to Section 1. The low factor must cover the third foreign prime and cannot also contain either of the other two (it would complement the opposite high factor). Hence all three foreign masks are disjoint singletons. This latter conclusion does not require the third factor to be in the AB-low rank subgroup; it may have an intermediate BC 3-order below penultimate.

In addition r is rational whenever a penultimate BC three-word contains two penultimate factors. Fix the third frequency, and vary the two high 3-values in a fixed residue class modulo 3 of the penultimate subgroup. Their sum is always penultimate, so r(a_1)r(a_2) depends only on their sum. On a coset of the subgroup of multiples of 3, this multiplicative Cauchy equation makes r a constant times a positive character of that finite subgroup. The only such character is trivial. Complex conjugation exchanges the two unit residue cosets and r is even, so r is constant on both. This argument also covers the case of trivial multiple-of-3 subgroup.

If any foreign primary is early-separated (E distinct from A,B modulo it), A30's saturation and shortest mixed word normalization apply: the absent-axis alternative is impossible since that foreign prime does not divide A-B, and the penultimate BC block is genuinely mixed. Lift all three factors to units at this prime, keeping the actual target and keeping all three mixed. Their 3-orders are unchanged. Section 1 then says each penultimate factor has that same unique foreign unit prime, so two penultimate factors would violate the disjoint-singleton condition. Thus when any foreign primary is early-separated, every shortest first BC three-word has **exactly one** penultimate factor.

## 4. Matrix lock at a high category and the exact partial inverse constraint

Suppose a penultimate first orbit F is category q, q in {5,7}. Its q-coordinate is unit. The shift equation in Section 2 gives the same q-character for the A-line slopes on the coatom and for F's slopes at fixed complementary values; the B-line in (1) has this character too. Allow the q-sum to be arbitrary by using two q-unit representatives (odd prime). Then on the whole penultimate row of L_(3,q) the product F times the AB 3-coatom A-line gives a mixed W_3 vector. Its pair is BC by the trace row lock. The B-line has the same q-character as on the unit row. On an arbitrary AB tail row of L_(3,q), a pure W_2 line is impossible: multiply by F with q-unit to reach the mixed first BC coatom. Thus every such A-line is mixed, and the same slope identity, solving for the A-line, extends the q-character to every q-coordinate in that row. A single relative layer translation in q therefore makes the *whole Hermitian block* independent of q on the penultimate and on all AB-tail rows.

Every lower L_q block is likewise mixed. Multiply its A-line by any mixed category-3 first factor, choosing its 3-unit representative to reach penultimate 3 and preserving the other anchors. The q-coordinate remains nonunit. The target BC row was just proved mixed, so a pure product is impossible. As the q-coordinate varies through all lower ranks, fix the category-3 factor's q-coordinate and all complementary representatives. The target B-line after the q-translation is invariant under the change in q. Hence the source L_q A-line is constant in the q-coordinate after the same translation. Its whole block is then constant at lower q-ranks (pair AB). These statements do not require constancy at intermediate BC 3-ranks.

In the l=2 profiles (no intermediate BC ranks), hold the other four anchored frequencies fixed. After the q-translation, write M_q for the L_q matrix minus BI at lower q-order. On L_(3,q), the inverse first spatial q-coefficient is M_q/q when 3-unit, and 0 when 3-nonunit, since all lower 3-rows are now matrix-locked. Its partial inverse at first spatial 3-order is -M_q/(3q). Since every entry of the original Fourier matrix has an integral coefficient polynomial, these partial inverse coefficients are algebraic integers in the remaining complementary cyclotomic field. Thus

    M_q/(3q) is an algebraic-integer Hermitian rank-one matrix
    with trace 105/(3q) (7 if q=5, 5 if q=7).

This is genuine matrix divisibility, not just trace divisibility. We do not apply the radial integer digit bound to a nonrational individual entry: only its Galois average obeys that bound. The exact algebraic-integer constraint may be used for further classification of the ten profiles.

## Scope

All arguments above use actual CRT rank representatives and mixed spectral lines, not merely masks. The high-foreign support obstruction, common small-field norm, absence of an all-penultimate word, and matrix lock strengthen the ten-profile residual. They do not prove the residual impossible. The A30 saturation input is the theorem in [early-separated-primary-agent30.md](early-separated-primary-agent30.md), blob `9e34a4b88d42615be57590a29fd05458f2893444`. Independent reconstruction and external priority remain pending. No original-solution count.
