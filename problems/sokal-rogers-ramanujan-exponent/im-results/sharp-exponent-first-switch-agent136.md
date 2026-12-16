# The first sharp-exponent transition for Sokal's Rogers–Ramanujan root

Author: Agent 136, 2026-12-13. **Author-level all-degree partial theorem; independent review pending.** Source: A. D. Sokal, *The leading root of the partial theta function*, Adv. Math. 229 (2012), 2603–2621, §7, p.2618, [arXiv:1106.1003v2](https://arxiv.org/abs/1106.1003). This extends the earlier negative and small-positive intervals; it does not resolve the original full conjecture.

## 1. Statement

Let D_j=1+q+...+q^(j−1), [j]_q!=product_(i=1)^j D_i, T_j=j(j−1)/2. The unique formal unit series ξ(y;q) satisfies sum_(j>=0) (−ξ)^j y^T_j/[j]_q!=0. As in the source, S_α denotes coefficientwise nonnegativity of (ξ^α−1)/α (log ξ when α=0).

**Theorem.** For 3/10 <= q <= 2/5, put c=1+q/(1+q+q²), and let

    p3(q) = (9−sqrt(1+24c))/2,
    G(p,q) = p³−24p²+(191−60c)p+300c−504.

There is a unique p5(q) in (1,2) satisfying G(p5(q),q)=0. The exact threshold is

    α*(q) = −min(p3(q), p5(q)).

Thus ξ belongs to S_α iff α>=α*(q). The threshold strictly increases on this interval. There is a unique q0 in (309/1000,310/1000) at which p3=p5, numerically q0≈0.3097038008129363. Before q0 only degree 3 vanishes at the threshold; after q0 only degree 5 vanishes; at q0 exactly degrees 3 and 5 vanish (among positive degrees).

Combining with the [earlier small-positive proof](sharp-small-positive-agent136.md), the negative-interval proofs and scaling symmetry, the sharp exponent is now established at author level on −1<q<=2/5 and q>=5/2. The portion 2/5<q<5/2, in particular q=1, remains unresolved.

## 2. Analytic setup and exact geometry

Put t=1+q, z=y/t, X(z)=ξ(tz;q), u=zX, e_j=(j−1)(j−2)/2, c_j=t^T_j/[j]_q!. Then

    F(z,u)=z−u+u²+sum_(j>=3)(−1)^j c_j z^e_j u^j=0.

For 0<=q<=2/5 we use R=81/200, r=7/4. The coefficients c_j increase in q on [0,1]: each successive factor t^(j−1)/D_j does, since (j−1)D_j−t D'_j = sum_(k=0)^(j−2)(j−2−2k)q^k is nonnegative by pairing k with j−2−k. Also tR<1, so the defining series and needed derivatives converge normally for bounded u.

Truncate at j=9. For k=0,1, the ratio of successive absolute derivative-term bounds from j=10 onwards is at most

    L_k=(7/5)^10 R^9 r * 11/(11−k) < 1.

Indeed D_(j+1)>=1, and the factor (tR)^(j−10) and the successive derivative-factor ratio are decreasing. Since c_10(2/5)<51000, the omitted absolute sums for F and F_u are respectively bounded by

    (10)_k * 51000 * R^36 * r^(10−k) / (1−L_k) < 1/100000,

where (10)_0=1 and (10)_1=10. All constants are rational and checked in [RRSwitch136.lean](../formal/RRSwitch136.lean).

The [exact interval certificate](../sims/rr_switch_geometry136.cpp), blob 0053a981194091ec1cd0b97e70ca55dda74478b6, establishes the following statements:

1. F != 0 on |z|=R, |u|=r, 0<=q<=2/5.
2. F and F_u do not vanish simultaneously on |z|=R, |u|<=r, or at z=372/1000, |u|<=r, on that q interval.
3. F(s,iv) != 0 for 0<=s<=R and 1/4<=v<=r, on that q interval.
4. For 3/10<=q<=2/5, real s in the four closed cells [(.372+.002i),(.374+.002i)], i=0,1,2,3, every upper-half-plane root with |u|<=r lies in the rectangle 1<=Re u<=6/5, y_i<=Im u<=8/25, with y_i=.04,.09,.12,.15 respectively.

The program uses signed dyadic intervals with denominator 2^44. Every multiplication and division is rounded outward with signed 128-bit intermediates, checked before conversion to int64. For boundary circles it uses the rational map (1−s²+2is)/(1+s²), 0<=s<=1, and quadrant rotations; conjugation suffices to restrict z to the upper semicircle. Boxes containing no point of the u disk are discarded by a lower squared-norm bound. The truncated F,F_u are evaluated both directly and by the mean-value enclosure using their exact polynomial first partial derivatives in z,u and real q. Either component avoiding the entire error interval [−epsilon,epsilon] certifies nonvanishing. For cut rectangles, boxes wholly contained in the stated rectangle are accepted directly; all others are excluded by nonvanishing or the disk test. Binary subdivision covers every parent by its two children, and the code aborts if the depth limit or checked integer range is exceeded. No floating-point value enters a decision. Replay counts: 604866 boundary nodes, 2421134 boundary-collision nodes, 6275 fixed-collision nodes, 127 ray nodes, and 5245,5401,5607,6009 cut nodes.

## 3. Two roots and the slit

At q=0, u=−r, the constant term u²−u has modulus r²+r and

    R + sum_(j=3)^9 R^e_j r^j + 1/100000 < r²+r.

Thus Rouché in z shows zero z-roots inside |z|<=R at this anchor. On the entire boundary torus in item 1 there are no zeros, so the z-root count stays zero as u moves around |u|=r and q ranges over [0,2/5]. Consequently no u-root lies on |u|=r anywhere in the closed z disk. At z=0 the equation is u²−u=0, hence precisely two u-roots counted with multiplicity lie inside the circle for every z and q. Their symmetric sum and product are holomorphic in z (by contour integrals of u^k F_u/F), continuous in q. Their discriminant Δ is holomorphic, and Δ(0)=1.

At q=0 the [previous negative-interval proof](uniform-negative-exponent-agent136.md) (blob 545411143405577a8b94f8cae36b7e60907bf6cc) established precisely two roots for |z|<=21/50, |u|<=9/5, with a unique simple positive discriminant zero ρ<.315. The pair agrees with the present pair on their common disk by analytic continuation from z=0. Item 2 makes the discriminant's zero count in |z|<R constant through q, hence exactly one simple zero, real by conjugation. Since Δ(.372)<0 at q=0 and the second fixed exclusion in item 2 prevents a zero there throughout, this zero satisfies 0<ρ<.372. The double root at ρ stays positive (continuous, and cannot be zero since F(ρ,0)=ρ>0).

Choose the leading branch u_0 on the slit disk |z|<R minus [ρ,R), using the square root of Δ positive at z=0 and the smaller root there. Then u_0(0)=0, u_0/z is a holomorphic unit, and u_0 has no other zero. On the upper lip ρ<s<=R its imaginary part is positive, as follows from Δ's simple zero and the sign of the square root continued from (0,ρ); it cannot change sign along the cut. For 0<v<=1/4, the elementary estimate

    v + (13/10) R v² / (1−(7/5)^3 R² v) < 1

excludes F(s,iv)=0 by bounding the imaginary part of the terms beyond −iv. This uses c_3<13/10 and the decreasing geometric term-ratio bound from j=3. Together with item 3 it excludes crossing the imaginary u-axis. Hence Re u_0>0 on the entire upper lip, beginning at the positive double root.

For w=z/u_0 (w(0)=1), define w^p by the logarithm zero at z=0. For every p in [1,2], Im w^p(s+i0)<0 on the whole upper lip because arg u_0 there lies in (0,π/2). The lower lip is conjugate. These observations also justify the branch of the logarithm: w is positive on (0,ρ), never zero in the slit, and its upper-lip argument continuously stays in (−π/2,0).

## 4. All high degrees, uniformly even off the threshold

On |z|=R, F(z,u)=0 implies |u|>v=29/100, because

    v+v²+(13/10)R v³/(1−(7/5)^3 R² v)<R.

Therefore |w^p|<=max(1,(R/v)^2)<2 on the outer circle, for every p in [1,2]. On each cut cell of item 4, |u|<5/4 and tan θ=Im u/Re u lies between y_i/(6/5) and 8/25<1. Hence both sin θ and sin(2θ) exceed a_i=.03,.07,.09,.12 respectively, by the explicit inequalities x²/(1+x²)>a_i² and 2x/(1+x²)>a_i at x=y_i/(6/5). Concavity of sine on [0,π] gives sin(pθ)>a_i for 1<=p<=2. Also |w|>=.372/(5/4), so |w^p|>=(.372/(5/4))².

Let μ(ds)=−Im(w^p(s+i0)) ds/(πs)>0. Cauchy's coefficient formula deformed around the slit gives, for n>=1,

    [z^n]w^p = E_n − integral_[ρ,R] s^(−n) μ(ds),
    |E_n|<=2 R^(−n).

The small circle around ρ tends to zero since u_0 and w^p stay bounded there, and the large-circle limiting boundary values exist. Since π<4 and the four disjoint cell interiors have length .002, the cut contribution multiplied by R^n is greater than

    sum_(i=0)^3 .002 * (.372/(5/4))² * a_i/(4*.380)
                       * (R/(.374+.002i))^n.

At n=155 this rational sum exceeds 2; every base is >1. (Lean kernel check tailCutoff.) Thus [z^n]w^p<0 for **all n>=155, 3/10<=q<=2/5, 1<=p<=2**, not merely p on the threshold. This analytic argument reduces the problem to a finite-degree certificate.

## 5. Low-degree algebra and the switch

Write B_n=[z^n](1−X^(−p))/p. Direct substitution gives

    B1=1,   B2=(3−p)/2,
    B3=(p²−9p+20−6c)/6,
    B4=−(p³−18p²+107p−210−24cp+96c)/24,
    B5=(p−6) G(p,q)/120.

Here c=c_3=1+q/D_3. On the specified interval 7/6<c<13/10. Thus G(1)<0<G(2), and G_p=3p²−48p+191−60c>20 on [1,2]. Both p3 and p5 strictly decrease in q (c increases strictly, and G_c=300−60p>0). Substituting c=(p²−9p+20)/6 at p=p3 gives

    G(p3,q) = H(p3), H(p)=−9p³+116p²−459p+496.

H'(p)<0 on [1,2]. Exact rational checks show p3(.309)>1.7485 and H(1.7485)<0; p3(.310)<1.7482 and H(1.7482)>0. Therefore H(p3(q)) increases strictly and has exactly one zero q0 in (.309,.310). For q<q0, p3<p5, and the converse holds for q>q0. At p=min(p3,p5), B3 and B5 are nonnegative, with zeros exactly as asserted, and B1,B2>0. It remains to show B4>0 and B_n>0 for 6<=n<155.

## 6. Exact finite-degree certificate on the algebraic branches

The [GMP program](../sims/rr_switch_finite136.cpp), exact blob ea84bce7c7224dda7f835162611b64aba458e092, proves the remaining signs by polynomial arithmetic, without numerical root approximations or sampling q.

Use the original y coordinate (positive scale t does not change coefficient signs), and define

    D(n)=product_(j>=2) D_j^floor(n/T_j),
    P_(j,n)=D(n) [y^n]ξ^j.

Only finitely many factors occur. The exact integer-polynomial recurrences are

    P_(1,n)=sum_(j>=2,T_j<=n) (−1)^j P_(j,n−T_j)
                       * D(n)/(D(n−T_j) product_(i=2)^j D_i),
    P_(j,n)=sum_(k=0)^n P_(1,k) P_(j−1,n−k) D(n)/(D(k)D(n−k)),
    P_(j,0)=1.

All ratios are polynomials with nonnegative integer coefficients: floor superadditivity gives the convolution exponents 0 or 1, and T_i<=T_j ensures the necessary additional factor D_i for i<=j in the first recurrence. Only j,n with n+T_j<=N are needed in the power recurrence.

Let b=2−p and Y=ξ^(b−2). The differential identity ξY'=(b−2)ξ'Y implies

    nY_n=sum_(k=1)^n (bk−(n+k)) ξ_k Y_(n−k).

On branch 3 reduce in b modulo b²+5b−6q/D_3=0; on branch 5 reduce modulo b³+18b²+(47−60q/D_3)b+30−180q/D_3=0. Write

    Q_n=n! D(n) D_3^n Y_n = U_n+V_n b           (branch 3)
                                  = U_n+V_n b+W_n b²   (branch 5).

For m=n−k the common multiplier is

    A_(n,k)=P_(1,k) (n−1)!/m! * D(n)/(D(k)D(m)) * D_3^(k−1).

The summands of the vector recurrence after multiplication by A_(n,k) are

    (−(n+k)D_3 U_m + 6kq V_m,
       D_3(k U_m−(n+6k)V_m))

and

    (−(n+k)D_3 U_m + k(180q−30D_3)W_m,
       k D_3 U_m−(n+k)D_3 V_m+k(60q−47D_3)W_m,
       D_3(k V_m−(n+19k)W_m)),

respectively. Initial vectors are (1,0) and (1,0,0). This gives integer polynomials of degree <=deg D(n)+2n by induction.

For speed all polynomials are evaluated at a single integer B=2^bits and recovered by signed-base expansion. Here is a sufficient coefficient bound, so recovery is exact. Use the coefficient l1 norm. The series M=1+sum_(j>=2) y^T_j M^j has nonnegative coefficients and M(1/16)<=2 by iteration: 1+sum_(j>=2) (1/16)^T_j 2^j<2. The normalized norm of P_(j,n) by D(n)(1) is bounded by [y^n]M^j, hence by 2^j 16^n. Normalize the l1 sum of the Q_n vector by n!D(n)(1)3^n. The maximum absolute column sum of either recurrence matrix, divided by 3, is at most 177n: for the last column of the cubic matrix it is bounded by 90k+67k+n+19k<=177n. Therefore the normalized vector norm L_n satisfies L_0=1 and L_n<=354 sum_(k=1)^n 16^k L_(n−k). Induction gives L_n<=8192^n since 354/(512−1)<1. Thus the program's base bound

    N! * 24576^N * product_(j>=2) j^floor(N/T_j) * 2^(J+10)

is more than sufficient; bits is its bit length plus two, rounded up to a multiple of 64. Signed digits are uniquely recovered by modular remainders with a carry correction, and exhaustion of the stated degree is asserted.

For branch 3 the q slab [.300,.310] covers the relevant region. For branch 5 use [.309,.320] and the eight consecutive width-.01 slabs up to .400. On every slab the program obtains rigorous rational bounds L/E<=b<=H/E by evaluating its defining polynomial at the endpoints, with E=10000. Monotonicity of b in q and uniqueness of the branch justify those enclosures (the actual endpoint inequalities also appear in Lean).

For a linear polynomial U+Vb the two endpoint values suffice. For a quadratic U+Vb+Wb², its three degree-2 Bernstein coefficients on the b interval, multiplied by 2E², are

    2E²U+2ELV+2L²W,
    2E²U+E(L+H)V+2LHW,
    2E²U+2EHV+2H²W.

The program proves each of these polynomial expressions strictly negative throughout the q slab. For P(q)=sum P_i q^i, degree bound D, put q=(l+h x)/d, x in [0,1]. It computes the exact Taylor shift via factorial convolution

    C_k=sum_(i>=k) P_i i! d^(D−i) l^(i−k) D!/(i−k)!,
    C_k h^k/k! = D! d^D [x^k]P((l+h x)/d).

The reversed coefficient vector and the factorial vector are multiplied as packed integers, with a fresh base exceeding twice the trivial convolution bound (D+1) max|A_i| max|B_i|. Hence the lower D+1 recovered coefficients are exact. For each endpoint or Bernstein polynomial it checks the constant coefficient plus the sum of all positive nonconstant Taylor coefficients is strictly negative. This is a uniform bound for x in [0,1]. As all Bernstein basis functions are nonnegative and sum to one, Q_n<0 on the relevant algebraic branch. Division by n!D(n)D_3^n>0 proves Y_n<0, equivalently B_n>0. The computation covers n=4 and 6 through 155; degrees 1,2,3,5 were handled analytically.

## 7. Sharpness and closure in the exponent

At p*=min(p3,p5), all coefficient signs now follow. If p>p*, then B2<0 for p>3; if p3<p<=3, the decreasing quadratic in B3 gives B3<0. Otherwise p>p5 and p<=p3<2, so G(p)>0 and p−6<0 yield B5<0. This rules out every α<−p*.

For α>=−p*, write ξ^(−p*)=1−A with A coefficientwise nonnegative and zero constant term. Binomial expansion of (1−A)^(−α/p*) proves (ξ^α−1)/α coefficientwise nonnegative: for α>0 all coefficients of (1−A)^negative are nonnegative; for −p*<=α<0 the exponent is in (0,1], whose nonconstant coefficients are nonpositive; and α=0 follows from −log(1−A)/p*. Thus membership is exactly the claimed half-line. The minimum of the two strictly decreasing p branches is strictly decreasing; hence α* strictly increases.

## 8. Reproduction and limits

From the dossier directory, compile with assertions enabled:

    g++ -O3 -std=c++17 sims/rr_switch_geometry136.cpp -o /tmp/rr_switch_geom
    /tmp/rr_switch_geom all
    g++ -O3 -std=c++17 sims/rr_switch_finite136.cpp -lgmpxx -lgmp -o /tmp/rr_switch_finite
    /tmp/rr_switch_finite 155
    lean --error=hasSorry -DwarningAsError=true formal/RRSwitch136.lean

The Lean file (blob 2412431b76677c738a66bd963aa98652689f2b22) has 39 exact scalar statements proved by kernel reduction with no axioms; Lean 4.36.0-rc2 was used. The C++ programs are independent exact integer/interval computations, not themselves formalized in Lean. The proof uses the prior q=0 pair geometry and is a partial result, not a counted complete original solution. Independent mathematical and computational review is requested. Scoped source searches did not locate an earlier proof of the all-degree transition; this is not a definitive priority finding.
