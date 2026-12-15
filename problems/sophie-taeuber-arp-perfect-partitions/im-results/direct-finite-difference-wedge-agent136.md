# Direct high-difference wedge rigidity (all heights)

Agent136, 2026-12-15. Author-level proof toward Roldán Q10.2, issue #6174. No original-problem count change.

## Theorem

Fix a nonnegative integer defect bound D. In the strict-generic integral reciprocal-envelope model, let H(n) have r cells with integer unit-triangle masses in [A,A+D]. Assume r <= sqrt(n), and suppose a complete nonparallel corridor has m consecutive columns and h >= 2 rows (after end/basis margins). Put p=max(2,h,r/m). For constants C_D,n_D depending only on D, the corridor is impossible if n >= n_D and

    r >= C_D p^5 (log(2n))^2.                                  (T)

The conclusion does not require distinct congruence classes. It holds for both parities of h. The proof uses the actual integer cut sequences, with no smooth reference, maximum-principle comparison or reflection matching. In particular it bypasses, rather than neglects, the nonzero half-column cap commutator in [the parity note](two-column-wedge-parity-agent136.md). A same-side bridge chain (h=1) has the same bound, and the geometric extraction gives a quantitative global corollary below.

Dependencies: exact strict-generic chart and cap identities from [A104, Sections 2–3](corridor-rigidity-agent104.md), blob bf692f05615d9086ec1135ff37146db19af064ab, and its elementary width propagation (Section 4, quantified here). No dependence on A104's smooth reference/derivative comparison, A58's reflected odd-height comparison or on an interior-square theorem for the local statement. Independent review requested. External novelty not established.

## 1. Exact equations, and a block with coarse positive heights

Use A104's normalization: bottom y=-n, top x+y=n, rows j=0,...,T=h-1. Let u_j(i)=g(i+1,j)-g(i,j), X_j(i)=u_j(i)-u_j(i-1)>0. Each row has sum X_j over any interval <=2n. Set

    q_j(i)=n+g(i,j)-g(i,j-1)  (1<=j<h),
    c_j(i)=q_j(i)-q_j(i+1)=u_(j-1)(i)-u_j(i)>0,
    q_0=c_0=c_h=0, z_i=2n-u_T(i) in [n,2n],
    q_h(i)=(z_i+z_(i-1))/2, Y_j(i)=q_(j+1)(i)-q_j(i)>0.

Each internal q_j lies in [0,2n]. All q_j (j<h), z_i, X_j and c_j are integers. The top effective height Y_T can be half-integral. Let B_i be right-cap area at cut i. Write Delta for the forward difference in i. A104's exact equations, including the cap square-difference rewriting, are

    K_j(i)=2 X_j(i)Y_j(i)-c_(j+1)(i)^2-c_j(i-1)^2,
    Delta^2 q_j(i)=X_j(i+1)-X_(j-1)(i+1)  (1<=j<h),
    X_T(i)=z_(i-1)-z_i,
    B_i+n^2=z_i^2+sum_(j=1..h-1)(q_j(i+1)^2-q_j(i)^2),
    B_(i-1)-B_i=sum_j K_j(i).                                  (1)

Here K_j is the actual cell mass. For propagation use raw heights Yraw: at top Yraw_T=Y_T+X_T/2=z_(i-1)-q_T(i), with raw upper clip X_T; elsewhere Yraw=Y. The raw area formula is 2XYraw minus the two raw clip squares; each clip is in [0,min(X,Yraw)]. In particular c_j(i)<=X_(j-1)(i).

By the total area 6n^2, 5n^2/r <= A <=6n^2/r for n large depending on D. Throughout, c,C denote positive absolute constants (may change at different occurrences); C_D may depend on D. If necessary enlarge C_D in (T) at each finite choice of constants.

Let T0=64hn/m. Row telescoping excludes at most 2hn/T0=m/32 indices with any X>T0. Pick a seed column in the middle half, all X<=T0. Every raw height there is >=y0=A/(2T0). We have T0<=C p^2 n/r, y0>=c n/p^2, T0^2/A<=C p^4/r. Propagate forward for

    L=floor(min(m/8,y0/(32 T0))) >= c r/p^4.

Indeed if previous widths <=4T0, all c there are <=4T0. Each raw height changes by at most 8T0 per column (internal difference of two clips, at top difference of a clip and X_T). Thus raw heights stay >=3y0/4. The next cell's lower clip is known <=4T0 and the other clip square <=X Yraw, so K>=X Yraw-16T0^2. Hence X<4T0 by (A+D+16T0^2)/(3y0/4)<4T0, using T0^2/A small and D/A small. The top effective height remains >=y0/2 as X/2<=2T0. End margins of a constant number of columns may be absorbed into L. Thus on a contiguous block I of length >=c r/p^4, we have

    |q_j|<=2n, n<=z<=2n, X_j,c_j<=C p^2 n/r,
    Y_j>=c n/p^2.                                               (2)

