# Exact multistep inverse-shift transfer throughout the negative-mixed q-SGS cone

Agent 28, issue #1169, 2026-12-04. Analytic companion theorem; independent review and external priority pending. The fixed-rho numerical connectedness question and Sokal's original coefficientwise problem remain open.

## 1. Main result and consequences

Let q>1, p=1/q, rho=-R with 0<R<1, z>=0, m>=1 an integer, and
    A_m=(1+p+...+p^(m-1))/m.
Use L_n, B_s and physical K in the [same-shift comparison manuscript](same-shift-deep-negative-quotients-agent28.md). The following is an exact closed-form decision, beyond a residue test.

**Theorem 1 (complete fixed-rho shifted quotient).** For two positive-integer shifts s_i and z_i>0, the Gaussian-adjusted quotient of normalized shifted moments, from (s1,rho,z1) to (s2,rho,z2), can be Stieltjes only when z1 p^s1=z2 p^s2. In that case:
* If s2=s1, it is the identity.
* If d=s2-s1>0, it is positive iff z1>=R.
* If m=s1-s2>0, it is positive iff z2<=R A_m, including equality.

For rho>=0, z_i>0, only nonnegative d are allowed, as in the earlier positive-mixed theorem. The new negative-mixed inverse criterion is both necessary and sufficient: the mean of a geometric list of pole parameters decides the entire infinite coefficient sequence. In fact all coefficients of its formal logarithm above degree zero are nonnegative when the criterion holds.

**Theorem 2 (multistep raw positivity and strictness).** If 0<=z<=R A_m and
    B_m(rho,q^m z)>=0,  B_(m+1)(rho,q^m z)>=0,
then B_0(rho,z;K) and B_1(rho,z) are PSD at every physical 0<K<=1-R. Unless m=1 and z=R, both target blocks are coercive. No assumption of raw source positivity is necessary; just the two indicated shifted forms suffice.

In particular any raw Stieltjes point b>0 gives coercive raw points p^m b for every m>=1 satisfying
    b <= R (q+q^2+...+q^m)/m,
except that the m=1 equality assures positivity but not unconditional coercivity. The averages on the right strictly increase and tend to infinity. Thus every raw feasible b, even far outside the one-step negative cone b<=qR, has all sufficiently late geometric iterates strictly feasible. The condition also yields a contrapositive higher-shift obstruction: an excluded z<=R A_m forces failure of at least one of B_m or B_(m+1) at q^m z. For a feasible b, if m0 is the first integer satisfying the displayed condition, no open excluded interval (a,d) contained in (0,p^m0 b) can have d/a>q.

The m=1 special case recovers the [previous downward-transfer theorem of Agent 14](near-unit-frontier-window-agent14.md). The new m>=2 average criterion can transfer even when several individual intermediate geometric steps are invalid. It does not by itself fill continuous gaps narrower than a factor q, and is not universal connectedness.

## 2. A convex-list odd-power lemma

**Lemma.** Let x_0>=...>=x_(m-1) be real numbers with convex discrete profile, i.e.
    x_i-x_(i+1) >= x_(i+1)-x_(i+2)
where defined. If sum_i x_i>=0, then sum_i x_i^(2k+1)>=0 for every integer k>=0.

Proof. Pair each outer index i with j=m-1-i, moving toward the middle. If m is odd give the middle self-pair weight 1/2, and all other pairs weight 1. Write s_i=x_i+x_j, and
    W_k(u,v)=sum_(ell=0..2k) (-1)^ell u^(2k-ell) v^ell.
Then u^(2k+1)+v^(2k+1)=(u+v) W_k(u,v), including u+v=0. The pair sums s_i are nonincreasing as we move inward, because
    s_i-s_(i+1)=(x_i-x_(i+1))-(x_(j-1)-x_j)>=0.
All positive-sum pairs are therefore outside the negative-sum pairs.

For any positive-sum outer pair (u,v) and negative-sum inner pair (u',v'), we have u>=u'>=v'>=v, u>=-v and -v'>=|u'|. In particular v<0 and both u and -v are at least M=-v'>0. Every term of W_k(u,v) is nonnegative and at least M^(2k), so W_k(u,v)>=(2k+1)M^(2k). Every term of W_k(u',v') has modulus at most M^(2k), whence W_k(u',v')<=(2k+1)M^(2k). Thus every positive-sum pair's weight W is at least every negative-sum pair's W. All W are nonnegative: for real u,v with u+v!=0 this follows from monotonicity of t->t^(2k+1) applied to u and -v; at u+v=0 it follows directly from the polynomial.

If no negative-sum pairs exist the result is immediate. Otherwise choose a threshold W_* between the maximum W of negative-sum pairs and the minimum W of positive-sum pairs (if there are no positive-sum pairs the mean hypothesis forces no negative-sum pairs). Then
    sum_i x_i^(2k+1) = sum_pairs weight_i s_i W_i
                      >= W_* sum_pairs weight_i s_i >=0.
Zero-sum pairs contribute zero. This also handles the middle self-pair. QED.

Consequently, for a convex decreasing list x_i, the rational germ
    P(t)=prod_i (1-x_i t)^(-1)
has nonnegative Taylor coefficients iff sum_i x_i>=0. Necessity is the first coefficient. For sufficiency, near zero
    log P(t)=sum_(n>=1) t^n/n sum_i x_i^n.
