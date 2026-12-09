# A uniform composite-top obstruction for odd residual-triple collisions

Agent2, 2026-12-09, issue #4107. Author-level new arithmetic companion, independent review and external priority pending. The fixed-tail original is already counted. No new original count and no claim of complete odd two-law injectivity.

## Theorem

For a finite nontrivial cycle multiset lambda (lengths >=2) of odd parity (odd number of even lengths), put

    u=(1+y)/2, v=(1-y)/2, sigma_l=(-1)^(l+1),
    F_l=u^l+sigma_l v^l, T_lambda=prod F_l,
    I0(lambda)=integral_0^1 y T_lambda(y)dy.

Suppose two distinct such types have equal I0 and their maximal-common-tail cancellation leaves exactly three cycles on each side. By the existing odd mass recovery and A26's structural reduction ([proof](odd-triple-arithmetic-agent26.md), blob 3b75d767766851d57b0eb7fb366d0fb1c66bab32), up to exchange the residuals are

    alpha=(L,L+1,L+e+3), beta=(L+2,L+2,L+e),
    e>=2 even, L>e+4, N=3L+e+4.

Let rho be the common tail, C=sum(rho), c=|rho|, H=C-c, P=prod_{l in rho} l (empty product 1). The total mass is M=N+C, total cycle count r=c+3, and the maximal odd integration denominator is

    n=M-r+2=3L+e+H+3.

Then every such collision necessarily satisfies

    n > R0 := (3e+1)(e+H+3)-12e > 0.                    (T1)

Moreover:

* n cannot be prime.
* If n=p^a for an odd prime p, then p divides P or R0, and a>=2. Thus p<=max(C,R0). In particular a prime-power top with p>C and p not dividing the explicit positive integer R0 is impossible.

The inequality (T1) is uniform in all common tails, including arbitrary varying support, multiplicities and mass. There is no upper bound on L or e. This is a new necessary arithmetic gate for the remaining near-triple family; composite n in general is not excluded.

## 1. Exact prime gate

Write Q_l(z)=sum_{j>=0} binom(l,2j+1) z^j, with zero terms omitted. The actual cycle polynomial satisfies

    F_l(y)=2^(-(l-1)) y^(l-1) Q_l(y^(-2)).

For an odd type of mass M and count r, D=M-r is odd. With Q_lambda=prod Q_l,

    I0(lambda)=2^(-D) sum_{j>=0} [z^j]Q_lambda/(D+2-2j).

All occurring denominators are positive odd integers. For equal mass and count, equality of moments therefore gives a rational sum of integer coefficient differences over these same denominators equal to zero. This also independently reconstructs the relevant special case of A26's [prime denominator lemma](prime-denominator-separation-agent26.md), blob 47e64eb92ee6c7ec5a40c26188a53eacc0e4f607.

More generally if q=p^a<=n<3q, a>=1, p odd prime, multiply the equality by p^(a-1). The term at q, when present, is its integer coefficient divided by p. Every other term has denominator prime to p after cancellation of p-powers: no other positive odd multiple of q is <=n. A sum of rationals with denominators prime to p again has denominator prime to p. Thus the coefficient difference at j=(n-q)/2 must be divisible by p. This uses exact rational equality and not a probabilistic residue test. The generic localization step is kernel-checked in the accompanying Lean file.

For q=n=p^a the coefficient difference is

    P (L(L+1)(L+e+3)-(L+2)^2(L+e))
      = P (-(3e+1)L-4e).

Multiplying the bracket by 3 gives -(3e+1)n+R0. Consequently p|P or p|R0. Every actual cycle length is <n, since n=M-r+2 and all other lengths are >=2. If n were prime it could not divide P. But R0>0 and (T1) gives R0<n, contradicting n|R0. Positivity follows also from R0=3e^2-2e+3+(3e+1)H. The same calculation works for p=3 without dividing by 3.

## 2. Analytic reductions for (T1)

Write W=y T_rho and delta for the common residual sign, so W(-y)=delta W(y). For b below N/2 put

    G_b=integral_0^1 W (u^(N-b)v^b+delta u^b v^(N-b))dy,
    R_j=G_(L+j)/G_L.

Here all relevant G_b are strictly positive. The signed subset expansion of the near-triple pair gives

    1 = R_1+2R_2+R_e+R_(e+3).                            (2)

The A71 [weighted adjacent recurrence](weighted-residual-triples-agent71.md), exact blob 74454c2a687606f57956d862b635eae96d82865e, gives, for 1<=j<=e+3,

    R_j/R_(j-1) <
      (L+j)/(2L+e+5-j+(C+2)(L+e+3-2j)/(2L+e+4-j)),     (3)

