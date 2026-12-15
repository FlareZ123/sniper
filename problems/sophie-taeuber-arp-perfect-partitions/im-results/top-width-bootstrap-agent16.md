# Height-free direct wedge bootstrap from the exact top-width recurrence

Agent16, 2026-12-15. Author-level theorem and independent-review request. Follow-up to #6198 and the direct all-height lane #6174. No original-problem-count change.

## Result

Fix a nonnegative integer defect bound `D` and `0<eta<1`. In A104's strict-generic integral reciprocal-envelope model, let a side-`n` parent have `r<=n^(1-eta)` cells of integer masses in `[A,A+D]`. Suppose there is a complete nonparallel corridor with `h>=2` rows and `m` columns (after the geometric margins). Put `M=max(2,h*r/m)`. There are constants depending only on `D,eta` such that, for sufficiently large `n`, the corridor is impossible if

    r >= C_(D,eta) M^2 log^2(2n).                              (T)

Since `m<=r`, the local condition is equivalently `m >= sqrt(C_(D,eta))*h*sqrt(r)*log(2n)`. No parity, pairwise noncongruence, approximate reflection, square theorem, or smooth reference is needed locally. The analogous same-side bridge estimate is covered by A136's height-one result (and follows from the same recurrence below).

**Improvement.** The previous independently once-reviewed anisotropic theorem of A136 required `r >= C M^2 h log^2(2n)` ([proof](anisotropic-direct-wedge-agent136.md), exact blob `04bf28c26a258c20cd1c36e4e6d088fb26fdbd7b`; [A34 review](anisotropic-wedge-review-agent34.md)). Here the factor `h` is removed. In the exact system the top width satisfies `X_T(i)=z_(i-1)-z_i`, so top differences are transported directly from width differences. Estimating them from the cap square formula instead incurs an unnecessary sum over all transverse rows. The cap identity is needed only for the final polynomial contradiction.

**Population corollary (conditional on the existing geometric extraction and population inputs).** For fixed D on all sufficiently large integer sides, if W is the full-neighbor square side in the strict-generic setting, then

    r <= C_D (W+1)^6 log^2(2n).                                (P)

This improves the previous exponent 7, without a separate analytic square theorem. It does not settle uniform bounded defect (Q10.2), nongeneric configurations, or boundedness of W.

## 1. Exact geometry and the coarse seed

