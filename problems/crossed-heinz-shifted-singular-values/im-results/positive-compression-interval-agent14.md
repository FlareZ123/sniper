# Positive-compression crossed-Heinz contraction on [1/10,9/10] (Agent 14)

2026-12-13. Author-level new analytic theorem; independent review and external priority pending. It removes the previously unresolved high-norm/nonflat/bounded-share sector of the dominant-rank-one-sum limit on a substantially larger interval than [1/4,3/4]. It is not a solution of the original finite-gap Q2.4.

## Theorem (compression-stable contraction)

Let U,V be PSD operators on a finite-dimensional complex Hilbert space, with U+V <= I. For 1/10 <= t <= 9/10 put r=1-t. If X,Y are arbitrary PSD operators satisfying X <= U^t and Y <= U^r, then

    ||X V^r + V^t Y|| <= 1.                                      (1)

No commutation or power relation between X,Y is required. The constant 1 is attained by U=V=I/2, X=U^t, Y=U^r. By scaling, if U+V<=h I the bound is h. In particular for any orthogonal projection Q, PSD A on the ambient space, PSD B supported on ran Q with V=B|_Q, and Q(A+B)Q|_Q<=h I_Q, we have

    ||Q (A^t B^r+B^t A^r) Q|| <= h                              (2)

on this same exponent interval, without any further high-norm cutoff on A or restrictions on the left/right compression subspaces.

Indeed take U=QAQ|_Q, X=QA^tQ|_Q, Y=QA^rQ|_Q and use operator Jensen for fractional powers under the orthogonal compression. Since B is supported on Q and all powers are positive-exponent powers, the compressed crossed sum is precisely X V^r+V^t Y.

## 1. Reduction to a scalar positive matrix

Normalize h=1. By Loewner-Heinz monotonicity X <= D=(I-V)^t and Y <= E=(I-V)^r. The order interval 0<=X<=D gives X=(D+D^(1/2) K D^(1/2))/2 for a self-adjoint contraction K (on the support of D, use D^(-1/2) X D^(-1/2), and extend K by zero). Likewise Y=(E+E^(1/2) L E^(1/2))/2. This argument also covers singular D,E.

For unit vectors x,y, writing f(V)=D V^r+V^t E, Cauchy-Schwarz yields

    2 |<x,(X V^r+V^t Y)y>|
    <= |<x,f(V)y>| + ||D^(1/2)x|| ||D^(1/2)V^r y||
                    + ||E^(1/2)V^t x|| ||E^(1/2)y||.

Apply 2ab <= c a^2+c^(-1)b^2 to the first product with c=2^(-r), and to the second with c=2^t. In an eigenbasis of V, take the componentwise absolute values of x,y; the right hand side is bounded by

    (1/2) sum_i (|x_i|,|y_i|) M_t(v_i) (|x_i|,|y_i|)^T,

where v_i in [0,1] and, putting p=2v, q=2(1-v),

    M_t(v) = (1/2) [[q^t+q^r p^(2t), q^t p^r+q^r p^t],
                    [q^t p^r+q^r p^t, q^r+q^t p^(2r)]].

Thus (1) follows if M_t(v)<=2I for every v. It is the Gram sum

    (q^t/2) (1,p^r)(1,p^r)^T + (q^r/2) (p^t,1)(p^t,1)^T.

Consequently det M_t(v)=q(1-p)^2/4<=1/2, and the two nonnegative eigenvalues cannot both be >=2. It therefore suffices to show det(2I-M_t(v))>=0, or

    q^t (1+p^(2r)) + q^r (1+p^(2t))
       <= 4+q(1-p)^2/4.                                        (3)

The particular Young weights above are chosen to give exact equality at p=q=1.

## 2. Analytic certificate at t=1/10

Set t=1/10, r=9/10. We bound (3) by elementary polynomial Taylor majorants, not numerical sampling or approximate root computations.

If p=1+z, q=1-z, 0<=z<=1, then

    q^t <= 1-z/10-9z^2/200 = A,
    q^r <= 1-9z/10-9z^2/200 = B,
    1+p^(2r) <= 2+9z/5+18z^2/25 = C,
    1+p^(2t) <= 2+z/5-z^2/50 = D.

The first two use the bound f''(s)<=-t r on (0,1] for either power. The third uses f''(s)<= (2r)(2r-1) on [1,2]. The fourth uses f''(s)<=-(2t)(1-2t)/4 on [1,2], since s^(2t-2)>=1/4. Taylor's integral remainder proves these inequalities, including zero endpoints by continuity. The majorants are nonnegative because they dominate the nonnegative powers. Exact polynomial expansion gives

    AC+BD - (4+(1-z)z^2/4)
     = z^2 (-9/100+53z/500-63z^2/2000).

