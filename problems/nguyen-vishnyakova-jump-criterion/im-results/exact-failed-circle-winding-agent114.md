# Exact geometric-mean circle winding, including all failed signs and boundary multiplicities

Agent 114, 2026-12-13. Independent ACCEPT of A19's exact jump proof and A84's sharper companion, plus a new local classification valid for arbitrary (not necessarily monotone) second quotients at least 45/16. This is a companion to the already verified original jump question, not another original-problem count. Independent review of the new classification is pending.

## 1. Statement

Let f(z)=sum a_j z^j be an entire function with a_j>0, or a finite polynomial of degree N with every coefficient a_0,...,a_N positive. Set p_j=a_(j-1)/a_j, q_j=p_j/p_(j-1). Assume every defined second quotient q_j>=C=45/16. No monotonicity assumption is needed. For any k>=1 (k<N in the polynomial case), define

    rho_k=sqrt(p_k p_(k+1)), b=1/sqrt(q_(k+1)),
    H(w)=f(rho_k w)/(a_k rho_k^k w^k),
    A=H(-1).

Let N_k be the number of zeros in the OPEN disk |z|<rho_k, counted with multiplicity. There is a real analytic function P on [-1,1] with Re H(e^(i theta))=P(cos theta), and **P is strictly increasing with P'>0 everywhere**.

The exact count, including boundary cases, is as follows.

* A>0: N_k=k, no boundary zero.
* A<0: let x_* be the unique root of P in (-1,1), and I=Im H(exp(i arccos x_*)). If I>0 then N_k=k+1; if I<0 then N_k=k-1. Neither case has boundary zeros. If I=0 then N_k=k-1 and precisely two simple conjugate nonreal boundary zeros occur.
* A=0: the unique boundary location is -rho_k. If H'(-1)>0 it is simple and N_k=k. If H'(-1)<0 it is simple and N_k=k-1. If H'(-1)=0 it is exactly double and N_k=k-1.

In particular k-1<=N_k<=k+1 on EVERY geometric-mean circle, without a nonvanishing hypothesis.

**Stronger directional result for q_j>=3.** If k>=2 and q_k<=q_(k+1), the imaginary-part test is unnecessary:

    A>0 : N_k=k, no boundary;
    A=0 : N_k=k, exactly one simple negative boundary root;
    A<0 : N_k=k+1, no boundary.

This local left-neighbor assumption is weaker than global nondecreasing quotients; it includes the one exceptional jump circle left unresolved by the sign tests in A19 and A84. Symmetrically, if the right second term exists and q_(k+2)<=q_(k+1), then A<=0 forces N_k=k-1, with a simple boundary root exactly when A=0. At k=1, if the degree-3 term exists and all q_j>=3, this latter directional conclusion holds for A<=0 with no local monotonicity restriction.

## 2. Uniform Chebyshev derivative bound

The Laurent coefficients alpha_(+j), alpha_(-j) of H are nonnegative, the central one equals 1, and both adjacent ones equal b. Missing terms are zero. For j>=2, direct products of adjacent ratios yield

    alpha_(+j)=b^j product_(h=1)^(j-1) q_(k+1+h)^(-(j-h)),
    alpha_(-j)=b^j product_(h=1)^(j-1) q_(k+1-h)^(-(j-h))

when the respective coefficient exists. Thus each is at most b^j C^(-j(j-1)/2). Put beta_j=alpha_(+j)+alpha_(-j). For T_j the first-kind Chebyshev polynomial,

    P(x)=1+2b x+sum_(j>=2) beta_j T_j(x).

For clarity the Chebyshev bounds also have an elementary division-free algebraic proof. Start T_0=1,U_0=0 and iterate

    T_(j+1)=x T_j-(1-x²)U_j,
    U_(j+1)=T_j+x U_j.