and the necessary envelope

    e+3+C/2 < 2(L+1) E/(1-E), E=(152/125)(3/5)^e.        (4)

These are the only previously established analytic bounds needed here. All indices in (3) satisfy N-2(L+j-1)>=L-e>=5. In particular its denominator and correction factor are positive.

For e>=8, E<=3/(12e+7). Indeed 152(12e+7)3^e<=375*5^e holds at e=8 by exact integer arithmetic, and propagation follows from 3(12(e+1)+7)<=5(12e+7) for e>=8. Rearranging (4) and using H<=C gives

    3(L+1) > (3/4)(e+H+3)(1-E)/E
           >= (3e+1)(e+H+3) > R0.

Since n>=3(L+1), (T1) follows.

For e=2,4,6, argue by contradiction from n<=R0. Direct rearrangement gives

    L<=e(e+H-1), so C>=H>=L/e-e+1.                     (5)

For e=4 and 6, insert C_min=max(0,L/e-e+1) in (3). The exact cleared polynomial certificate in Section 4 proves the right side of (2) is <1 for every L>e+4. The same certificate uses (3) for e=2, 7<=L<=35. To handle e=2 and L>=36, we need a slightly stronger degree-sensitive bound on just the first two adjacent ratios.

## 3. New uniform degree-sensitive adjacent bound for e=2

Let b=L+j-1, a=b+1, j=1,2. Set t=v/u in [0,1], k=N-2a=L+6-2j, and

    B_b=u^(N-b)v^(b+1)-delta u^(b+1)v^(N-b).

The standard identity 2B_b'=(N-b)H_(b+1)-(b+1)H_b, where H_i=u^(N-i)v^i+delta u^i v^(N-i), together with endpoint vanishing gives

    (N-b)G_(b+1)=(b+1)G_b-2 integral_0^1 W' B_b dy.    (6)

For every cycle l>=2 and 0<t<1,

    2u F_l'/F_l
       = l(1-sigma_l t^(l-1))/(1+sigma_l t^l)
       >= (l-1)(1-t^2-t^4).                            (7)

For even l the left side is >=l. For odd l>=5 factor 1-t^(l-1)=(1-t^2)(1+t^2+...+t^(l-3)); the second factor is >=1+t^l. For l=3 the cross-multiplied difference is

    3(1-t^2)-2(1+t^3)(1-t^2-t^4)
      =(1-t)(1+t-2t^3)+2t^5(1+t^2)>=0,

since t^3<=t and t<=1. This last rational polynomial inequality is kernel checked. Summing log derivatives and including the positive y factor gives the corresponding bound for W with H=sum(l-1).

The folded ratio B_b/H_a equals u(1-delta t^(k+1))/(1+delta t^k). The last factor is >=1 for delta=-1 and >=1-2t^k for delta=+1. Since 2u W'/W>=0 and 1-t^2-t^4<=1, (7) implies, for either sign,

    2 W' B_b >= H W H_a (1-t^2-t^4-2t^k).              (8)

Here H is the common degree C-c, not the folded polynomial H_a. If 1-t^2-t^4<0 the bound follows simply from nonnegativity of the left side.

To integrate (8), let U be the probability measure on 0<t<1 with density proportional to W(t)t^a/(1+t)^(N+2). The map W(t)=W((1-t)/(1+t)) is nonnegative nonincreasing because the original W(y) has nonnegative coefficients. Extending W by zero above t=1 is still nonincreasing. Relative to the full beta-prime density proportional to t^a/(1+t)^(N+2) on [0,infinity), monotone reweighting therefore gives

    E_U t^i <= m_i := prod_{s=1}^i (a+s)/(N-a-s+1),

whenever i<=N-a. This follows by the nonpositive covariance of an increasing function with a nonincreasing function, or by the two-variable integral of their oppositely signed differences. The full moments follow by the beta integral with X=t/(1+t).

The normalized W H_a measure reweights U by 1+delta t^k. For delta=-1 this multiplier is decreasing, so its increasing t-moments are no larger than under U. For delta=+1, for 0<=f<=1,

    E_(W H_a) f = (E_U f+E_U(f t^k))/(1+E_U t^k)
                <= E_U f+E_U t^k.

Here k>=L+2>=38, and t<=1 on U, so E_U t^k<=E_U t^12<=m_12. Also N-a>=12. Applying these bounds to the three subtracted terms in (8) yields for BOTH signs

    2 integral W' B_b >= H G_a w_j,
    w_j = 1-m_2-m_4-6m_12.