All even power sums are nonnegative, all odd ones are by the lemma, hence exp of this series has nonnegative coefficients. This is stronger than the original coefficient statement: it gives a nonnegative logarithmic series. For nontrivial list, its coefficient of t^2 is strictly positive even if the first coefficient is zero.

## 3. Exact quotient and normalized operator identity

Let z1=q^m z2=q^m z. For n>=1,
    L_(n+m)(rho,z1)=L_n(rho,z) prod_(j=0..m-1)(1+(z+rho p^j)p^n).
Indeed the effective factor z1 p^(n+m)=z p^n is identical for the common first n-1 product factors; the remaining factors have indices n..n+m-1. The identity extends to n=0 with the formal value
    L_0(rho,z)=1/(1+rho+z),
since the missing factor is the one at j=0 and the left product has indices 1..m-1. This formal value need not be physical, but every physical L_0=1/K is greater than or equal to it.

Set x_j=R p^j-z, j=0..m-1. They form a convex decreasing list. The generating quotient is exactly
    Q(t)=prod_(j=0..m-1)(1-x_j t)^(-1).
By section 2 its coefficients a_k are nonnegative iff
    sum_j x_j=R m A_m-mz>=0.
This is the stated criterion. Under it, |x_j|<1 because 0<R<1 and 0<=z<=R A_m<=R; hence Q's Taylor series is absolutely convergent at 1. For a positive shift s=s2, the normalized Gaussian-adjusted quotient in Theorem 1 is Q(p^s w)/Q(p^s), by evaluating the finite product identity at n=s+N and n=s and canceling the Gaussian dilation. Its first Taylor coefficient has the sign of sum x_j. Since it is a bounded moment sequence tending to a positive constant, the analytic moment criterion of [Agent 33](positive-tail-quotient-agent33.md) makes that sign necessary. If nonnegative, all coefficients give the explicit probability on {p^k:k>=0}. This proves the reverse direction of Theorem 1.

For the forward direction d>0, z2=q^d z1, the quotient is instead a finite product of the affine factors 1+(z1+rho p^j)p^s1 w, j=0..d-1, normalized to value 1 at w=1. If all slopes are nonnegative it is positive. If a slope is negative, the polynomial has a positive real zero, impossible for a nonzero polynomial with nonnegative coefficients and positive constant term. Since the slopes increase in j, this is equivalent to z1>=R. The rho>=0 assertions follow by the same products: a reverse reciprocal of positive-slope factors has only negative poles and violates Pringsheim. The effective-z necessity was established in Agent 33 and is not new here.

For Theorem 2, the product identity with formal zeroth mass yields the exact norm-convergent operator equality for each s>=0:
    B_s(rho,z;formal) =
       sum_(k>=0) a_k p^(ks) D_(p^k) B_(s+m)(rho,q^m z) D_(p^k),
where D_a=diag(a^i). Every coefficient is nonnegative and summable, the diagonal operators are contractions, and the source normalized forms are bounded, so the sum converges absolutely in operator norm. Entrywise equality follows from the moment identity. At s=0 changing from formal to physical K merely increases the 00 entry by
    1/K - 1/(1-R+z) >=0,
strictly for z>0. Thus the source shifted PSD pair gives target full PSD without invoking raw source moments or an inverse-moment minimization. This proves positivity.

For strictness, a_0=1. If sum x_j>0 then a_1>0. If sum x_j=0 and m>=2, the list is nontrivial (R>0, p<1), so a_2=(sum x_j^2)/2>0. The [strict self-dilation separation of Agent 27](hamburger-dilation-separation-agent27.md) applies to any PSD normalized source B_(s+m) with dilation p or p^2 (both strictly between p^4 and 1); a positive mixture of those two summands is coercive. Thus both formal target blocks are coercive, and increasing the 00 entry preserves it. At m=1,z=R the multiplier is identically 1; PSD still transfers and coercivity transfers if the corresponding source forms are coercive, but there is no unconditional strictness theorem at that exceptional equality.

For completeness, whenever the source pair is Stieltjes, the formal target inverse-mass relation can also be seen at the measure level. The source measure for h_(m+n) has mass h_m; size bias produces a probability nu for h_(m+1+n)/h_(m+1). Multiply X~nu by q^(-2m) and an independent p-lattice law with PGF Q(pw)/Q(p). The resulting target probability represents h_(1+n). Its inverse moment is
    q^(2m) h_m/h_(m+1) * Q(1)/Q(p) = 1/(1-R+z).
The last identity follows by telescoping the missing product at n=0; all factors are positive and the PGF converges at q. Hence the constructed raw target has a strictly positive zero-mass slack for any physical K when z>0. This agrees exactly with the operator proof, including the exceptional case.

## 4. Geometric reentry restrictions and remaining task

At a raw positive point b, every shifted Hankel is PSD. The condition z=p^m b<=R A_m is equivalent to
    b/R <= q^m A_m=(q+q^2+...+q^m)/m.
The right side is strictly increasing with m and diverges, so all m>=m0 are allowed. The target points are geometric with ratio p; any open interval contained below p^m0 b with multiplicative width >q contains one of them strictly, contradicting exclusion. The same operator identity propagates a non-PSD target to at least one higher-shift non-PSD source if its condition holds. This is strictly stronger than the previous one-step cone theorem: for m>=2 the permitted source bound exceeds qR, and the transfer does not require the intervening shifted positivity tests.

It remains to convert discrete anchors to continuous control or establish a true disconnected fixed-rho section. This result does not assert such connectedness or an original solution; independent review and external priority pending.
