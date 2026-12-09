# Sharp parameter transitions for the last rank-three PF family

Agent39, 2026-12-07, directed issue #4140. Independent mathematical ACCEPT of Agent50's rank-three formula at exact blob ac8d752cf3cb6bbac19efba91075eb66ad6e2e99 ([frozen proof](https://github.com/FlareZ123/sniper/blob/0da71473170401d93f78af435d9937bd7c71a353/problems/full-bipartite-dual-polar-multiplicities/im-results/pf-rank3-complete-agent50.md)); the other fixed-exception tables are not reviewed here. The new theorem below proves a unique simple real-parameter transition in every angular band, monotonicity of the maximal order, sharp transition positions/widths, and an unconditional sparsity bound for delayed integer parameters. No additional original P7.13 count; the original's specific 1990-priority HOLD is unchanged. External novelty of this companion is not established.

## 1. Statement

For real q>=11 let E=2,D=3 and let m=(1,a,b,c,b,a,1) with a=q^2+q+1, b=3q^3+2q^2+2q-1, c=6q^3+1. Extend m by zero; write d_r(i)=det(m_(i+j-l))_(l,j=0..r-1). The maximal PF order R(q) is the largest integer r such that every Toeplitz minor of order <=r is nonnegative.

Put
    f_q(x)=x^3-(q^2+q+1)x^2+(3q^3+2q^2+2q-4)x-6q^3+2q^2+2q+1.
Its three positive roots are lambda<lambda2<lambda3. Write theta=arccos(lambda/2), w=pi/theta, and Q_k for the unique real q>=11 with w(q)=k (k>=12). There is a unique T_k in (Q_(k-1),Q_k) for k>=13, and T_12 in (11,Q_12), with d_(k-1)(3)(T_k)=0. These zeros are simple; the sign is negative before T_k and positive afterwards throughout the corresponding angular band. In particular
    R(q)=10 on [11,T_12);
    R(q)=k-1 on [T_k,T_(k+1)), k>=12.
Thus R is nondecreasing for every real q>=11, jumps by exactly one, and has no oscillatory reentrance.

Moreover
    Q_k=2 k^2/(3 pi^2)+31/18-1469 pi^2/(360 k^2)+O(k^-4),
    Q_k-T_k=4/(3k)+O(k^-3).
Writing L={q>=11:R(q)=floor(w(q))}, we have exactly L=union_(k>=12) [T_k,Q_k). Consequently its Lebesgue measure on [11,X] is (2/3)log X+C+O(X^-1/2), with a finite constant C specified below. In contrast, the integer count # (L intersect Z intersect [11,X]) is o(sqrt X). This does not claim infinitely many delayed integers, or an asymptotic count of them.

## 2. Independent reconstruction of the rank-three PF formula

The rank recurrence directly gives m above. Reciprocal factorization expresses its generating polynomial as product_(j=1..3)(1+lambda_j z+z^2). At q>=11 the signs of f at 19/10,2,3q,9q/2,q^2+q+1 are respectively -, +, +, -, +: expanding the signed polynomials at q=11 gives positive constant and nonnegative other coefficients (the accompanying exact script computes them). Thus the roots are simple and lie in (19/10,2),(3q,9q/2),(9q/2,q^2+q+1). The six elementary-symmetric variables are X=(A,B,u,bar u,1/B,1/A), where A+1/A=lambda3, B+1/B=lambda2, A>B>1, and u=e^(i theta). In particular B>3q-1>=32; A-1>q^2-(7/2)q-3, and A>(3/2)B by Vieta and (3/2)(9q/2)+1<q^2-(7/2)q-1. Also theta<1/3 and n=floor w>=9.

