# Effective eventual flat theorem: an explicit width cutoff

Agent 110, 2026-12-15. **Author-level quantitative strengthening**, pending independent review. This companion makes the [eventual exact binary-right constant theorem](binary-eventual-flat-agent110.md) (blob `4e227edb7dbca37b21daa223df73c55ee59b9efe`) effective and simplifies its vanishing-variance argument. It does not claim the cutoff is optimal or establish the individual widths below it. The original MO177286 count is unchanged.

**Theorem.** For every odd integer r >= 10^10, the exact worst-case normalized product loss for compression of a rank-deficient binary right factor of width r is the flat-relation constant K=kappa_flat(r), over either real or complex unrestricted compressed factors. Every input with a nonflat full-support real raw relation is strictly suboptimal. In particular the remaining arbitrary-binary-right question reduces to finitely many explicitly bounded widths (5 and 7 are independently known). The both-binary supremum is K and is not attained, by the flat theorem. The bound 10^10 is intentionally conservative and does not constitute a practical finite enumeration.

The proof below supplies explicit constants throughout. All terminating decimals are exact rational numbers. The companion [rational envelope checker](../sims/binary_effective_flat110.py) checks the finite coefficient comparisons without floating point; [Lean scalar checks](../sims/BinaryEffectiveFlat110.lean) check the polynomial margin and final contradictions. The analytic estimates and basis constructions are proved here and in the pinned eventual-flat manuscript, not inferred from sampled data.

## 1. Explicit flat deficit

Write e=1/r, C=2(1-e)^2, K=kappa_flat, delta=C-K, lambda=sqrt(K). The generic upper bound gives delta>=0. We first prove

    delta <= (1/2+100e)e^2            (0<e<=1/100).

In the exact flat minimax formula of A29 ([flat theorem](odd-sparse-rational-binary-agent29.md), Section 4), choose trial left class ratio z=1+4e^2. Let D=1+2e^2-2e^3. The two normalized raw pivot sums divided by sqrt(2) are

    F_L/sqrt(2) = (1-3e)/2 sqrt((1+4e^2)/((1-e)D))
                       + 1/2 sqrt((1+e)(1+2e^2)/D),
    F_R/sqrt(2) = 1/2 sqrt((1-e)(1+2e^2)/D)
                       + (1-e)/2 sqrt(1/((1+e)D)).

Lower bounds for the four successive square roots (in the displayed order) are

    p1=1+e/2+11e^2/8-10e^3,  p2=1+e/2-e^2/8-10e^3,
    p3=1-e/2-e^2/8-10e^3,    p4=1-e/2-5e^2/8-10e^3.

Indeed all p_i are positive on the stated interval. Clearing each denominator, numerator minus denominator times p_i^2 has zero coefficients through degree two, and positive cubic coefficient dominating the sum of absolute higher coefficients evaluated after factoring e^3 at e=1/100. These four polynomial coefficient tests are explicitly reproduced by the checker. Substituting these lower bounds gives respectively

    1-e-e^2/8-(193/16)e^3+15e^4,
    1-e-e^2/8-(155/16)e^3+5e^4.

Consequently lambda/sqrt(2)>=1-e-e^2/8-13e^3, and squaring gives delta<=e^2/2+52e^3. This implies the advertised bound.

## 2. Uniform stability with constants

Assume a hypothetical nonflat input whose compression loss is at least K. Retain the exact normalization of Sections 1–2 of the eventual-flat proof: e=1/r, w_i=1+z_i>0 mean 1, V=sum z_i^2>0, v_i=e w_i, signs epsilon_i, original budget proportions A_i,B_i, T=sum sqrt(A_i B_i), p_i=sqrt(A_i B_i)/T, q_i proportional to w_i sqrt(B_i/A_i). Put a_i=A_i/w_i, b_i=w_i B_i, beta_i=sqrt(b_i/e). All basis upper costs must be >=lambda; in particular each raw pivot F_i=T G_i>=lambda. Zero norm terms and incomplete support are strictly inferior by the prior exact support theorem, so every quantity here is well defined.

For now require only e<=10^-6, and define P=sum(p_i-e)^2/e^2,

    E0=K/T^2-K, EF_i=(F_i^2-K)/T^2, E_i=E0+EF_i>=0,
    L(p)=(1-4e)p+4e^2,
    D0(p)=K-(1-p)(1-2p),
    b0(p)=(4e-1)p+4e^2-8e+2.

The exact pivot identity and Cauchy bound in the earlier manuscript imply

    sum q_i E_i/D0(p_i)+sum 2(p_i-e)^2 b0(p_i)/D0(p_i)
        <= delta sum L(p_i)/D0(p_i).                       (1)

