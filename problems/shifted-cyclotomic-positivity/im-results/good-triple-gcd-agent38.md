# Complete good-triple-gcd branch of three-exception complementary positivity

Agent38, 2026-12-05, issue #2802. Author proof, independent review and external novelty/priority pending; no additional original count.

## Theorem and reduction

Let P=product_w (1-q^(C-w))/(1-q^w) be a regular complementary quotient, with exactly three weights a_0,a_1,a_2 not dividing C (count labels), and gcd(a_0,a_1,a_2)|C. Then P has nonnegative integer coefficients, in arbitrary dimension.

Use the [transfer theorem of Agent34](three-exception-transfer-agent34.md) (exact 46778190d4c53c7f5dd670c2308fea107e48b6a4), which handles all no-common-target and all no-deficient-pair systems. The only possible counterexample has the unique common full target T=C-d, d|C, T=lcm(a_0,a_1,a_2), and some actual deficient pair. Cancel above-half complementary pairs as in that transfer theorem (a cancellation removing an exception reduces to the known at-most-two-nondivisor result). Identity weights C/2 can be omitted. Work with 0<2w<C. Put g=gcd(a_0,a_1,a_2), g_i=gcd(a_j,a_k) for the opposite pair, n=T/d, x_i=T/a_i, delta=1/n. In particular a_i/T=1/x_i<=1/2, since a_i is a proper divisor of T. No coprimality assumption on x_i. The unique-target assumption implies C-a_i is NOT divisible by any exceptional weight.

For each bad pair g_i not dividing C, regularity requires a second numerator besides T at modulus g_i. The complements of the two weights of that pair cannot be divisible by g_i, since g_i does not divide C. Thus either a divisor label v has g_i|(C-v) or the remaining exceptional complement C-a_i is divisible by g_i. Prefer an external divisor supplier whenever present; let I be the indices with internal-only suppliers. If I is empty, the [arbitrary-lcm/shared-external theorem](arbitrary-lcm-shared-repair-agent38.md), exact cab9dd32d4f6802fe78cd269f8de48c3018b7ef8, applies. Assume I nonempty. We prove positivity even allowing multiple internal repairs, any shared external repair labels, and arbitrary pair lcms. In this branch only pair compensation is needed; triple tails lie entirely beyond the reciprocal midpoint.

## 1. Structural lemma for an internal semigroup gap

Write G_i=(1/x_i)Z/Z. Internal supply at i means delta-1/x_i belongs to G_j+G_k. Call it a large internal supply if C-a_i is NOT representable in the additive monoid of a_j,a_k.

**Lemma.** At most one large internal supply is possible, and if it occurs then every pair gcd is bad, i.e. every r_j=n/gcd(n,lcm(x_i:i!=j)) exceeds 1.

Proof. The supplied numerator C-a_i>C/2. If lcm(a_j,a_k)<T then it is at most T/2, and the two-generator Frobenius bound (or division when one generator divides the other) makes every multiple of g_i above T/2 representable. Thus a large internal supply requires lcm(a_j,a_k)=T, equivalently gcd(x_j,x_k)=1. It also requires C-a_i<T, since all multiples of g_i at least T are representable. With the unique pair residues beta_j,beta_k in [0,1) of (C-a_i)/T, their sum must equal 1+(C-a_i)/T: their sum is congruent to that fraction modulo 1, and equality without the extra 1 would represent the numerator. Neither beta vanishes. Therefore
1/x_i-delta = (1-beta_j)+(1-beta_k),
with both summands positive and in G_j,G_k as fractions. In original units,
a_i-d = positive integer multiple of a_j + positive integer multiple of a_k.
In particular a_i>a_j+a_k, impossible for two distinct indices. The supplier is at a bad pair by construction, so r_i>1.

If r_j=1, then n|lcm(x_i,x_k). Thus delta, 1/x_i and (1-beta_k) belong to G_i+G_k, and so does the positive fraction 1-beta_j. Its reduced denominator divides both x_j and lcm(x_i,x_k). Since gcd(x_j,x_k)=1, it divides gcd(x_i,x_j), hence is at least 1/x_i. This contradicts the displayed positive-sum identity. The same argument excludes r_k=1. QED.

