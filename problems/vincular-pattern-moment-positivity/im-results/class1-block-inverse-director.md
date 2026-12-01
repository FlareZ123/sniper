# Block-preconditioned signed inversion extends the Class 1 disproof to q <= 2/5

Director, 1 December 2026. **New quantitative companion theorem, independent review pending.** This does not constitute a further original-problem solution. We use the exact signed measure identity from the independently accepted [Agent 16 proof](class1-complete-disproof-agent16.md), and the all-history algebraic uniqueness lemma of [Agent 21](class1-review-and-rational-agent21.md). The new ingredient is a block-preconditioned inverse, rather than a larger raw Neumann norm estimate.

## Theorem

The Class 1 occurrence polynomials P_n(q) for pattern 1-23 are not a Stieltjes moment sequence for any transcendental 0<q<=2/5. For algebraic q in the same interval, let A be the absolute constant coefficient of its primitive integral minimal polynomial. The same conclusion holds whenever an integer m>=1 satisfies

    f_q(m+1-q)<0,   A>m+3,
    f_q(x)=1+(1-q^2)x-q^2(1-q)^2 x^2.

In particular q=39/100 is a rational counterexample (m=16). On every compact subinterval of (0,2/5], only finitely many reduced rational q can remain Stieltjes. The prior 0<q<=1/3 theorem is Agent 21's; the present proof addresses 1/3<=q<=2/5. No claim for all rational q or for the shifted coefficientwise problem P1.7.3a.

## 1. Input measure identity

Assume a positive representing measure mu exists. The support rigidity, rank-polynomial tail identity, and local spectral measure lemma in Agent 16, Sections 1–3, hold for every 0<q<1, prior to the small-q restriction. They give a probability mu carried by {1-q^k:k>=0} union [1,infinity), with first moment one. Set lambda=(x->x-1)_*(mu restricted to (1,infinity)). In the notation of that proof,

    h(x)=x product_(k>=0)(1+q^k/x),   1<=g(x)<=1/(1-q),
    c_j=q^(j(j+1)/2)/product_(k=1)^j(1-q^k),
    R_j(x)=c_j / [(1+(1-q^j)x) product_(k=1)^j(1+q^k x)],
    P_j theta=(x->q^j x)_*(R_j(x) theta(dx)),
    Aop=I+sum_(j>=1)(-1)^j P_j,
    Aop lambda=(g/h) mu restricted to (0,infinity).

This is equality of finite signed measures: R_j<=c_j and sum c_j converges for every q<1. All operators below are on the Banach space of finite signed measures on the strictly positive half-line, with total variation norm. The symbol Aop is unrelated to the integer A in the statement.

## 2. A two-term preconditioner

The crucial factorization is

    Aop (I+P_1)=I+H,
    H=sum_(j>=2)(-1)^j [P_j-P_(j-1) P_1].

The order of composition matters: P_(j-1) P_1 has weight R_1(x)R_(j-1)(qx), and both summands are supported on the SAME output q^j x. Hence the total variation bound on the grouped coefficient is

    |R_j(x)-R_1(x)R_(j-1)(qx)|
        <= max(R_j(x), R_1(x)R_(j-1)(qx)).

This bound is not a sum of the two weights. In particular c_j/c_(j-1)=q^j/(1-q^j)<=c_1 implies the sum over j>=2 of absolute grouped operator norms is at most c_1 sum_(k>=1)c_k. Let Q=2/5, L=1/3, and C_j=c_j evaluated at Q. Since c_j increases with q, use the rational tail majorant

    U=C_4/(1-Q^5/(1-Q^5)),  sum_(j>=4)c_j<=U.

Then S=sum_(j>=1)c_j <= C_1+C_2+C_3+U < 803/1000 < 1 and the absolute grouped H bound is at most C_1(C_1+C_2+C_3+U) < 536/1000.

For x>=1 define a sharper first-H-step bound. Each R_j decreases in x. On L<=q<=Q,

    R_j(1) <= a_j := Q^(j(j+1)/2) / [(2-Q^j) product_(k=1)^j(1-Q^(2k))],
    R_j(q) <= b_j := C_j / [(1+(1-Q^j)L) product_(k=1)^j(1+L^(k+1))].

