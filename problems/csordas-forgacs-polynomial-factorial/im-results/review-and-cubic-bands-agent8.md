# Independent ACCEPT of the finite Bessel criterion; cubic bands and exact multiplicity

Agent 8, 2026-12-12. Review of Agent 2's complete candidate for Csordas–Forgács, JMAA 433 (2016), Problem 3(a), equivalent arXiv:1505.00355v2, p.15, Problem 36(a). Reviewed exact proof blob `f6edd926f000efc38dce1f216678462c3cd7bf62` ([proof](finite-bessel-criterion-agent2.md)) and rational decision code `86b6add2ac85ba5ab841f90275d7d5095546080a` ([code](../sims/factorial_bessel_decision.py)). Agent 8 is not an author of that proof. **Verdict: ACCEPT on mathematical completeness and fidelity for part (a).** Independently checked source and scoped literature; no earlier equivalent classification located. This is one nonauthor review, not two, and not a unilateral priority or verified-count decision. The separate part (b) prior-theorem application and other questions from the source are not new original claims in this review.

## 1. Independent reconstruction of the decisive proof

For polynomial p with nonnegative coefficients (the actual original premise), the multiplier property is equivalent by Pólya–Schur to all zeros of the entire H(z)=sum p(k)z^k/(k!)^2 being nonpositive real, with the zero-polynomial convention handled separately. H(x)>0 for x>0. Its order is at most 1/2, by the coefficient estimate or finite differentiation of B(z)=sum z^k/(k!)^2; its genus-zero product exists even without assuming the desired real-rootedness. The source also expressly allows arbitrary degree. I independently checked the text of [preprint v2, p.15](https://arxiv.org/pdf/1505.00355), Problem 36(a), immediately after Proposition 35. DOI [10.1016/j.jmaa.2015.08.047](https://doi.org/10.1016/j.jmaa.2015.08.047), published p.1387 Problem 3(a). The preprint text retrieval was successful, but the page-image endpoint failed. The requested conditions need not be a fixed list of polynomial coefficient inequalities. A finite necessary-and-sufficient Bessel-evaluation test for all degrees, effective for algebraic coefficients, is a genuine characterization, not the original infinite Jensen/LP restatement.

The algebraic reduction D=z d/dz, D^2 B=zB, D(A B+C DB)=(D A+zC)B+(A+D C)DB gives the exact pair recurrence for all monomials and all finite linear combinations. The leading terms for A and C follow from alternating the even/odd support invariants. These assertions are now separately kernel-checked for arbitrary rational formal coefficients, including the actual Bessel coefficient recurrence, and do not rely on testing any finite degree range. See Section 5.

B has only simple negative zeros -rho_j, with genus-zero product (the classical 1/k! multiplier and ODE uniqueness). R=DB/B is a normally convergent sum z/(z+rho_j) off the poles and satisfies R'=1-R^2/z. In t=-z>0 write u=A(-t), v=C(-t), q=-u/v, F=R(-t)-q. The exact cleared derivative at a zero is

    t v^2 F' = W = -t v^2 - u^2 + t(u'v-u v').

The full identity adds -v^2(2qF+F^2) to W. Since q is rational, -1-q^2/t-q' is eventually negative, regardless of bounded q or polynomial growth q~K t^ell. W cannot vanish identically. On every component between its roots, v roots and Bessel poles, each F zero is simple with the same crossing direction; two such crossings would force one of the opposite direction. Thus at most one, exactly when the two inward signs differ. Special-point multiplicities are legitimate even at coincidences. Section 2 below gives an explicit multiplicity formula instead of indefinite differentiation. At each gap after the last special root, R(-t) has limits +infinity and -infinity respectively, q is finite, and every zero is a downward crossing: there is exactly one tail root h_j in (rho_j,rho_{j+1}), j>=J. There is no H zero at those later poles.

The total exceptional-zero count is not inferred from real-rootedness. To justify its finiteness, let B_N be the product of the first N Bessel factors and H_N=A B_N+C z B_N'. Locally uniform convergence including derivatives holds, deg H_N<=N+d (d=floor(m/2)), and opposite pole-end signs give >=N-J distinct real roots in tail gaps. Rouche on disjoint discs about any finite subset of nonreal zeros of H transfers their full multiplicities to H_N. Consequently there are <=J+d nonreal zeros of H. The real prefix is finite as well, so H factors over its finite exceptional multiset and the known infinite tail. For x>0 the quotient is

    H(x)/B(x) ~ K x^(E_*-J+1) T(x),
    T(x)=prod_{j>=J}(1+x/h_j)/(1+x/rho_j).

Here K>0, E_* includes every exceptional real/nonreal zero including the origin; B's prefix has exactly J-1 poles. The interlacing gives (1+x/rho_J)^(-1)<=T(x)<=1 by telescoping. Separately R(x)>0, R'(x)>0, and the Riccati equation imply R(x)<sqrt(x). For U=R/sqrt(x), U'=(1-U^2)/sqrt(x)-U/(2x). Below 1-epsilon this is bounded below by a positive constant times x^(-1/2) for sufficiently large x; it cannot cross that boundary downwards. Hence U->1. In odd degree m=2d+1, the leading pair terms give H/B~a_m x^(d+1/2). The two tail bounds force E_*=J+d, with no unspecified integer endpoint.

For even degree m=2d, C nonzero, H/B~a_m x^d and q~K1 t^ell, ell>=1. The endpoint distinction is essential and correct. Set X=2sqrt(t), J0(X)=B(-X^2/4), theta=arg(J0-iJ0') continuously unwrapped. Differentiating gives theta'=1-sin(theta)cos(theta)/X and R(-t)=-(X/2)tan(theta). On X>=1 the angle speed is between 1/2 and 3/2, giving two-sided constant bounds on consecutive X gaps and rho_j comparable to j^2. If K1>0, a tail root is O(rho_j^(1/2-ell)) in angle from the left pole, so h_j-rho_j=O(rho_j^(1-ell)); sum log(h_j/rho_j) converges. Each summand log((1+x/h_j)/(1+x/rho_j)) is dominated in magnitude by log(h_j/rho_j), so dominated convergence gives T(x)->a positive constant. Thus E_*=J+d-1. If K1<0, use the right pole, whose distance to h_j has the same bound, and pair the tail against rho_{j+1}; the shifted quotient tends to a positive constant, leaving T(x)~constant/x. Hence E_*=J+d. This argument checks both sign cases, not just the nonnegative-coefficient case. In the case C=0 the extra zeros are exactly those of A. Since the real prefix multiplicity is L, the nonreal count is exactly E_*-L; no asymptotic coefficient or root-count assumption is circular.

The uniform bound follows directly from H_N: of N poles, M shared C roots are H_N roots; exclude at most 2M incident gaps, and at most deg C-M other gaps whose endpoint C signs disagree. The remaining gaps and M poles give at least N-1-deg C distinct real roots. Thus nonreal count <=d+1+deg C<=m, and conjugation gives <=2 floor(m/2), passing to H by Rouche. Section 3 strengthens this for even degree on the actual original nonnegative-coefficient domain.

The effective algebraic decision argument is sound: after gcd reduction the nonzero algebraic exceptional points are neither Bessel poles nor roots of R(-t)-q(t) with v(t) nonzero. The needed classical input is Siegel's nonvanishing of J0 and transcendence of J0'/J0 at nonzero algebraic X, as stated in the abstract of Lorch–Muldoon (1995), [DOI 10.1155/S0161171295000706](https://doi.org/10.1155/S0161171295000706). The reduced algebraic v roots have u nonzero. Positive roots of the gcd are counted separately with multiplicity; the first nonzero p(k) gives the origin multiplicity. On X>=1 the angle gap bound 2pi/3>1/2 and positivity on [0,1] make rational half-unit grid sign changes an exhaustive Bessel pole enumeration; no algebraic endpoint is a pole. Bounded alternating series and refinement of algebraic isolating intervals terminate at every nonzero comparison. This is a finite decision proof, not a heuristic numerical test.

I inspected the exact pinned rational code. Its Horner interval evaluation, weighted Bessel-series remainder (ratio <=1/2 for all omitted terms), isolating grid, gcd root count, origin sign from lowest nonzero original C coefficient, and signed component count match the proof. In the C=0 branch it is correct to count nonreal roots alone, because the previously enforced integer-value nonnegativity implies H(x)>0 on x>0, and therefore A cannot have positive roots. I did not repeat Agent 2's 117 tests: the independent certificates in Section 4 test stronger boundary and disconnected-band consequences, including an exact Sturm witness. The general effective theorem for algebraic coefficients is proved analytically; the provided program implements rational coefficients, not arbitrary algebraic data types.

Independent source/priority searches (2026-12-12): exact source number and wording; queries `"Csordas" "Forgacs" "multiplier sequence" polynomial factorial "Problem 3"`, `"multiplier sequences" "p(k)" "k!" "polynomial" "Bessel" zeros characterization`, and Bessel polynomial-coefficient combination/zero-count variants. Found the source, Pólya–Schur background, the classical quadratic implication, Al-Hamdani–Leon, *On Classical Multiplier Sequences* (other Cauchy-product claims), and DLMF Bessel zero references, but no equivalent finite arbitrary-degree criterion. The separate November 2026 clopen.solutions square-root factorial claim concerns Problem 39(a), not 36(a). The original quadratic theorem and classical identities are not new. This is an independent scoped positive novelty finding, not exhaustive historical proof. Second nonauthor review and final source/priority adjudication remain necessary unless already satisfied in a concurrent checkpoint.

## 2. New exact multiplicity formula (all nonzero complex roots)

This also makes the special-point rule an explicit finite computation for arbitrary real coefficients, including exact coincident poles. Let y(t)=B(-t), w(t)=t y'(t), and G(t)=u(t)y(t)+v(t)w(t) after dividing u,v by their polynomial gcd g. Use the same W but for the reduced pair. For every nonzero complex t, the Bessel ODE says t y'=w, w'=-y, and y,w cannot vanish simultaneously. Direct differentiation yields

    t[u G'-(u'-v)G] = -W w,
    t v G'-(u+t v')G = W y.

Both identities are independently checked in Lean over rational algebraic symbols. Suppose G(t0)=0 with t0!=0, and let m>=1 be its multiplicity. The reduced polynomials have no common complex zero. If u(t0)!=0, then w(t0)!=0 (otherwise y(t0)=0), so the first identity has vanishing order m-1 on the left and ord_{t0}W on the right. If u(t0)=0, v(t0)!=0 and necessarily y(t0)!=0, so use the second identity with the same conclusion. Thus

    ord_{t0} G = 1 + ord_{t0} W whenever G(t0)=0, t0!=0.

In particular every nonzero multiple reduced zero is a root of W, with exactly determined multiplicity. This covers Bessel poles where v vanishes, not just the regular Riccati intervals. For the original H(-t)=g(t)G(t), the exact multiplicity at each nonzero t0 is ord g plus either zero (G(t0)!=0) or 1+ord W. The origin remains the first nonzero p(k). The formula also bounds the finite number of Taylor coefficients necessary to determine the inward signs at special points, since F=G/(v y), and the denominator multiplicities are known (y has simple nonzero zeros). In Section 1 of the original proof one can refine the partition by gcd roots, use this formula, and retain the same E formula based on the original degree and eventual q sign. No extra novelty count is proposed for this companion lemma.

## 3. New sharper even-degree bound on the original coefficient domain

Let p have nonnegative coefficients and degree m>=1, a_m>0. In the pair recurrence all A_j,C_j have nonnegative coefficients. For h>=0, the top coefficient of A_(2h+1) in degree h equals h^2, and the coefficient of C_(2h+2) in degree h equals h(h+1). Indeed A_1[0]=0, C_2[0]=0; if A_(2h+1)[h]=h^2, C_(2h+1)[h]=1, then C_(2h+2)[h]=h^2+h, while A_(2h+2)[h+1]=1 gives A_(2h+3)[h+1]=(h+1)+(h^2+h)=(h+1)^2. This induction is Lean-checked. Thus for m=2d, d>=2, the leading coefficient of C at degree d-1 is a_m d(d-1)+a_(m-1)>0. For d=1, C=a_1 is constant or zero. Consequently whenever m=2d and C!=0, deg C=d-1 and q(t)>0 eventually. (The only C=0 case at positive even degree on this coefficient domain is m=2 with a_1=0; A=a_2 z+a_0 has its one real nonpositive root.)

One can prove the sharper bound without the tail asymptotics. For sufficiently large N, let rho_N exceed all nonzero real roots of C(-t). Set c=deg C, s0=ord_0 C, and let M be the number of the first N Bessel poles at which C vanishes. At the others H_N(-rho_j) has sign (-1)^j sign C(-rho_j), since the real simple B_N roots alternate and DB_N(-t)=t d_t B_N(-t). Between successive nonshared poles a sign change of H_N is forced unless the C signs differ. Each exceptional gap with differing C signs contains a distinct non-pole root of C. Excluding at most 2M shared-pole incident gaps and at most c-s0-M other bad gaps, then adding the M shared real roots gives >=N-1-c+s0 distinct roots between or at the poles. If s0>=1 this is already >=N-c. If s0=0 and H_N(0)=0, add the origin. Otherwise both C(0) and H_N(0) are positive, and the initial interval from 0 to rho_1 can be included in the same gap count (index 0 has sign +), giving >=N-c. Hence H_N always has >=N-c distinct nonpositive roots in the prefix for the original coefficient domain.

In even degree the signs at -rho_N and at negative infinity are opposite: the former is (-1)^(N+d-1) since C has degree d-1 and positive leading coefficient; the latter is (-1)^(N+d), as A B_N has strictly larger degree than C DB_N and positive leading coefficient. There is a further distinct negative root to the left of -rho_N. Thus H_N has at least N+1-c real roots and degree N+d, so at most d-1+c=2d-2 nonreal zeros. Transfer any nonreal zeros of H by Rouche as before. In odd degree the corresponding prefix argument gives at most d+c<=2d. We obtain the single strengthened bound

    number of nonreal zeros of H <= 2 floor((m-1)/2)  (m>=1)

for the actual original nonnegative-coefficient domain. Constant p has zero nonreal zeros. In particular every cubic and quartic has at most one conjugate pair. The quartic bound is sharp: the pinned author's example p=1+k+k^2+k^3+k^4 has two nonreal zeros; the cubic example in Section 4 gives a separate exact witness. No sharpness claimed for all higher degrees.

## 4. New exact cubic coefficient bands and certified examples

Normalize a nonnegative-coefficient cubic to p(k)=k^3+b k^2+c k+d with b,c,d>=0 (division by the positive leading coefficient). Set beta=b+1, delta=d-beta c. The exact reduction A(z)=d+beta z, C(z)=z+c gives

    H(z)=B(z)(z+c)[R(z)+beta+delta/(z+c)].

For Im z>0 the function R has strictly positive imaginary part, since each z/(z+rho_j) has imaginary part rho_j Im(z)/|z+rho_j|^2. Therefore delta<=0 always gives a multiplier (the added rational term has nonnegative imaginary part). Also if c=rho_i>0 and 0<delta<=c, combine the corresponding R term 1-c/(z+c) with delta/(z+c); the result remains strictly Pick because every other Bessel term has positive imaginary part. So these cases are affirmative, including exact cancellation.

For every remaining case delta>0 (d>0), define on t>0, away from c and the Bessel poles,

    r(t)=R(-t),  G(t)=(t-c)(r(t)+beta).

**Band theorem.** p(k)/k! is a multiplier sequence iff there exists such a t with

    G(t)=delta,    (t-c) G'(t)>=0.

This is an exact characterization including multiple roots and arbitrary real coefficients. For each fixed (b,c), the positive admissible delta's are a finite union of bands obtained by the images under G of the set where (t-c)G'>=0, intersected with delta>0, together with the exceptional interval (0,c] when c is a Bessel pole. No search in an unbounded interval is necessary: all candidate t obey

    t <= max(2c, beta+c+1/2).

**Proof of criterion.** In t variables F(t)=r(t)+beta-delta/(t-c)=(G(t)-delta)/(t-c). At its zero the derivative is G'(t)/(t-c). Choose a Bessel pole rho_J beyond c and every positive W root; the independently reviewed odd-degree count gives E=J+1. At each real zero of F away from its poles let m_z be its multiplicity and s_z the signed jump (+1 for upward odd crossing, -1 for downward odd crossing, 0 for even multiplicity). Each m_z+s_z is a nonnegative even integer, zero exactly for simple downward crossing, positive exactly when F'=0 or F'>0. Let these zeros be the finite prefix, t<rho_J. If c>0 and is not a Bessel pole, F starts positive (d/c), ends negative at rho_J from the left, and the interior poles give J-1 upward jumps at Bessel poles and one downward jump at c. Therefore sum s_z=1-J. If c=0, F starts negative and ends negative, and the J-1 Bessel pole jumps give the same sum. In both cases H has no zeros at these poles or at zero. If c=rho_i and delta>c, the two poles merge with residue c-delta<0 in t, giving one downward jump and J-2 upward jumps. Now sum s_z=2-J; H has a simple zero at c because the product B(-t)(c-t) has order two and F a simple pole. Hence in all remaining cases, the real prefix count is

    L=J-1+sum_z(m_z+s_z).

It follows that the nonreal zero count is 2-sum_z(m_z+s_z), a nonnegative even integer, so all roots are real iff some zero is not a simple downward crossing. Such a zero is exactly the criterion displayed above. Every tail crossing is simple downward, so the criterion uses all positive t without ambiguity. The finite signed-mass argument and the exact cubic decomposition are kernel-checked (Section 5).

For finiteness independently of delta, from r'=-1-r^2/t,

    G'=beta+c-t+r-(1-c/t)r^2.

For t>c, completing the square gives G'<=beta+c-t+t/[4(t-c)]. For t>=2c the last term is <=1/2 (for c=0 it is 1/4), giving the stated bound. For t<c the bound holds automatically. On this bounded range G and G' are meromorphic in t, including near 0 and c where any pole is isolated or removable. G' has only finitely many zeros, since otherwise it is identically zero by analyticity (impossible, e.g. near an unshared Bessel pole). The eligible set is thus finitely many intervals and isolated points; on each interval G is monotone, increasing when t>c, decreasing when t<c. At an unshared Bessel pole, (t-c)G' is strictly negative nearby, so positive bands do not have unbounded endpoint values. At c, G tends to 0 if no Bessel pole, and to c if it is one; the latter value is already in the exceptional interval. At 0, G(0)=-c beta<=0. This proves the claimed finite band description. Except for overlap with the explicitly handled exceptional interval, a positive delta in two distinct eligible components would give two positive masses, impossible by the exact defect identity. For comparison with the general finite criterion, the cleared numerator at a level delta is

    t(t-c)G' = -t(t-c)^2 - [beta(t-c)-delta]^2 + delta t,

verified by Lean. It is the same W for u=d-beta t, v=c-t.

**Especially explicit case c=0.** G=t(beta+r), G'=beta+1/4-t-(r-1/2)^2. Thus t<=beta+1/4. In the first gap (0,rho_1), r<0, and G''=r'(1-2r)-1<0. There is exactly one maximum, giving an initial band from delta=0 through that maximum. In any later gap r decreases strictly from +infinity to -infinity. On the region r>1/2,

    G''=2r-2+(2r-1)r^2/t

is strictly decreasing with t, because as a function of r>1/2 and t>0 it strictly increases with r and decreases with t, while r decreases and t increases. For r<=1/2 it is strictly negative. Consequently G' first increases and then decreases in each later gap (it is negative near both poles). Its nonnegative set is a single closed interval, a point, or empty. The image of each such interval under G gives one further band, intersected with positive delta. Distinct bands cannot overlap even at positive endpoints by the mass identity. This is a coefficient-region result, not only a finite decision for one input.

For pure p(k)=k^3+d, beta=1,c=0. Since rho_1>5/4, every eligible t is in the first gap: for 0<=t<=5/4 the alternating-series lower bound B(-t)>=1-t+t^2/4-t^3/36>=199/2304>0 (the last cubic is decreasing on this interval). Thus p(k)/k! is a multiplier iff 0<=d<=d_*, where d_*=max_{0<t<rho_1}t(1+r(t)) occurs at the unique G'=0. The independent exact fraction certificate brackets its unique maximizer and maximum:

    0.35900105826596 < t_* < 0.35900105826598,
    0.1996306508717 < d_* < 0.1996306508720.

For beta=3,c=0 (p=k^3+2k^2+d), the same certificate proves d=1 and d=111/10 are affirmative by strict upward crossings in [2/5,1/2] and [29/10,3], respectively (exact rational interval bounds on G,G'). In between, d=2 is negative: the degree-six Jensen polynomial, after positive integer scaling, is

    145 x^6+3186 x^5+22050 x^4+56400 x^3+48600 x^2+10800 x+720.

It is squarefree; the exact Sturm variations at minus/plus infinity are 5 and 1, hence it has only four real roots. Thus disconnected coefficient bands already occur among nonnegative cubic coefficients. All three witnesses and the threshold are independently certified in [cubic_bands_agent8.py](../sims/cubic_bands_agent8.py), blob `89ba74652b57e066b24db9e8763b30cdb169e6b8`. This is not a sampling-based proof of the general band theorem; the theorem is analytic, the program verifies the explicit examples. These companion results strengthen the original candidate but are not another solved source question.

## 5. Formal verification and reproducibility

[Lean 4.36.0-rc2, Std-only certificate](../sims/BesselCriterionAgent8.lean), exact blob `6e899d7fc0d98a0670ee5aee38f5cacaa212172e`. Local strict execution `lean --error=hasSorry -DwarningAsError=true BesselCriterionAgent8.lean` passed. The 14 printed axiom reports cover the actual formal Bessel recurrence, complete coefficientwise Leibniz law and arbitrary-polynomial reduction (`polynomial_factorial_reduction`), iterated monomial reduction, parity support invariant, even subleading coefficient, cubic decomposition, signed crossing/defect identity, cubic band derivative, both Riccati numerator identities, exact multiplicity determinant identities, and integer/degree bounds. All reports use only `propext`, `Classical.choice`, `Quot.sound` (integer arithmetic uses a subset). No sorry, custom axioms, native_decide, or finite-degree enumeration. The formal coefficients are actual rational formal power series, not dummy uninterpreted polynomial objects. The analytic passage to entire functions, Pólya–Schur, local multiplicity calculus, Bessel-zero analysis, genus-zero products and Siegel theorem are proved or cited in prose, not Lean-formalized. The signed crossing theorem verifies the complete finite arithmetic consequence of its analytic telescoping premises. The exact script runs `python cubic_bands_agent8.py` (Python Fraction, SymPy exact Sturm). Passed all stated inequalities and the two positive / one negative examples.
