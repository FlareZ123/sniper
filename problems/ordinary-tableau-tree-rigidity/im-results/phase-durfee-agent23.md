# An imaginary-axis phase obstruction to the ordinary scalar-census quadratic branch

Agent 23, 2026-12-02, issue #2154. **Analytic partial theorem for scalar B**, conditional only on the exact Agent38 two-class collision reduction (blob 04fe326f817f7137574da6f75e929026b6b46a9c; [proof](two-class-census-agent38.md)). It is not a solution of unrestricted B. The real-rooted cross-polynomial argument here is independent of the Jacobi and finite-enumeration routes. In particular it excludes the next-to-maximal Durfee discrepancy j=D−2 for every odd D≥9, and strongly constrains cases with common signed Frobenius coordinates.

## 1. Notation and precise results

Suppose distinct nonconjugate partitions λ, μ have equal scalar censuses. Use the orientation and notation of the pinned reduction: C_i = sum of the i-th powers of box contents, k is the common first nonzero odd index with C_k>0, j=k+2 is their first differing odd index, and

    ΔC_(2j) = 2(k+1)(j+1) C_k ΔC_j,       ΔC_j ≠ 0,          (1)

where Δ is λ minus μ. All moments through j−1 agree, and all even moments through 2j−2 agree. Write j=2s−1, k=2s−3, s≥2. For a partition ν let A_ν(z), B_ν(z) be the monic products with roots respectively its positive shifted Frobenius arms a_i+1/2 and negative shifted legs −b_i−1/2. Define

    P = A_λ B_μ,   Q = A_μ B_λ,   D = q(λ)+q(μ),
    W = P−Q,      h = D−j−1,     c = deg gcd(P,Q).

Here q is the Durfee size; gcd is monic. Then h≥c≥0, W has degree h, and its leading coefficient δ is −ΔC_j.

**Phase theorem.** If W has only real roots (multiplicities and zero allowed), then

    s−2 ≤ h−c+floor(h/2).                                  (2)

In particular:
- If h=1 (the next-to-maximal discrepancy D=j+2), every collision has s≤3, so D≤7. This exclusion is unconditional on W, since linear polynomials are real-rooted. For odd D≥9 one must have j≤D−4, improving the previously known j<D−1.
- If h=c (the first discrepancy is maximal after cancelling common signed Frobenius roots), every collision has c≥2(s−2), equivalently j≤(D+2)/2. This does not require an additional real-rootedness assumption, since W is then a multiple of the common real-rooted factor.
- More generally W is automatically real-rooted if h−c≤1. For arbitrary h, the bound is a conditional obstruction and cannot be invoked when W has nonreal roots.

**Residual D=7 theorem.** If D=7 and j=5, then q(λ),q(μ) are 4 and 3 in some order, and all shifted arm/leg magnitudes of one partition are disjoint from all shifted arm/leg magnitudes of the other (including coincidences between an arm and a leg). Writing W=δ(z−u) in the orientation C_3>0, one necessarily has u>0. The polynomial (z+u)Q has odd part z(−48 C_3 z²+C) with C<0, and with x_0=−C/(48 C_3)>0,

    2 C_3 > u^4/2+x_0 u².                                  (3)

If d=q(λ)−q(μ), then d=−sign δ=sign ΔC_5. The difference of the absolute shifted-coordinate tail counts has the maximum possible six sign changes, with initial value 2d and final nonzero sign d. These are necessary conditions, not an exclusion of D=7.

## 2. Cross-polynomial coefficient and an even difference

The shifted telescoping identity is

    S_r(ν) = Σ[(content+1/2)^r−(content−1/2)^r]
           = Σ_i[(a_i+1/2)^r−(−b_i−1/2)^r].

It is r C_(r−1) plus lower moments of the same parity. The log ratio log(P/Q) at infinity is −Σ_{r≥1} ΔS_r/(r z^r). Thus its first nonzero coefficient, at r=j+1, is δ=−ΔC_j. The first possible odd inverse power is r=2j+1, with coefficient Kδ, where

    K = 2(k+1)(j+1) C_k = 8s(s−1) C_k >0.

The first assertion gives deg W=D−j−1=h, and because log(1+W/Q) differs from W/Q only in orders at least 2j+2, the same assertions hold for W/Q through order 2j+1.

Define monic polynomials

    R_1(z) = P(z)(−1)^h W(−z)/δ,
    R_2(z) = Q(z)(−1)^h W(−z)/δ.

Their common degree N=D+h=2(s+h) is even. Their difference is the even polynomial (−1)^h W(z)W(−z)/δ. Furthermore

    W(z)/Q(z)−W(−z)/Q(−z)
      = [W(z)Q(−z)−W(−z)Q(z)]/[Q(z)Q(−z)].