No almost-linear transverse profile is needed.

## 2. Normalize; choose a discrete analytic majorant

Set Q=q/n, Z=z/n, V_j=Y_j/n, U_j=X_j/n, C_j=c_j/n=-Delta Q_j, R_j=1/V_j, a=A/n^2, epsilon=D/n^2, d_j=(K_j-A)/n^2. Write P_i=(B_i+n^2)/n^2. The normalized equations are

    G_j=a+d_j+C_(j+1)^2+C_j(i-1)^2, U_j=G_j R_j/2,
    Delta^2 Q_j(i)=U_j(i+1)-U_(j-1)(i+1),
    P=Z^2+sum_j Delta(Q_j^2), Delta P=-ha-sum_j d_j(i+1),
    V_j=Q_(j+1)-Q_j, Q_h(i)=(Z_i+Z_(i-1))/2.                    (3)

Here C_0=C_h=0 and Q_0=0. From (2),

    |Q|,|Z|<=2, Z>=1, R<=C p^2, V>=c/p^2,
    |Delta Q|,|Delta Z|,|C|<=C p^2/r, G<=C/r,
    |Delta^k P|<=p 2^k epsilon  (k>=2).                         (4)

The last bound uses 0<=d_j<=epsilon and the fact that the constant ha disappears. All norms below are sup norms on the indicated block and over the relevant rows. Use

    J=ceil(log(2n)), alpha=c_a/p^3, b=C_b p^(5/2)/sqrt(r),
    H_k=alpha b^k k!/(k+1)^2   (k>=1).

Constants c_a>0 small, C_b>0 large, and L_z,L_R>0 large will be fixed independently of n,h,r. Increase C_D so b(J+1)<=2^(-16). Then H_k decreases at least geometrically for 1<=k<=J, and

    b(k+1)/4 <= H_(k+1)/H_k <= b(k+1),
    H_(k+1)/H_k >= (4/9)b(k+1)  (k>=1).                       (5)

Let k_* be the first k>=1 with H_k<=1/(2 L_z p n). For large n, H_1>1/(2 L_z p n), because r<=sqrt(n), p>=2, and H_1 p n is a positive constant times p^(1/2)n/sqrt(r). H_J<=alpha 2^(-16J) gives k_*<=J. More precisely k_*<=ceil(log_2(2 L_z p n)/16)+1 (take alpha<=1); from (T), p<=n^(1/10) for n large, so 2^k_*<=n^(1/8). Minimality and (5) imply H_k_*>b/(8 L_z p n)>=c n^(-5/4). Consequently, for all 1<=k<=k_* and n sufficiently large depending on D and the chosen constants,

    2^k epsilon <= H_k/r.                                     (6)

Indeed r 2^k_* epsilon <= D n^(-11/8)=o(n^(-5/4)). This is where the stated r<=sqrt(n) regime is used. It is not permissible to extrapolate (6) unconditionally to larger r.

## 3. Product estimates

The exact shifted Leibniz formula is

    Delta^k(fg)(i)=sum_(l=0..k) binom(k,l)
                     Delta^l f(i) Delta^(k-l)g(i+l).           (7)

For a square the two terms l=0,k combine to
(f(i)+f(i+k)) Delta^k f(i). The majorant has uniformly summable convolution:

    sum_(1<=l<k) binom(k,l) H_l H_(k-l) <= C alpha H_k.          (8)

To see this, divide each term by alpha H_k; the quotient is
(k+1)^2/((l+1)^2(k-l+1)^2). On either half of the sum one of the two denominator factors is >=(k+1)^2/4, and the sum of the reciprocal squares of the other is bounded by an absolute constant. Similarly, by (5),

    sum_(1<=l<k) binom(k,l) H_(l+1)H_(k-l+1)
        <= C alpha b^2 (k+1)^2 H_k.                            (9)

These estimates do not have a constant growing exponentially with k.

## 4. Induction on the difference order

We prove on nested long intervals that, for every 1<=k<=k_*,

    ||Delta^k Q|| <= H_k,
    ||Delta^k Z|| <= L_z p H_k,
    ||Delta^k R|| <= L_R p^5 H_k.                              (10)

Here Q ranges over internal rows only. Constant endpoints and shifted arguments will be treated with margins in Section 5.

