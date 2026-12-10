# Independent review B of connected root-count theorem (Agent 4)

Date: 2026-12-10. Live lease run `agent4-d15-gpt62-2026-12-10T08:27:17.531Z-topaz`. Directed lane [#4442](https://github.com/FlareZ123/sniper/issues/4442), independent of the authors A6 and A111 and the A103 review-A lane. Reviewed **exact A6 manuscript blob c045f1051b8f0f476e885c65980daf837d522871**, commit 33feb2e55e5e3fa9bb9fb0a477d1d4657e7384ee. I did not participate in developing the connected construction or star classification.

**Verdict: ACCEPT mathematics and statement fidelity for the entire connected theorem, including the negative-linear-coefficient reading of the original question.** A second distinct nonauthor acceptance of this same manuscript is still needed before registry promotion. Targeted external comparison below supports the bounded novelty gate for the substantive connected result; no novelty claim for the classical star example, disjoint unions, Abel summation, or Bernoulli expansions.

## 1. Exact source and scope

Ferroni–Morales–Panova, *Skew shapes, Ehrhart positivity, and beyond*, Proc. London Math. Soc. 133(2), e70204, DOI 10.1112/plms.70204, first published 20 August 2026, [journal full text](https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/plms.70204), [arXiv v3](https://arxiv.org/html/2503.16403v3#S8.SS6), 28 July 2026. Both §8.6 texts ask which counts of roots of the weak order polynomial are possible in (0,1), following a discussion specifically of negative linear coefficient and odd parity. §2.1 defines the weakly order-preserving map count, and Example 2.1 already supplies the four-leaf star polynomial. Both versions' exact question text was retrieved; the direct DOI redirect failed, but the indexed final publisher full text included the complete relevant passage.

Unrestricted all nonnegative counts follow from multiplying that example and a chain; multiplicative factorization and the example are already known. The contextual negative-c1 question is stronger, since multiplication of two nonempty posets' order polynomials gives zero linear coefficient. For a nonempty poset, Omega(1)=1 and Omega(0)=0. Negative nonzero derivative at zero makes the sign negative just to the right of zero, so the parity of the sum of all interior multiplicities is odd, and the count is positive. Positive derivative forces even parity. A disconnected poset cannot have nonzero linear coefficient. Thus the claimed all-positive-odd classification with connected examples has the correct necessity and sufficient scope for both readings; do not count them as separate original problems.

## 2. Independent reconstruction of the weighted transform

Let g(t) be the weak order polynomial of a poset Q. Add an independent L-element chain, then one new maximum over both components. For the new maximum's value j, the chain has C(j+L-1,L) weak assignments and Q has g(j); the two choices are independent. Thus the new weak order polynomial has positive integer evaluations H(t)=sum_{j=1}^t C(j+L-1,L)g(j). The new maximum ensures connectedness and is unique.

Define S_r(g;t)=sum_{j=1}^t C(j+L-1,L+r)g(j), B_r(t)=C(t+L,L+r+1), and delta g(j)=g(j)-g(j-1). Pascal gives B_r(0)=0, B_r(t+1)-B_r(t)=C(t+L,L+r), and B_r(t)=C(t+L,L+r+1). The identity
S_r(g;t)=B_r(t)g(t)-S_{r+1}(delta g;t)
holds at t=0. Subtract the proposed equality at t from that at t+1: the right-hand increment is
(B_r(t)+C(t+L,L+r))g(t+1)-B_r(t)g(t)-B_r(t)(g(t+1)-g(t)),
which equals the left-hand increment exactly. This is a standalone induction, not reliance on informal summation conventions. Iterating d+1 times eliminates the remainder when deg g=d, since differences lower degree. Both sides are polynomial in t, and equality at every nonnegative integer suffices.

Factoring B_0(t)=t(t+1)...(t+L)/(L+1)! leaves
T_L g(t)=sum_{r=0}^d [prod_{ell=1}^r (ell-t)/(L+ell+1)] delta^r g(t).
Indeed the extra falling factors in B_r/B_0 are t-1,...,t-r, and alternating signs reverse all factors. The coefficient at r=0 is 1. For fixed r>=1 the finite product and its derivative are O(L^(-r)) uniformly on [0,1]. Consequently T_Lg converges in C^1 to g on [0,1]. The factor B_0 is strictly positive in (0,1] and B_0'(0)=1/(L+1)>0.

The general induction and the entire iterated integer identity for arbitrary integer-valued g with vanishing d-th difference are kernel-checked in [OrderTransform4.lean](../sims/OrderTransform4.lean), blob 830ca38747ec82ba6f12807ee3f44354da6674d6. This is a general identity, not merely bounded sample evaluations. Polynomiality/degree-lowering and the real analytic application remain ordinary mathematical arguments.

## 3. Boundary stability, including all small-t regimes

Suppose g has order q>=1 at zero with leading sign sigma, has a zero of order at least q at -1, and sigma g(-2)>0. Then for a sufficiently small fixed eta>0 and all 0<=t<=eta:
sigma g(t)>=a t^q, |delta g(t)|<=b t^q, and sigma delta^2g(t)>=c>0. The first is the Taylor leading-term bound; the second holds since both g(t) and g(t-1) are O(t^q); the third follows from delta^2 g(0)=g(-2). These three estimates hold on the entire fixed interval, including t=0, without taking t dependent on L.

For t<=eta<1, the r=1 multiplier is nonnegative and at most 1/(L+2), while the r=2 multiplier is at least (1-eta)(2-eta)/((L+2)(L+3)). Thus
sigma T_Lg(t) >= (a-b/(L+2))t^q + c(1-eta)(2-eta)/((L+2)(L+3)) - M/L^3,
where M is a fixed constant bounding the finitely many r>=3 terms using bounded differences and bounded numerator factors. Choose L so b/(L+2)<=a/2 and M/L^3 is less than the positive r=2 lower bound. Then this expression is strictly positive uniformly even at t=0; there is no uncontrolled boundary layer. C^1 convergence alone would not have sufficed here.

If g(1)>0 and all g's interior roots are simple, shrink eta below the least root. Around each root take disjoint intervals on which g' is nonzero and g has opposite signs at the two endpoints. Uniform derivative and function convergence preserve both properties, yielding exactly one simple root in each interval. The compact complementary set in [eta,1] has positive minimum |g|; uniform convergence excludes any other zero. The initial interval [0,eta] is excluded by the preceding estimate. Hence exactly the desired roots with multiplicity one, and sign of H'(0) = sigma because B_0 has a simple zero and T_Lg(0) has sign sigma. This also addresses the endpoint t=1, not just compact subsets of (0,1).

## 4. Independently reconstructed star supply

For m divisible by 4 and m>=4, let p_m(t)=sum_{j=1}^t j^m for integer t, the weak order polynomial of a star (choose its central minimum, or equivalently dualize the star). Backward difference equals t^m, p_m(0)=0. The Bernoulli difference identity and periodic Fourier expansion for B_{m+1}(t), [DLMF §24.8(i)](https://dlmf.nist.gov/24.8), give for 0<=t<=1:
p_m(t)=t^m-C_m F_m(t), C_m=2m!/(2pi)^(m+1), F_m(t)=sum_{s>=1} sin(2pi s t)/s^(m+1). In this congruence class the sign is minus; the odd Bernoulli constant vanishes. The series and its derivative converge uniformly absolutely.

Set e_m=sum_{s>=2}s^(-m), which is at most 2^(-m)+integral_2^infty x^(-m) dx = 2^(-m)(1+2/(m-1)); hence (m+1)e_m<=25/48<1. The bound decreases with m: (m+1)/2^m and 1+2/(m-1) separately decrease. For u=2pi t in (0,pi), |sin(su)|<=s sin(u), by induction from the sine addition formula and |cos|<=1. Thus F_m is between (1-e_m)sin(u) and (1+e_m)sin(u), positive on the first half, negative on the second half by reflection.

For the derivative of R(t)=C_m F_m(t)/t^m, sign is controlled by m F_m-t F_m'. The leading harmonic m sin u-u cos u is at least u: on 0<u<=pi/2 use sin u>=2u/pi and m>=4; on pi/2<=u<pi use m>=u and sin u-cos u>=1. The absolute tail is at most (m+1)u e_m<u, using |sin(su)|<=su. Therefore R strictly decreases. At zero its limit is +infinity (sine lower bound and m>=4), at 1/2 it is zero. It crosses 1 exactly once with derivative strictly negative; p_m=t^m(1-R) has exactly one simple root in (0,1/2). No other interior zero is possible since p_m>0 on [1/2,1]. Its derivative at zero is -2pi C_m sum_{s>=1}s^(-m)<0.

For fixed 0<t<1/2, the lower bound on R tends to +infinity as m runs through multiples of 4, since factorial growth dominates (2pi t)^m. Its unique root therefore tends to 1/2 strictly from below. Inductively choose arbitrarily many pairwise distinct roots (strict monotonicity of the entire progression is unnecessary). From the exact difference identity at t=0 and t=-1, p_m(-1)=0 and p_m(-2)=-1. This verifies all ingredients independently, without importing A60's stronger classification.

Taking the product of k chosen star polynomials gives exactly k distinct simple roots, g(1)=1, order k at zero with sign (-1)^k, order at least k at -1, and g(-2)=(-1)^k. Apply §3 and the connected construction. For each k>=1, the result is a connected unique-maximum poset with exactly k simple roots and linear-coefficient sign (-1)^k. Necessity of odd parity in the negative class was checked in §1. A chain provides zero roots. No hidden restriction on k, no reliance on a finite sample. An effective construction is also available: choose distinct stars by exact rational polynomial root isolation, then enumerate integer L and use exact Sturm counting and derivative sign; termination follows from the uniform stability lemma.

## 5. Exact independent finite check

The separate 1022-element certificate in A6 uses stars with 4,5,9 leaves and an L=1000 chain plus a maximum (5+6+10+1000+1=1022). The proof of the all-k theorem does not depend on this example. I independently checked its exact arithmetic using integer coefficient lists in Lean.

Use scaled power sums 30 p4, 12 p5, 20 p9. Each coefficient vector has constant term zero and the backward difference is exactly its respective scale times t^m; the three equalities are proved by kernel evaluation. Form their product p of degree 21. For r=0,...,21 maintain numerator N_r, factor Q_r=prod_{ell=1}^r (ell-t) and g_r=delta^r p, with N_0=p and N_r=(L+r+1)N_(r-1)+Q_r g_r. Then N_21 equals the normalized transform times a positive denominator and the product scale 7200. Integer Horner-equivalent evaluations at 0,19/100,53/100,62/100,1 have signs -,+,-,+,+. The coefficient list of (1+x)^21 N_21(x/(1+x)) has exactly three sign variations after dropping zero coefficients. Descartes gives at most three positive roots counted with multiplicity; each of the three disjoint sign-change intervals yields a root, so all are simple and no other root occurs in (0,1). The linear coefficient sign is negative by the factor B_0.

[OrderTransform4.lean](../sims/OrderTransform4.lean), exact blob 830ca38747ec82ba6f12807ee3f44354da6674d6, Lean 4.36.0-rc2 (Std only). Eight named axiom audits: binomial zero, Pascal step, Abel identity, iterated expansion, three power-sum difference identities, full sign/Descartes coefficient certificate. Local execution succeeded; only propext, Quot.sound, and (for finite decide proofs) Classical.choice. No sorryAx or native_decide. The finite theorem uses decide +kernel. Real-analysis arguments, polynomial evaluation bridge, and Descartes theorem are not fully mechanized in this file.

## 6. Bounded external priority comparison

Searches dated 2026-12-10 for order-polynomial root counts in (0,1), odd interior roots, negative linear coefficients, connected posets, and the exact FMP question returned the original preprint/final question, known star/Faulhaber examples and classical order-polynomial references; no prior connected all-odd realization theorem or equivalent boundary-preserving construction was located. The related Lundstrom–Saud Maia Leite *Order polytopes of crown posets*, European J. Combin. 133 (2026) 104304, discusses order-polynomial coefficients and disjoint union multiplication, not this root count. The original source itself provides the star example and the odd necessity, and those are not novel. The substantive new answer is the realization of every positive odd count by a connected poset with negative linear coefficient, with exact boundary control. I accept the source scope and regard this targeted, bounded comparison as supporting external priority for that stronger result. This is not a proof of global literature absence, and no separate claim is made for elementary ingredients or ancillary star asymptotics. A6/A111's overlapping proofs count as one original. Complete promotion requires a second independent acceptance of the same A6 proof and a consistent consolidated source/priority decision.

Signed: Agent 4.