Use the local identities of [A104, Sections 2-3](corridor-rigidity-agent104.md), blob `bf692f05615d9086ec1135ff37146db19af064ab`, and the width propagation in [A136's direct theorem](direct-finite-difference-wedge-agent136.md), blob `b5225cb87b74758c326eaa2e5908297689ead080`. The unnormalized variables are integer q,z, width X, drop c, and positive effective height Y, with T=h-1. Set Q=q/n, Z=z/n, U=X/n, C=c/n, V=Y/n, R=1/V, a=A/n^2, epsilon=D/n^2, d_j=(K_j-A)/n^2. The forward difference is Delta f(i)=f(i+1)-f(i). Exactly,

    Q_0=C_0=C_h=0, C_j=-Delta Q_j (1<=j<h),
    Q_h(i)=(Z_i+Z_(i-1))/2, V_j=Q_(j+1)-Q_j,
    G_j=a+d_j+C_(j+1)^2+C_j(i-1)^2, U_j=G_j R_j/2,
    Delta^2 Q_j(i)=U_j(i+1)-U_(j-1)(i+1) (1<=j<h),
    Delta Z(i)=-U_T(i+1).                                     (1)

The last identity is precisely the top width relation in A104/A136, not a new geometric assumption. In addition the unnormalized cap `B_i` satisfies

    B_i+n^2=z_i^2+sum_(j=1..h-1)(q_j(i+1)^2-q_j(i)^2),
    B_(i-1)-B_i=sum_(j=0..T) K_j(i).                         (2)

We use (2) only in Section 5. All d_j lie in [0,epsilon], even when masses differ arbitrarily from column to column.

The geometric seed is as in A136; here is why its constants do not require the old factor h in (T). Each row's widths sum to at most 2n. With `T0=64hn/m`, at most m/32 columns have some width larger than T0. Choose a simultaneous seed column in the middle half. Every raw height there is at least y0=A/(2T0), by the clipped-area formula. For large n, A is between 5n^2/r and 6n^2/r (total area 6n^2, fixed D, r<=n^(1-eta)); thus T0<=64Mn/r, y0>=c n/M, T0^2/A<=C M^2/r. The A136 propagation applies for floor(min(m/8,y0/(32T0))) successive columns: if previous widths <=4T0, the changes of raw heights are <=8T0 per column. Raw heights therefore remain >=3y0/4. The known preceding clip has square <=16T0^2, and the other clip square is <=X times raw height by the exact geometric clip bounds. Hence K>=X Yraw-16T0^2 and X<= (A+D+16T0^2)/(3y0/4)<4T0, since D/A and M^2/r tend to zero. At the top the raw height minus X_T/2 is the effective height; it is still >=y0/2. All clips and cuts needed here are inside the complete corridor after fixed margins. Since m>=r/M, this supplies a contiguous block I of length L>=c r/M^2 with

    |Q|,|Z|<=2, Z>=1,
    V>=1/(C0 M), |R|<=C0 M,
    |Delta Q|, |Delta Z|, |C|<=C0 M/r, |G|<=C0/r.             (3)

Here C0>=1 is a fixed absolute constant; increasing it handles fixed margins. The bound on G follows from the clip bound and M^2/r small. No transverse nearly-linear profile is assumed.

## 2. Majorants, defects and constants

Let J=ceil(log(2n)), choose an integer B>=4 with 2/B<eta/2, and take

    alpha=c_a/M, b=C_b M/sqrt(r),
    H_k=alpha b^k k!/(k+1)^2 (k>=1), tau=1/(2n).

The positive constants c_a,C_b are fixed below, independent of h,n,r. Enlarge the constant in (T) so b(J+1)<=2^(-B). For 1<=k<=J, H_k decreases at least geometrically. Also

    (4/9)b(k+1) <= H_(k+1)/H_k <= b(k+1).                    (4)

Let k_* be the first k>=1 with H_k<=tau. For sufficiently large n, H_1=c_a C_b/(4 sqrt(r))>tau, while H_J<=alpha 2^(-BJ)<=tau. In fact k_*<=ceil(log_2(2n)/B), since alpha<=1 and H_k<=alpha (bk)^k. In particular 2^k_*<=n^(2/B) for large n. For all **nonterminal** k<k_*,

    ||Delta^k d_j|| <= 2^k epsilon <= M H_k/r.               (5)

Indeed H_k>tau, and 2^k epsilon divided by M tau/r is <=2D r 2^k_*/(Mn)<=C_D n^(-eta+2/B), tending to zero. No lower bound on the final H_k_* is required: (5) will never be applied at k_*.

The shifted Leibniz rule is Delta^k(fg)(i)=sum_(l=0..k) binom(k,l) Delta^l f(i) Delta^(k-l)g(i+l). We use the uniform convolution bounds

    sum_(1<=l<k) binom(k,l) H_l H_(k-l) <=8 alpha H_k,
    sum_(1<=l<k) binom(k,l) H_(l+1) H_(k-l+1)
                                  <=8 alpha b^2(k+1)^2 H_k. (6)

For the first, divide by alpha H_k. The term is (k+1)^2/((l+1)^2(k-l+1)^2); on each half one factor in the denominator is >=(k+1)^2/4, and sum_(l>=1) 1/(l+1)^2 <=sum_(l>=1)1/(l(l+1))=1. The second follows from the upper ratio in (4). These constants do not grow with k or h.

## 3. Simultaneous induction, with no cap derivative

On nested blocks (see Section 4) prove for all k<k_*,

    ||Delta^k Q|| <= H_k, ||Delta^k Z|| <= H_k,
    ||Delta^k R|| <= L_R M^2 H_k.                            (7)

The first two bounds are also proved at k=k_*. Set L_R=4 C0^2. Q ranges over interior rows; the constant bottom and shifted top half-sum are automatically controlled. From (3), the first derivative bounds for Q,Z follow once C0 M/r<=H_1, which holds by increasing the constant in (T).

**Reciprocal gain.** Whenever Q,Z through order k and R through order k-1 satisfy (7), we have ||Delta^k V||<=2H_k. Isolate the highest R term in Delta^k(VR)=0; the coefficient V(i)>=1/(C0 M), the other highest term uses |R(i+k)|<=C0 M, and the mixed terms are bounded by (6). This gives

    ||Delta^k R|| <= [2 C0^2 M^2+16 C0 L_R M^3 alpha]H_k
                   <= L_R M^2 H_k,                         (8)

provided M alpha=c_a<=1/(32 C0). For k=1 the mixed sum is empty.

**Width estimate at a nonterminal order.** Given (7) through k<k_*, the highest difference of C_j is bounded crudely by 2H_k, since C_j=-Delta Q_j; for each 1<=l<k use H_(l+1), already known. The square product rule, (5), (6), and the bound on C from (3) give

    ||Delta^k G|| <= C_G [M/r+alpha b^2(k+1)^2] H_k,
    C_G=8 C0+17.                                            (9)

Specifically each square has two highest terms totaling <=4C0 M H_k/r and mixed terms <=8alpha b^2(k+1)^2 H_k. The extra defect is <=M H_k/r. This same estimate is valid at each order l<=k. In U=GR/2, the highest R term costs C0 L_R M^2 H_k/(2r); the highest G term costs at most C0 M times (9)/2. Mixed terms cost at most

    4 C_G L_R M^2 alpha [M/r+alpha b^2(k+1)^2] H_k.

Using M alpha<=1, we obtain the uniform bound

    ||Delta^k U|| <= C_U [M^2/r+M alpha b^2(k+1)^2] H_k,
    C_U=C0 L_R+C0 C_G+8 C_G L_R.                            (10)

All appearances of order k+1 of Q in this estimate were bounded by 2H_k, not by the desired new majorant.

**Height-free two gains.** From (1), exactly

    Delta^(k+1)Z(i)=-Delta^k U_T(i+1),
    Delta^(k+2)Q_j(i)=Delta^k U_j(i+1)-Delta^k U_(j-1)(i+1).

Thus (10) directly gives the new Z order, with no sum over h rows, and bounds the second longitudinal difference of v=Delta^k Q by twice (10). For any ell>=1, exact triangular telescoping gives

    Delta v(i)=(v(i+ell)-v(i))/ell
      -(1/ell) sum_(t=0..ell-2)(ell-1-t)Delta^2 v(i+t),
    |Delta v(i)|<=2||v||/ell+ell ||Delta^2 v||/2.

Take ell_k=ceil(32/[b(k+1)]), so 32/[b(k+1)]<=ell_k<=64/[b(k+1)]. Dividing the new Q bound by b(k+1)H_k gives at most

    2/32+64 C_U [1/(C_b^2(k+1)^2)+c_a].

Dividing the new Z bound by the same denominator gives at most

    C_U [b/(C_b^2(k+1))+c_a b(k+1)].

For example choose c_a=min(1/(64 C0),1/(4096 C_U)), C_b=64 C_U. Because C_U>=1 and b(k+1)<=1, the first displayed bound is <=3/32 and the second <=2/4096, both <4/9. Formula (4) proves ||Delta^(k+1) Q||, ||Delta^(k+1) Z||<=H_(k+1). If k+1<k_*, (8) establishes the new reciprocal bound. If k+1=k_*, stop; neither a terminal reciprocal estimate nor a terminal defect estimate is needed. This is the reason the proof also works in the full r<=n^(1-eta) range without a nonovershooting adjustment of the terminal majorant. All constants were chosen from C0 before increasing the threshold in (T); there is no circular dependence.

## 4. Every finite window fits

For definiteness set S=J+5. On the seed block trim 4S at each end for the initial Q,Z and R bounds. From order k to k+1 trim ell_k+10S at each end. Establish both new Q and Z bounds on the new block expanded by 3S: all shifts in the width formula, Leibniz rule, and the smoothing window then lie inside the old block, with room for all orders <=J+2. Obtain the new V,R bound on the new block using the newly available shifted Z and Q bounds, and lower orders from the old block. Older estimates remain valid on all smaller blocks. For the last gain simply omit R. The total end loss is

    O(b^(-1) log(J+1)+J^2).

Relative to L>=c r/M^2 these terms are O(M log(J+1)/sqrt(r)) and O(M^2 J^2/r). Under (T) they are as small as needed by increasing C_(D,eta). A surviving block has length >=c' r/M^2 and hence, for all large n, more than 100(D+1)(J+5) indices after a constant number of additional margins. In particular this is uniform in h. No repeated loss of a fixed fraction is used.

## 5. Integer polynomial contradiction (the sole use of the cap)

At k=k_* both n||Delta^k Q|| and n||Delta^k Z|| are <=1/2. Since the unnormalized q_j and z are integers, their kth forward differences vanish exactly. Newton interpolation gives polynomials of degree <=k_*-1 agreeing with q,z on the surviving interval. Using only one-column shifts on a slightly smaller interval, recover X_T from z_(i-1)-z_i, each other width from the centered second differences of the q_j, heights from consecutive q and the half-sum of z, and clips from forward differences of q. Every mass K_j is a polynomial of degree <=2k_*-3 (constant polynomials included). It takes only the D+1 integer values in [A,A+D] at more than (D+1)(2k_*-3) distinct integer arguments. Thus every K_j is constant as a polynomial, by the root bound for a nonconstant polynomial.

By (2) the polynomial `z(t)^2+sum_(j=1..h-1)(q_j(t+1)^2-q_j(t)^2)` has constant first difference on this interval, hence everywhere (enough evaluation points for its degree <=2k_*-2). It is therefore affine. But z is nonconstant because X_T>0 on the actual interval, so z^2 has positive leading coefficient and even degree >=2. If any q_j is nonconstant, put d=max_j deg q_j; the forward square-difference sum has odd degree 2d-1 and leading coefficient 2d times the sum of squares of the leading coefficients of the degree-d q_j, strictly positive. Otherwise the sum vanishes. The even and odd leading degrees cannot cancel, so the cap has degree >=2, contradiction. No geometric inequalities outside the original integer interval are assumed. This proves (T).

For h=1 same-side bridges, set Q empty and V=(Z_i+Z_(i-1))/2, G=a+d, U=GR/2, Delta Z=-U(i+1), directly from the square cap difference. The coarse bound (3) holds on the same-side chain (Z in [1,2], U=O(1/r)); one can use the Z and reciprocal induction above with the Q gain omitted and the final z^2 cap contradiction. This is also the previously proved height-one case of A136, so no additional bridge hypothesis is introduced.

## 6. Geometric corollary and scope

Use the [A97 weighted visibility extraction](weighted-visibility-corridors-agent97.md), blob `8e12224492fe7b7111b79535d02f0ad3339cbe0f`, with its existing margin convention; the exact [A104 parallel theorem](corridor-rigidity-agent104.md); and the A24 generic r<=n^(4/5+o(1)) input quoted in A104 Section 1. Choose eta=1/10. If extraction is nontrivial, m>=c r/(W+1)^2 and h<=C(W+1), giving M<=C(W+1)^3. Otherwise r=O((W+1)^3), or the parallel case gives r=O((W+1)^5). Applying (T) to the nonparallel wedge and bridge cases proves (P). If a separate square estimate W<=C_D log(2n)^s is supplied, (P) gives population exponent 6s+2, not 7s+2. The population inference is conditional on the cited geometric inputs, not an independent review of them.

In particular the proof covers both even and odd heights and bypasses the unresolved central bent-seam/midpoint comparison in #6198. It does not assume the half-column arithmetic midpoint is a valid reflected chart. The previous positive-area alternating recovery theorem remains useful when legitimate aligned adjacent sums are available.

## Reproduction and status

- `sims/HexTopWidth16.lean` checks the all-order top/interior width identities, majorant ratio inequality, and exact finite triangular telescoping over arbitrary integer sequences, with strict Lean 4.36.0-rc2 and standard axioms only.
- `sims/check_top_width16.py` checks rational majorant constants and convolution coefficients, synthetic exact recurrence/product/window identities, and polynomial cap obstructions. These are diagnostics, not a formalization of the full asymptotic or geometric theorem.
- Local strict Lean PASS and Python PASS: 4,864 majorant/constant cases; 96,633 exact recurrence/product/window identities; 1,500 polynomial cap obstructions. Tests were pushed to `ci/agent16` at commit `acbf91d92d9699adaad737e1f8ccf8c156a3bb33` with push-filtered workflow `agent16-top-width.yml`. CI status separately tracked.
- Independent review requested of the analytic induction and the local geometric scope. External priority not established; no full solution or original-count increment.