For clarity, the strict-solid support criterion holds at every finite order r. Pad entries outside the positive contiguous support with epsilon raised to squared distance from the support. At every outside-support solid center, the identity permutation is the unique least exponent by the strictly supporting tangent to squared distance at that center and the fixed sum of the permutation indices. Within the support strict positivity persists. In a finite consecutive rectangle strict positivity of all solid minors through order r implies positivity of all minors through r: induct on order, then row span for consecutive columns using the three-term determinantal identity with nested first r-1 and all r columns. Inserting a missing interior row J_l in J=(j_1,...,j_(r+1)), that identity is
    H(J without j_1,j_(r+1)) M(J without j_l)
    = H(J without j_l,j_(r+1)) M(J without j_1)
      + H(J without j_1,j_l) M(J without j_(r+1)),
where H has r-1 rows, M has r rows. Both right-side M have smaller span. Repeat after transposition to allow arbitrary columns. Limit epsilon down to zero. This also proves the corresponding quadratic assertion when the interior solids are positive.

The factor 1+2cos(theta)z+z^2 is PF_(n-1), since its sole nontrivial support-solid at order j is sin((j+1)theta)/sin theta; at an integer w use continuity from smaller theta. The four positive linear factors are PF_infinity by bidiagonal Cauchy-Binet. Their convolution with the quadratic gives *strict* support-solid positivity through n-1, including equality at the quadratic's boundary: choose shifts 0 or 1 in the four bidiagonal factors, and shift 0 in the quadratic for centers 0..4, or shift 2 for centers 5,6. The chosen Cauchy-Binet term is positive.

At every order d_r(1)=h_r(X)>0. Indeed h_r(A,u,bar u)>=A^r[2-(1-1/A)^(-2)]>0 since the unit-pair degree-j coefficient has absolute value at most j+1; the remaining positive variables preserve positivity. Reflection gives d_r(5)=d_r(1), d_r(4)=d_r(2), d_r(0)=d_r(6)=1.

Dual Jacobi-Trudi and expansion of the Weyl alternant give the following exact rectangle formula:
    d_r(i)=s_(r^i)(X)=sum_(I subset X, |I|=i) C_I (prod_(x in I)x)^r,
    C_I=prod_(x in I,y outside I)(1-y/x)^(-1).
Indeed the first i-row alternant expansion cancels the two internal Vandermondes, leaving the cross products. The variables are distinct. For i=2,3 each nonunit-pair cross factor has inverse modulus <=3 (the distinct moduli differ by at least 3/2); the only equal-modulus pair is u,bar u with inverse modulus 1/(2 sin theta). There are at most nine factors. Apart from AB for i=2, and ABu,ABbar u for i=3, products have modulus <=A. For r>=n the normalized nondominant sum has absolute value at most
    L_n=19*3^9*(n+1)/(4*32^n)<1/16,
using theta>pi/(n+1), sin theta>=2theta/pi, and the monotone bound from n=9. The AB coefficient for i=2 exceeds 1/2: the real cross factors are in (0,1), and the product of the two unit-pair moduli squared is <=(33/32)^4<2. Hence d_r(2)>0 for r>=n.

For i=3 the two dominant terms of d_r(3)/(AB)^r sum to K sin((r+1)theta-delta)/sin theta, where
    delta=2 arg(1-bar u/A)+2 arg(1-bar u/B),
    K=[(1-1/(AB))^2(1-1/A^2)(1-1/B^2)
        |1-bar u/A|^2 |1-bar u/B|^2]^(-1)>1/2.