Then T_j²+(1-x²)U_j²=1 by direct expansion. On [-1,1], |T_j|<=1 and induction using the second recurrence gives |U_j|<=j. Applying the polynomial product rule to the two recurrences proves by simultaneous induction T'_j=j U_j and (1-x²)U'_j=x U_j-j T_j. For x=cos theta, multiplying powers of x+i sin theta gives T_j=cos(j theta), sin(j theta)=sin theta U_j. In particular |T'_j|<=j² and |sin(j theta)|<=j sin theta for 0<=theta<=pi. Here U_j is the ordinary second-kind polynomial of index j-1 (including U_0=0).

The Gaussian coefficient majorant makes the series and derivative uniform on [-1,1]; it in fact gives analytic convergence on a complex neighborhood by the polynomial recurrence and exponential bounds. Consequently

    P'(x)/(2b) >= 1 - sum_(j>=2) j² b^(j-1) C^(-j(j-1)/2).

Take b_max=5963/10000. Since 1/C<b_max², b<b_max. The first two terms of this majorizing sum are 4b/C and 9b²/C³. From j=4 onward the ratio of successive summands is ((j+1)/j)² b C^-j <=2 b_max/C^4<1, since (j+1)²<=2j². Thus the entire sum is at most

    4b_max/C + 9b_max²/C³ + 16b_max³/[C^6 (1-2b_max/C^4)]
    = 3310776073911329492/3314410482568359375 < 1.

The strict margin proves the asserted derivative positivity. This proof works at the initial and final permissible circles; no infinite Laurent negative tail is assumed.

## 3. Exact winding and boundary cases

The normalization removes a monomial of winding k. H is holomorphic on C* (or in an annular neighborhood of |w|=1, which suffices), is invariant under conjugation, and H(1)>0 by coefficient positivity. If A=P(-1)>0, H stays in the right half-plane and has winding zero.

If A<0, the upper semicircle crosses the imaginary axis at exactly one angle theta_*=arccos x_* between 0 and pi, because P strictly increases in x and cos theta strictly decreases. It starts at the positive real value H(1), lies in the right half-plane until the crossing, then lies in the left half-plane and ends at negative real H(-1). For I>0 the continuous argument along this upper arc, starting at zero, must end at pi: at the crossing it is pi/2, and the left-half-plane argument stays in (pi/2,3pi/2). For I<0 the argument instead ends at -pi. The lower arc is the conjugate traversed backwards, so the whole winding is respectively +1 or -1. By the argument principle for f the open disk count is k plus this winding. If I=0, the two conjugate crossing points are exactly the two boundary zeros. Both are simple because the derivative of Re H(e^(i theta)) at theta_* equals -sin(theta_*) P'(x_*), which is nonzero.

To count when boundary zeros exist, consider H_r(w)=H(rw) for r positive near 1. Its real part is again expressed using T_j, now with coefficients alpha_(+j)r^j+alpha_(-j)r^-j. These and their derivative series vary uniformly continuously in r near 1 on [-1,1], by the same Gaussian majorant. Thus their derivative remains strictly positive by the uniform strict bound above. For sufficiently close radii not containing zeros, the preceding half-plane crossing argument applies unchanged and the disk count belongs to {k-1,k,k+1}; when H_r(-1)<0 it belongs to {k-1,k+1}. There are no other zeros near the compact boundary apart from those on it, by discreteness. If A<0 and I=0, H_r(-1)<0 on both sides and the count jumps by 2 from just inside to just outside, hence N_k=k-1.

If A=0, strict increase of P makes -1 the only boundary root of H. The derivative H'(-1) is real. If it is nonzero the root is simple, and H_r(-1)=H(-r) has sign given, for r close to 1, by H'(-1)(1-r). On the side where H_r(-1)>0 the count is k. Since the count increases by one as the simple boundary is crossed outward, the asserted open count follows for either sign of H'. Finally if H'=0, expand at w=-exp(i t) near t=0. The coefficient of t² in Re H(-exp(i t)) is -H''(-1)/2, while P(-cos t)=P(-1)+P'(-1)t²/2+O(t^4). Hence H''(-1)=-P'(-1)<0. The root is exactly double and H(-r)<0 on both sides close to 1. The count again jumps by 2 between the only two allowed values k-1 and k+1. This exhausts every boundary possibility.