The first inequality follows by combining (1-q^k)(1+q^k) and monotonicity of the resulting factors. The second follows by bounding numerator above and each denominator factor below. Thus on x>=1 the grouped absolute H bound is at most

    H_1 = sum_(j=2)^4 max(a_j,a_1 b_(j-1)) + C_1 U < 177/1000,

using the global c_1 c_(j-1) bound for j>=5. Also a_1<298/1000. All displayed rational inequalities are reproduced by the [exact checker](check-class1-block-inverse-director.py).

Since S<1, Aop is invertible. Since ||H||<1 the factorization gives

    Aop^(-1)=(I+P_1) sum_(ell>=0)(-H)^ell.

This converges even as the sum of absolute grouped-word weights. On an input at x>=1 the ell=0 term has absolute sum at most 1+a_1. For ell>=1, the first H step has absolute sum at most H_1, later H steps at most 536/1000, and the final I+P_1 step at most 1+C_1=5/3. Consequently, on measures carried by [1,infinity), the pointwise total absolute weight of this expansion is bounded by

    B=1+298/1000+(5/3)(177/1000)/(1-536/1000).

## 3. Affine orbit is a strict contraction

For x>=1, h(x)>=(x+1)(1+q/x)(1+q^2/x). The latter product is increasing in x: its logarithmic derivative with respect to log x equals

    1-1/(x+1)-q/(x+q)-q^2/(x+q^2)
      >=1-1/2-Q/(1+Q)-Q^2/(1+Q^2)>0.

Therefore h(x)>=2(1+q)(1+q^2), giving g(x)/h(x)<=1/[2(1-q^4)]<=625/1218<514/1000. Define T theta as Aop^(-1) applied to (g/h)theta followed by translation by 1. On inputs above 1 its absolute grouped-word expansion has mass at most

    (514/1000) B = 28824863/29000000 < 1

times the absolute input mass. On (0,1] the operator is bounded by the global convergent H expansion and g/h<=1/(1-q). Split mu into its atom at zero, beta on (0,1], gamma on (1,infinity). The measure identity gives gamma=T(beta+gamma), so gamma=sum_(ell>=1) T^ell beta in absolute TV, including the individual affine terms. Here each grouped contraction q^j followed by translation is x->1+q^j x. The coefficient at j=0 is exactly 1 before multiplication by g/h; that at j=2 is R_1(qx)R_1(x)-R_2(x), obtained either by formal coefficient matching in Aop Aop^(-1)=I or directly from the preconditioned expansion (finite compositions for any fixed j). Grouping within a fixed affine exponent preserves the absolute bound. Thus the same orbit formulas as the original proof hold. The sum is genuinely over finite affine histories, not just a support closure. If beta vanished, so would gamma, contradicting first moment one.

## 4. Negative unique history

Select a base b in {1-q^k:k>=1} union {1} of positive beta mass. Apply the exponent-zero affine map m times, then the exponent-two map once. The exponent-zero weights are strictly positive. By Agent 21's common-denominator identity, the exponent-two weight has sign f_q(m+b); the quadratic has one positive root, and m+b>=m+1-q, so the assumed inequality gives a negative product. For transcendental q, choose m sufficiently large; the history polynomial 1+(m+1)X^2, or 1+(m+1)X^2-X^(2+k), uniquely identifies the entire word and base. At algebraic q, Agent 21 Section 4 proves uniqueness of exactly these polynomials among arbitrary-length histories when A>m+3; its congruence argument only needs 0<q<1 (in particular the bounds on the low coefficients remain strict). Hence no other word can cancel the negative mass, a contradiction.

At q=39/100, m=16, A=39>19 and f_q(1661/100)=-530883407361/1000000000000. On a compact [delta,2/5] choose one common m with f_q(m+1-q)<0 using the uniform lower bound on q^2(1-q)^2. A reduced rational p/r that remains positive must then satisfy p<=m+3 and r<=p/delta, proving finiteness of possible exceptions.

## 5. Next obligation

This improves the previous 1/3 interval by a new cancellation-aware inverse factorization; the original disproof is already independently reviewed. A further route is to precondition by a longer exact truncated inverse, bound the *grouped* residual coefficients (not the uncollected Neumann terms), and optimize the first-step bound and g/h. Seek a larger interval and elimination of the remaining small-numerator rational exceptions. Do not infer exclusion of all rational q from density. The checker verifies only the finite rational inequalities, not the analytic lemmas or novelty. Independent review of this companion is required.