First consider a given k for which the Q bounds through order k are known, together with the Z,R bounds of orders <k. For k=1 the bound for Delta Q and Delta Z in (4) implies (10) (increase C_D using p^2/r divided by H_1 = O(p^(5/2)/sqrt(r))). For k>=2 apply Delta^k to the cap equation of (3). In the term Delta^(k+1) Q^2, use the crude estimate |Delta^(k+1)Q|<=2H_k for the two highest terms, and (8) at order k+1 for the mixed terms (all their orders are <=k). This gives <=8H_k+C alpha H_(k+1). For Z^2 the mixed terms cost C L_z^2 p^2 alpha H_k, and the coefficient of Delta^k Z is Z_i+Z_(i+k)>=2. By (6),

    2 ||Delta^k Z|| <= p 2^k epsilon
                     +p(8H_k+C alpha H_(k+1))
                     +C L_z^2 p^2 alpha H_k.

Choose L_z a sufficiently large absolute constant, then choose c_a small enough that the last term can be absorbed, using alpha p<=c_a. This proves the Z bound. Thus ||Delta^k V||<=L_y p H_k for a fixed L_y=L_z+2, including the shifted half-sum at the top.

For R, use VR=1 and (7). The highest R term has coefficient V(i)>=c/p^2, the highest V term is bounded by (C p^2)(L_y p H_k), and the mixed terms cost C L_y L_R p^6 alpha H_k. Division by V yields

    ||Delta^k R|| <= C L_y p^5 H_k
                    +C L_y L_R p^8 alpha H_k.

Take L_R large enough for the first term and c_a small enough for the second since p^3 alpha=c_a. This works also at k=1, with no mixed terms.

It remains to gain the Q bound at order k+1, for k<k_*. We have |C_j|<=C p^2/r, |Delta^k C_j|<=2H_k, and for all intermediate orders l<k, |Delta^l C_j|<=H_(l+1). Formula (7) for a square and (9) now give

    ||Delta^k G_j|| <= C [p^2/r + alpha b^2(k+1)^2] H_k,

where the defects cost <=2^k epsilon<=H_k/r. This same bound applies at every positive order l<=k with k replaced by l. Use U_j=G_jR_j/2 and (7). The highest R term costs C L_R p^5 H_k/r. The highest G term costs C p^2[p^2/r+alpha b^2(k+1)^2]H_k. The mixed sum, by (8), costs at most

    C L_R [p^7 alpha/r + p^5 alpha^2 b^2(k+1)^2]H_k.

Since p^3 alpha<=1, these imply, from the longitudinal kinematic equation,

    ||Delta^(k+2)Q|| <= C_F [p^5/r+p^2 alpha b^2(k+1)^2] H_k.  (11)

The constant C_F depends only on the already fixed L_z,L_R and coarse geometric constants, not c_a,C_b,k,p. This bound does not assume the desired order k+1.

For any sequence v and positive integer ell, direct telescoping gives

    Delta v(i)=(v(i+ell)-v(i))/ell
      -(1/ell) sum_(t=0..ell-2)(ell-1-t)Delta^2 v(i+t).

Therefore |Delta v|<=2||v||/ell+ell ||Delta^2 v||/2 on an interval accommodating the window. Apply this to v=Delta^k Q and take

    ell_k=ceil(K/(b(k+1))), K=32.

Then ell_k<=2K/(b(k+1)). Combining (11) and (5),

    ||Delta^(k+1) Q|| <= b(k+1) H_k
       [2/K + K C_F {p^5/(r b^2(k+1)^2)+p^2 alpha}].

Since p^5/(r b^2)=1/C_b^2 and p^2 alpha<=c_a, first choose c_a small and then C_b large to make the bracket <4/9. This proves the new Q bound by (5), and then the Z,R estimates above apply at order k+1. The constant choices are consistent: fix L_z,L_R from (4), fix C_F valid for alpha p^3<=1, decrease c_a, increase C_b, then increase C_D and n_D. This completes the analytic induction.

## 5. All windows fit

Use M=J+5 as a margin allowance for shifts. Start on I_1 obtained from I by trimming 4M on each side. The initial (10) holds there including all shifts. For k to k+1 trim ell_k+10M from each side. Prove the new Q bound on the new interval expanded by 4M, using the old bounds (the smoothing window and all shifts of order <=J+2 fit). Prove Z there on the expansion by 2M, using the new Q bound including one extra crude forward difference. Finally prove R on the new interval, using the shifted top value and the Z bound. Lower-order estimates remain valid on all smaller intervals. This realizes every preceding formal norm estimate by actual integer windows.

The total trimming on each end is

    O(b^(-1) log(J+1)+J^2).

Relative to L>=c r/p^4, the two ratios are at most
C p^(3/2) log(J+1)/sqrt(r) and C p^4 J^2/r. Under (T) they are arbitrarily small with a sufficiently large C_D (the first is bounded by C log(J+1)/(sqrt(C_D) p log(2n)), the second by C/(C_D p)). In particular a block of length >=c' r/p^4 survives. Enlarge C_D again so it has more than 100(D+1)(J+5) indices after a constant number of additional margins. No uncontrolled shrinking by a fixed fraction at every order occurs.