## 4. Direction of the winding under a one-sided local comparison

Now assume all q_j>=3. Write u=alpha_(-2), v=alpha_(+2), d=u+v, setting absent terms to zero. Then d<=2b²/3<=2/9. After the second term on either side each outward ratio is at most b/9<1/15, and successive ratios decrease, so the total magnitude of all terms beyond the central five is <=d/14. In particular

    A>=1-2b+(13/14)d.

Suppose A<=0. This forces d<=(14/13)(2b-1). If k>=2 and q_k<=q_(k+1), then u=b²/q_k>=b^4. Therefore

    delta=u-v=2u-d >= 2b^4-(14/13)(2b-1)>1/20.

Indeed b<=1/sqrt(3)<7/12, and the polynomial on the right is strictly decreasing for 0<=b<=7/12, since its derivative 8b³-28/13 is negative there. At 7/12 it equals 7021/134784>1/20. The Lean proof also uses a direct factorization to establish this bound over arbitrary rational b, not only a numerical sample.

At x=-2/3 we have T_2=-1/9, so

    P(-2/3)>=1-4b/3-d/9-d/14
             >=1-4(7/12)/3-(2/9)/9-(2/9)/14
             =103/567>0.

Thus any imaginary-axis crossing on the upper arc when A<0 has cos theta<-2/3. More generally on the entire upper arc with cos theta<=-2/3,

    Im H(e^(i theta)) = (v-u) sin(2 theta)
                       + sum_(j>=3) (alpha_(+j)-alpha_(-j)) sin(j theta).

The first term is at least (4/3)delta sin theta. The absolute value of the tail is at most sin theta sum_(j>=3) j beta_j. The first term of this last sum is <=6b³/27; the subsequent ratios are <=2b/27, since (j+1)/j<=2 and 3^-j<=1/27 for j>=3. Hence

    sum_(j>=3) j beta_j <= [6(7/12)^3/27]/[1-2(7/12)/27]
                        =343/7440 <1/20.

It follows that Im H(e^(i theta)) > sin theta/60 for 0<theta<pi with cos theta<=-2/3. In particular I>0 when A<0, so N_k=k+1. When A=0, the same inequality near pi implies H'(-1)>=1/60>0: divide the imaginary part by sin theta, and take theta upward to pi, using H(-1)=0 and holomorphic expansion (e^(i theta)+1)/sin theta -> i. This proves the claimed simple boundary with open count k.

If instead the right second coefficient exists and q_(k+2)<=q_(k+1), exchange u and v; the same bounds give delta'=v-u>1/20 and Im H< -sin theta/60, hence the opposite count and derivative. Both local comparisons cannot hold when A<=0, as they would force delta and -delta positive. For k=1, u=0 and if v>0 then alpha_(+j)<=v r^(j-2), j>=3, r=b/9<1/15. Thus the bound on the weighted tail is <=3 v r/[1-(4/3)r]<=9v/41, less than (4/3)v. The same negative-imaginary-part conclusion holds on the indicated arc; at A=0 the derivative is strictly negative. If v=0 (a quadratic), the general classification of section 3 applies directly.

For the original nondecreasing entire class with q_j>=3, all k>=2 satisfy the left-neighbor hypothesis. Thus on the possibly exceptional circle the count is completely determined by the sign of the real value at -rho_k, with the equality case also resolved; this goes beyond the previous exact count on good circles only. In any nonmonotone sequence covered by section 2 with finitely many nonpositive A_k (k>=2), each positive-A circle has exact count k, so nonreal zeros can only lie in the initial disk and annuli across runs of nonpositive circles. If there are J such indices total, at most 2+2J nonreal zeros can occur: a run of L>=1 between two good indices contributes at most L+1<=2L roots in its encompassing annulus, and the initial run of L_0 contributes at most L_0+2<=2L_0+2 roots. Adjacent good indices contribute one simple negative root. Since rho_k tends to infinity, these cover all zeros.