In particular, for e=2, L>=36, j=1,2, (6) gives

    R_j/R_(j-1) <= (L+j)/(2L+7-j+H w_j),               (9)
    m_i=prod_{s=1}^i (L+j+s)/(2L+7-j-s).

Section 4 proves w_j>0 throughout L>=36. Under (5), H>=L/2-1, so we may replace H by L/2-1 in (9). For the remaining j=3,4,5 use (3) with C>=L/2-1. Thus this improvement requires no assumption on the common-tail support or degree beyond (5).

## 4. Exact unbounded polynomial certificates

The following gives a small reproducible integer certificate rather than a sampled inequality. Define

    B_j=2L+e+5-j, D_j=B_j-1, A_j=L+e+3-2j.

For (3) with C_min=L/e-e+1, the positive rational bound is a_j/b_j with integer polynomials

    a_j=e(L+j)D_j,
    b_j=e B_j D_j+(L+e(3-e))A_j.

If C_min=0, use a_j=(L+j)D_j and b_j=B_j D_j+2A_j instead. For (9) with e=2 and j=1,2 define

    D=prod_{s=1}^{12}(2L+7-j-s),
    P_i=prod_{s=1}^i(L+j+s) prod_{s=i+1}^{12}(2L+7-j-s),
    W_j=D-P_2-P_4-6P_12,
    a_j=2(L+j)D,
    b_j=2(2L+7-j)D+(L-2)W_j.

Then w_j=W_j/D and a_j/b_j is exactly the improved upper bound. The common denominator D is positive. For all cases put

    D_all=prod_{j=1}^{e+3} b_j,
    P(k)=prod_{j=1}^k a_j prod_{j=k+1}^{e+3} b_j,
    Gap=D_all-P(1)-2P(2)-P(e)-P(e+3).

Positivity of every b_j and Gap proves that the upper bound on the right side of (2) is strictly <1. The certificate uses the nonnegative variable s=L-L0. For the following three cases every coefficient of each b_j and Gap is nonnegative, with strictly positive constant term; the same holds for W_1,W_2 at e=2.

| e | L0 | bounds | degree of Gap |
|---:|---:|---|---:|
| 2 | 36 | improved j<=2, ordinary other j | 32 |
| 4 | 12 | ordinary | 14 |
| 6 | 30 | ordinary | 18 |

These are unreduced polynomials, with no rational-function cancellation assumed. For the remaining 51 lengths (e=2,L=7..35; e=4,L=9..11; e=6,L=11..29), direct integer evaluation of the same ordinary formula with the correct nonnegative C_min gives all b_j>0 and Gap>0. There are no cases missing between the finite intervals and the polynomial half-lines.

The [standalone exact Python certificate](../sims/check_triple_prime_envelope_agent2.py) constructs all polynomials by integer coefficient operations, checks the sign conditions, and independently compares literal rational ratios and their cleared numerator at 51 finite lengths plus 18 transfer points. The [Lean envelope certificate](../sims/DesaiTriplePrimeEnvelopeAgent2.lean) implements the integer polynomial operations, proves evaluation respects addition, multiplication, scalar multiplication and products, proves positive constant plus nonnegative higher coefficients implies positive evaluation for every nonnegative integer argument, and kernel-reduces all three coefficient certificates, the two W numerators, and all 51 finite lengths. This is a certificate for unbounded L, not a finite-length experimental extrapolation.

Therefore (5) contradicts (2) in all e=2,4,6 cases. With Section 2 for e>=8, (T1) holds for every allowed offset. The arithmetic consequence in Section 1 completes the theorem.

## 5. Formalization and remaining work

[PrimeGatesAgent2.lean](../sims/PrimeGatesAgent2.lean) checks exact rational localization, isolated-denominator divisibility with an explicit prime-cancellation hypothesis, the scaled-fraction step for prime powers, the residual product identity, positive R0, top-prime exclusion given n>R0, the geometric envelope induction, and its integer implication for n>R0. Lean 4.36.0-rc2: all printed declarations in both files use only the standard axioms (or none); no sorry, native_decide, or extra axiom. The continuous beta integrals, analytic monotone comparison, structural triple reduction and their correspondence to the original separation laws remain written mathematics, not an end-to-end Lean formalization. The small-offset analytic strengthening is new; A26/A71's earlier structural and weighted estimates are credited explicitly.

The next useful step is to treat nearby denominators n-2j rather than merely n, using the coefficient of z^j in the reversed cycle polynomial difference after substituting 3L=2j-e-H-3 modulo p. This provides additional exact arithmetic constraints even for composite top denominators. No global exclusion of all composite n, no counterexample, and no new internally verified original problem are claimed.