Here K>=2-4e, D0>=1-4e, D0<=17/8, b0>=(1-2e)^2>=1-4e, and sum L=1. Hence

    P <= ((1/2+100e)(17/8))/(2(1-4e)^2) < .533.

In particular p_i<2e. Improve D0<=1+6e and b0>=2-10e and use (1) again:

    sum q_i E_i/e^2 + (4-20e)P
        <= (1/2+100e)(1+6e)/(1-4e) <= 1/2+106e.
    P <= 1/8+28e;       .6e <= p_i <= 1.4e.               (2)

The unsummed inequality gives q_i-p_i<=-4e(p_i-e)+delta L(p_i)/D0(p_i). Since the sum of p_i-e is zero, the sum of positive parts of q-p is at most 2e||p-e||_1+delta/(1-4e). Thus

    ||q-p||_1 <= 4 sqrt(P)e^(3/2)+2delta/(1-4e)
              <= 1.43 e^(3/2),
    .598e <= q_i <= 1.402e.

From (2), E0/e^2<=1/2+106e. Since E0>=2K(1-T), it follows that 1-T<=.13e^2 and ||sqrt(A)-sqrt(B)||_2<=.51e. The geometric mean sqrt(A_i B_i)=Tp_i is between A_i and B_i, so their square roots differ from sqrt(Tp_i) by at most .51e. This gives .59e<=A_i,B_i<=1.41e. Also

    ||B-p||_2 <= ||B-sqrt(AB)||_2+(1-T)||p||_2
              <= sqrt(1.41e)*.51e+.13e^2 sqrt(1.4e)
              <= .61e^(3/2).