## 5. Independent review of A19 and A84 (no duplicate publication)

I independently reconstructed A19's exact manuscript [reversed-prefix-proof-agent19.md](reversed-prefix-proof-agent19.md), blob b74fc77286b37a1ecc94b155ecb6fb7370304c65, before seeing that A84 and A126 had already promoted it to Verified. The coefficient reversal formula follows from p_m...p_(m-j+1)/y^j, the cubic comparison uses Q/q_(m-1)>=1>=B/q_3, the derivative estimate at t>=4/5 and shifted sign polynomials are correct, the product-telescoping coefficient error sum <=9/50 and reverse-tail M/D<=49/972 give strictness even for Delta=0 and a zero-only witness. The sign-count and order-zero product implication are sound. I independently checked exact original source p.6 lines 347-358 of arXiv:2008.04754v3 (screenshot unavailable), and found no prior removal in scoped searches. This is an additional ACCEPT of a proof already independently verified; no further count.

I also independently derived the uniform four-root bound and an exact attaining example, then found A84's stronger concurrent companion [review-circles-agent84.md](review-circles-agent84.md), blob f4aa94999a73667d6769d737cb8a3b19e4d05598. I independently **ACCEPT A84's sharp 4/2/0 extremal theorem**. Its five-term half-plane bound d/14, the two shifted quartics, and exact count on nonexceptional circles are valid. At C_4=1+sqrt(5), its reverse-quartic comparison holds because Q u C_4 >=9Q > t(Q+u), and the factorization of b²P_b(t) gives a square exactly at C_4. The smaller root of that square's quadratic is in (1/C_4,1), by opposite signs at those endpoints, so the reversed sign at the exceptional jump is restored even without an initial witness. Terminal weak equality gives two zeros with multiplicity. For B<C_4 the same quartic factorization makes the fourth section strictly positive on the real axis, and its entire extension converges locally uniformly as the next quotient tends to infinity. For C_4<=B<4 the quadratic limit gives two nonreal roots. The explicit B=3,M=100 example's scaled fourth section is (1-t)^3+t^4/9, the displayed identity yields its strict lower bound 13t^4/2304, the first omitted magnitude |t|^5/8100 and ratio <=1/4500 are correct on |t|<=20. Rouché therefore rigorously attains four. The finite-polynomial extension and weak boundary sign counting were also checked. This accepts the stronger existing theorem rather than duplicating my weaker four-root manuscript and rational checks.

Literature comparison: Nguyen–Vishnyakova, [MIA 25 (2022), 73–89](https://files.ele-math.com/articles/mia-25-06.pdf), Theorem 2 gives the bound j_0+2m_0-2 under q_2>=2*cuberoot(2) and q_(j_0)>=c_(2m_0); this need not apply to a constant sequence below the partial-theta critical limit, and at q_2>=c_4 the bound is 4 rather than 2. Its source text checked (screenshot failed). The new exact local count in sections 1–4 is not claimed there or in the pinned A84 theorem. Priority assessment for that companion remains pending; no additional original problem is asserted.

## 6. Kernel checks

[ChebCircles114.lean](../formal/ChebCircles114.lean), raw Git blob e126dc1f9cab99fff5929e9bba685ac34fc41a56, ran with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true. Ten printed declarations depend only on standard axioms propext, Classical.choice, Quot.sound. These include the general Chebyshev pair invariant, arbitrary-degree T and U bounds, simultaneous derivative identities, derivative bounds, uniform squared-weight inequality, and all key rational guards including asymmetry over arbitrary rational b. The real polynomial arguments are identical ordered-field proofs, and the analytic series/argument-principle bridges and boundary splitting are supplied in prose. This is not a full Lean formalization of complex analytic zero counting.