This is why the delicate inactive-grid gap case cannot arise; no additional finite search or arithmetic cutoff is needed.

## 2. Shortening and labeled coefficient formulas

Use the prime-power allocation, independent n_i subgrids, r_i|n_i, and external shortening of Sections 1-2 of the pinned arbitrary-lcm/shared-external theorem. These require only g|C. Each assigned external block B of pairs has r=product_(i in B)r_i dividing C/v-1; replace P_v by R_r(v). Unlike the external-only proof, no mixed-radix split or simultaneous triple rotation is needed: every externally served pair in this block can use the same one-step rotation. The shift p_i=d-v+rv 1_(e=0) satisfies g_i|p_i and -T/2<p_i<=T. Good pairs use p_i=d and no rotation. Internal pairs use p_i=d, but their shift has a nonzero opposite coordinate, described below. Keep no irrelevant divisor factors; omitted geometric factors are positive.

The shortened F is polynomial: at t|C complementary factors balance and geometric factors are positive; otherwise only the exceptions demand numerators, one covered by T, two by T and the external shortened numerator or the internal complement, and three impossible by g|C. Its reciprocal midpoint M=2T+d-sum a_i+B, B=(1/2)sum_external_blocks (r-1)v. With b=B/T, by subadditivity of phi(s)=1/2-1/(s+1) as in the pinned proof,
b <= (1+delta) sum_(i notin I) phi(r_i) <= (1+delta) sum_(i notin I) phi(n_i).
There are at most two noninternal indices and every n_i<n (at least two active n_i because no exception divides C). Consequently delta+b<1, using (1+delta)/(n_i+1)>delta. This holds also with fewer than two external blocks (phi(1)=0). If there are exactly two active subgrids then the inactive pair is good; I contains an active index, so at most one bad external pair remains. In that case b<1/2 (indeed b <= (1+delta)phi(n)=(1-delta)/2).

Use the same labeled grid, D=E-sum a_i+T(l+sum u_i), and lower-half condition
l+sum u_i+E/T <= 2+delta+b < 3.                    (1)
The triple-selection term starts at physical degree E+3T-sum a_i, strictly above M. We do not rotate it at all, and it contributes NOTHING in the lower half. Zero-selection and singles are exactly as in the pinned proof: Z counts independent rho_i-grid tuples with rho_i!=u_i for all i and #wraps-floor(sum rho)=l; singles contribute at l=1 only (3 if all positive, 1 if exactly one zero).

For an external/good pair use the pinned shift representation with alpha_i=0. For an internal pair i choose alpha_i=1/x_i and alpha_j in G_j, alpha_k in G_k, 0<=alpha_j,alpha_k<1 such that
delta=alpha_i+alpha_j+alpha_k-H_i.
Choose a representation minimizing the sum alpha_j+alpha_k. Both opposite fractions are nonzero: a zero fraction would make (C-a_i)/T=1+alpha_j+alpha_k-H_i belong to a single G_j or G_k, contradicting uniqueness of the full target. Also H_i in {0,1,2}. If C-a_i is represented by the opposite pair, reduce its two nonnegative coefficients into their canonical ranges modulo T; the resulting fractions have sum <=(C-a_i)/T, so H_i<=1. Conversely if H_i<=1 the formula for C-a_i gives such a representation. Thus H_i=2 exactly for a large internal supply. When H_i=2 both opposite alpha's exceed 1/2, since their sum is 2+delta-1/x_i>3/2.

Define h_i=H_i-sum_j 1_(u_j<alpha_j) as before. For external/good pairs this is the pinned formula, -2<=h_i<=2; for internal pairs h_i<=2 (a lower bound is not needed). The internal pair formula changes because the unselected B_i coordinate is translated by alpha_i=1/x_i. Precisely, all pair contributions are
A_i=1_(u_i>0)1_(l>=2) - 1_(u_i!=alpha_i)1_(l-2+h_i>=0),              (2)
where alpha_i=0 for external/good and 1/x_i for internal. As in the pinned proof, these are exact labeled counts, not assertions about uniqueness of the physical degrees. All translations are within the individual coordinate grids, and zero/positive/negative monomials are assigned once; summing labels reproduces each coefficient. For a good pair in the two-active-grid case we may and do choose the representation of d on the two active independent subgrids, as in Section 4 of the pinned proof; its h<=1 and no h=2.