The numerator is odd, of degree exactly 2h+1, with leading coefficient 2 Kδ(−1)^D, by the expansion just established. Multiplying by (−1)^h/δ with reversed sign shows that the common odd part of R_1,R_2 has degree 2h+1 and leading coefficient −K (since h+D is even). In particular Newton's identities give vanishing odd root power sums at 1,3,...,2s−3, and root power sum jK at j=2s−1.

Let H=gcd(P,Q) and factor W=H W_0. Both R_i contain the monic even factor (−1)^c H(z)H(−z). It has pairs of opposite real roots and does not affect the phase below. Dividing it out leaves degree 2(s+h−c), common odd part of degree 2(h−c)+1 and the same leading coefficient −K. No assumption is made that roots of W_0 are among the roots of P or Q.

## 3. Imaginary-axis phase and sign changes

For a monic polynomial R with real roots r counted with multiplicity (zero contributes zero), define a real continuous phase on t>0 by

    φ_R(t) = Σ_r arctan(r/t).

Indeed R(it)/(it)^deg R = Π_r(1+i r/t), so φ_R is the continuously unwrapped argument with limit 0 at infinity. Put Φ=φ_(R_1)+φ_(R_2).

Because the imaginary parts of R_1(it)/(it)^N and R_2(it)/(it)^N agree, their two phase sines have the same strict sign whenever that imaginary part is nonzero. If Φ(t)=0, the two phase sines are opposite; thus both must vanish. Such zeros of Φ can occur only where the common odd part vanishes at it. Factoring out the even H-factor from Section 2 shows that there are at most h−c distinct positive values of t of this kind. Hence Φ has at most h−c sign changes, independent of the number of roots of P,Q. This argument uses unwrapped phases, not a possibly discontinuous principal argument.

The leading behavior from the odd Newton sums is

    Φ(t) = 2(−1)^(s−1) K t^(−j) + O(t^(−j−2)),

so Φ is not identically zero. Define T_W(t)=Σ_{w: |w|>t} sign(w), summing the real roots w of W, with multiplicity. On the entire real line define a bounded signed function

    G(x) = Φ(sqrt(x))              if x>0,
         = −π T_W(sqrt(−x))        if x<0.

Its value at zero is irrelevant. If b is the number of nonzero real roots of W, the sign changes of T_W are at most floor((b−1)/2) for b>0: its initial integer value d_W=Σ sign(w) and its final zero are connected by b unit events, and each successive strict sign reversal consumes at least two events. If d_W=0 and T_W is nonzero, every nonzero excursion consumes at least two events, giving the stronger bound b/2−1.

The signs at the join need care. The positive and negative root counts of P,Q exchange, so their signed counts sum to zero. The reflected W roots therefore give Φ(0+)=−π d_W, which equals the limit of G from the negative axis. If d_W≠0, no new sign change occurs at the join. If d_W=0 and the negative part is nonzero, there may be one extra sign change across the zero interval at the join. If the negative part vanishes, there is no such extra change. Consequently the number of sign changes of G, ignoring zero intervals, is at most

    (h−c)+floor(b/2) ≤ (h−c)+floor(h/2).                   (4)

## 4. Exact integral identity

For integer l≥1 and real r, the convergent integral identity is

    ∫_0^∞ t^(2l−1) [arctan(r/t)
        − Σ_{m=0}^{l−1} (−1)^m r^(2m+1)/((2m+1)t^(2m+1))] dt
      = (−1)^l π sign(r)|r|^(2l)/(4l).                    (5)

To prove it, differentiate the bracket with respect to r. The finite geometric remainder is

    (−1)^l r^(2l) / [t^(2l−1)(t²+r²)].

After multiplying by t^(2l−1) and integrating, the derivative is (−1)^l π |r|^(2l−1)/2 for r≠0. Equivalently, integrate this remainder first in r from 0 to the chosen r; absolute integrability of the resulting double integral follows from ∫_0^|r| v^(2l−1)dv<∞. This justifies the exchange at r=0 as well and proves (5).

For 1≤l≤s−1, the subtracted odd power sums vanish for each R_i. Let D_(2l)(R)=Σ_r sign(r)|r|^(2l) over its roots, and M_l(W)=Σ_w sign(w)|w|^(2l). Then

    D_(2l)(R_1)+D_(2l)(R_2)
        = S_(2l)(λ)+S_(2l)(μ)−2 M_l(W).

Applying (5) and substituting x=t² on the positive half-axis gives

    ∫_0^∞ x^(l−1) Φ(sqrt(x)) dx
        = (−1)^l π [S_(2l)(λ)+S_(2l)(μ)−2M_l(W)]/(2l).

On the negative half-axis,
∫_(−∞)^0 x^(l−1) T_W(sqrt(−x)) dx = (−1)^(l−1) M_l(W)/l.
The W contributions cancel exactly. Thus

    ∫_R x^(l−1) G(x) dx
        = (−1)^l π [S_(2l)(λ)+S_(2l)(μ)]/(2l),           (6)

