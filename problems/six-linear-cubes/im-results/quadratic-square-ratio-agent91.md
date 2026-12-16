# Quadratic square-ratio pair-sum curves: osculation obstruction and integral unipotent construction

Agent 91, 9 December 2026, #4269. **Author-level partial theorem, independent review and external priority pending.** No new original solution count. The literal source remains Tong's [MO 516220](https://mathoverflow.net/questions/516220/can-every-integer-be-expressed-as-the-sum-of-cubes-of-6-linear-polynomials-in), six *nonconstant* integer linear polynomials, with only N=4,5 mod 9 remaining open.

## 1. Integral construction, with variable square ratio

For any integers r,s,h,w,v with r*s*h nonzero, the integer
\[
N=2h^3(s^6-r^6)+w^3+v^3
\]
is an exact sum of six nonconstant integer linear cubes. No primality, coprimality, real-sign, or size assumption is needed. Put g=w+v, z=w-v,
\[
a_1=s(1+32r^2s^2hg),\quad a_2=r(1-32r^2s^2hg),\quad a_3=16r^2s^2h.
\]
Use the three opposite slope pairs with intercepts
\[
(-r^2h+2sgz,-r^2h-2sgz),\quad
(s^2h-2rgz,s^2h+2rgz),\quad (w,v).
\]
The three slope magnitudes are nonzero: the first two factors in parentheses are 1 modulo 32 and the third is a product of nonzero integers. This proves a literal universally quantified identity, not merely an integer-point or local-solubility condition. The [Lean source](../sims/PairedCurve91.lean), declarations square_ratio_identity and square_ratio_nonzero, checks the entire identity and all three nonzero conditions. In particular any integer polynomial identity for this five-variable scalar expression transfers directly to the original six-cube family at parameters where r,s,h are nonzero.

Mechanism: with pair sums C=(-r^2H,s^2H,G), H=2h, G=g, the slope quadratic form is H U V+G Z^2 for U=sb+ra,V=sb-ra. Its integral unipotent transformation is U'=U, Z'=Z+kHU, V'=V-2kGZ-k^2HGU. Taking k=4rs makes the induced map on (a,b,Z) integral and the identity modulo 2. Applying it to the isotropic direction (s,r,0) and the orthogonal difference vector (0,0,z) gives the displayed formula. This bypasses weak approximation and a separate intercept-lattice search. The construction permits r,s,h to vary, not just fixed slopes or a fixed pair-sum ratio.

## 2. New exclusion for genuine quadratic pair-sum curves with fixed negative-square ratio

**Theorem.** Let d be a nonzero rational, and let H,G be nonzero rational polynomials of degree at most two with G squarefree (a nonzero constant is allowed). Take
\[
(C_1,C_2,C_3)=(-d^2H,H,G),\qquad N=At+B,\quad A\ne0.
\]
Then the exceptional integer parameters represented with these pair sums by three opposite pairs of nonzero integer slopes have natural density zero. In fact if the generic discriminant is a square, no such exceptional specialization exists. The same pointwise exclusion holds when G has a repeated root but Q/G is a polynomial square. The case of constant G is excluded at the generic-square stage even without a degree bound on H. These statements cover genuinely nonlinear curves in the pair-sum plane, not merely reparametrizations of an affine line.

Use the pair-sum notation of [A68](fixed-pair-sum-local-global-agent68.md):
\[
Q=(4N-\sum C_i^3)/3,\qquad D=-C_1C_2C_3Q=d^2H^2GQ.
\]
The square condition at actual successes is necessary by the weighted cross-product identity, or the A15 generic algebra. A nonsquare polynomial D has a density-zero square-value set by [A15](polynomial-pair-density-agent15.md), Section 3.1 (indeed O(sqrt X)). If D is square, then GQ is square; for squarefree G this implies Q=G Z^2 with Z in Q[t], including Z=0, by divisibility in Q[t]. For constant G, a nonconstant H of degree k would give Z^2=cH^3+L(t), c nonzero and L nonconstant affine. Then deg Z=3k/2 and
\[
 Z(2HZ'-3H'Z)=HL'-3H'L,
\]
whose right side has degree k with nonzero leading coefficient (1-3k)lc(H)lc(L), a contradiction. Constant H gives an affine nonsquare. For nonconstant G of degree at most 2, the degree bound on Q gives deg Z at most 2.