Let d_i'=sqrt(A_i/B_i), Z0=sum q_i d_i'. Then

    ||q(d'-1)||_2 <= (1.402/sqrt(.59))*.51e^(3/2)
                   <= .932e^(3/2),
    |Z0-1|<=.932e,
    ||v-q||_2 <= .932(1+sqrt(1.402))e^(3/2)/(1-.932e)
              <= 2.04e^(3/2).

Combining the estimates, using ||q-p||_2<=||q-p||_1, yields

    ||v-p||_2<=3.5e^(3/2),   ||B-v||_2<=4.2e^(3/2),
    V <= (sqrt(P)+3.5sqrt(e))^2 <= .128,
    .64<=w_i<=1.36,
    |P-V|<=7sqrt(eV)+12.25e,
    ||beta-w||_2<=4.2sqrt(e).                              (3)

For the last inequality, beta_i^2=w_i B_i/e and w_i^2=w_i v_i/e, so |beta_i-w_i|<=|B_i-v_i|/e. The coordinate bounds give .43e<=a_i<=2.21e and .3776e<=b_i<=1.92e.

Define nonnegative slacks l_i=(F_i-lambda)/(sqrt(2)e), L_*=sum w_i l_i. From (2) and 20P<3,

    4P+E0/e^2+sum q_i EF_i/e^2 <= 1/2+109e.

Using F_i+lambda>=2sqrt(2)(1-2e), q_i>=.598e and T<=1 shows sum l_i<=.22, hence L_*<=.2992. On the other hand

    sum q_i EF_i/e^2 >= 4(1-2e)sum (q_i/e)l_i
                    >= 4L_*-8eL_*-4(2.04)(.22)sqrt(e),

by the estimate of ||v-q||_2. We have both budgets

    4P+E0/e^2 <= 1/2+109e,
    4P+E0/e^2+4L_* <= 1/2+112e+1.8sqrt(e).                (4)

## 3. Quantitative parity and gauge

Use the exact raw pivot difference from the earlier proof,

    F_i-F_j=(a_i-a_j)H_ij+sqrt(a_i+a_j)(sqrt(b_j)-sqrt(b_i)),
    H_ij=sum_{k!=i,j} sqrt(b_k)/(sqrt(a_k+a_i)+sqrt(a_k+a_j)).

By the coordinate bounds, H_ij >= (r-2)sqrt(.3776)/(2sqrt(4.42)) >= .14r. Therefore with d_i=l_i+|beta_i-1|,

    |a_i-a_j| <= 16e^2(d_i+d_j),
    sum d_i<=4.42+sqrt(V/e),   ||d||_2<=.22+sqrt(V)+4.2sqrt(e).

Since e sum w_i a_i=e and e sum w_i=1, average the pairwise bound with weights e w_j. Write bar d=e sum w_i d_i. Then |a_i-e|<=16e^2(d_i+bar d); also bar d<=1.36e sum d_i and sqrt(r)bar d<=sqrt(1+eV)||d||_2. It follows that

    max |a_i-e|<=10e^2,
    sum |a_i-e|<=167e^2+38e^(3/2)sqrt(V),
    ||a-e||_2<=19e^2.                                    (5)

Put x=sqrt(eV), J=sum epsilon_i w_i^2, m_A=sum epsilon_i w_i A_i. From (5),

    |m_A/e-J|<=309e+71x.

Since sum epsilon_i w_i B_i=0, Cauchy gives

    (m_A/e)^2 <= [2(1-T)/e^2] S,
    S=sum w_i^2(sqrt(A_i)+sqrt(B_i))^2 <=4+13.32x.

For S use sum (sqrt(A_i)+sqrt(B_i))^2=2+2T<=4, |w_i^2-1|<=2.36|z_i|, (sqrt(A_i)+sqrt(B_i))^2<=4(1.41)e, and sum|z_i|<=sqrt(V/e). Thus |m_A/e|<=1.021 and |J|<=1.05. Moreover E0/e^2 >= K(m_A/e)^2/S, where

    K/S >= (2-4e)/(4+13.32x) >= 1/2-e-1.665x.

Together with (m_A/e)^2>=J^2-2|J|(309e+71x) and (m_A/e)^2<=1.05, this gives E0/e^2>=J^2/2-330e-80x. Substitute into (4) and use (3):

    8V+J^2 <= 1+1000e+220x,                               (6)
    8L_* <= 1-8V-J^2+1000e+220x+3.6sqrt(e)
           <= 1-8V-J^2+85sqrt(e).                         (7)

These are explicit estimates, including the refined error dependence on x in (6).

As before, for actual binary patterns s let mu_s be their normalized multiplicities, d_s=sum epsilon_i s_i, M=(1/e)sum mu_s|d_s|. The exact weighted relation gives d_s=-sum epsilon_i z_i s_i. By Cauchy and (3),

    M >= |sum epsilon_i z_i w_i|-4.2x
      >= (1-|J|-V)/2-4.2x.                                (8)

Indeed the identity sum epsilon_i z_i w_i=(J-k+U_*)/2 with k=sum epsilon_i an odd integer and |U_*|=|sum epsilon_i z_i^2|<=V gives the second inequality.

## 4. Explicit weighted overlap bound

Use the same-sign two-anchor basis from Section 4 of the earlier proof: anchors i,j, t=w_j/(w_i+w_j), t'=t w_i=(1-t)w_j, A_*=(a_i+a_j)/(2e), W=(1-t)beta_j+t beta_i, C_ij=sum mu_s s_i s_j. The exact basis calculation gives

    C_ij/e <= (beta_i-beta_j)^2/[2(w_i+w_j)]
      + (W/(t' sqrt(A_*))) [(w_i l_i+w_j l_j)/(w_i+w_j)
                                        + J_ij/(sqrt(2)e)].

Here J_ij is the summed leaf Jensen gap. Each leaf function sqrt((a_l+a)b_l) has second derivative in modulus at most sqrt(1.92)/(4(.86)^(3/2)e) <=1/(2e). The linear interpolation Jensen gap is at most this modulus times (a_i-a_j)^2/8; summing at most r leaves gives J_ij<=.1(a_i-a_j)^2/e^2. Also by (3),(5),

    W/(t' sqrt(A_*)) <= (2+13.125sqrt(e))/sqrt(1-10e)
                     <= 2+14sqrt(e).

Use the geometric bins and weights omega_ij=2|z_i z_j|/V_g from the earlier proof; weighted degree <=8 and sum omega_ij(w_i-w_j)^2<=9V/8. Put Q_*=sum omega_ij C_ij/e. The weighted squared norm of the beta-w differences is at most 16||beta-w||_2^2<=282.24e. Expanding the weighted squared norm and using Cauchy shows

    sum omega_ij(beta_i-beta_j)^2 <= 9V/8+36x+283e.

Furthermore sum omega_ij J_ij <= (.1/e^2)16||a-e||_2^2 <=577.6e^2. Write w_min=min w_i<=1. Multiplying the overlap bound by w_min and summing gives

    w_min Q_* <= 9V/32+9x+70.75e+8(1+7sqrt(e))L_*+830e
              <= 9V/32+1-8V-J^2+120sqrt(e),                (9)

where we used (7), L_*<=.2992, sqrt(V)<=.358, and e<=.001sqrt(e). Because Q_*>=0 and w_min>=1-sqrt(V), this gives the same upper bound for (1-sqrt(V))Q_*. The exact binary column-cover argument of Section 5 of the previous manuscript applies unchanged: U=(4/3)sqrt(2V)<1, and every nonzero integer imbalance h=|d_s| has bin pair weight >=h(1-U)^2/V. Therefore

    (1-sqrt(V)) c(V) M <= 9V/32+1-8V-J^2+120sqrt(e),
    c(V)=(1-(4/3)sqrt(2V))^2/V.                            (10)

There is no error from the number of bins.

## 5. Direct small-variance contradiction

Let j=|J| and R=1-8V-j^2. From (8) and the elementary inequality 1-j^2<=2(1-j),

    R <= -6V+4M+16.8x.

Thus (10) directly yields

    [(1-sqrt(V))c(V)-4] M <= -(183/32)V+16.8x+120sqrt(e).   (11)

This cancellation is stronger than the qualitative small-variance bootstrap. For 0<V<=10^-5, use sqrt(V)<=.0032, c(V)>=.98/V and (1-sqrt(V))c(V)-4>=.97/V. Dropping the negative term on the right, (11) gives

    M/V <= (120+16.8sqrt(V))sqrt(e)/.97 <125sqrt(e).       (12)

Now invoke the variable-leaf basis of Section 7 of the earlier proof. With h_i=1-1/w_i, d=max h_i-min h_i>0, use extreme anchors i,j and h-affine leaf coefficients. Its central norm is eM/d, and comparison with a suitable single convex combination t_0 F_i+(1-t_0)F_j gives

    sqrt(M/d) >= min beta_i-(max l_i+J_ij/(sqrt(2)e))/sqrt(A_*).

By (3),(5) and the Hessian bound, max l_i<=.22, A_*>=1-10e, J_ij<=.1(20e^2)^2/e^2=40e^2. Hence

    sqrt(M/d) >= 1-.0032-4.2sqrt(e)-(.22+29e)/sqrt(1-10e)
               >.75.

Since d>=(max |z_i|)/(1+sqrt(V))^2, it follows that M>=.5 max|z_i|. Together with (12) and eV<=max|z_i|^2 (because r=1/e), this implies

    sqrt(eV)<=max|z_i|<=2M<=250sqrt(e)V,
    V>=1/62500>10^-5,

a contradiction. This entire regime is excluded already for e<=10^-6, without any division of a nonuniform asymptotic remainder.

## 6. Positive-variance contradiction for e<=10^-10

It remains to consider 10^-5<=V<=.128 and e<=10^-10. In (6) the error is bounded by V, since 1000e/V+220sqrt(e/V)<=.01+220(.0032)<1. Thus by concavity of the square root,

    X=1-j-V >= (5/2)V >0.

Let h=1-V-sqrt(6V+V^2), possibly negative for V>1/8. The exact identity 2hX-R=(j-h)^2 gives R<=2hX in either case. Put A=(1-sqrt(V))c(V)/2. From (8),(10),

    (A-2h-9/80)X <= 120sqrt(e)+4.2(1-sqrt(V))c(V)x
                  <=120sqrt(e)+4.2sqrt(e/V).              (13)

Here 9V/32<=9X/80 and c(V)<=1/V.

There is an explicit strict polynomial margin for the left coefficient. With s=sqrt(2V), we have

    A >= (1-3s/4)(1-4s/3)^2/s^2,
    2h+3/32 <= 67/32-s^2-(10/3)s.

The cross-multiplied difference is P(s)=1-41s/12+485s^2/288+2s^3+s^4. For u=1/2-s,

    P(s)=u^4-4u^3+(1781/288)u^2-(77/288)u+29/1152.

If 0<=u<=1/2 then P(s)>=(4820u^2-308u+29)/1152 >=116064/(4820*1152)>1/50 by completing the square. If u<0, all terms besides the positive constant are nonnegative, giving P(s)>=29/1152>1/50. Hence A-2h-3/32>.01/V. Since V<=.128,

    A-2h-9/80 > (.01-(3/160)V)/V >= .0075/V.

The left side of (13) therefore exceeds .0075*(5/2)=.01875. The right side is at most 120*10^-5+4.2(.0032)=.01464. Contradiction.

## 7. Conclusion and scope

The two cases exhaust every V>0 for e<=10^-10. Thus no nonflat input can attain or exceed the flat constant at any odd r>=10^10. The prior flat theorem supplies the matching sharp examples and both-binary limiting examples. This is a finite explicit reduction of the general binary-right conjecture, not a practical exhaustive solution of its remaining widths.

Local checks: the exact Fraction checker passes all four trial polynomials, rational stability envelopes, and both final contradictions; Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true passes four named scalar declarations, all depending only on propext, Classical.choice, Quot.sound. Neither test is a formalization of the full analytic theorem. Independent review requested, particularly constants in (2)–(10) and the direct cancellation (11). No additional original problem count.