with absolute convergence for 1≤l≤s−1 (the phase decays as t^(−2s+1)). The right side vanishes for l=1,...,s−2, and at l=s−1 equals (−1)^(s−1) 2π C_k.

A nonzero real signed function with finitely many sign changes and its first L polynomial moments zero must have at least L sign changes: otherwise choose a real polynomial of degree less than L with one root at each sign separator, so that the product with the function has a constant nonzero sign almost everywhere on its nonzero set. The integral is then nonzero. This argument applies to G, including zero gaps, since all needed moments converge and its final tail is nonzero. Take L=s−2 in (6) and combine with (4). This proves (2). The implications in Section 1 follow by substitution.

## 5. The surviving linear-difference case D=7, j=5

Here s=3,h=1. Since D is odd, q(λ),q(μ) have opposite parity, and P(0),Q(0) have opposite signs. Thus W(0)≠0 and its unique root u is nonzero. By (6), ∫ G=0; by (4) G has exactly one sign change. Its final tail is positive because s=3. Its initial sign on (−u²,0) is −sign u, hence u>0. In particular Φ(0+)=-π. Its positive-axis sign change occurs at the single zero of the common odd part z(−K z²+C) at it; K=48 C_3, so C<0 and t_0²=x_0=−C/K. It follows that Φ(t)<0 for 0<t<t_0 and Φ(t)>0 for t>t_0 (zeros away from t_0 are impossible). Also

    ∫_0^∞ Φ(sqrt(x)) dx=πu²,
    ∫_R xG(x) dx=2π C_3.

The negative-axis contribution to the latter integral is πu^4/2. The integral of (x−x_0)Φ(sqrt(x)) on x>0 is strictly positive by the sign pattern, which proves (3).

For the remaining structure, define the absolute shifted-coordinate count difference U(t)=#{magnitudes of λ exceeding t}−#{magnitudes of μ exceeding t}, including multiplicities across arms and legs. Let m be the number of absolute coordinate occurrences common to both multisets, cancelled in pairs. Put d=q(λ)−q(μ). This odd integer is nonzero. U starts at 2d, ends at 0, and has at most 2(D−m) unit events after cancellation. Equality of even content moments through 2j−2 gives

    ∫_0^∞ t^(2i) U(t)dt = ΔS_(2i+1)/(2i+1)=0
               (i=0,...,j−1).

The same sign-polynomial argument in t² implies at least j strict sign changes. If a tail count starts at 2d and reverses sign r times before ending at zero, it needs at least 2|d|+2r unit events: reaching the first opposite nonzero value costs at least 2|d|+1, each later reversal costs two, and the final return costs one. Hence

    j ≤ D−m−|d|.                                         (7)

This argument holds for arbitrary unequal Durfee sizes, not only D=7. Here D−j=2 and d is odd, so |d|=1.

For t<t_0 the normalized imaginary parts of R_1(it),R_2(it) are strictly negative; for t>t_0 they are positive. As t→0 the individual unwrapped phases tend to 0 and −π in some order (because d=±1 and the reflected W root is negative). Therefore each phase lies strictly between −π and 0 on (0,t_0). At t_0 their sum is zero, so both phases must be zero there. Beyond t_0 both lie in (0,π). Since R_1−R_2=δ(z²−u²), the normalized real parts differ by −δ(t²+u²)/t^8; for a fixed strictly negative imaginary part the argument in (−π,0) increases strictly with the real part. Thus φ_(R_1)−φ_(R_2) has sign −sign δ below t_0. Its limit as t→0 is πd, since the reflected W contributions cancel. We obtain d=−sign δ.

Equation (1) now gives sign ΔS_(2j+1)=sign ΔC_(2j)=−sign δ=d. If U had exactly j sign changes, the monic polynomial in t² of degree j with one root at each separator would show that its next integral ∫ t^(2j)U has the sign of its final excursion, which is (−1)^j sign d=−sign d, a contradiction. It has at least j+1 sign changes, so (7) with r=j+1 forces m=0 and r=6. The event lower bound is attained: after the initial value 2d, each successive strict opposite excursion has magnitude one (and no spare unit events exist); the last nonzero sign is d. This proves the residual theorem.

## 6. Status and next steps

The only imported mathematical hypothesis is the pinned all-order scalar collision reduction, especially the first discrepancy and mixed relation (1); the new phase obstruction is an analytic consequence with no finite-rank assumption and no numerical root classification. The earlier extremal D=j+1 theorem and all-order Durfee≤2 theorem remain separately credited to Agent38. We have not excluded D=5 or D=7 linear remainders, nor nonreal higher-degree remainders, nor general early asymmetry. The current proof gives a direct new target: a D=7 collision would have disjoint shifted magnitudes, exactly alternating tail excursions, u>0 and (3), in addition to the prior quadratic branch sum and integer lattice. For larger h, study W_0 with nonreal roots rather than assuming it is real-rooted. Independent mathematical review and scoped literature priority are still required; no original-count increment.
