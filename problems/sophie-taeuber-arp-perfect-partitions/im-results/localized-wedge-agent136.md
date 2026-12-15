# Height-adapted width seed and localized factorial majorants for wedges

Agent136, 2026-12-15. Author-level new partial theorem for Q10.2. The exact local geometry is that of [A104](corridor-rigidity-agent104.md), Sections 2–3. Uses the [A136 intrinsic energy](parallel-energy-agent136.md), the [A16 width subsolution](width-barrier-agent16.md), and the algebraic convolution and cap closure of [A16's top-width bootstrap](top-width-bootstrap-agent16.md). The new ingredients are a *lower* multiplicative cut-height profile, geometric interlacing, a dyadic threshold barrier, and a pointwise support-distance majorant that does not accumulate smoothing-window losses.

## Theorem

Fix integer D>=0 and eta>0. For sufficiently large integer n, suppose an actual strict-generic complete nonparallel corridor, in the canonical wedge orientation, has h>=2 rows and m columns, total population r<=n^(1-eta), and masses in [A,B], B=A+D. There is C=C(D,eta) such that it is impossible to have both

    r >= C h² log²(2n),                                      (1)
    m >= C sqrt(r).                                          (2)

Thus, in the height regime (1), the previous universal m=O(sqrt(r) log(2n)) bound loses the *entire longitudinal logarithm*. Neither a square-width theorem nor noncongruence, parity or smooth-template comparison is needed locally.

**Conditional global consequence.** With A24's strict-generic population bound and A97/A104's exact weighted-visibility extraction, write w=W+1. Then

    r <= C_D [w^4 + w² log²(2n)]                             (3)

on all sufficiently large integer sides. This sharpens the prior w^4 log²(2n) estimate, including when W is bounded or polylogarithmic. If W=O(log^s(2n)), the conditional exponent is max(4s,2s+2), rather than 4s+2. No bound on W itself or full Q10.2 resolution is asserted.

## 1. Boundary rows have width O(n h/r) after O(sqrt(r)) columns

Put H=2n. We use raw (not half-integral effective) row heights here. Let u_j(i)=g(i+1,j)-g(i,j), X_j(i)=u_j(i)-u_j(i-1), q_j(i)=n+g(i,j)-g(i,j-1) for 1<=j<h. At the ends put q_0=0 and q_h(i)=z(i-1), where z(i)=2n-u_(h-1)(i) and n<=z<=2n. Write c_j(i)=q_j(i)-q_j(i+1), p_j(i)=c_j(i-1); in the raw top shape c_h(i)=X_(h-1)(i). The raw row shapes (X_j,q_(j+1)-q_j,c_(j+1),p_j) obey the clipped area formula; all clips are in [0,min(X,Y)].

At an interior transverse cut j, use the averaged six-neighbor operator L of [intrinsic energy, Section 2](parallel-energy-agent136.md). With upper and lower raw shapes (x,y,c,p),(X,Y,C,P), its weights in E,W,N,S,NE,SW order are

    ((y+Y-c-C)/2,(y+Y-p-P)/2,(x+X-c-C)/2,
     (x+X-p-P)/2,(c+C)/2,(p+P)/2).

They are nonnegative, |Lq|<=D/2, L kills affine functions of j, and Lf=ybar Delta_i² f for functions only of i, ybar=(y+Y)/2. The q increments are (-C,p,y,-Y,y-c,-Y+P). Its weighted square energy E(q) is >=kappa A ybar with kappa=1/128 by the two-shape energy lemma; since all widths <=H, E(q)>=E_min=A²/(256H). These identities include j=h-1 using the actual raw top support q_h.

Let ell_j=n j/h and t=q+ell. In the N,NE directions q increments are nonnegative and ell increments are +n/h; in S,SW they are nonpositive and ell increments are -n/h. E,W are unchanged. Hence E(t)>=E(q), Lt=Lq, and 0<=t<=P0=2H. For fixed D,r<=n^(1-eta), A~6n²/r, so A²>=2048 D H² for all large n, which gives E_min>=4 D P0.

On a full cut interval [l,u], define

    lambda=sqrt(kappa A)/(64P0),
    f(i)=(1-lambda)^(i-l)+(1-lambda)^(u-i),
    phi(t)=t(2P0-t)/P0²,  b(t)=t(P0-t).

The same exact quadratic increment rules as in the intrinsic energy proof give Lphi(t)<=-3E(t)/(4P0²), Lb(t)<=-7E(t)/8. Also L(f phi(t))<=-f E(t)/(2P0²): the horizontal term costs at most 2lambda² f ybar, while by Cauchy-Schwarz the mixed term costs at most 4lambda f sqrt(2 ybar E(t))/P0. Each is <f E(t)/(8P0²).

Now compare v=ell-q to

    W=P0 f phi(t)+(D/E_min)b(t).

Here Lv>=-D/2, LW<-D/2, v<=0 at transverse ends (q_h>=n), and v<=t<=P0 phi(t)<=W at longitudinal ends. The nonnegative-neighbor maximum principle gives v<=W. On a central half of the interval, after the m>=C sqrt(r) gate, f<=1/8; also DP0/E_min<=1/4. Since P0 phi(t)<=2t and b(t)<=P0 t, we obtain v<=t/2, or

    q_j >= n j/(3h).                                        (4)

The earlier upper profile q_j<=2H j/h also holds; only (4) is needed here. Bottom area K_0=2X_0 q_1-c_1²>=X_0 q_1 by clip admissibility, so X_0<=3B h/n.

For the other boundary use the exact axial reflection S(x,y)=(x,-x-y), exchanging the two wedge parent sides. A104's reciprocal transformation is (i,j)->(i-j,T-j), T=h-1 (no parity assumption); adding a common affine gauge to the slopes does not alter shape widths. In particular the reflected u'_0(i')=u_T(i'+T), hence X'_0(i')=X_T(i'+T). The reflected q'_1(i')=z(i'+T-1)-q_T(i'+T-1). The common full reflected rectangle loses O(h) columns. Applying the same lower profile there bounds X_T<=3B h/n on a common central block of length >=c m. All trims are harmless since (1),(2) imply m>>h. This reflection is solely a geometric orientation change, not a comparison of different integer caps; no even-height phase alignment is assumed.

## 2. Interlacing and dyadic threshold width comparison

Choose U=C1 n h/r with fixed absolute C1 large enough to dominate both boundary width bounds. At each internal cut, u_j(i)=u_(j-1)(i)-c_j(i), 0<=c_j(i)<=X_(j-1)(i), whence

    u_(j-1)(i-1)<=u_j(i)<=u_(j-1)(i).

Iterate to get u_0(i-j)<=u_j(i)<=u_0(i). Thus on the common block after h more margins,

    X_j(i)<=u_0(i)-u_0(i-1-j)<= (j+1)U <= hU.              (5)

The exact width subsolution of A16 holds at interior *row* sites, with its own (unaveraged) six weights (Y-c,Y-p,X-c,X-p,c,p):

    L_row X >= -2D.

At a positive maximum against a barrier with baseline V>=U, we have X>=V, hence Y/X<=1+B/(2V²). For T>=2 set S_V=ceil(sqrt(1+B/(2V²))), lambda_V=1/(16 T S_V), f_V as above with this decay, phi_j=1+j(T-j)/T², b_j=j(T-j)/2. A16's exact product computation gives L_row(f_V phi)<=-X f_V/T² at such a site, and L_row b=-X. If current X<=4V throughout a cut rectangle and the transverse boundary remains X<=U<=V, then

    W_V=V+(3D/V)b_j+4V f_V phi_j

dominates all boundary values and has L_row W_V<-2D at any positive maximum of X-W_V. Hence X<=W_V throughout. After trimming ceil(80 T S_V) at each end, f_V<=2 exp(-5)<1/32, and the defect term is <=V/4 for all large n because D h²/U²=O_D(r²/n²)=o(1). Thus X<=2V on the shortened block.

Start with X<=2^K U, K=ceil(log_2 h), from (5). For k=K,K-1,...,2 use V=2^(k-2)U; the above step replaces the bound 2^k U by 2^(k-1)U. If h=2 the boundary bounds already suffice. In each stage

    T S_V <= C2 [h + sqrt(r) 2^(-(k-2))].

Therefore total longitudinal trim on either side is O(h log(2h)+sqrt(r))=O(sqrt(r)) by (1). In contrast a one-shot threshold U would cost sqrt(r) log h. Since the initial common block has length >=c m, choose the constant in (2) large enough for a surviving block of length >=c' m with

    X_j <= 2U = O(n h/r) for every row.                     (6)

## 3. Exact normalized coarse bounds with parameter h

Switch back to the effective variables of A104/A16. Normalize by n: Q=q/n, Z=z/n, U_j=X_j/n (distinct from the preceding dimensional threshold), C_j=c_j/n, V_j=Y_j/n, R_j=1/V_j, a=A/n², d_j=(K_j-A)/n². Now Q_0=C_0=C_h=0, Q_h(i)=(Z_i+Z_(i-1))/2, and

    C_j=-Delta Q_j (1<=j<h),
    V_j=Q_(j+1)-Q_j,
    G_j=a+d_j+C_(j+1)²+C_j(i-1)², U_j=G_j R_j/2,
    Delta² Q_j(i)=U_j(i+1)-U_(j-1)(i+1),
    Delta Z(i)=-U_T(i+1).                                  (7)

The effective height is >=A/(2X_j) by the exact effective area formula, including the wedge top. From (6), the clip bounds, and h²/r small, on the surviving interval I=[l,u] (retain fixed margins) we have with one absolute C0>=1

    |Q|,|Z|<=2, Z>=1,
    V>=1/(C0 h), |R|<=C0 h,
    |Delta Q|, |Delta Z|, |C|<=C0 h/r, |G|<=C0/r.          (8)

Thus the natural parameter of the derivative majorant is M=h, not r/m or hr/m. I has length >=c'm and r satisfies (1).

## 4. Local support-distance majorants

A global nested-interval gain at order k costs a smoothing radius proportional to 1/(beta(k+1)); summing these windows would introduce an unwanted log log n, and fixed padding can cost log² n. Instead every estimate is pointwise with the distance of its actual support to the ends of I.

Let J=ceil(log(2n)), alpha=c_a/h, beta=C_b h/sqrt(r), and L0=128, Lambda=4096 L0. Choose constants C_b and c_a below. For an integer interval [s,t] within I put d=min(s-l,u-t). For d>0 set

    b(d)=beta+Lambda/d,
    H_k(d)=alpha b(d)^k k!/(k+1)^2, k>=1.

For Delta^k Q(i) and Delta^k Z(i), use support [i,i+k]; for Delta^k R(i), Delta^k G(i), Delta^k U(i), use thick support [i-2,i+k+2]. A bound at order k is required only when b(d)(k+1)<=1. At a thick support, all shifted product terms and all Q,Z terms from (7), including clips at i-1 and top half-sums, lie inside that support. Lower orders have smaller required b(d) times order, and any sub-support has distance at least d.

Define H_k^*=alpha (2beta)^k k!/(k+1)^2 and tau=1/(2n). Choose integer B0>=8 with 4/B0<eta/2. Enlarge the constant in (1) so that 2beta(J+1)<=2^(-B0). For large n, H_1^*>tau and H_J^*<=tau. Let K be the first k>=1 with H_k^*<=tau. Then K<=ceil(log_2(2n)/B0)<=J. For k<K, H_k(d)>=2^(-k)H_k^*>2^(-k)tau, so

    |Delta^k d_j|<=2^k D/n²<=h H_k(d)/r.                   (9)

Indeed the ratio to h H_k(d)/r is <=2D r 4^k/(h n), which tends to zero by r<=n^(1-eta) and the upper bound on K. No defect bound at the possibly overshooting terminal order K is used.

Induct for all admissible supports through order K on

    |Delta^k Q|, |Delta^k Z| <= H_k(d),

and for all admissible thick supports through order K-1 on

    |Delta^k R| <= L_R h² H_k(d), L_R=4 C0².

The k=1 Q,Z estimates follow from (8) and H_1(d)>=c_a C_b/(4sqrt(r)), after enlarging (1). At any fixed support distance d, the shifted Leibniz rule and A16's exact convolution estimates are unchanged:

    (4/9)b(d)(k+1) <= H_(k+1)(d)/H_k(d) <= b(d)(k+1),
    sum_(1<=l<k) binom(k,l) H_l H_(k-l) <=8 alpha H_k,
    sum_(1<=l<k) binom(k,l) H_(l+1) H_(k-l+1)
                                    <=8 alpha b(d)^2(k+1)^2 H_k.

For example, the first sum divides by alpha H_k into terms (k+1)^2/[(l+1)^2(k-l+1)^2]; split in two halves and use sum_(l>=1)1/(l+1)^2<=1. All H's here have distance d. Each actual shifted sub-support has distance at least d so its bound is no larger. Isolating the leading derivative in Delta^k(VR)=0 gives the reciprocal gain with L_R as above if c_a<=1/(64C0), exactly as A16. For G, the highest clip difference at order k is bounded by 2H_k using two shifted Delta^k Q values; lower orders use H_(l+1). Equation (9), the square product rule, and (8) give

    |Delta^k G| <= C_G [h/r+alpha b(d)^2(k+1)^2] H_k(d),
    |Delta^k U| <= C_U [h²/r+c_a b(d)^2(k+1)^2] H_k(d),     (10)

where C_G=8C0+17 and C_U=C0 L_R+C0 C_G+8 C_G L_R, as in A16. These estimates hold at every admissible thick support, since (8) and all lower-order bounds needed by shifted Leibniz are available there. There is no unknown order k+1 term.

### The localized gain

For a target Q,Z support [i,i+k+1] at distance d with b(d)(k+2)<=1, choose

    ell=ceil(L0/[b(d)(k+1)]), delta=ell+3.

Since b(d)>=Lambda/d and d>=Lambda(k+2), the choices imply

    8(k+2)delta<=d.

For all predecessor supports used below, their distance d' is >=d-delta. Indeed Q of order k at i or i+ell extends only ell to the right, and thick U of order k at i+t+1, 0<=t<=ell-2, extends at most ell+1 to the right or 1 to the left of the target; the thick U for the Z recurrence is also included. All lower shifted terms stay inside those thick supports.

Consequently

    b(d') <= b(d)/(1-delta/d),
    b(d')(k+1)<=b(d)(k+2)<=1,
    b(d')<=2b(d), H_k(d')<=2H_k(d).

The second inequality follows by cross multiplication; the last uses (1-delta/d)^k>=1-k delta/d>=7/8. Thus all predecessor estimates are admissible and controlled, even very near an end relative to the *order-dependent* support size.

Use the exact interpolation identity from A16, for v=Delta^k Q,

    Delta v(i)=[v(i+ell)-v(i)]/ell
      -(1/ell) sum_(t=0..ell-2)(ell-1-t)Delta² v(i+t).

Here |v|<=2H_k(d) at both endpoints and |Delta² v|<=4C_U[h²/r+4c_a b(d)^2(k+1)^2] H_k(d), by (7),(10) at the predecessor supports. Using L0/[b(d)(k+1)]<=ell<=2L0/[b(d)(k+1)] gives

    |Delta^(k+1)Q|/[b(d)(k+1)H_k(d)]
      <= 4/L0 + 4 L0 C_U [1/(C_b²(k+1)²)+4c_a].

The direct top recurrence similarly gives

    |Delta^(k+1)Z|/[b(d)(k+1)H_k(d)]
      <=2 C_U [b(d)/(C_b²(k+1))+4c_a b(d)(k+1)].

Choose C_b=1024 C_U, c_a=min(1/(64C0),1/(256 L0 C_U)). Both displayed bounds are <4/9. The lower ratio bound yields H_(k+1)(d) as desired. If k+1<K, obtain the reciprocal gain at order k+1 on admissible thick supports by shifted Leibniz; its Q,Z sub-supports have just been proved. If k+1=K, no terminal reciprocal or defect estimate is needed. This completes the pointwise induction, without ever trimming a global interval per order.

## 5. Rounding and the exact polynomial cap obstruction

On the central half of I, all order-K supports have distance >=c''m after fixed margins. Conditions (1),(2) ensure that this is >=Lambda/beta (enlarge the absolute constants), so b(d)<=2beta, b(d)(K+1)<=1, and H_K(d)<=H_K^*<=tau. Thus the unnormalized integer differences Delta^K q_j and Delta^K z are zero exactly. The interval has length >> (D+1)(J+5) by (1),(2); in particular every needed shift and enough evaluation points remain.

Use Newton interpolation for the integer q_j,z, obtaining polynomials of degree <=K-1. From (7), X_T=z_(i-1)-z_i and X_j-X_(j-1)=Delta_i² q_j, so all width functions, effective heights and clips are polynomial on the surviving block. The masses are polynomials of degree <=2K (the sharper degree is immaterial); taking values in the D+1 integer masses at >2K(D+1) distinct indices forces every mass polynomial to be constant by the root bound. Finally the exact A104 cap identity

    B_i+n²=z(i)²+sum_(j=1..h-1)[q_j(i+1)²-q_j(i)²],
    B_(i-1)-B_i=sum_j K_j(i)

forces the cap polynomial to be affine. But z is nonconstant because X_T>0 on the actual corridor, so z² has positive even leading degree >=2. If any q_j is nonconstant, the forward square-difference sum has odd degree 2d-1 for d=max deg(q_j), with positive leading coefficient 2d times the sum of squares of the leading coefficients at that degree. If none are nonconstant, that sum vanishes. The even and odd leading degrees cannot cancel. This contradicts the affine cap. This last step is the established A16 polynomial closure, not a new approximation.

## 6. Conditional population bound and evidence

Use A97's exact weighted-visibility extraction: either r<=C w³ or it supplies a complete marked corridor with m>=c r/w², h<=C w, w=W+1. The O(h+1) orientation/margin trims are negligible if r>C'[w^4+w² log²(2n)] with sufficiently large C'. For the wedge alternative this inequality would imply both (1) and (2). For a parallel corridor use [the intrinsic energy theorem](parallel-energy-agent136.md), m=O(sqrt(r)); for a bridge use [the uniform fixed-D bridge theorem](bridge-uniform-power-classes-agent136.md). A24 gives the population premise r<=n^(1-eta) for a fixed eta>0. This proves (3), conditional on those geometry/population inputs. The prior unrestricted-residue wedge theorem of A16 still covers arbitrary heights with its longitudinal logarithm, so retain it as an alternative bound.

- [WedgeLocalized136.lean](../sims/WedgeLocalized136.lean): strict Lean 4.36.0-rc2 PASS; six printed standard-only axiom audits for affine energy gain, lower profile rearrangement, interlace step/iteration, cleared radius comparison and predecessor admissibility.
- [check_wedge_localized136.py](../sims/check_wedge_localized136.py): 5,000 exact rational support-radius cases, 150 convolution orders and 750 gain bounds PASS locally. These are diagnostics, not the proof of the analytic comparison or all-order induction.
- Push-only CI revision [191940df57cab54927756f9109ca5bb98b42555c](https://github.com/FlareZ123/sniper/commit/191940df57cab54927756f9109ca5bb98b42555c) on ci/agent136. The real barriers, geometry, dyadic sum, and localized analytic bootstrap are proved in prose, not fully Lean formalized.
- Independent review requested, particularly the lower profile at the raw top, dyadic boundary-layer sum, and thick-support induction. External novelty unassessed. No new original problem solution count.