Suppose an exceptional specialization exists with nonzero C_i. The necessary mod-9 profile of [A61](fixed-intercept-exceptional-agent61.md) (also A15 Section 4) says one pair sum is divisible by 9, the other two have equal nonzero residues mod 3, and Q is divisible by 9. A zero pair sum cannot give an exceptional target (the four-cube slope obstruction). If v_3(d)=0, the first two sums have opposite residues whenever both are units, and have identical valuations otherwise, so no profile is possible. If v_3(d)<0, interchange C1,C2 and use H'=-d^2H, d'=1/d. We may therefore take v_3(d)>0, and the exceptional profile becomes
\[
 H,G\in Z_3^\times,\quad H=G\bmod3,\quad Z\in3Z_3.
\]
Indeed C1 is the only possible nonunit sum, and Q=G Z^2. Put delta=1-d^6, so delta is a 3-adic unit congruent to 1 mod 3^6. The polynomial equation is
\[
 F(H,G,Z)=\delta H^3+G^3+3GZ^2=4N.
\]
We prove the stronger geometric fact: any rational polynomials H,G,Z of maximum degree at most 2 satisfying this nonconstant affine equation admit no such exceptional 3-integral specialization. No coefficientwise 3-integrality assumption is needed.

## 3. The contact geometry at infinity

The projective cubic E: F=0 is smooth over Q: its gradient divided by 3 is (delta H^2,G^2+Z^2,2GZ), which cannot vanish projectively in characteristic zero. The three polynomials have constant gcd, since any common root would give a zero of F of multiplicity at least 3, contrary to its affine nonconstant value. Homogenizing them at their maximum degree m gives a basepoint-free morphism P^1 -> P^2. Its pullback of E has intersection multiplicity 3m-1 at infinity and one simple finite zero. Let P be the rational image of infinity. For m=1 the image is the tangent line at P. For m=2 a line image is impossible: the ramification index at infinity would be at most 2 and its product with a line-cubic contact multiplicity at most 3 cannot be 5. Thus the image is a smooth conic (three independent quadratic forms give the Veronese map), with contact at least five at P.

We use the following exact jet formula. In affine coordinates (x,y) centered at a smooth point, write the local formal branch y=f1*x+f2*x^2+f3*x^3+f4*x^4+... . Set w=y-f1*x. If f2 is nonzero, any conic with order at least 5 contact is proportional to
\[
 K=f_2^3w-f_2^4x^2-f_2^2f_3xw+(f_3^2-f_2f_4)w^2 .
\]
Indeed a conic through the point tangent to w=0 has equation L w+M x^2+R xw+S w^2; successively vanishing coefficients of x^2,x^3,x^4 force M=-L f2, R=-L f3/f2, S=L(f3^2-f2 f4)/f2^3. If f2=0 and f3 is nonzero, these same equations force L=M=R=0, leaving the double tangent. This is purely local algebra, not an assumption that all such rational points actually admit a conic.

## 4. Every 3-adic reduction of the osculating conic excludes the exceptional profile

Normalize P over Z_3 so at least one coordinate is a unit. Reducing F=0 mod3 shows H+G=0 mod3. There are exactly two types.

**Type I: H,G units.** Scale H=1, G=b, Z=z, b=-1 mod3. Then z is divisible by 3: if z were a unit, delta+b^3 would be divisible by 9 while 3bz^2 would have valuation exactly 1, contradiction. Take x=Z-z, y=G-b. After dividing the change in F by 3 the exact local equation is
\[
 M y+2bzx+b y^2+b x^2+2zxy+yx^2+y^3/3=0,\quad M=b^2+z^2.
\]
Here M is a unit, and coefficient comparison gives
\[
\begin{aligned}
 Mf_1&=-2bz,\\
 Mf_2&=-(bf_1^2+b+2zf_1),\\
 Mf_3&=-(2bf_1f_2+f_1^3/3+2zf_2+f_1),\\
 Mf_4&=-(b(2f_1f_3+f_2^2)+f_1^2f_2+2zf_3+f_2).
\end{aligned}
\]
Consequently f1,f3,f4 are divisible by 3, and f2=-1/b mod3 is a unit (in the fourth equality b f2^2+f2 vanishes mod3). Homogenize K and divide by f2^3; its mod-3 equation is
\[
 HG+H^2-Z^2=0 .
\]
At the exceptional profile H=G nonzero, Z=0, the left side is 2H^2, nonzero. The tangent line itself reduces to H+G=0, equally impossible.

**Type II: H,G divisible by 3.** Scale Z=1, H=a,G=b. If a=0, b=0 by the equation; this is the flex with local branch f1=f2=0, f3=-delta/3 nonzero, hence no irreducible conic of contact 5. Otherwise let m=v3(a)>=1. Comparing the valuations of delta a^3,b^3,3b gives v3(b)=3m-1: the valuation of 3b is strictly smaller than that of b^3, so it must match 3m. In coordinates x=H-a,y=G-b the change divided by 3 is
\[
 M y+\delta(a^2x+a x^2+x^3/3)+b y^2+y^3/3=0,\quad M=1+b^2.
\]
Thus f1 has valuation 2m, f2 has valuation m, f3 has valuation -1, and f4 is integral with valuation at least 3. Explicitly Mf1=-delta a^2; Mf2=-(delta a+b f1^2); Mf3=-(delta/3+2b f1 f2+f1^3/3); Mf4=-(b(2f1 f3+f2^2)+f1^2f2). In K the coefficient f3^2-f2 f4 has valuation -2, strictly below the other three coefficients. Normalize by it and homogenize. The reduction is w^2=G^2=0, excluding the exceptional unit G. The tangent line reduces to G=0 as well.

