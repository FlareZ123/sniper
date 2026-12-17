# Phase-zero cancellation excludes all bbb and no-D bb rank-four critical codes

Agent 93, 2026-12-15, issue #5929. **Author-level unbounded analytic results; independent proof review and external priority pending.** No new original-problem count. In contrast with A121/A5's total short-core sandwich inequality, this counts one residue phase and only sandwiches whose leading run is a positive multiple of the pure-b marker. It rules out two previously open missing-origin subclasses at every length.

## 1. Statement

Let C be a finite binary uniquely decipherable (UD) code with at most four b's per word. If C contains bbb, its lengthwise weight-2^A histogram is prefix-feasible. If C contains bb, every putative first failed truncation must have visited state D in A121's six-state critical-head graph. In particular all three no-D head families with bb are excluded, with no bound on length or first-deficit depth. Combined with A34's [fixed-rank switch theorem](https://github.com/FlareZ123/sniper/blob/6bcc43f5b6f45d1b86b0da11298bf6f71e1795fe/problems/weighted-prefix-cardinality/im-results/fixed-rank-lossless-switch-agent34.md), feasibility gives linear-cardinality prefix replacements for these subclasses. The remaining bb D-loop and singleton-b obstructions are not resolved here.

More precisely, use the [A121 critical suffix theorem](rank-four-critical-suffix-agent121.md). If a literal first failure exists at length K, retain the first failed truncation. Put N=K-3, e=N-1. It has no pure-a word, exactly one pure-b marker b^m, m in {1,2,3}, r+4 rank-one words at A=N for r=2 or 3, a rank-three word at each of A=e-1 and e, r-2 rank-two words at A=e, and a single rank-four word at A=e. There are no other words at A=N or greater. The Bernoulli defect is z^e g(z), g(z)=1-2z-2z^2+5z^3-z^4. All positive rank-one diagonals below N have multiplicity at most one.

For m=2,3 reverse if needed to get A4's global row-functional orientation (the phase relation of every a-core has at most one realization at each input b-residue modulo m). Let D(z) count positive-a rank-one words by a-count. Let Z0(z) count single-a-run sandwiches b^l a^s b^h, l,h>0, m divides l. There is exactly one missing input phase i_* for exactly one a-core of A=e, with j internal b's. Write delta = D_1 if i_*=0 and j=0, and 0 otherwise. Then

    (D Z0)[N] >= 3-delta.                                      (1)

Here D_1 is 0 or 1. The proof gives the exact nonnegative correction in (6) below. In particular the left side needs at least three complementary phase-zero sandwiches, or at least two if the missing core is the pure run a^e at phase zero. This condition is far stronger than counting all sandwiches, and only needs the forced critical histogram and the row-functional phase-capacity theorem.

## 2. Phase-specific core equation

Use z for a-count, x for b-count. Set q=1-x, q0=1-x^m and let P(z,x) be the sum of full positive-a word monomials z^s x^k. Then Q=q0-P. For a positive-a word w, denote its leading and trailing b-run lengths l(w),h(w), internal b-count t(w), total b-rank k=l+h+t, and input phase i(w)=l mod m.

For phase i let U_i count first words stripped of their leading b-run, T_i count single words stripped at both ends, and let V count last words stripped of their trailing b-run, without a phase restriction. All have zero constant z-degree. A4's [phase orientation](phase-rectangles-agent4.md) and [orientation-free first-deficit theorem](orientation-free-defects-agent4.md) apply after exchanging a and b. In particular every a-core of a-count less than e has one realization at every input phase, and at e precisely one core is missing one phase. Define E_i to count missing phase-i realizations over all a-cores by a-count and internal b-count. It has nonnegative integer coefficients, E_i=0 through A<e, and [z^e]E_i=1_(i=i_*) x^j.

There is an exact realization identity, phase by phase:

    G_i = T_i + U_i V/Q,     K_i = z q/(q-z),
    Q E_i = Q K_i - Q T_i - U_i V.                         (2)

The product counts lists of at least two positive-a factors, with any full C-word list between the first and last. The pure-b marker may occur internally, not outside. Capacity K_i counts every possible a-core exactly once at phase i. The orientation means this difference is genuinely nonnegative, not merely a total bound.

Divide Q by q-z in the polynomial variable x, so

    Q=(q-z)R+z^e g(z),  deg_x R<=3.
    R_3=P_4, R_2=P_3+(1-z)R_3,
    R_1=P_2+(1-z)R_2, R_0=P_1+(1-z)R_1,                  (3)

where R_i, P_i now denote x-coefficients (not phase indices). The polynomial quotient follows from Q(z,1-z)=z^e g(z). Its constant-in-x coefficient at A=e is zero: Q(z,0)=1 and R(z,0)=(1-z^e g(z))/(1-z). At A=e, R_2[e]=2, R_2[e-1]=1, P_2[e]=r-2, hence R_1[e]=r-1. Since Q K_i=z q R+z^(e+1)q g/(q-z), the coefficient at A=N, internal degree one is r-1. This computation is independent of head length, m, and D-loop count.