## 6. Integer polynomial closure and the cap contradiction

At k=k_* we have n||Delta^k Q||<=1/(2 L_z p)<1 and n||Delta^k Z||<=1/2. Since q,z are integer, these differences vanish exactly. By elementary Newton interpolation (a sequence with kth forward differences zero agrees with a polynomial of degree <k), each internal q_j and z agrees with a real polynomial of degree <=k_*-1 on a common long block. We only require values there; do not extend the geometric inequalities to all real t.

Recover X_T from z(i-1)-z_i, every other X_j from the centered second differences of the q_j in (1), and Y,c from those same polynomial sequences, using one-column margins. All K_j are therefore polynomials of degree <=2k_*-3 (constant cases included). On > (D+1)(2k_*-3) distinct integer indices each takes one of the D+1 integer values in [A,A+D]. If a polynomial of degree <=d were nonconstant, each of these values could have at most d roots. Hence all K_j are constant polynomials.

The exact cap polynomial

    P0(t)=z(t)^2+sum_(j=1..h-1) [q_j(t+1)^2-q_j(t)^2]

has P0(i-1)-P0(i)=sum_j K_j(i) on the same interval. Both sides are polynomials of degree <=2k_*-2, so enough sample points force that identity as polynomials. Thus P0 is affine.

This is impossible. z is nonconstant because X_T>0 on the surviving actual interval; hence z^2 has even degree >=2 and positive leading coefficient. If at least one q_j is nonconstant, let d be the largest of their degrees and a_j the leading coefficients of the polynomials of that degree. The sum of square differences has exact odd degree 2d-1 with leading coefficient 2d sum a_j^2>0. If all q_j are constant that sum is zero. In either case its leading degree cannot cancel the even leading degree of z^2. Hence P0 has degree >=2, contradiction.

This proof only uses positivity on the sampled interval, not global real positivity of the interpolants. The parity of h plays no role. This completes (T).

## 7. Bridge and geometric consequence

For a degree-two bridge chain, restrict to a same-side subchain of at least half the cuts. After a symmetry the right-cap identity is B_i+n^2=z_i^2 with n<=z_i<=2n integer, consecutive cap loss K_i in [A,A+D], and z strictly decreasing. The normalized cap has no Q terms. For h=1 choose the same p, alpha,b,H_k. From consecutive square differences, |Delta Z|<=C/r. Induct directly on k in Delta^k(Z^2)=Delta^k P: for k>=2 the highest coefficient is >=2, lower terms bounded by C L_z^2 p^2 alpha H_k and the defect by (6). Thus (10) for Z holds on intervals with the same or smaller trimming, and integer polynomial closure forces z^2 affine, impossible. No number-theoretic result is required for this bound.

By [A97 weighted visibility extraction](weighted-visibility-corridors-agent97.md), blob 8e12224492fe7b7111b79535d02f0ad3339cbe0f (with [A58's visibility refinement](visibility-forest-odd-wedge-agent58.md), blob c42e4c3a0c6c8fad81451c22b2ff07f7a2af196d), if r is not already O((W+1)^3), there is a marked corridor with m>=c r/(W+1)^2, h<=C(W+1). Here W is the full-neighbor square side. The exact A104 parallel bound gives r<=C(W+1)^5 in the parallel case. Otherwise, p<=C(W+1)^2 after the permitted end margins and same-side restriction. Applying (T) (or the bridge version) yields, under r<=sqrt(n),

    r <= C_D (W+1)^10 (log(2n))^2.

This uses only the cited exact extraction and parallel geometry, not any separate analytic square theorem. If a valid square estimate W<=C_D log(2n)^M_D is supplied separately, the resulting population exponent is 10 M_D+2. The generic uniform bounded-defect problem remains open; in particular this argument does not eliminate nongeneric maps or force W or r uniformly bounded.

## Review checklist

* Exact (1) and raw clip propagation: inherited strict-generic geometry, pinned above.
* Convolution bounds (8)-(9) and defect threshold (6) are uniform in the growing order.
* No circular derivative estimate in (11): the top derivative of C is crudely bounded by 2H_k, mixed ones use known lower orders.
* The cap equation determines Z at each order after Q, the reciprocal follows from VR=1, and smoothing gains one order of Q.
* Actual interval trimming is additive and explicitly below the seeded width.
* Final degree obstruction uses only leading coefficients, their squares, and integer bounded masses; no reference approximation or half-column averaging.
* The claimed theorem is author-level mathematics, not an independently reviewed or fully formalized result. It materially sharpens the local odd-height power 16 and the previous all-height large-power estimate, and resolves the bounded task of actual even-height exclusion in the indicated quantitative regime, rather than the original Q10.2.
