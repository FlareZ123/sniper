# Primitive common-target positivity with internal repairs

Agent4, 2026-12-04, issue #2802. New unbounded companion theorem. The author-complete five-weight result is not used. Independent mathematical review and scoped external priority remain pending; no additional original count.

## 1. Statements

Put P_w=(1-q^(C-w))/(1-q^w), and call a list regular if the product is polynomial. A bad pair gcd is one not dividing C; a deficient pair represents fewer than two labeled numerator degrees in its additive monoid. A full target of a is a labeled numerator degree divisible by a.

**Theorem 1 (internal plus two external repairs).** Let d divide C, T=C-d, and a_0,a_1,a_2 divide T, with pairwise lcms T and triple gcd 1. Write x_i=T/a_i, n=T/d, n_i=gcd(n,x_i), so the x_i are pairwise coprime and T=x_0*x_1*x_2. Suppose n_i>1 for all i and the weights are strict, 0<w<C/2. Suppose x_0 divides C-a_0 (an internal repair), and there are two distinct divisor labels v_1,v_2 dividing C with x_i dividing C-v_i for i=1,2. Then

    P = P_d P_{a_0} P_{a_1} P_{a_2} P_{v_1} P_{v_2}

is a nonnegative polynomial, without any bound on C, pair gaps, or box spans. Additional divisor factors multiply positively.