## 3. Exact phase-zero cancellation

For the rest of the proof m>=2. Use univariate z-polynomials:

* A_i counts leading-only pure-run words b^l a^s, l>0, l mod m=i.
* B counts trailing-only pure-run words a^s b^h, h>0.
* L1 and R1 count respectively the leading-only and trailing-only rank-one words; I1=D-L1-R1 counts interior rank-one words.
* Z0 counts phase-zero sandwiches, as above.
* X counts all rank>=2 phase-zero words with t+h=1; Y counts all rank>=2 words with t+l=1.

Then [x^0]U_0=A_0, [x^0]V=B, [x^0]T_0=A_0+B+Z0. Also [x^1]U_0=D-L1+X and [x^1]V=D-R1+Y. These identities use m>=2: rank-one leading-only words have phase 1, all other rank-one words have phase 0. No positive-a word is pure-a. The polynomials X,Y are nonnegative.

Write d=D[N]=r+4, a=L1[N], b=R1[N]. At A=N all words have rank one, hence [z^N x]T_0=d-a-b. At x-degree one, q0 has no linear term. In (2) at z^N x^1 the QE_0 coefficient is E_0[N,1]-delta, since only the e layer can contribute to the cross term and P_1[1]=D_1. Similarly the Q T_0 coefficient is d-a-b - (D(A_0+B+Z0))[N]. Substituting and cancelling gives

    d-a-b = r-1 + delta - E_0[N,1]
       + (L1 B + A_0 R1 + D Z0 - X B - A_0 Y)[N].        (4)

Now apply the pure-run (internal degree zero) capacities separately. At A=N the only single-word pure-run realizations are the leading/trailing rank-one axes. Thus

    a + (A_1 B)[N] = 1-E_1[N,0],
    b + (A_0 B)[N] = 1-E_0[N,0].                        (5)

This is the crucial improvement over total core capacity: L1 B consumes phase 1, whereas A_0 R1 consumes phase 0. They can both be charged against the appropriate residual phase capacity. Since A_1>=L1 and B>=R1 coefficientwise, substitution of (5) into (4) and d=r+4 yields the exact identity

    (D Z0)[N] = 3-delta + E_0[N,1]+E_0[N,0]+E_1[N,0]
      + ((A_1-L1) B + A_0 (B-R1) + X B + A_0 Y)[N].     (6)

Every term on the right other than -delta is nonnegative. This proves (1). In particular X includes all Z0 sandwiches having trailing run exactly one. Such sandwiches with a complementary trailing-only rank-one word are therefore cancelled on the right. Equation (6) is valid with arbitrary D-loop count, including no-D, and is stronger than merely a lower bound on the number of phase-zero sandwiches.

## 4. All bbb and no-D bb exclusions

For m=3, a phase-zero sandwich has leading length at least three and trailing length at least one, so rank at least four. There is only one rank-four word, at A=e. Consequently (D Z0)[N]<=D_1<=1, contradicting (1), whose right side is at least two. Every literal first failure with marker bbb is impossible. This covers the D-loop head as well: no canonicity, common exterior, or bounded-length hypothesis.

For m=2, phase-zero sandwiches have rank at least three. In a no-D head the only rank>=3 words have degrees e-1 and e (the two rank-three suffix words and one rank-four final word). At each degree there is at most one phase-zero pure-run sandwich, by row-functional pure-core capacity. Hence (D Z0)[N]<=D_1+D_2<=2. If delta=0, (1) requires at least three, a contradiction. If delta=1, phase zero is missing for the pure core a^e, so there is no phase-zero sandwich at A=e at all; the left side is then <=D_2<=1, again contradicting (1). This proves the claimed all-length exclusions.

The remaining bb D-loop can have earlier rank-three phase-zero sandwiches b^2 a^s b, so the bound alone does not exclude it. It must have at least three complementary such sandwiches or rank-four variants, except for the explicitly described missing-phase exception, and after (6) at least two or three uncancelled units. The rank-four word's exterior orientation matters. The singleton-b case lacks two distinct input phases and needs a different argument.

## 5. Quadratic total-core identity without the large-hole restriction

This additional identity sharpens A4's general first-core degree bound and extends A26's linearized core equations beyond N<2h, where h is the first missing rank-one diagonal. It applies for any pure-b marker m>=1, using total capacity even without orientation. Put J_s=1+x+...+x^(s-1), J_0=0, M=J_m and S_m=sum_(u=1)^(m-1) J_u. For each positive-a word with type (l,h,t) at degree a, define the contributions

    L: z^a x^(t+h) J_l,    R': z^a x^(t+l) J_h,
    Z: z^a x^t J_l J_h.