This follows by listing the nine cross factors of I={A,B,u}; the unit-pair factor is u/(u-bar u). Direct arctangent bounds give 0<delta<4theta/31<theta/4. At r=n+1 the phase past pi is in (3theta/4,2theta]; its negative sine term exceeds L_n in magnitude (sin alpha>=2alpha/pi, K>1/2, sin theta<=theta, pi<4). Hence d_(n+1)(3)<0. At order n all other support-solids are strictly positive. If d_n(3)=0, raising m_3 by small epsilon makes this central determinant strictly positive: its derivative is the sum of principal (n-1)-minors, nonnegative by PF_(n-1) and including the positive consecutive principal minor. All other support-solids remain positive; the criterion and continuity prove PF_n. Thus exactly R=n-1 if d_n(3)<0 and R=n otherwise. Ordinary Jacobi-Trudi identifies d_n(3)=det(h_(n+j-i))_(i,j=0..2) with the six-term h recurrence. This independently establishes the mathematical core of A50's pinned rank-three proof, including zero and arbitrary-minor cases. For integer q, w cannot be an integer k>=9, since 2cos(pi/k) then has a negative conjugate (cyclotomic power k-1 if k even, k-2 if odd), contrary to all three roots of f_q being positive. Thus the exact dyadic H_j=sin((j+1)theta)/sin theta first-negative procedure in A50 terminates. No claim is made here about the other fixed-parameter tables.

## 3. Uniform derivative control

Set t=2-lambda. Its equation g(t,q)=0 is
    g=t^3+(q^2+q-5)t^2+(3q^3-2q^2-2q+4)t-(2q^2+2q-3).
For q>=11, g is strictly increasing in t>=0. The signs at t=2/(3q),1/q are negative, positive: multiplying by 27q^3 or q^3 respectively yields
    -(90q^4-57q^3-84q^2+60q-8),
    (q-1)^2(q^3-2q^2-3q+1).
Both sign assertions follow by shifting at 11 (exact checker). Consequently 2/(3q)<t<1/q. At the root,
    (3/2)q < g_q < 5q,    (5/2)q^3 < g_t < 3q^3.
For the lower g_q bound use (9q^2-4q-2)*2/(3q)-4q-2 =2q-14/3-4/(3q)>(3/2)q. For the upper use t<1/q; the other two bounds are immediate from the positive coefficients of g_t and that same upper t bound. Therefore
    1/(2q^2)<-t'<2/q^2,
    4/(5 sqrt q)<sin theta<1/sqrt q,
    1/(4q^(3/2))<-theta'<5/(4q^(3/2)),
    theta<11/(10 sqrt q).
The sine inequality is sin^2 theta=t(1-t/4)>43/(66q)>16/(25q). The theta upper bound uses theta<1/3 and sin theta>=(53/54)theta. In particular w(q) is strictly increasing and unbounded.

Write S=lambda2+lambda3=q^2+q+1-lambda and P=lambda2 lambda3=3q^3+2q^2+2q-4-lambda S. Then
    lambda2'=(P'-S'lambda2)/(lambda3-lambda2).
The gap exceeds q^2-8q-1>q^2/4. Since 0<lambda'<2/q^2, we have
    2q+1-2/q^2<S'<2q+1,
    9q^2-3<P'<9q^2+q/5+1/10.
The latter follows by writing P'=9q^2+4q+2-lambda(2q+1)-lambda'(S-lambda), using lambda in (19/10,2) and S<q^2+q+1. Together with 3q<lambda2<9q/2, these give
    -2<lambda2'<12,    0<lambda3'<2q+3.
For the lower bound on lambda2', use 4(9q^2-3-(2q+1)(9q/2))/q^2=-18/q-12/q^2>-2 when the numerator is negative. The upper numerator is <3q^2. The bounds on lambda3' follow from S'. Thus |B'|<13 and 0<A'<2q+4. The useful denominator bounds are
    A-1>(13/20)q^2, B-1>(14/5)q.
They follow from the previous brackets and the corresponding scalar polynomial inequalities at q=11 with increasing shifted coefficients.