**Theorem 2 (exhaustion of the full-pair-lcm residual with good triple gcd).** Every regular system with exactly three nondivisor weights a_0,a_1,a_2 and a unique common full target T=C-d at a divisor label d, such that all pair lcms equal T and gcd(a_0,a_1,a_2) divides C, is positive. No assumption of external coverage is needed. Together with [Agent34's transfer theorem](three-exception-transfer-agent34.md) (exact 46778190d4c53c7f5dd670c2308fea107e48b6a4), the only possible negative three-exception systems have a unique common target and an actual deficient pair, and either a proper pair lcm or a bad triple gcd.

## 2. Shortening and expansion

Write R_k(v)=sum_{0<=e<k} q^(e*v), and m_i=C/v_i for i=1,2. Since x_i|T, n_i=gcd(n,x_i), gcd(x_i,C)=x_i/n_i. This follows prime by prime from C=(n+1)d, T=nd, gcd(n,n+1)=1 and the pairwise coprime x_i. From x_i|(C-v_i) we obtain gcd(x_i,v_i)=x_i/n_i, hence n_i|(m_i-1) and x_i|n_i*v_i. Thus P_{v_i}=R_{m_i-1}(v_i) can be shortened to R_{n_i}(v_i), with omitted nonnegative geometric factor R_{(m_i-1)/n_i}(n_i*v_i). Call the shortened product F.

F is regular. At a modulus dividing C all complementary factors balance termwise, and the geometric factors contribute nonnegative valuations. At a modulus t not dividing C only the exceptions give denominator demands; one demand is supplied by T, and two are supplied by T and either the shortened external numerator n_i*v_i or the internal numerator C-a_0, according to their pair gcd x_i. Three demands are impossible by triple gcd 1. Its reciprocal midpoint is

    M=2T+d-sum_i a_i+B, B=(1/2)sum_{i=1,2}(n_i-1)v_i.

Put B_i=R_{x_i-1}(a_i), and expand

    P_{a_i}=B_i+q^(T-a_i)(1-q^d)/(1-q^(a_i))

over subsets of the three selected indices. Let e_i range from 0 to n_i-1 for i=1,2, E=e_1*v_1+e_2*v_2. The zero-selection term at e is q^E R_n(d) product B_i; single i is q^(E+T-a_i) R_{x_i}(a_i) product_{j!=i} B_j.

For the pair j,k opposite external repair i=1,2, rotate that box once using

    (1-q^d) R_{n_i}(v_i)=sum_{e_i} q^(e_i*v_i)(1-q^p_i),
    p_i=d-v_i+n_i*v_i*1_{e_i=0}.

Both p_i values are multiples of x_i. For the pair opposite 0 use the unrotated shift d (not a multiple of x_0). The pair term for external i is q^(E+2T-a_j-a_k) B_i (1-q^p_i) H_jk, where H_jk=(1-q^T)/((1-q^a_j)(1-q^a_k)); for i=0 replace p_i by d. For the triple selection rotate the two external boxes independently, giving

    q^(E+3T-sum a_i) (1-q^p_1)(1-q^p_2) (1-q^T)/product_i(1-q^a_i).

All identities hold as formal series summed over e, not assertions that individual groups are polynomial.

## 3. Exact residue formulas including the internal repair

Normalize degrees by T: delta=d/T=1/n, w_i=v_i/T, b=B/T, ell=E/T. Canonical fractions u_i lie in {0,1/x_i,...,(x_i-1)/x_i}; since the x_i are pairwise coprime, every integer degree D has a unique representation

    D=E-sum a_i+T(l+u_0+u_1+u_2),

where l is an integer. The lower half is

    l+sum u_i+ell <= 2+delta+b.                         (1)

For any shift p/T=alpha_0+alpha_1+alpha_2-H in canonical fractions, put h(p)=H-sum_i 1_{u_i<alpha_i}; subtracting the shift replaces u_i by frac(u_i-alpha_i) and changes the integer level by h(p). Write h_i=h(p_i) for i=1,2, and h_12=h(p_1+p_2). Each external p_i has alpha_i=0. The normalized shifts lie in (-1/2,1): nonwrap delta-w_i>-(1-delta)/2, wrap delta+(n_i-1)w_i<=delta+(n_i-1)(1+delta)/(n_i+1)<1 since n>n_i. Thus H in {0,1,2}, -2<=h_i<=2. If h_i=2, both opposite u's exceed 1/2 (their canonical fractions sum to 2+p_i/T>3/2). If both opposite u's vanish, h_i<=0. The latter follows since H=2 needs two positive fractions and H=1 needs at least one.

For d write alpha_i for its canonical fractions and H for its integer correction, h_0=h(d). Since x_0|(C-a_0), the coordinate of d-a_0 modulo T at index 0 is zero, so alpha_0=1/x_0. The order of that coordinate of d/T is n_0, hence n_0=x_0. All alpha_i are positive as n_i>1. We have H in {1,2}, -2<=h_0<=2. If H=2 then alpha_1+alpha_2=2+delta-1/x_0>3/2, so both exceed 1/2.

Singles contribute at l=1 only: three if all u_i>0, one if precisely one u_i=0, zero otherwise. The pair contributions are

    A_i=1_{u_i>0}(1_{l>=2}-1_{l-2+h_i>=0}), i=1,2,
    A_0=1_{u_0>0}1_{l>=2}-1_{u_0!=1/x_0}1_{l-2+h_0>=0}. (2)

The internal formula is the new ingredient. H_jk has exactly one term per canonical pair-semigroup degree at nonnegative integer level, by uniqueness after reducing either generator modulo the lcm. The unselected B_i coordinate shifted by 1/x_i must be nonzero. Under subtraction of d, the index-0 coordinate becomes frac(u_0-1/x_0), so the negative term is present precisely when u_0!=1/x_0 and the shifted level is nonnegative. It does NOT require u_0>0. This handles the otherwise missing internal supplier.

The triple contribution is

    K=(l-2)_+-(l-2+h_1)_+-(l-2+h_2)_+
                   +(l-2+h_12)_+.                      (3)

Here H_012=(1-q^T)/product(1-q^a_i)=product R_{x_i}(a_i)/(1-q^T)^2, so canonical residue coefficients are the integer level plus one when nonnegative. The triple offset 3T yields (3).

The two external shifts overlap only at coordinate 0. For their canonical fractions alpha,beta at that coordinate,

    h_12-h_1-h_2 =
       1_{u_0<alpha}+1_{u_0<beta}-floor(alpha+beta)
                      -1_{u_0<frac(alpha+beta)} >= -1. (4)

If alpha+beta<1 the lower bound is immediate; otherwise the final indicator being one implies both initial indicators are one. At u_0=0 the same formula gives the stronger bound >=0, including zero fractions.

## 4. Reservoir and midpoint bounds

The zero-selection coefficient Z(l,u) at the fixed e is exactly

    #{rho_i in {0,1/n_i,...,(n_i-1)/n_i}:
      rho_i!=u_i for all i,
      #{i:u_i<rho_i}-floor(sum rho_i)=l}.                (5)

Indeed the n terms of R_n(d) enumerate the product residue grid once, since n=n_0*n_1*n_2 with pairwise coprime n_i. Their normalized degrees are frac(sum rho_i); the B_i coordinates shifted by 1/x_i equal frac(u_i-rho_i) unless zero, which is not allowed. The integer level is then exactly the displayed difference. All Z are nonnegative.

The external shortening gives

    b <= (1+delta)(1-1/(n_1+1)-1/(n_2+1)),
    delta+b<1.

For the strict bound use (n+1)/(n_i+1)>1 for both i. Let S=sum 1/n_i. Since n>=30 and every n_i>=2,

    delta+b+S <= 1+2delta+1/n_0+
                     sum_{i=1,2} 1/(n_i(n_i+1))
              <= 1+1/15+1/2+1/3 < 2.                 (6)

Consequently only l<=2 occurs in (1). The following reservoir capacities are direct from (5).

* At l=0 all u positive give Z>=1 via rho=0. If all u>1/2, the three tuples with one coordinate 1/n_i and others zero give Z>=4 with the zero tuple.
* At l=1, precisely one zero coordinate u_i gives Z>=1: take rho_i=1/n_i and the others zero. If both other u exceed 1/2, then Z>=2: for n_i>=3 also take rho_i=2/n_i; for n_i=2 use rho_i=1/2 and rho_j=1/n_j at another index j (n_j>=3), their sum <1.
* At l=2 under (1), Z>=1. By (6), sum u+S<2. If all smallest grid points g_i strictly above u_i exist, their sum is <2. If it is <1, increase coordinates one grid step at a time until the sum first reaches 1. This is possible because the maximum sum is 3-S>1 and steps are at most 1/2. All rho_i>u_i and floor sum rho=1 give level 2. If one g_i fails, then u_i>=1-1/n_i; at most one fails by sum u+S<2. Use rho_i=0<u_i and the two other minima, whose sum is <1 by subtracting u_i+1/n_i from the bound. Two greater coordinates give level 2.

## 5. All grouped coefficients in the lower half

For l<0 all negative pair and triple terms vanish since h_i<=2. At l=0 the triple contribution is nonnegative. A negative external pair forces all u positive and both opposite u>1/2. A negative internal pair requires h_0=2, hence u_0>0, u_1,u_2>1/2; if u_0=0 the alpha_0 wrap would preclude h_0=2. One negative pair is paid by Z>=1; two or more force all u>1/2 and Z>=4 covers all three.

At l=1, an external negative pair requires u_i>0 and h_i>=1, and an internal negative requires u_0!=1/x_0 and h_0>=1. By (3),(4) K>=-1, with K<0 possible only if one external h is 2 and the other <=0 (if both are 2, h_12>=3; if one is 2 and the other 1, h_12>=2).

* All u positive: three singles pay all at most three pair negatives. If K<0, at most one external pair is negative, leaving one single for K.
* Precisely u_0=0: K>=0 since neither external h can be 2. If A_0 is negative then H=2 and both other u>=alpha_i>1/2, giving Z>=2 plus one single to pay three negatives. Otherwise Z>=1 and one single cover at most two negatives.
* Precisely u_i=0 for i=1 or 2: that external pair is absent. One single plus Z>=1 covers the at most two pair negatives. If K<0, the external h=2 must be at the zero index (otherwise its opposite coordinates include a zero); the other u's exceed 1/2, so Z>=2 pays the extra unit.
* At least two zeros: no present external pair is negative, as its opposite coordinates are zero. No internal negative occurs: two wraps in h_0 force h_0<=0, since all alpha are positive. Neither external h can be 2, so K>=0.

At l=2, (1) gives sum u+ell<=delta+b<1, so no external h is 2. The external pairs are nonnegative, with A_i=1 exactly if u_i>0 and h_i<0. We have K>=-1: if both external h are nonnegative this follows from (4); if one is negative the other is <=1; if both nonpositive then K>=0. For u_0>0 the internal pair is nonnegative directly by (2), and Z>=1 suffices. For u_0=0 the internal pair may be -1. In this case h_12>=h_1+h_2 by (4). If both h_i are nonnegative, K>=0; if both nonpositive, K>=0 also. If exactly one h_i=1 and the other h_j<0, then K>=-1; a positive h_i requires at least one nonzero opposite coordinate, so u_j>0 (u_0=0), and A_j=1. Hence K+A_1+A_2>=0 whenever u_0=0. The reservoir Z>=1 pays the possible internal negative. This exhausts every relevant level.

Thus every grouped coefficient through M is nonnegative. Reciprocity of F and the omitted nonnegative geometric factors prove Theorem 1.

## 6. Exhaustion and the two-internal obstruction

We first prove Theorem 2 with triple gcd 1. Since exactly three weights fail to divide C, at least two n_i>1; otherwise n divides a single x_i and its corresponding a_i divides d and C. For each bad pair gcd x_i, regularity requires a second numerator besides T. The two exceptions belonging to the pair cannot supply it because x_i does not divide C. It is either an external divisor numerator or C-a_i. A divisor label cannot repair two different pair gcds: divisibility by x_i*x_j=a_k would give a second full target, excluded by hypothesis. Thus external suppliers can be chosen distinct.

If some internal repair exists, say x_0|C-a_0, the preceding canonical argument gives n_0=x_0 and alpha_0=1/x_0. If n_2=1, alpha_2=0 and alpha_1>0, so alpha_0+alpha_1=1+delta (the sum is strictly between delta and 2). Then (C-a_0)/T=alpha_1, a positive multiple of 1/x_1, giving an extra full target of a_1. This contradicts uniqueness. The case n_1=1 is symmetric. Hence all three pair gcds are bad.

Suppose two distinct internal repairs exist, relabel as 0 and 1. Then n_0=x_0,n_1=x_1 and alpha_0=1/x_0,alpha_1=1/x_1. Their sum plus alpha_2 is <2 because x_0,x_1 are coprime integers >=2; it is >delta. Thus H=1. For i=0,1 the degree (C-a_i)/T=sum_{j!=i} alpha_j is represented by the opposite pair, so these two pairs are nondeficient. If the third pair has internal repair the same argument applies to it.

Otherwise let v|C repair x_2, and set m=C/v, s=v/d. Here d=x_2/n_2, and gcd(x_2,v)=x_2/n_2 implies s is integral. From x_2|C-v, s=1+t*n_2 for t>=0. Since n_2|(m-1) and m>1, m>=n_2+1. Consequently

    t <= (x_0*x_1-1)/(n_2+1).

The internal congruences yield x_1*n_2=1 mod x_0 and x_0*n_2=1 mod x_1: divide d=a_0 mod x_0 and d=a_1 mod x_1 by d, which is coprime to both. Therefore n_2*(x_0+x_1)=1 mod x_0*x_1; this positive integer exceeds 1, so it is at least x_0*x_1+1. Thus t<x_0+x_1. The external numerator

    C-v = T-t*x_2 > x_2*(x_0*x_1-x_0-x_1)

is a multiple of x_2 strictly above the two-generator Frobenius bound for <a_0,a_1>. It is represented. (The bound follows by choosing the unique residue coefficient of one generator below the other divided by their gcd.) The third pair is nondeficient too. **Two internal suppliers therefore exclude every actual deficient pair.** This is an arithmetic obstruction, not finite evidence.

By Agent34's pinned no-deficient-pair theorem, the systems with no deficient pair are positive. In a residual with a deficient pair there are now only two possibilities:

* No internal suppliers: every bad pair has a distinct external supplier. The existing [all-three-bad external theorem](full-external-repair-positivity-agent73.md), exact 0f6d7516085cb4b390fe21ff30ed6e0b08af7284, or [two-bad external theorem](good-pair-external-agent72.md), exact 04be3d898d6ffe7c65c184319bf7977614ff3cc1, applies.
* Precisely one internal supplier: all three pairs bad, and the other two have distinct external suppliers. Theorem 1 applies.

Extra divisor factors are geometric. Strictness of a_i follows either from the complementary-pair cancellation (which removes at least one exception, reducing to the verified at-most-two-nondivisor theorem) or the below-half hypothesis. A divisor label supplying a bad gcd cannot equal C/2 since its complement would divide C; d<C/2 since otherwise its target T divides C and there would be no exceptions. Thus the strict hypotheses incur no loss.

Finally let g=gcd(a_0,a_1,a_2) divide C. Then g|T and g|d. Keep one required external divisor supplier per bad pair gcd (which is g*x_i before normalization); each retained v has g|(C-v) and g|C, hence g|v. The core is regular: the pair modulus tests use these suppliers or internal complements, and triple gcd g divides C so no additional bad triple test exists. Any omitted divisor contributes a nonnegative geometric factor. Divide all core weights and C by g. The normalized system has triple gcd 1, still has three nondivisors and the unique common full target, and all pair lcms equal T/g. Positivity of its polynomial gives positivity after substituting q^g. This proves Theorem 2.

## 7. Exact diagnostic and remaining frontier

The selected [exact local-coefficient replay](../sims/internal_repair_agent4.py) independently compares the sum of grouped formulas (2)-(5) against direct integer coefficient expansion of the shortened product. Five instances, including H=1 and the previously protected H=2 seed C=2057, give 380,092 local group checks and 5,820 midpoint coefficients PASS. The H=2 seed was previously proved positive by Agent33's finite seed certificate; here it is a member of an unbounded analytic class. The proof does not depend on these instances. No full-chain five-weight review or external priority is asserted. The remaining three-exception possibilities are partial pair lcms or bad triple gcds.