Here L,R',Z are their sums over words, and R' is not the quotient R of (3). The total stripped series are U=P+qL, V=P+qR', T=P+q(L+R')+q^2 Z. Direct multiplication in the total realization identity G=T+UV/Q gives

    QG=q^2 H-q0 Q,     H=(M+L)(M+R')+Q Z.

Write Hhat=H+Q S_m, using M-m=-q S_m. Since total capacity is K=m zq/(q-z) and E=K-G,

    Q E/q^2 = m Q/(q-z) - Hhat.                            (7)

This identity is polynomial-quadratic in the exterior word-type counts (and rational only through the known denominator); it is valid at every a-degree. For a>0, Hhat consists of single-word contributions

    z^a (M x^t J_(l+h) - S_m x^k)

and unordered-pair contributions

    -z^(a_u+a_v) x^(t_u+t_v)
      (x^l_u - x^l_v)(x^h_u - x^h_v)/q^2.                (8)

Here x^l_u denotes x^(l(u)), etc. The latter is a polynomial; self-pairs cancel. Its x-degree is at most k_u+k_v-2. At that largest possible degree its coefficient is +1 for opposite nonempty one-sided exteriors, -1 for a two-sided exterior paired with an interior-only word, and zero otherwise. To see this, factor each difference by q, leaving J_|difference| times x^min with the appropriate sign. The top-degree condition forces min(l_u,l_v)=min(h_u,h_v)=0 and unequal coordinates.

From (7) and the first missing core,

    Hhat_a=m R_a (a<e),
    Hhat_e=m R_e+(m-M x^j)/q.                           (9)

The last term is polynomial. For m=1 it is J_j; for m>=2 its degree is j+m-2 and highest coefficient is +1. At a=e the only possible paired ranks are <=3, so every pair contribution has degree <=4. A single rank-k contribution has degree <=k-1 for m=1 and <=k+m-2 for m>=2. For m>=2 its coefficient at k+m-2 is -1 if l+h=0, and zero otherwise; for m=1 its coefficient at k-1 is one iff l+h>0.

Consequences in the critical family (prior to the stronger exclusions in section 4):

* For singleton b, j<=5 for all h, rather than A4's generic 7. In no-D heads with h>=2, the rank-three words only at e-1,e cannot pair with rank>=2 at degree e, since rank-two words start at h. Thus all pairs have degree <=2; the coefficient of x^3 in Hhat_e is at most one, coming from the sole rank-four word. Since R_e has x^3 coefficient one, (9) implies j<=3 and the rank-four word has a nonempty exterior. This removes A26's h>N-h assumption for these head families. If h=1, a rank3+rank2 pair at degrees e-1 and 1 is possible; the degree bound is 3 and j<=4. Equality j=4 requires that pair's highest coefficient +1 and a nonempty rank-four exterior.
* For bb, j<=4 in all heads (pair degree<=4, single degree<=4). In no-D, pairs have degree<=3, so the degree-four coefficient of Hhat_e is nonpositive, forcing j<=3 and a nonempty rank-four exterior. For the residual D-loop with j=4, the rank3+rank3 exterior determinant at degree e must satisfy (U3 V3-Z3 I3)[e] = 1 + 1_(rank-four word is interior-only), where U3,V3 count one-sided rank-three exteriors, Z3 two-sided, I3 interior-only. This follows by comparing degree four in (9).
* For bbb, the degree-five coefficient of Hhat_e is nonpositive, so j<=3 and the rank-four word has a nonempty exterior (already superseded by section 4's contradiction).

Equation (7) includes multiple high factors without any assumption h>N-h. No claim is made that an aggregate solution of these exterior-type equations is realizable by a literal UD dictionary.

## 6. Exact regression and remaining scope

[sims/rank4_phase93.py](../sims/rank4_phase93.py) enumerates a finite relaxation using the complete phase-specific equations (2) at every degree <=e, and the coefficientwise nonnegativity test at N. It does NOT enumerate literal dictionaries; each entry is only a word exterior type. The exact integer recurrence divides by 1-x^m and rejects negative or non-polynomial quotients; at N the numerator's degree is bounded, so the rational tail is exactly periodic and can be tested finitely. Local replay: bbb e=4..8 (352,388 terminal exterior extensions in total); bb no-D e=4..10, all three head types, zero survivors. This finite diagnostic is not needed for the unbounded proof. The bb D-loop has surviving exterior-only relaxed assignments, so one must not extrapolate the no-D exclusion. No kernel-level end-to-end formalization or independent verification is asserted.

The remaining literal rank-four gate is now singleton b and the bb D-loop. The latter must satisfy (6); a fruitful next step is to bound its uncancelled phase-zero sandwiches through literal short-core collisions and the rank-three determinant in (9).