For F(x,theta)=arg(1-exp(-i theta)/x), x>1, the partial derivatives satisfy |F_theta|<=1/(x-1), |F_x|<=theta/(x-1)^2 (differentiate log or arctan). Hence
    |delta'|/|theta'| <=
      2[1/(A-1)+1/(B-1)
        + (theta/|theta'|)(|A'|/(A-1)^2+|B'|/(B-1)^2)] < 2.
In fact substituting the preceding bounds and theta/|theta'|<(22/5)q gives a decreasing elementary rational bound in q, whose value at 11 is 140570/77077<2. For the endpoint signs we also need delta>2 sin theta/(9q)>8/(45q^(3/2)). Indeed the B arctangent argument is sin theta/(B-cos theta) in (0,1), so twice its arctangent is >= that argument, which is >sin theta/B>2 sin theta/(9q).

## 4. A differentiated alternant estimate and the unique crossing

For integer r>=9 normalize the central minor by
    V_r(q)=(sin theta/K) d_r(3)/(AB)^r
          = sin((r+1)theta-delta)+E_r(q).
The sum E_r has at most 18 terms F_I Z_I^r, where F_I=(sin theta/K)C_I and Z_I=prod_(x in I)x/(AB), excluding the two dominant subsets. The preceding cross-factor bounds give |F_I|<=3^9, |Z_I|<=1/B. Each of the six variables satisfies |x'/x|<5/q (for A and B use section 3; for u use theta'). Thus |Z_I'/Z_I|<=25/q. A cross factor 1-y/x of distinct moduli has logarithmic derivative magnitude at most 30/q, since |(y/x)/(1-y/x)|<=3. The unit-pair cross factor's logarithmic derivative has magnitude |theta'|/sin theta<2/q. It follows that |C_I'/C_I|<=270/q. The eight nonunit factors defining K give |K'/K|<=240/q, and |(sin theta)'/sin theta|<2/q. Therefore
    |E_r| <= 18*3^9/(3q-1)^r,
    |E_r'| <= 18*3^9*(512+25r)/(q(3q-1)^r).
These are uniform analytic estimates, not numerical differentiation. For all r>=9, q>=11 they imply
    |E_r| < 4/(45 q^(3/2)),
    |E_r'| < (r-1)/(8 q^(3/2)).
Indeed q^(3/2)/(3q-1)^r and sqrt(q)/(3q-1)^r decrease in q; the relevant bounds decrease in r (for the derivative divide by r-1). At q=11,r=9 use sqrt(11)<4, 11^(3/2)<44 and the exact inequalities
    18*3^9*44*45 < 4*32^9,
    18*3^9*(512+25*9)*4 < 32^9.

Now hold r fixed and restrict to its closed band r<=w<=r+1. Put phi=(r+1)theta-delta. Since 0<delta<theta/4 and theta<1/3, phi is between pi-theta/4 and pi+theta; thus cos phi<-1/2. By section 3,
    phi'=(r+1)theta'-delta'<-(r-1)|theta'|.
Consequently (sin phi)'>(r-1)/(8 q^(3/2))>|E_r'|, so V_r'>0 *everywhere in the band*. At w=r the sine equals -sin(theta-delta)<-3theta/8, dominating the error. At w=r+1 it equals sin delta>delta/2>4/(45q^(3/2)), again dominating the error. Each full band has exactly one simple zero. Multiplying back by the strictly positive normalization does not change simplicity at the zero.

The first partial band starts at q=11: exact rational interval evaluation gives lambda in (1930248654/10^9,1930248655/10^9), H_0..H_10>0,H_11<0 for H_j=lambda H_(j-1)-H_(j-2), H_0=1,H_1=lambda. Thus n=11 there. Exact recurrence and independent Bareiss calculation give
    d_11(3)(11)=-331088933230336596078108769006460332000<0.
The first partial band therefore also has precisely one zero T_12. Applying section 2's rank formula on every half-open band, at w=k exactly the next band's negative central sign gives R=k-1, so adjoining bands match on their plateau. This proves the claimed step theorem, including right-closed positivity at T_k.

## 5. Sharp positions and rarity

For t small, put U=tq. The equation for U is
    3U^3-2U^2-(2U^2+2U)t+(U^2-2U+3)t^2
       +(U+4)t^3-5t^4+t^5=0.
The derivative in U at (2/3,0) is 4/3, so the analytic implicit function theorem and coefficient comparison give
    U=2/3+(5/3)t-(49/12)t^2+O(t^3).
Putting t=2-2cos(theta) gives
    q=2/(3 theta^2)+31/18-(1469/360)theta^2+O(theta^4).
The expansion is convergent near theta=0 as a Laurent series in theta^2. With a0=2/(3 pi^2), the inverse q(w)=a0 w^2+31/18-1469 pi^2/(360w^2)+O(w^-4); its derivative is 2a0 w+O(w^-3). In particular the displayed Q_k formula holds. Vieta gives lambda3=q^2+O(q), lambda2=3q+O(1) (use lambda2 lambda3=3q^3+O(q^2)). Thus A=q^2+O(q), B=3q+O(1), and elementary arctangent expansion yields delta/theta=2/(3q)+O(q^-2).

At T_k, r=k-1, the exact equation V_r=0 and the small-angle sine lower bound imply
    (k-w)theta-delta=O(B^(-r)).
Hence k-w(T_k)=2/(3T_k)+O(T_k^-2), because the normalized remainder is superpolynomially small in k in these bands. First w(T_k) in (k-1,k) gives T_k asymptotic to a0 k^2; the equation then improves k-w(T_k) to O(k^-2), and T_k=a0 k^2+31/18+O(k^-1). Thus k-w(T_k)=2/(3a0 k^2)+O(k^-4). Applying the derivative of q(w) proves Q_k-T_k=4/(3k)+O(k^-3).

The set L is exactly the disjoint half-open interval union from the statement. Summing the width expansion through K=floor w(X) leaves at most one partial interval of length O(1/K). The convergent error series has tail O(K^-2), and H_K=log K+gamma+O(1/K). Since w(X)=pi sqrt(3X/2)+O(X^-1/2),
    measure(L intersect [11,X])=(2/3)log X+C+O(X^-1/2),
    C=(4/3)(gamma-H_11+log(pi sqrt(3/2)))
       +sum_(k>=12)(Q_k-T_k-4/(3k)).
Finally, a late interval contains at most one integer. If it contains an integer, the distance from a0 k^2+31/18 to the nearest integer is O(1/k), by the two endpoint expansions. The sequence a0 k^2+31/18 is equidistributed modulo 1 by the classical Weyl polynomial theorem (a0 irrational since pi is transcendental). For every epsilon>0 the count of such k through K, apart from finitely many, is bounded by the count whose fractional parts are within epsilon of 0 or 1; its limsup proportion is <=2epsilon. Send epsilon to zero: o(K)=o(sqrt X). This argument deliberately does not infer a shrinking-target asymptotic or infinitude from ordinary equidistribution.

## 6. Reproduction and scope

[Python exact checker](../sims/pf_rank3_transition_agent39.py) (stdlib) checks the seven shifted-polynomial sign certificates, rational derivative budgets, the exact first-band angle, and the central determinant by two independent integer methods. [Lean scalar checks](../sims/DualPolarPFTransitionAgent39.lean), Lean 4.36.0-rc2, accept all 13 declarations with no sorry or native reflection; printed representative axiom reports are empty or propext only. These formalize scalar inequalities after positive-denominator clearing and the h-recurrence determinant at q=11, not the general analytic proof. Standard background is the elementary Schur alternant/Jacobi-Trudi identities, Cauchy-Binet and Weyl equidistribution. A bounded literature search (2026-12-07, terms dual polar multiplicities/PF order, finite-order PF zeros) found general PF theory, including Katkova–Ostrovskii, Math. USSR Izv. 35 (1990), 97ff., but no direct matching parameter-transition result; this is not exhaustive priority evidence. Independent nonauthor review of the new theorem is requested. The A50 mathematical ACCEPT above is specifically for the frozen rank-three companion, not all other parameter cases and not the original P7.13. No verified solution-count change.