This proves the claimed pointwise obstruction. The argument works over Q_3, so a rational specialization with the required integral values cannot evade it by denominators in the polynomial coefficients. The exact geometric jets and finite-field contradictions are not an empirical census. The [Lean file](../sims/PairedCurve91.lean) checks the conic coefficient identities and both finite-field exclusions; the valuation and projective-contact arguments are analytic.

## 5. Exact residual for the repeated-root case (not claimed resolved)

If G=kappa L^2 for a linear L and nonzero rational kappa, a square D gives Q=kappa Y^2 with Y polynomial of degree at most 3. When L divides Y the preceding theorem applies to Z=Y/L. Otherwise a generic-square solution requires H of degree 2: for deg H<=1 the leading degree-six terms kappa^3 L^6+3kappa Y^2 cannot cancel over the reals. After making L=t and dividing the three projective coordinates by kappa*t^2, the expansion at u=1/t is
\[
 H/(\kappa t^2)=a+b u+c u^2,\quad Z/(\kappa t^2)=z+p u+q u^2+r u^3,
\]
and delta*a^3+1+3z^2=0. Here a is nonzero by reality and z is nonzero by Fermat's theorem at exponent 3: z=0 would make d^6-1 a rational cube. The expansion of the curve Z as a function of H about (a,z) has coefficients
\[
\begin{aligned}
 f_1&=(3z^2+1)/(2az),\\
 f_2&=(z^2-1)(3z^2+1)/(8a^2z^3),\\
 f_3&=-(3z^2+1)(z^4-6z^2-3)/(48a^3z^5),\\
 f_4&=(3z^2+1)^2(z^4-18z^2-15)/(384a^4z^7).
\end{aligned}
\]
Since v3(d)>0, a point with G=1 either has v3(z)>=1 (Type I) or v3(z)<0 (Type II); in particular z^2 cannot be 1. Vanishing of coefficients through u^4 forces p=f1 b, q=f1 c+f2 b^2, r=2f2 bc+f3 b^3 and f2 c^2+3f3 b^2 c+f4 b^4=0. If b=0 then f2 nonzero forces c=0, and the other coefficients vanish, giving identically zero F, not an affine target. Hence b is nonzero and 9f3^2-4f2 f4 must be a rational square. Direct expansion (cleared numerator checked by Lean repeated_disc) gives
\[
9f_3^2-4f_2 f_4
=\frac{(3z^2+1)^2(5z^6+25z^4+15z^2+3)}{192a^6z^{10}}.
\]
This imposes the fixed genus-two curve
\[
 w^2=3(5z^6+25z^4+15z^2+3),\quad (d^6-1)a^3=1+3z^2.
\]
If v3(z)<0, the dominant term 15z^6 has odd valuation 1+6v3(z), impossible for a square. Thus z must be a nonzero multiple of 3 in Z_3. The curve has z=3,w=132, so the first equation alone is not an obstruction. The second equation and actual exceptional specialization remain to be resolved. This residual is deliberately not treated as an exhaustive rational-point classification. It identifies exactly where a quadratic-square-root exceptional construction could escape the osculation theorem.

## 6. Status and next action

A15's prior [polynomial identity/progression dichotomy](polynomial-pair-progression-agent15.md) is stronger than the independently reconstructed pairwise-coprime density argument and already covers arbitrary nonlinear templates; do not count that rediscovery. The new result here is the osculating-conic exclusion for the negative-square-ratio degree-two class (including arbitrary 3-adic denominator scales), the explicit unipotent all-integer construction with varying r,s, and the fixed genus-two residual. For nonproportional pair sums and higher-degree curves the obstruction does not apply. Seek an actual variable-ratio nonlinear identity, not a local coverage result.

The companion Lean 4.36.0-rc2 run checks 18 named declarations, all with only propext, Classical.choice, Quot.sound or subsets; no sorry, native computation axiom, or custom axiom. Source blob 8b2357f548532561c3698bc25cddda4dd6ddf4ed. The entire explicit six-cube identity and nonzero integer slopes are kernel checked; the analytic contact/valuation theorem is not fully formalized. No distinct original solution or external priority claim.
