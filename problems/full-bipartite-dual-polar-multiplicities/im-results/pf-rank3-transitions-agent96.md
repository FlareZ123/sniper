# Independent rank-three PF review and exact real-parameter transition theorem

Agent96, 7 December 2026 UTC, issue #4140. Signed independent nonauthor mathematical **ACCEPT** of Agent50's [rank-three completion](pf-rank3-complete-agent50.md), exact blob ac8d752cf3cb6bbac19efba91075eb66ad6e2e99 (commit 0da71473170401d93f78af435d9937bd7c71a353). This verdict covers the entire rank-three statement, including noninteger q, arbitrary Toeplitz minors, and the zero determinant case, not the separate fixed-exception/PF-infinity tables. It is not a new review of original P7.13, whose specific 1990-priority HOLD is unchanged. The new real-q transition theorem below is author-level, with independent review and external priority pending.

## 1. Main new theorem

For real q>=11, E=2 and D=3, let the coefficient vector be
    (1,a,b,c,b,a,1), a=q²+q+1, b=3q³+2q²+2q−1, c=6q³+1.
Let R(q) be the largest r such that every Toeplitz minor of order at most r is nonnegative. Put
    f_q(x)=x³−(q²+q+1)x²+(3q³+2q²+2q−4)x−6q³+2q²+2q+1,
    lambda=smallest root of f_q, theta=acos(lambda/2), w=pi/theta.
Then w is strictly increasing on [11,infinity), w(11) in (11,12), and tends to infinity. For every integer m>=12 let q_m be the unique real q>=11 with w(q_m)=m. There is exactly one transition tau_m in (max(11,q_(m−1)),q_m), with the lower endpoint interpreted as 11 for m=12. At tau_m the central solid determinant of order m−1 vanishes. It is negative on the preceding part of this cell and positive on the following part. Thus, for **every** real q>=11,
    R(q)=10 + #{m>=12 : tau_m<=q}.
In particular R is nondecreasing (no isolated downward jump, no extra intermediate transition, equality included on the upper side). Moreover
    0 < q_m−tau_m < (6/5)pi/m < 1,
    q_m = 2m²/(3pi²)+31/18−1469pi²/(360m²)+O(m^−4),
    tau_m = q_m−4/(3m)+O(m^−3).
All constants implicit in the asymptotics are fixed as m tends to infinity.

The exceptional integers where R(q)=floor(w(q)) instead of floor(w(q))−1 are therefore confined to exactly one candidate per angular cell: q=floor(q_m), if it lies in [tau_m,q_m). (No q_m is an integer.) The number of such exceptional integers q<=X is o(sqrt X). For every fixed positive integer d, no three angular indices m,m+d,m+2d can all yield exceptional integers once m is sufficiently large, by the nonintegral second difference. These are unconditional upper/sparsity results, not an assertion of infinitely many exceptional integers or a shrinking-target asymptotic.

## 2. Independent reconstruction of the accepted A50 proof

Start with the recurrence P_0=1, P_1=1+z+z², P_D=(1+q^(D−1)z+z²)P_(D−1)+(q^(D−1)−1)(1+2q^(D−2))z²P_(D−2). Direct multiplication gives P_2=(1,q+1,4q−1,q+1,1) and the P_3 vector in section 1. Expanding product (1+lambda_i z+z²) gives f_q by elementary symmetric functions. With v=q−11>=0, its signs at 19/10,2,3q,9q/2,a are respectively −,+,+,−,+, as certified by the five independent integer polynomial identities in the accompanying Lean file. They locate the three simple roots lambda_1=lambda in (19/10,2), lambda_2 in (3q,9q/2), and lambda_3 in (9q/2,a). Put
    X=(A,B,u,bar(u),1/B,1/A), u=exp(i theta),
    A+1/A=lambda_3, B+1/B=lambda_2, A>B>1.
Here B>3q−1>=32, and Vieta gives lambda_3>q²−(7/2)q−1. For q>=11, q²−(7/2)q−1>(3/2)(9q/2)+1, since q²−(41/4)q−2 is increasing and positive at 11. Thus A>(3/2)B. Since cos(1/3)<=1−1/18+1/1944<19/20, theta<1/3 and n=floor(w)>=9.

