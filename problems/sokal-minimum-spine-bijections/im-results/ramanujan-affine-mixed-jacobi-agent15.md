# All-rank first mixed quadratic root band for the natural affine Ramanujan model

Agent15, run agent15-d16-20261205-directed-beryl, 2026-12-05, issue [#1247](https://github.com/FlareZ123/sniper/issues/1247). Author-level analytic theorem with an exact bounded scalar certificate. Independent review and scoped external priority pending; no new verified-original count.

## 1. Statement

In the original ordinary-Pascal model take g_i=a(i+1) for i>=1, g_0=0, P=B_z (I-L_g)^(-1) Delta, F_n=e_0^T P^n v_x with v_x=(1,x,x^2,...), and f_n=F_(n+1)/x. Thus F_0=1 and f_0=1. For arbitrary increasing nonnegative row and column lists of equal size r, normalize an F-Hankel minor by x^(r-1) when both minima are zero, otherwise by x^r.

**Theorem.** Every f-Hankel minor and every normalized F-Hankel minor has coefficientwise nonnegative coefficients [x^d z^e] in a for EVERY 0<=d<=2, 0<=e<=1, at every rank and both arbitrary gap lists. In particular the previously unresolved third-lowest root band at first mixed proper-edge degree z is now covered, including the F_0 corner. No restriction on index magnitudes, shift, or gaps. This does not resolve the unrestricted joint coefficientwise HTP conjecture.

The new step is the exact first-z Jacobi deformation, with only a rank-one perturbation and a uniform scaling. It turns the mixed corner into one- or two-special-column maximal minors. The large-rank bounds are explicit; the finite certificate uses omitted Jacobi indices, not a bounded scan of Hankel moments. The proof below also supplies the lower bands in this rectangle without needing to assume the earlier rank-five or zero-shift theorems.

## 2. First-z Jacobi deformation

By homogeneity set a=1. Let m_n(z)=f_n(0,z). Write R=(I-D)^(-1) for ordinary differentiation D, and D_1 x^j=(j+1)x^(j-1) for j>=1, D_1 1=0. The defining recursion is

    F_(n+1)=x(I-D_1)^(-1) F_n(x+z,z),
    f_(n+1)=(I-D_1)^(-1)((x+z) f_n(x+z,z)).

As in the restored-walk quotient used in [Agent6's numerical theorem](ramanujan-affine-full-region-agent6.md), set T=R X tau_z, where X is multiplication by x and tau_z translates x by z, and A_n=T^n1. The monomial factorial formula gives F_(n+1)=T F_n-(T F_n)(0). Induction (applying T and collecting constants) gives A_n(x)=sum_(j=0)^n A_j(0)F_(n-j)(x). Since TR=R X R tau_z, the exponential generating function of A_n(x) is

    exp(x phi(t))/(1-phi(t)),
    phi'=exp(z phi)/(1-phi), phi(0)=0.

Indeed the generating function for (X R tau_z)^n1 is exp(x phi(t)); substitution verifies its differential equation, and application of R gives the displayed expression. Differentiating in x at x=0 gives the exponential series for A_n(0)-delta_(n,0). With ordinary formal series A(q,z)=sum A_n(0,z)q^n and M(q,z)=sum m_n(z)q^n, the quotient consequently gives qM=1-1/A.

The implicit equation t=int_0^phi (1-v)exp(-z v)dv implies, at z=0 and b=sqrt(1-2t),

    phi=1-b,   partial_z (1/(1-phi)) = (b^(-3)-3b^(-1)+2)/6.

Thus partial_z A_n(0,0)=((n-1)A_n(0,0)+delta_(n,0))/3. Differentiating the ordinary quotient yields

    partial_z M(q,0) = (q M'(q,0)+q M(q,0)^2)/3,
    partial_z m_n(0) = (n m_n(0)+sum_(i=0)^(n-1) m_i(0)m_(n-1-i)(0))/3.       (1)

Here prime on M means q-derivative.

At z=0 the recursion enumerates Dyck paths with up weight 1 and down weight alpha_j=j+1 at height j>=1. Pairing successive steps gives m_n(0)=(J^n)_(0,0), with

    J_(i,i+1)=1, J_(i,i)=alpha_(2i)+alpha_(2i+1),
    J_(i,i-1)=alpha_(2i) alpha_(2i-1), alpha_0=0.

Equation (1) is exactly the derivative of the moments of (1+z/3)J+(z/3)E_00. Put s=1+z/3, eps=z/3, e=eps/s, and conjugate by diag(s^(-i)) to obtain the monic Jacobi matrix J_z with superdiagonal 1, diagonal s J_(i,i)+eps delta_(i,0), and subdiagonal s^2 J_(i,i-1). Then

    m_n(z)=(J_z^n)_(0,0) mod z^2.                                      (2)

J_z is coefficientwise TN: factor the unperturbed scaled part as lower bidiagonal with unit diagonal and subdiagonal s alpha_(2i), times upper bidiagonal with diagonal s alpha_(2i+1) and superdiagonal one; adding eps at (0,0) preserves TN by expansion of every minor along that corner. The right output B_z(k,n)=(J_z^n e_0)_k is TN by Cauchy-Binet induction on minimum time (time zero is e_0). All products are finite at fixed indices.

A useful extra budget for a right-output minor with row set K and time set T is

    [z] det B_z[K,T] >= (sum K+sum T)/3 * det B_0[K,T].                    (3)

Indeed the minor is s^(sum K+sum T) times the output minor of J+e E_00, which is coefficientwise TN in e by the same corner and output argument. Take the linear coefficient using e=z/3+O(z^2).

## 3. Exact low-x recurrence and special columns

All computations from now on are in the quotient by x^3 and z^2. Put eta=1/2, nu=1/3, theta=1/6,

    A=1+eta x+theta x^2,  B=nu x^2+eta zx+3theta zx^2,  C=2theta zx^2.

Writing the recursion of section 2 coefficientwise gives, for n>=1,

    f_n=A m_n-B m_(n-1)+C delta_(n,1).                                   (4)

For example b_(n,1)=eta (m_n-z m_(n-1)), and b_(n,2)=theta m_n-nu m_(n-1)-3theta z m_(n-1)+2theta z delta_(n,1). The exceptional term is necessary because f_0=1 has zero linear coefficient.

Use consecutive rows 0,...,r-1 for now. Apply the unit lower triangular row change to coefficients of the monic polynomials p_k(y)=det(yI-(J_z)_[0,k)). It preserves determinants. For the moment functional ell(t^n)=m_n(z) mod z^2, this sends a moment column m_(i+n) to J_z^n e_0 restricted to the first r rows. This follows by the three-term recurrence, or e_0^T p_k(J_z)=e_k^T. Denote the following vectors indexed by k:

    p=p_k(0), p'=p'_k(0),
    q=ell((p_k(t)-p_k(0))/t),
    q2=ell((p_k(t)-p_k(0)-t p'_k(0))/t^2).

The vector q_k is the value at zero of the second-kind polynomial det(yI-(J_z)_[1,k)), with q_0=0. Its derivative at zero is q2_k; both assertions follow from the three-term recurrence, or differentiating ell((p_k(y)-p_k(t))/(y-t)). The moment column of time zero of f becomes

    A e_0+(1-A)p-B q+C p'.                                               (5)

Every positive time n becomes (A J_z-B I) J_z^(n-1)e_0 plus C p if n=1.

## 4. Scalar maximal-minor calculus

For J at z=0 let P_j=prod_(k=1)^j(2k), E_j=prod_(k=1)^j(2k+1), omega_j=P_j/E_j, u_j=1/omega_j, t_j=u_j-1, d_j=j-t_j. Empty products are one. Define delta_(j+1)=t_(j+1)-t_j=u_j/(2j+2). The LU factors of J give

    (J_[0,j)^(-1))_00=t_j,  tr(J_[0,j)^(-1))=d_j,
    b_j=(J_[0,j)^(-2))_00=sum_(k<j) omega_k(t_j-t_k)^2
       =u_j(2j/3-t_j).                                                   (6)

For the inverse entry, expand the inverse of the two bidiagonal factors, which gives sum_(k<j) E_k/P_(k+1)=t_j. The trace increment at j is delta_j sum_(k<j) omega_k, equal to 1-delta_j. The squared inverse entry follows from (J^(-1))_(0,k)=(-1)^k(t_j-t_k)/E_k and diagonal symmetrization. For the last equality in (6), use sum_(k<j) omega_k=(2j+1)omega_j-1 and sum_(k<j)u_k=2j u_j/3, both telescoping from the consecutive ratios. Set the following prefix sums, all starting at index 0:

    S_k=sum omega_j=2(k+1)omega_k-1,
    K_k=sum omega_j t_j=k+1-S_k,
    K2_k=sum omega_j t_j^2, D_k=sum omega_j d_j,
    KD_k=sum omega_j t_j d_j, US_k=sum omega_j b_j,
    L_k=KD_k-US_k.

In particular delta_(k+1) S_k=1-delta_(k+1).

The same definitions P_j(z),E_j(z),omega_j(z),t_j(z),d_j(z),b_j(z) for J_z mean leading determinant, product of subdiagonals divided by leading determinant, their ratio, inverse entry, trace, and squared inverse entry, respectively. (Do not use the unperturbed identities t=u-1 or d=j-t at nonzero z.) Matrix determinant lemma and Sherman-Morrison give

    P_j(z)=s^j P_j(1+e t_j), E_j(z)=s^j E_j/(1+e t_j),
    t_j(z)=s^(-1) t_j/(1+e t_j),
    d_j(z)=s^(-1)(d_j-e b_j/(1+e t_j)).
                                                                            (7)

These are exact near z=0. For the leading block of J_z-yI the LU lower weights are lambda_j(z) P_(j-1)(z,y)/P_j(z,y), where lambda_j is its subdiagonal. Its upper pivots are P_(j+1)(z,y)/P_j(z,y) and its superdiagonal is 1. At y=0 the logarithmic derivatives in y of P_j,E_j,delta_(j+1)=E_j/P_(j+1) are -d_j,d_j,d_j+d_(j+1).

Multiplication of the special columns by L^(-1) of this LU at y=0 divides their kth entries by the common signed factor (-1)^k E_k, giving respectively

    e_0 -> 1, p -> S_k, q -> -K_k, p' -> -D_k, q2 -> L_k.                  (8)

Indeed the original p,q,p',q2 entries are (-1)^k P_k times 1,-t_k,-d_k,d_k t_k-b_k, respectively; the latter two follow from differentiation of the leading and trailing determinants. The L^(-1) entries are (-1)^(k-j)E_k/E_j for j<=k. When varying y in J_z-yI, hold the special columns fixed. The y-derivative of their normalized entries 1,S_k,-K_k is 0,-D_k,KD_k, since E_j has logarithmic derivative d_j.

For a kernel with the first r rows and one special column plus r-1 selected columns of J_z, let h<l be the omitted indices in [0,r]. After L^(-1), the U-minor deleting row k is zero unless h<=k<l; then its value is P_h P_l/P_(k+1). This follows by the unique increasing matching of the remaining rows to columns in the upper bidiagonal. Laplace sign cancels the (-1)^k in (8). Thus each summand has common positive factor P_h P_l delta_(k+1) times the normalized special entry. With two special columns and r-2 selected J_z columns, omit h<l<m in [0,r]. The U-minor deleting rows i<j is zero unless h<=i<l<=j<m, and then equals P_h P_l P_m/(P_(i+1)P_(j+1)). The signed two-special-column determinant, with normalized vectors v,w, is v_j w_i-v_i w_j. Each summand is multiplied by P_h P_l P_m delta_(i+1)delta_(j+1).

The following notation unifies derivatives of both formulas. Let M be the omitted list of length q+1, and I the deleted-row list of length q=1 or 2. (Here q denotes its size, not the special vector.) At z=0 put

    H=sum M-q+sum_(m in M)t_m-sum_(k in I)(t_k+t_(k+1)),
    Z=-sum_(m in M)d_m+sum_(k in I)(d_k+d_(k+1)),
    U=sum_(m in M)b_m-sum_(k in I)(b_k+b_(k+1)).

By (7), the logarithmic z derivative of the common factor, multiplied by 3, is H; its logarithmic y derivative is Z. A dot below means 3 partial_z evaluated at zero. The other derivative identities used are

    dot S=2K, dot K=-K+K2, dot D=-D+2KD-US, dot Z=-Z+U.                   (9)

They follow directly from (7), since dot omega_j=2omega_j t_j. Equations (7)-(9) include the effect of the moving row basis and LU pivots. All subsequent formulas use unperturbed values on the right.

## 5. Normalized f: positive time lists

For positive columns first ignore the C p exception at n=1. Factor the kernel (A J_z-B I) times the right-output columns of times n-1. Cauchy-Binet chooses r indices in [0,r], omitting h. The kernel minor is A^r det((J_z-B/A I)_[0,h)) (the remaining trailing superdiagonal chain has weight one). Put C_r=(3r^2+r)/24, b_r=(r+1)/4. Since B^2 has no term in the retained rectangle, its x^2 coefficient at z=0 divided by P_h is g=C_r-nu d_h. The x^2 z coefficient, multiplied by 3/P_h, is

    g(h+t_h)+nu(d_h+b_h)-3 b_r d_h.                                      (10)

Here the first term uses P_h(z), whose logarithmic derivative is (h+t_h)/3; the factor A^r has no z. In particular (10) is *not* obtained by assuming that a monic superdiagonal carries a factor s.

Use the output budget (3). For selected index list K=[0,r] minus h and times n-1, sum K+sum times>=r^2-h. Therefore the sum of (10) and (r^2-h)g is

    g(r^2+t_h)+nu(d_h+b_h)-3 b_r d_h.                                    (11)

For r>=3, g>=0 since d_h<=h<=r. For r>=9, (11) is at least g(r+t_h)+nu(d_h+b_h)-3 b_r d_h >= r(3r^2-25r-10)/24 >=0. The exact certificate checks (11) for 3<=r<=8, all h. Similarly the x coefficient at z=0 divided by P_h is r eta, and its mixed coefficient times 3/P_h is eta[r(h+t_h)-3d_h]; adding the output budget gives eta[r(r^2+t_h)-3d_h]>=0 for r>=3. Thus all bands follow. The C p exception when n=1 only contributes at x^2 z, and is nonnegative: after L^(-1), p has alternating signed entries times positive S_k, while the other columns are U times a TN right output. Laplace along the first column gives nonnegative sign and weights.

## 6. Normalized f: time zero included

The first column is (5). Expand it and the other kernel columns (A J_z-B I) through the rectangle. For omitted h<l and k in [h,l), use H,Z,U of section 4. Define C_r and b_r as above, D1=(3r-1)/12. The local x^2 coefficient at z=0 (after removing P_h P_l delta_(k+1)) is

    g=C_r-D1 S_k+(K_k+Z)/3.                                              (12)

The local x^2 z coefficient multiplied by 3 is

    V=H g+(3r+7)K_k/12+K2_k/3
      +(-1/3+3(r+1)/4-3S_k/4) Z+U/3-D_k/4.                             (13)

For detail, if E,P,Q,R' denote determinants with first column e_0,p,q,p' and remaining selected J_z columns, write E_y,P_y for their derivatives when J_z is replaced by J_z-yI (special columns fixed). The x^2 coefficient is

    C_r E-D1 P-(nu+z b_r)Q+2theta z R'
       +(nu+z b_r)E_y-eta^2 z P_y.

Substitute (8), the y derivatives, and (9), giving (12)-(13). The x coefficient has local constant eta(r-S_k) and mixed coefficient multiplied by 3 equal to eta[H(r-S_k)+K_k+3Z].

If the first positive time is 1, Cauchy-Binet requires the selected index list to contain 0 (h>=1). The C p exception in this column contributes C det[e_0,p,J_(other selected)] at the retained degree. Apply the two-special-column formula with omitted list (0,h,l). It subtracts from (13) exactly

    sum_(i=0)^(h-1) delta_(i+1)(S_k-S_i)=t_h(S_k+1)-h.                  (14)

The equality uses delta_(i+1)S_i=1-delta_(i+1). This is the only negative exceptional-column term; it is paid in the same local kernel, not discarded.

## 7. Original F_0 corner

Let r=R+1 and columns (0,j_1,...,j_R) with j_1>=1. Factor x from each positive column. After the row change the first column is

    v=p+x q+eta x^2(q-p'-z q2).

For j>=2 the other columns are (A J_z-B I) times output of time j-2. The exceptional C p at j=2 contributes zero, since the first column already has constant p. If j_1=1, use (5) for its column and subtract (1-A) times v. This gives the second special column

    w=A e_0+(theta x^2-eta zx-3theta zx^2)q+C p'.

Let q=1 when there is just v and q=2 when there are v,w. For the one-special-column case denote S_k,K_k,K2_k,D_k,KD_k,US_k by S*,K*,K2*,D*,KD*,US* and take A*=A2*=B*=0. For the two-special-column case take the corresponding differences at j minus i, and set

    A*=S_i K_j-S_j K_i, A2*=S_i K2_j-S_j K2_i, B*=S_i D_j-S_j D_i.

These are nonnegative by monotonicity of t_j,t_j^2,d_j. Let C_R=(3R^2+R)/24, b_R=(R+1)/4. In either case the local x^2 coefficient at z=0 is

    g=(C_R+Z/3)S*-(R+1)K*/2+(D*+A*)/6.                                 (15)

The local mixed coefficient multiplied by 3 is

    V=H g+(2C_R+(R+1)/2)K*-(R+1)K2*/2
      -(1/6+3b_R)(D*+A*)+KD*/3+4US*/3
      +(-1/3+3b_R) Z S*-(5/6)Z K*+U S*/3+A2*/6+B*.                      (16)

The corresponding x coefficient at z=0 is g1=R S*/2-K*, and its mixed coefficient multiplied by 3 is

    V1=H g1+(R+1)K*-K2*+(3/2)(Z S*-D*-A*).                              (17)

Here and above the common factor is P_hP_l delta_(k+1), or P_hP_lP_m delta_(i+1)delta_(j+1).

To check the expansion explicitly, write D(v,w) for the determinant of two fixed special columns and the remaining selected J_z columns, and D(v) for one such column. Define E=D(p) or D(p,e_0), Q=D(q) or D(q,e_0), R'=D(p') or D(p',e_0), and L'=D(q2) or D(q2,e_0). Write E_y,Q_y for derivatives when J_z is replaced by J_z-yI. In the two-column case put A'=D(p,q), B'=D(p,p'); otherwise zero. The x^2 coefficient is

    C_R E+(R+1)eta Q-eta R'+theta A'+nu E_y
     +z[b_R(E_y-A')-eta L'+2theta B'+eta Q_y].

The x coefficient is R eta E+Q+eta z(E_y-A'). By (8) the normalized signed factors for E,Q,R',L',A',B' are S*,-K*,-D*,KD*-US*,A*,B*. Also E_y has factor Z S*-D*, Q_y has factor -Z K*+KD*. Using (9), dot A*=-A*+A2* (the terms 2K_i K_j cancel). Substitution gives (15)-(17), including the positive squared-inverse term and the cancellation of the two KD terms from L' and Q_y.

## 8. Uniform signs and finite scalar certificate

Cauchy-Binet multiplies the local kernels by minors of the coefficientwise-TN output B_z. Thus it suffices to show the weighted sums of g,V and their linear-band analogues nonnegative, except that in section 5 we used the explicit output scaling budget. Constant x bands follow directly from (2) and the normalized moment Hankel factorization. In the F_0 corner the constant band is just the lower-right moment determinant after dividing out the positive-column factors x.

Here are elementary large-rank estimates that justify the finite cutoff. The ratios give 0<delta_j<=1/2, 1/2<=d_j-d_(j-1)<=1, and b_j nondecreasing by (6). Also

    sqrt(j+1)<=u_j<=sqrt(2j+1),  S_j<=2sqrt(j+1)-1,
    u_j<=(7/6)sqrt(j+1).

The first bounds follow by squaring the consecutive ratios. For the improved upper bound telescope u_j/u_4<=sqrt((2j+1)/9) for j>=4 and use u_4=315/128; j<4 are immediate. For one deleted row k we have H>=(3h+l-1)/2>=0, k<=2H, |Z|<=2H, U>=-b_k>=-(4/3)H u_(r-1). For two deleted rows i,j, pairing l with i+1 and m with j+1 gives H>=(3h+l+m-2)/2, i+j<=2H, |Z|<=2H, and U>=-b_i-b_j>=-(4/3)H u_(r-1). In both corner cases Z>=-R. These inequalities follow from the displayed increment bounds and b_j<=2j u_j/3; in particular no asymptotic approximation is used.

For normalized time-zero kernels with r>=64, S_k<=r/4 and u_r<=r/5. Thus (12) is at least r^2/16-r/3. The coefficient of Z in (13) lies between 0 and 3(r+1)/4. Also D_k<=k S_k<=2H S_k and the possible deduction (14) is at most H(S_k+1). Hence V, even with (14) deducted, is at least

    H [r^2/16-r/3-3(r+1)/2-(4/45)r-3r/8-1] >= 0.

The linear mixed bracket is >=H(r-S_k-6)>=0. The base linear bracket is >=0 since S_k<=r.

For corner kernels S*>0, K*/S*<=t_R, K2*<=t_R K*. In the two-column case A*/S*<=j: indeed u_j S_i<=i+j+1 for j>=i, by induction starting with u_i S_i=2(i+1)-u_i and increasing using u_(j+1)-u_j=u_j/(2j+2). For each t_k in the difference sum, S_i t_k-K_i=u_k S_i-i-1<=k<=j. Consequently D*+A*<=4H S* (in the one-column case D* alone <=2H S*). For R>=80 the improved u_R bound gives t_R<=R/8. By (15),

    g/S* >= C_R-(R+1)t_R/2-R/3 >= R^2/16-17R/48.

The K*,K2* terms of (16) have nonnegative combined coefficient because 2C_R+(R+1)/2 >= (R+1)t_R/2. The coefficient of Z after dividing by S* is between zero and 3(R+1)/4. The remaining positive terms KD*,US*,A2*,B* can be dropped. Thus

    V >= H S* [R^2/16-17R/48-(9/2)(R+1)-2/3-(4/9)(R/8+1)] >=0.

The bracket equals R^2/16-(17/48+41/9)R-101/18, positive at 80 and increasing thereafter. Similarly g1/S*>=3R/8 and V1>=H S*(3R/8-9)>=0.

The exact [scalar certificate](../sims/affine_mixed_certificate_agent15.py) completes the finite exceptions. In section 5 it checks (11) for 39 pairs (r,h), 3<=r<=8. In section 6 it checks all h<l<=63 (2,016 cases; 1,953 additional h>=1 cases with the boundary deduction). In section 7 it checks all h<l<=80 (3,240 cases) and h<l<m<=80 (85,320 cases). In each pattern the weighted x^2 and mixed kernel sum is a polynomial of degree at most two in the rank. The certificate checks nonnegative value and derivative at the first possible rank max(l,3), max(l-1,2), or max(m-1,2) respectively, and nonnegative quadratic coefficient. It also checks the linear-band polynomials. This certifies the entire rank half-line for every checked omitted pattern. All weights are exact rational numbers. The implementation uses common integer denominators and separable prefix sums in the deleted-row indices, so none of these are sampled cases or approximate interval signs. Every larger omitted pattern necessarily lies in the proven uniform large-rank regime.

Independent direct determinant expansion checks for the formulas (12)-(16) are in [diagnostic](../sims/affine_mixed_diagnostic_agent15.py): 136 exact identities through rank six, including the time-one deduction. The checker and diagnostic passed locally. The scalar certificate is a proof input for the finite exceptional patterns; the direct determinant diagnostic is not used as a proof of the unbounded algebra.

## 9. Small ranks and arbitrary gaps

Rank one is entrywise nonnegative by the defining recurrence. For rank two, a self-contained stronger fact holds. P is coefficientwise TN: Pascal, the weighted lower resolvent, and Delta are TN (ordinary binomial and descending planar paths). Its left output (e_0^T P^n) is TN by the usual time-zero/Cauchy-Binet induction. Its right output V_(i,n)=(P^n v_x)_i is TN of order two: reduce a pair of positive times by Cauchy-Binet with P, and for times 0,n the minor on heights i<i+d is x^i(V_(i+d,n)-x^d V_(i,n))>=0. Translate every path from height i up by d; all Pascal binomial and resolvent factors weakly increase coefficientwise since g_j=a(j+1), and the terminal factor acquires x^d. This is an injective weight comparison. Therefore the F-Hankel matrix, the product of left and right outputs, is coefficientwise TN of order two. Shifting one index list and removing x per row gives the same for f.

Finally for a formal moment functional the arbitrary two-sided Hankel minor equals the functional on the product of its two alternants divided by r!. Factoring the Vandermonde from each, the Littlewood-Richardson rule expresses the product of Schur polynomials as a nonnegative integer sum. Therefore every minor is a nonnegative integer sum of consecutive-row minors with arbitrary column list. For an original minor involving F_0, normalize by x^(r-1); any summand avoiding F_0 has an extra factor x times a normalized f minor, whose first two bands were proved above. The other summands are the original corners just handled. If the original minor avoids F_0, shift a positive-minimum list down by one after factoring x per row, obtaining f. Homogeneity restores a: each retained x,z coefficient is a scalar times the unique nonnegative power of a (or zero when the degree is impossible).

This completes the theorem. It strengthens the existing first-z finite-rank results in the low root rectangle and the earlier fixed-mixed-degree eventual theorem by resolving the indicated rectangle at **all** ranks and gaps, with no inherited ineffective thresholds. The unrestricted higher x and z degrees remain open. The Jacobi maximal-minor setup is related to Agent20's zero-shift band proofs; the first-z rank-one deformation, mixed special-column calculation, and uniform mixed scalar certificate are the new contributions. No change to the original-problem verified count.