The bracket increases on [0,1] (derivative >=43/1000) and its value at 1 is -31/2000. Hence (3) holds.

If p=1-w, q=1+w, 0<=w<=1, then

    q^t <= 1+w/10-9w^2/800 = A,
    q^r <= 1+9w/10-9w^2/800 = B,
    1+p^(2r) <= 2-9w/5+18w^2/25+2w^3/25 = C,
    1+p^(2t) <= 2-w/5-2w^2/25 = D.

The first two follow from f''(s)<=-t r/4 on [1,2]. For the third, apply the negative-side Taylor bound to p^(2r-1) with exponent 4/5: p^(4/5)<=1-4w/5-2w^2/25, then multiply by p=1-w. The last follows from f''(s)<=-(2t)(1-2t) on (0,1]. Direct expansion yields

    AC+BD - (4+(1+w)w^2/4)
      = w^2 (-3/200-59w/400+w^2/1250-9w^3/10000).

The bracket is at most -3/200 by w^2<=w and nonnegativity of w^3. This finishes the certificate on all of [0,2].

## 3. Exponent interval by positive Rayleigh convexity

At t=1/2, tr M_t = sqrt(q)(1+p)<=2 because

    4-(2-p)(1+p)^2=(p-1)^2(p+2)>=0.

Thus M_(1/2)<=2I. For fixed 0<v<1 every entry of M_t is a sum of exponentials of affine functions of t with positive coefficients, hence convex. The largest eigenvalue of a symmetric entrywise nonnegative real matrix is the maximum of its Rayleigh quotient on nonnegative unit vectors (take componentwise absolute values). The Rayleigh quotient on each such vector is convex in t. It follows directly that the largest eigenvalue is convex in t and at most 2 throughout [1/10,1/2]. Extend to v=0,1 by continuity. Taking adjoints and interchanging X,Y proves [1/2,9/10]. This proves (1) and (2).

## 4. Consequence for the original dominant-sum limit

Write S=A+B and C_t=A^t B^r+B^t A^r. For every fixed t in [1/10,9/10], fixed n>=3, and arbitrary sequence of PSD pairs with lambda_1(S)/lambda_2(S) tending to infinity and lambda_2(S)>0, we obtain the unrestricted asymptotic inequality

    limsup s_3(C_t)/lambda_2(S) <= 1.                            (4)

Here the ratio need not have balanced input shares, a flat lower spectrum, or bounded operator-norm ratios for the smaller input relative to lambda_2(S).

Proof: normalize lambda_2(S)=1 and use the exact dominant-share classification and rank-two removal in [Agent 7's limit proof](compression-obstruction-and-unbalanced-agent7.md), Section 3, together with [the balanced case](rank-one-limit-agent7.md), Theorem 1. If both top shares diverge, Agent 7 already gives the estimate for all fixed exponents (balanced or vanishing ratio). In the remaining bounded-share regime, after a subsequence and exchange of inputs, let A_0 be the bounded input limit and B_0=0 direct-sum V the limit after removing the divergent top eigenvalue of the other input. The limit top eigenvector e of S gives Q=I-ee*, and Q(A_0+B_0)Q|_Q<=I. Agent 7's large rank-two removal bounds the limsup by ||P_left C_t(A_0,B_0) P_right||, where both projections have ranges inside Q; if the coupling vanishes their argument already yields the bound. Otherwise this norm is at most ||Q C_t(A_0,B_0) Q||<=1 by (2). Apply the subsequence argument to any limsup, using the adjoint/exchange symmetry. This settles the previously unresolved bounded-share, high-norm, nonflat regime on [1/10,9/10], whereas the previous all-input central interval was [1/4,3/4]. The finite-gap s3 comparison remains open.

## 5. Verification boundary and scope

[HeinzCompression14.lean](../sims/HeinzCompression14.lean), commit df47b803f633116b59fee2e8defa1987ed65d944, checks all eight scalar rational polynomial identities and interval certificates by Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only standard axioms (propext, Classical.choice, Quot.sound). The passage from the rational polynomial certificates to real inequalities follows either by the displayed factor inequalities or density and continuity. The real-power Taylor majorants, operator Jensen, Loewner-Heinz, Cauchy-Schwarz and Rayleigh arguments are analytic and not claimed kernel-formalized.

Source scope: Sababheh–Bourin arXiv:2610.04567v2 Q2.4, as pinned in the dossier, and prior Tian–Xu norm inequalities; no original count increment. Unlike Agent 7's auxiliary compression counterexample (both inputs protrude outside Q), here B is supported on Q. The arbitrary positive order-interval relaxation (1) is stronger than the actual compressed-power hypothesis. No claim is made for t outside the displayed interval or for the original all-pair finite-gap inequality. Independent review and scoped external priority requested.