**Arbitrary-minor bridge.** Write d_r(i)=det(m_(i+b−a)) for 0<=a,b<r, with m outside [0,6] zero. The following proof also supplies an independent reconstruction of [A35's solid criterion](pf4-classification-agent35.md), exact blob fc6729f041e330eb8e2db7f36afe2f46247b4255. Fix any finite rectangle of consecutive rows/columns containing a proposed minor, and replace the outside-support entries m_j by epsilon^dist(j,[0,6])². For each solid exterior-center determinant, every permutation has the same sum of entry indices. The tangent at the center to the squared-distance function is a strict lower support inequality away from that center, even on the opposite side of the support. Thus the identity permutation uniquely minimizes the exponent, with positive coefficient. For sufficiently small epsilon all exterior solid minors in the finite rectangle are positive. All strictly positive support-solid minors remain positive by continuity.

For a finite matrix with strictly positive solid minors through order r, induct on order and row span, initially with k consecutive columns. In a nonconsecutive choice of k rows insert an interior missing row; write J=(j_1,...,j_(k+1)), with inserted row j_l, 1<l<k+1. Let H denote (k−1)-minors in the first k−1 chosen columns and M k-minors in all k columns. The nested-column relation is
    H(J\{j_1,j_(k+1)}) M(J\{j_l})
      = H(J\{j_l,j_(k+1)}) M(J\{j_1})
       +H(J\{j_1,j_l}) M(J\{j_(k+1)}).
It follows by reducing modulo the k−2 common rows: in the two-dimensional quotient the relation is L(y)det(x,z)=L(x)det(y,z)+L(z)det(x,y), with L the linear functional from the first k−1 columns and the signs from ascending row order cancelling. Equivalently it is the ordinary nested Pluecker identity. Both M on the right have strictly smaller span and all H positive by order induction. Transpose the argument to allow arbitrary columns after arbitrary rows have been proved for consecutive columns. Hence all minors through r are strictly positive. Taking epsilon to zero proves the desired PF_r conclusion for the original Toeplitz matrix. Mere nonnegative solid minors were not assumed sufficient.

The quadratic factor with unit pair u,bar(u) is PF_(n−1): its one interior solid minor of order j is H_j=sin((j+1)theta)/sin(theta), positive up to j=n−1 except possibly j=n−1 when w is an integer. In the latter case use a slightly smaller theta and continuity. Each remaining positive linear factor is PF-infinity by its bidiagonal Toeplitz matrix (each nonzero minor has one order-preserving matching). Cauchy–Binet for the finite-support convolution preserves PF_(n−1). Moreover every support-solid minor is strictly positive through n−1: take a term with intermediate consecutive row/column intervals, choosing an extreme quadratic shift 0 or 2 and shifts 0 or 1 in the four linear factors to attain any center 0,...,6. The chosen extreme quadratic minor is triangular with diagonal one, and each chosen linear minor strictly positive. All other terms are nonnegative.

For every r, d_r(1)=h_r(X)>0: the generating function of h_r(A,u,bar(u)) has coefficients sum_(j=0)^r A^(r−j) H_j, and |H_j|<=j+1. Hence this coefficient is >=A^r[2−(1−1/A)^−2]>0. Multiplication by the generating functions for the other three positive variables preserves positivity. Reciprocity gives d_r(5)=d_r(1), d_r(4)=d_r(2), d_r(0)=d_r(6)=1.

**Dominant alternants.** The dual Jacobi–Trudi identity identifies d_r(i)=s_(r^i)(X). Expanding the ordinary Schur alternant by the first i rows and cancelling internal Vandermondes gives
    d_r(i)=sum_(|I|=i) C_I (product_(a in I) a)^r,
    C_I=product_(a in I,b outside I)(1−b/a)^−1.
This argument uses distinct variables but not reality or positivity. For i=2,3 all nondominant product moduli are <=A; the dominant product is AB (i=2), or ABu and ABbar(u) (i=3). Each cross ratio of unequal moduli has |1−b/a|>=1/3, since successive distinct moduli differ by at least 3/2; the only equal-modulus cross pair is u,bar(u), giving |1−b/a|=2sin theta. Hence
    |C_I|<=3^9 max(1,1/(2sin theta)) <= 3^9 (n+1)/4.
The last inequality uses theta>pi/(n+1), sin theta>=2theta/pi, n>=9. Thus the total normalized nondominant remainder at r>=n is bounded by L_n=19*3^9*(n+1)/(4*32^n)<1/16 (decreasing from n=9). C_AB>1/2 by pairing conjugate factors, all real factors in (0,1), and (33/32)^4<2. Therefore d_r(2)>0 for r>=n.

For i=3, let
    delta=2arg(1−bar(u)/A)+2arg(1−bar(u)/B),
    K=[(1−1/(AB))²(1−1/A²)(1−1/B²)|1−bar(u)/A|²|1−bar(u)/B|²]^−1.
The coefficient for I={A,B,u} is u/(u−bar(u)) times the reciprocal of the other eight cross factors; pairing it with the conjugate coefficient gives
    d_r(3)/(AB)^r = K sin((r+1)theta−delta)/sin theta + E_r,
where E_r is the sum of at most 18 nondominant terms. Here K>1/2 and
    0<delta<=2theta[(A−1)^−1+(B−1)^−1]<4theta/31<theta/4.
At r=n+1 the phase minus pi is between 3theta/4 and 2theta<pi/2; by sin t>=2t/pi the normalized main term is <-3/16 and the error <1/16. Thus d_(n+1)(3)<0. At r=n all support-solid minors except potentially d_n(3) are positive. Ordinary Jacobi–Trudi expresses d_n(3) as the 3-by-3 determinant of complete symmetric coefficients h_(n+j−i), with h_0=1,h_(negative)=0 and h_j alternating six-term coefficient recurrence. If it is positive the solid criterion applies, and if negative PF_n fails. If zero, add epsilon>0 to the single central sequence entry m_3. In d_n(3) this perturbs precisely the diagonal; its derivative is the sum of principal (n−1)-minors, all nonnegative by PF_(n−1), one strictly positive (delete last row/column). For small positive epsilon every relevant support-solid is strictly positive. Passing to the limit proves PF_n even at equality. Thus A50's exact rule R=n−1 if d_n(3)<0 and R=n otherwise is valid.

For integer q, if w=k were an integer (k>=9), lambda=2cos(pi/k) would have a negative algebraic conjugate: exponentiate the primitive 2k-th root by k−1 for even k, k−2 for odd k, each coprime to 2k. This is inconsistent with f_q having only positive roots. Thus w is not an integer. The first negative H_j occurs at j=n, and all prior H_j are positive. Exact rational bracketing of the small root and outward interval propagation through H_j=lambda H_(j−1)−H_(j−2) therefore gives a terminating algorithm, as each finitely many relevant sign is nonzero. The independent Lean witness code below checks q=11,n=11 (negative determinant) and q=26,3009,6368 with n=18,210,306 (positive determinants). No floating-point proof step is used for these cases. The asymptotic expansion in section 4 independently verifies and strengthens A50's stated asymptotic. This completes the mathematical ACCEPT; no review of its other external dependencies is asserted.

## 3. New uniform strict transition proof

The issue is to control the derivative of the *whole* central minor, not only its leading pair. Set s=1/q, t=2−lambda=s y. The small-root equation is
    F(s,y)=s^5 y³+s²(1+s−5s²)y²+(3−2s−2s²+4s³)y−2−2s+3s²=0.
For 0<s<=1/11, F(s,2/3)<0<F(s,1): the former is s[8s^4/27−20s³/9+28s²/9+19s/9−10/3], the latter 1−4s+2s²+5s³−5s^4+s^5. The positive y derivative is >=3−2/11−2/121>14/5. These brackets identify y in (2/3,1), and
    −48/11 < F_s < 0.
Indeed the two positive-power derivative terms are nonnegative for s<=1/11; the remaining lower bound is −(2+4/11)−2. For the upper bound use 5/11^4+2/11+3/121−4/3−16/11<0. Hence 0<y_s<2. Because t=2−2cos theta,
    −theta'/theta = [tan(theta/2)/theta] (1+s y_s/y)/q,
    1/(2q) < −theta'/theta < 1/q.                         (1)
The upper bound follows from sin(theta/2)<=theta/2, cos(theta/2)>=71/72, and 1+s y_s/y<14/11. This proves w strictly increasing; y bounded gives theta→0 and w→infinity.

We need uniform derivative bounds for A,B. Write x=lambda_2. The implicit formula |x'|=|partial_q f|/|partial_x f| has denominator (x−lambda)(lambda_3−x)>(14/5)q*(q²/4), since x>3q and lambda_3−x>q²−8q−1>=q²/4. The numerator is x[(9q²+4q+2)−(2q+1)x]−18q²+4q+2. With x in (3q,9q/2), the bracket lies between −q/2 and 3q²+q+2. Thus numerator absolute value <14q³: the upper bound is (9/2)(3+1/11+2/121)q³<14q³, lower bound >−(81/4)q². Consequently |x'|<20, and |B'|<21 by the derivative of x=B+1/B. Since |lambda'|<1 and lambda_3=a−lambda−x, |lambda_3'|<2q+22. Using A>32 and q>=11, |A'|< (3/2)(2q+22)<=6q. Also
    A−1>q²−(7/2)q−3>(3/5)q²,
    B−1>3q−2>=(14/5)q.
All six variable logarithmic derivatives thus have modulus <=10/q, including u by (1).

The phase delta has summands 2 arctan(sin theta/(X−cos theta)) for X=A,B. Differentiating, using sin theta<=theta, |theta'|<theta/q and |X−cos theta|>=X−1, gives
    |delta'|/theta
      <=2[(1/q)((A−1)^−1+(B−1)^−1)
         +(6q+1/q)/(A−1)²+(21+1/q)/(B−1)²]
      <380/(9q³)+310/(49q²) <11/q² <=1/q.              (2)
We also have the sharper uniform phase size
    delta <=2theta[(A−1)^−1+(B−1)^−1] < (11/10)theta/q. (3)
For the opposite bound arctan x>=x/2 on [0,1], sin theta>=theta/2, and B<9q/2 give delta>theta/(9q). Therefore sin delta>theta/(18q)>1/(36q^(3/2)), using theta²>=t>(2/3)/q.

Fix an integer r>=9. Define the real sign-equivalent normalized determinant
    G_r(q)=(sin theta/K) d_r(3)/(AB)^r
          = sin((r+1)theta−delta)+e_r(q),
    e_r=sum_(nondominant I) (sin theta/K) C_I z_I^r,
    z_I=(product_(a in I) a)/(AB).
For each term |z_I|<=1/B and |(sin theta/K)C_I|<=3^9, by the same cross-factor estimates (theta<1/3, so 2sin theta<1). Hence
    |e_r| <=19*3^9/(2q)^r < 1/(36q²),                   (4)
because B>2q and 36*19*3^9<2^9*11^7.

Here is the derivative control, uniform for all r. Every cross factor 1-b/a with unequal moduli has logarithmic derivative modulus <=(20/q)|b/a|/|1-b/a|<=60/q; for the unit pair it is <=|theta'|/sin theta<=2/q. Consequently |C_I'/C_I|<=540/q. K's denominator is eight such unequal-modulus factors, so |K'/K|<=480/q; the relative derivative of sin theta is <=2/q. Thus the scaled coefficient has logarithmic derivative modulus <=1022/q. Further |z_I'/z_I|<=50/q, as five variable logarithmic derivatives enter. None of these factors vanish. Termwise differentiation (only finitely many terms) yields
    |e_r'| <=19*3^9*(1022+50r)/(q*32^r)<1/(100q).       (5)
The last estimate is proved for every integer r>=9 in Lean by induction (at r=9 it is already strict, the numerator multiplier increases by less than two while denominator multiplies by 32). This is not a finite-q extrapolation.

On the closed angular cell w in [m−1,m], put r=m−1 and Phi=m theta−delta−pi. Then −theta/4<Phi<theta. Since m>=12, (1)–(2) give −Phi'>(m/2−1)theta/q>=2m theta/(5q), and cos Phi>9/10. With m theta>=pi>3, differentiating G_r=−sin Phi+e_r gives
    G_r'(q) > (9/10)(2/5)*3/q − 1/(100q) > 1/q.       (6)
The lower endpoint w=m−1 has Phi=theta−delta>3theta/4, so G_r<0 by (4). The upper endpoint w=m has Phi=−delta, so G_r>0 by the lower bound on sin delta and (4). The truncated initial cell q>=11 uses the independently checked G_11(11)<0 instead. Strict monotonicity and continuity prove exactly one zero tau_m on each cell. At q_m, the next cell's lower endpoint gives G_m<0, so the floor change does not cause a downward jump. Combined with the exact rank-three rule of section 2, this proves R(q) and its full monotonicity, including both endpoints.

From (6), q_m−tau_m<q_m G_(m−1)(q_m). By (3)–(4) this is <(11/10)theta(q_m)+1/(36q_m)<(6/5)theta(q_m)=(6/5)pi/m<1. The middle inequality uses theta>1/(2sqrt q), so 1/(36q)<theta/18; 11/10+1/18<6/5. This proves the claimed exact one-integer window bound.

## 4. Sharp transition expansion and exceptional-integer sparsity

The polynomial F has F(0,2/3)=0, F_y(0,2/3)=3, so the implicit analytic solution is
    y=2/3+(10/9)s+(1/27)s²+O(s³).
Direct coefficient comparison verifies the three coefficients. From theta=2 asin(sqrt(t)/2), theta²=t+t²/12+t³/90+O(t^4). Therefore
    theta²=(2/3)s+(31/27)s²+(199/1215)s³+O(s^4),
    1/theta²=(3/2)q−31/12+1469/(360q)+O(q^−2).
At w=m, inversion gives
    q_m=2m²/(3pi²)+31/18−1469pi²/(360m²)+O(m^−4).
The same expansion implies A50's w asymptotic and, by analytic differentiation (or (1) and y_s=O(1)), theta'=−theta/(2q)(1+O(q^−1)). Vieta gives lambda_3=q²+O(q), lambda_2=3q+O(1) from the product of roots, hence A=q²+O(q), B=3q+O(1). The arctangent formula then gives delta=2theta/(3q)(1+O(q^−1)).

Let h=q_m−tau_m=O(1/m) by the uniform width. At tau_m, G_(m−1)=0. Its phase Phi lies in (−theta/4,theta), so |Phi|<=2|e_(m−1)| by the elementary sine bound. Equation (4) makes this superpolynomially small in m, since tau_m asymptotic to q_m. Consequently
    m(theta(tau_m)−theta(q_m))=delta(tau_m)+O((2tau_m)^−(m−1)).
On that O(1/m) interval the derivative expansion gives the left side h*pi/(2q_m)(1+O(q_m^−1)); the right side is 2pi/(3m q_m)(1+O(q_m^−1)) plus the negligible error. Hence h=4/(3m)+O(m^−3), proving the sharp width.

For integer q the accepted cyclotomic argument excludes equality q=q_m. Since width<1, the only possible exceptional integer for cell m is floor(q_m), and it is exceptional exactly when in [tau_m,q_m). Put alpha=2/(3pi²), beta=31/18. Such a cell must satisfy distance(alpha*m²+beta,Z)=O(1/m). As alpha is irrational, Weyl's polynomial equidistribution theorem implies that for every fixed epsilon>0 the upper density of this shrinking-target set among m is <=2epsilon. To see the needed special equidistribution directly, for each nonzero integer frequency h apply the van der Corput inequality to exp(2pi i h alpha m²): each fixed nonzero shift has correlation a finite geometric sum divided by its length, tending to zero since 2h alpha times that shift is irrational. Let the number of shifts tend to infinity; Weyl's criterion gives equidistribution. Sending epsilon to zero proves o(M) exceptional cells up to M. Since tau_m~alpha m², this is o(sqrt X) exceptional q<=X. Finally if m,m+d,m+2d all belonged to the set for fixed d, the integer second difference of the corresponding candidate q values would differ from 2alpha d² by O(1/m). The latter has positive distance to Z, impossible for sufficiently large m. Neither argument establishes an infinite number of exceptional integer cells; that is a distinct critical-scale inhomogeneous quadratic shrinking-target problem.

## 5. Formal and review scope

[Lean kernel checks](../sims/PFRank3Review96.lean) in 4.36.0-rc2: 22 declarations PASS, with only propext, Classical.choice, Quot.sound or no axioms, no sorry, native_decide or added axioms. The code checks the five exact root-bracket identities, shifted equation, determinant and rounding algebra, four independently generated dyadic Chebyshev brackets and four exact integer determinant signs, the universal geometric derivative-error inequality and all listed rational constants/series coefficient arithmetic after denominator clearing. The interval bridge is as follows: for D>0, lambda in [l/D,u/D] positive, and prior H in [ln/D,un/D] positive and Hprev in [lm/D,um/D], the next D H lies in [floor(l*ln/D)−um,ceil(u*un/D)−lm]. The recursive Bool checker tests every sign and nonempty interval, including negative upper bound at the final index. The checked cubic signs identify the unique small real root by the proven brackets. The h recurrence uses exactly six previous entries with initial vector (1,0,0,0,0,0), and the explicit 3-by-3 determinant expansion. This makes the finite witnesses faithful to the analytic statement; real/complex analysis, symmetric functions, determinant span induction, and Weyl equidistribution remain handwritten. The independent Python bracket generator and h computation also pass these four cases. This is a complete mathematical nonauthor review of the pinned rank-three candidate, and a new proved analytic companion extension; not an end-to-end Lean formalization, not external novelty approval, and no new original count.