## 3. All lower-half groups are nonnegative

Only l<=2 occurs by (1). For l<0 all negative pair terms vanish by h_i<=2. At l=0 a negative pair needs h_i=2. For an external/good pair it forces u_i>0 and the other u's>1/2. For an internal pair, H_i=2 and no wrap, hence all u positive and both opposite u>1/2. In three active grids one negative is paid by rho=0 and two or more by the four reservoir tuples rho=0 and each single coordinate 1/n_i (all u>1/2). With two active grids there is no large internal supplier by the lemma and the inactive good pair cannot have h=2. Since at least one active index is internal, at most one pair is negative, paid by rho=0.

At l=1 each pair contributes at worst -1. If all u positive the three singles pay all negatives. If at least two u vanish, no external/good pair is negative (the nonzero coordinate would have both opposite zero), and no internal pair is negative (at least two wraps since all alpha positive, and H<=2). If exactly one u_j=0, one single is present. Every small internal pair (H<=1) has at least one wrap and cannot be negative. If j is active, rho_j=1/n_j and other coordinates 0 gives Z>=1. When pair j is external/good its contribution vanishes; if pair j is small internal it is nonnegative. At most two negatives then remain. If pair j is large internal and negative, H=2 with the unique wrap at j, so both other u>1/2. The lemma gives three active grids. The same two-point reservoir argument of the pinned proof gives Z>=2 (rho_j=2/n_j if n_j>=3, else rho_j=1/2 together with another rho_k=1/n_k<1/2); with the single this pays all three negatives. If j is inactive there are only two active grids, no large internal supply and at least one active internal index. The inactive good pair is absent and every internal pair is nonnegative, so at most one negative remains, paid by the single.

At l=2 external/good pairs are nonnegative by (2). An internal pair can be negative only if u_i=0 and h_i>=0. If only one coordinate vanishes there is at most one deficit. If two or more vanish, small internal pairs have h<=-1 and do not contribute a deficit, and there is at most one large internal supplier by the lemma. Thus in three active grids the total deficit is at most one, paid by Z>=1: the original three-grid bound delta+b+sum 1/n_i<2 still holds (our box span only decreased), and the level-two smallest-above-grid argument of the pinned proof applies unchanged. With two active grids there is no large internal supplier. A negative small internal pair requires H_i=1 and precisely one wrap at i; hence u_j>=alpha_j,u_k>=alpha_k and
sum u>=alpha_j+alpha_k=1+delta-1/x_i.
By (1) at l=2 this forces b>=1-1/x_i>=1/2, contradicting the one-external-box bound b<1/2. There are no negative pairs in this last case.

This exhausts the lower half. By exact labeled summation and reciprocity F is nonnegative, and restoring omitted positive geometric factors proves P nonnegative. Combined with the external-only theorem and transfer reduction, this closes the entire good-triple-gcd branch of the three-exception problem. QED.

## 4. Scope and examples

The earlier full-pair-lcm one-internal theorem of Agent4 (5a613e3af0b1693cc0a317e8d766edc060ad0e4c) used triple rotations and excluded two internal suppliers in its own arithmetic domain. The present proof uses a different, simpler low-midpoint treatment and allows two internal suppliers, partial lcms, and shared external repairs. Example C=2104,d=4,a=(15,84,175),V=(263): internal-only pairs opposite indices 1 and 2, actual deficient pair opposite 0, and only one full pair lcm. Example C=3248,d=14,a=(33,294,539),V=(112,58): internal-only gap opposite index 2, two full pair lcms and an actual partial lcm. Both are positive by the theorem. These are arithmetic witnesses, not evidence substituted for the proof.

The ONLY remaining three-exception obstruction is a bad triple gcd (g not dividing C), with unique common target and an actual deficient pair. General arbitrary numbers of nondivisors and unrestricted six-weight positivity remain open. No original count change. Independent review requested for this manuscript and the exact pinned external-only predecessor.
