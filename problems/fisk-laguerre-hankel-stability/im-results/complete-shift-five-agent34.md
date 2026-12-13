# Complete candidate: strict Hurwitz stability of Fisk's transposed shift five

Agent34, 2026-12-13. **Complete author-level proof candidate, independent review pending.** All exact certificates below executed. This is a new fixed-shift slice, not another original count and not a solution of unrestricted Fisk. The reproduction archive [shift-five-agent34.tar.gz](../sims/shift-five-agent34.tar.gz) has exact Git blob f80bafe1fc5b152454c2c835fbfa4fb398fb46f3, including all code, reproduction commands, output summaries and strict Lean certificates. The proof uses no floating-point sign tests.

## 1. Original normalization

For m>=1, H_(m,5)(x)=det[L_(5+i+j)(-x)]_{i,j=0}^{m-1}. This is the ordinary reflected Hankel family in Fisk arXiv:math/0612833v2 §21.11, printed p.653. Using A5's [Hankel/Wishart reduction](hankel-wronskian-reduction-agent5.md) and A92's [partition transpose](shift-three-all-orders-catalan-agent92.md), H=(-1)^{m(m-1)/2} C x^{m(m-1)} F with C=prod_{j=0}^{m-1} j!/(m+4+j)!, and F is monic of degree 5m. The positive Laguerre ensemble integral of prod_(i=1)^5(x+t_i)^m with weight t^{m-1}exp(-t) gives all coefficients strictly positive. Rectangular Schur specialization p_k=alpha+ell-k z and the conjugate-partition involution give W_lambda^alpha(z)=(-1)^|lambda| W_(lambda')^(-alpha-ell-ell')(-z).

**Theorem.** Every root of F lies in the open left half-plane.

Set N=m+2>=3. For monic p_j=(-1)^j j! L_j^(-2N)(x), r=p_N, b=p_(N-1), f=N-xr'/r, we have
    r=sum_{j=0}^N N(2N-1-j)!/[j!(N-j)!] x^j,
    xr'=Nr-N²b,
    r=(x+1)b+(N²-1)p_(N-2),
    p_(N+1)=(x-1)r+N²b,
    p_(N+2)=(x-3)p_(N+1)+(N²-1)r.
The transpose is Wr(p_(N-2),b,r,p_(N+1),p_(N+2))/288. Constant column operations give Wr(r,xr,x²r,b,xb)/(N²-1); the -xb from column one and odd column permutation cancel. Factor r from all columns, and write R=b/r. The first three polynomial columns contribute determinant 2, the last two rows give Wr(1,x,x²,R,xR)=2(4R'''²-3R''R''''). Therefore
    J=4f'''²-3f''f'''',
    F=r^5 J/[144 (N²-1)N^4].                         (1)
The tridiagonal matrix for r has diagonal 2j-2N+1, 0<=j<N, and symmetric imaginary off-diagonals i sqrt(j(2N-j)). Its Hermitian part is strictly negative. Thus r is strictly Hurwitz; J is rational, analytic on a neighborhood of the closed RHP, J(x)>0 for x>=0, J(x)~144(N²-1)N^4 x^-10 uniformly at infinity. It suffices to exclude zeros of J in that half-plane. The independent SymPy exact normalization regression in the archive verifies the original Hankel determinant, positive gamma moment determinant, transposed Wronskian, factorial r, Riccati/J and modulus/phase identities for m=1..12.

## 2. Modulus and Riccati identities

Set c=2N-1, S=r(x)r(-x), T=r'(x)r(-x)+r(x)r'(-x). From x r''=(x+c)r'-Nr,
    xT'=xS'+cT-2NS,
    x²S'''-3cxS''+[c(2c+1)-x²]S'+2NxS-xT=0.
For example with u=r(x),v=r(-x), T=u'v-uv', S''=T+cS'/x+2u'v', (u'v')'=2cu'v'/x+NT/x. Eliminate u'v'. At x^{2j}, T_j=(2N-2j)/(2N-1-2j) S_j; compare x^{2j-1} in the second identity, factoring its coefficient of S_j as 2j(2j-1-c)(2j-2-2c). The highest-degree step is degenerate; the next r coefficients N² and N²(N²-1)/2 fix p_1. In signed reversed coordinates |r(iy)|²=sum p_k y^{2(N-k)}, p_0=1,p_1=N²,
    p_k/p_(k-1)=2(2k-1)(N²-(k-1)²)/k,
    p_k=(1/2) binom(2k,k) prod_(j<k)(N²-j²), k>=1.

For y>0 set z=4N²/y², b_k=binom(2k,k)/4^k, d_k=prod_(j<k)(1-j²/N²), zero for k>N. S_b=sum b_k z^k d_k, C_b=sum -b_k z^k d_k/(2k-1), P=(1+S_b)/2=y^-2N|r(iy)|², Q_p=-(1+C_b)/2. Set theta=z d/dz, a=theta log P. The reflected log derivative using T_j yields
    f(iy)=a-iy(1+Q_p/P)/2,
    q=f(iy)+iy/2=a+iy(1+C_b)/(2(1+S_b)).
Re q and Re theta q are strictly positive, the positive-weight mean and variance of k. The Laguerre ODE gives x f'=f²+xf-N²; for analytic q=f+x/2, xq'=q²-x²/4-N²+x/2.

## 3. Exact finite bridge N=3..359

Write M=|r(iy)|², H=M f(iy). Its real and imaginary parts are respectively sum k p_k y^{2(N-k)} and -sum k p_k y^{2(N-k)+1}/(2k-1). The C++17 GMP checker shift_five_boundary34.cpp forms D_0=H, D_(k+1)=M D'_k-(k+1)M'D_k, so D_k=M^{k+1}(d/dy)^k f(iy). Its parity polynomials give
    C(s)=Im(4D_3²-3D_2D_4)/y=-M^8 Im J(iy)/y, s=y².
Balanced integer encoding of convolution uses a checked coefficient magnitude <half-base and carry-free exact decoding. Every N=3,...,359 passed with degree 8N-6 and exactly six nonzero coefficient sign runs -,+,-,+,-,+. 357 distinct degrees, no omission. For N=359 degree2866, sign starts (0,-1),(1912,1),(2220,-1),(2413,1),(2601,-1),(2734,1). The log hash and full reproducible checker are in the archive.

For completeness, this finite check implies stability as follows. Put G(w)=J(sqrt w) with principal root on the slit plane, rho(t)=-Im J(i sqrt t)/pi. A keyhole Cauchy formula, since J is analytic RHP, bounded at 0 and O(x^-10), yields G(w)=int_0^infty rho(t)/(t+w)dt. The real leading asymptotic makes rho=O(t^-11/2) at infinity, and rho=O(sqrt t) at zero, so absolute moments through order four exist. Successive division by t+w and dominated convergence as w->positive infinity give int t^j rho=0 for j=0..3. There must be at least four sign changes (otherwise a polynomial of degree <=3 with the sign-crossing roots as factors contradicts the moments); opposite endpoint signs force at least five. Descartes gives <=5 positive roots counting multiplicity; precisely five simple crossings tau_i and no other positive zeros.

An off-real zero w of G implies int rho/D=int t rho/D=0 for D(t)=|t+w|², by imaginary and real parts. The four ordinary moments then give int t^j rho/D=0 for j=0..5 by polynomial division by D. The polynomial prod_i(t-tau_i) contradicts constant nonzero sign of its product with rho/D. A cut zero at -tau requires rho(tau)=0 and int rho/(t-tau)=0 (dominated convergence at simple crossing). Division by t-tau and the ordinary moments give int p(t)rho/(t-tau)=0 for deg p<=4. Choose the four other crossing factors for the same sign contradiction. Positive real axis and zero are covered by (1). Thus all finite bridge degrees pass.

## 4. Outer tail for N>=360: Re J<0

Use h=N^-2/3<=1/50, eta=N^-1/3, beta=y²/(4N²), X=-log(beta)/h. For X<=-60, z=1/beta=e^{hX}<1, d=1-z, alpha=sqrt d, T=N d^{3/2}. Then d/h>=50(1-exp(-6/5))>34 and T²>34³. The coefficientwise product deficit 1-d_k<=sum_(j<k)j²/N² (also for k>N) gives by falling-factorial binomial sums
    0<=S^0-S_b<=(5 z³ d^-7/2+3 z² d^-5/2)/(8N²),
    0<=C_b-C^0<=z² d^-5/2/(8N²),
where S^0=d^-1/2,C^0=d^1/2. All derivative inequalities follow coefficientwise.

At fixed z put v=(z'-z)/d, normalized Taylor series S(v)=alpha S_b(z'), C(v)=C_b(z')/alpha. Their models are (1-v)^-1/2 and (1-v)^1/2, coefficients b_j,c_j=-b_j/(2j-1). With m_j=max(2-j,0) and (a)_j rising factorial, derivative bounds of the majorants give errors <=es_j z^{m_j}/T² and ec_j z^{m_j}/T², where
    es_j=sum_(l<=min(3,j)) (5/8)binom(3,l) z^{3-l-m_j} d^l (7/2)_(j-l)/(j-l)!
        +sum_(l<=min(2,j)) (3/8)binom(2,l) z^{2-l-m_j} d^{l+1} (5/2)_(j-l)/(j-l)!,
    ec_j=sum_(l<=min(2,j)) (1/8)binom(2,l) z^{2-l-m_j} d^l (5/2)_(j-l)/(j-l)!.
All exponents are nonnegative. Let R=(1+alpha C)/(alpha+S), R0=(1-v)^1/2. The exact equation
    (alpha+S)(R-R0)=alpha(C-C^0)-(S-S^0)R0
and 0<=S_j<=b_j give denominator lower bound D=alpha+1-es_0 z²/T²>0 and triangular coefficient bounds |[v^j](R-R0)|<=E_j z^{m_j}/T², where
    E_j=(alpha ec_j+sum_(k=0)^j es_k |c_(j-k)|+sum_(k=1)^j b_k E_(j-k))/D.
Each dropped power of z is nonnegative since m_k>=m_j for k<=j. Similarly A=S'/(alpha+S) has coefficients bounded by A_j=((j+1)b_(j+1)+sum_(k=1)^j b_k A_(j-k))/D.

Set t=(y'-y)/y, B(t)=(1+t)^-2-1; v=(z/d)B(t), q_I(y')=y' alpha R(v)/2, q_R(y')=(z/d+v)A(v). Normalize imaginary jets D_k^I=(2/(y alpha)) y^k d^k (d_y)^k q_I. Binomial-model jets k=2,3,4 are -z,3z,-3z(4+z), by expansion of sqrt(y'^2-4N²)/2. Errors <=K_k z²/T² with K_k=k! sum_(j=1)^k |[t^k](1+t)B(t)^j| z^{max(j-2,0)} d^{k-j} E_j. Normalized real jets |y^k d^{k+1}q_R^(k)/z|<=R_k, where R_k=k! sum_(j=1)^k |[t^k]B(t)^j| (z^j d^{k-j} A_j+z^{j-1}d^{k+1-j} A_(j-1)).

Remember J uses complex x derivatives. Its real part is
    Re J=(4(D_3^I)^2-3D_2^I D_4^I)/(4y^4 d^5)-4(q_R''')²+3q_R''q_R''''.
The leading numerator -9z³, and 4/(y²d³)=z/T², show that after multiplying by 4y^4d^5 the total possible absolute error is bounded by z³ times
    [24K_3+3K_4+9(4+z)K_2+(z/T²)(4K_3²+3K_2K_4)+4R_3²+3R_2R_4]/T².
outer5_wide34.py partitions alpha into 128 closed rational intervals [a0,a1]; use z<=1-a0², d<=a1², T²>=max(34³,360²a0^6), alpha>=a0 in denominator, <=a1 in numerator. Exact rational bounds verify D>0 and the displayed error <9 in every cell, largest about 4.249814. ShiftFiveScalars34.lean independently computes all 128 cells with strict kernel checks in 16 blocks. The degree-four coefficient tables are the literal expansions of B and (1+t)B powers. Hence Re J<0 throughout the unbounded outer tail.

## 5. Compact exact validation, N>=360

In h,eta,X,beta coordinates, u=h q satisfies
    u'=(F-u²)/2,
    F_R=(1-beta)/h, F_I=-eta sqrt(beta),
    F_R'=1-hF_R, F_I'=-hF_I/2.
With W=h u'+2u'', using dy/dX=-hy/2,
    f''=-W/(2beta), f'''=-i(W'+hW)/(h beta y),
    f''''=[2(W''+hW')+3h(W'+hW)]/(h² beta y²),
    K=6W W''-8(W')²-hW W'+h²W²=2h² beta² y² J.
The positive factor preserves all signs. The eleven closed intervals use cuts
    [-60,-19/4,-2,-1/2,1/2,5/4,2,5/2,7/2,19/4,6,45]
and strict gates [Re-,Im-,Re+,Im+,Re-,Im-,Re+,Im+,Re-,Im-,Re+].
All endpoints shared with both strict signs. The archive's exact shift_five_riccati_wide34.py verifies the entire rectangle eta∈[0,9/64], X∈[-60,45], which contains all N>=360. The eta=0 endpoint is a harmless parameter compactification. Eight dyadic parameter cells, 840 steps each, 6720 steps and 9176 closed sign leaves, all pass. Minimum strict margin about 1.15e-9; no floating sign acceptance.

**Initial data.** At X=-60 put z=e^-60h, Q=(1-z)/h>34, alpha=eta sqrt Q. Let SS=sqrt(1-z) S_b, TT=h sqrt(1-z) theta S_b, CC=C_b/sqrt(1-z). Exactly u_R=TT/(SS+alpha), u_I=sqrt(Q/z)(1+alpha CC)/(SS+alpha), F_R=-Q/z,F_I=-eta/sqrt z. Expand prod(1-h³j²) through degree six in elementary symmetric coefficients E_r(k) of 0²,...,(k-1)². For k<=N ordinary Bonferroni alternating error <=h^21 E_7(k). For k>N, one factor with j=N is zero; removing that unit factor in the symmetric sums makes the r-th alternating partial sum exactly (-1)^r times the r-th elementary symmetric polynomial of the remaining positive variables. The same alternating enclosure and E_7 bound apply even if later factors exceed one. The polynomial E_r(k) has degree <=3r by discrete difference E_r(k+1)-E_r(k)=k² E_(r-1)(k). Its Newton coefficients c_(r,j) in binom(k,j) are nonnegative, verified by finite differences with all subsequent differences zero. Binomial generating sums, after normalization, multiply c_(r,j) by b_j h^{3r-j}(z/Q)^j; for TT additionally multiply by h j+(2j+1)z/(2Q), for CC by -1/(2j-1). Error for SS and CC bounded by sum c_(7,j)b_j(1/50)^{21-j}(1/34)^j; for TT additionally multiply by j/50+(2j+1)/68. Both exact rational sums <2^-58 (2.84e-19 and 2.50e-19). Q uses 33 alternating Taylor terms and error <=120(6/5)^33/34!, since |60h|<=6/5.

**Propagation.** Adapt A20's exact shift-four Ball arithmetic (25a3ca0b9b6f19b6793f5c8c5b42aff47c8a8278). New parameter cells eta=9(2c+1+p)/(128*8), p∈[-1,1]. Represent real parameter functions as degree-14 polynomial in p at scale 2^128 plus uniform absolute error. All addition, product, reciprocal, positive square-root approximations use integer l1 coefficient bounds including high-degree truncation, rounding, input errors, and exact residual. Balanced packing checks the coefficient bound before multiplication. For time step 1/8, forcing Taylor coefficients propagated by linear ODEs; time Taylor tails at derivative orders j<=3 bounded by 4/(50^14 8^{15-j}(15-j)!) because beta<=exp(6/5)<4 and |F_I|<1. Construct U degree14 in scaled time v∈[0,1] and parameter p using Riccati recursion. Residual rho=U'-(F-U²)/2 bounded through derivative order three using every coefficient up to time degree28 and parameter degree28, plus forcing remainder.

For delta=u-U, delta'=-((u+U)/2)delta-rho. Re u>0 by exact positive modulus distribution, Re U>0 on each checked closed step. Therefore |delta|<=initial error+step length sup|rho| (complex l1 input bounds imply Euclidean error). Differentiate delta'=-U delta-delta²/2-rho by Leibniz to bound derivatives through order four, as in checker. Bound W,W',W'' separately, and hence K. If whole coefficient range cannot certify sign, bisect closed parameter/time rectangles and outward integer Horner evaluate with the same validated remainder. All leaves establish the required strict sign, no omission of boundary. This verifies compact gates, not just sampled frequencies or finite degrees.

## 6. Inner tail for N>=360: Re J>0

Let beta<1, v=y/(2N), z=iv, d=1-beta=alpha², lambda=1/N, T=N alpha³, t=1/T, Q(z)=q/N at x=2Nz, a=Q/alpha. Exact lambda z Q_z=Q²-(1+z²)+lambda z. For polynomial P(z,alpha), derivative of alpha^e P equals alpha^{e-2} D_e P, D_e P=e z P+alpha² P_z+alpha z P_alpha. Construct
    Q_A=sum_(j=0)^8 lambda^j alpha^{1-3j} P_j,
    P_0=1, P_(j,0)=P_j, P_(j,k+1)=D_(1-3j-2k)P_(j,k),
    P_j=(z P_(j-1,1)-sum_(l=1)^(j-1) P_l P_(j-l)-1_{j=1} z alpha)/2.
Residual R=Q_A²-alpha²+lambda z(1-Q_(A,z))=alpha² sum_(j=9)^16 t^j R_j. inner5_wide34.py constructs every residual coefficient exactly, verifies cancellations through degree eight, differentiates through order four, bounds l1 norms on |z|<=1,0<=alpha<=1. Thus |r_k|<R_k/T^9, r_k=alpha^{2k-2}(d_v)^k R, R_k=(21000000,711000000,26000000000,10^12,41*10^12) for k=0..4, T>=40. |a_A-1|<.027 on T>=40 and <.018 on T>=60, a_A=Q_A/alpha. Normalized approximate derivatives A_j=alpha^{2j-1}(d_v)^j Q_A bounded by (1.06,1.26,5,35) for j=1..4 on T>=60. These are exact polynomial norm comparisons.

At T=40, beta>.75 since N>=360. For K=floor(N^{2/3}/2), product deficit <=1/24 for k<=K, and b_k>=1/(2sqrt k) for k>=1 by induction from its ratio. Since K>=N^{2/3}/3 and 1/beta>1, S_b>=(23/48)sqrt K>N^{1/3}/4, P>N^{1/3}/8. Let L=floor(N^{2/3}/32). Then (1/beta)^L<=exp(L(1-beta)/beta)<exp(1/2)<2 by 40^{2/3}<12. Since sum_{k>=1} b_k/(2k-1)=1 and 2L+1>=N^{2/3}/32, |Q_p|/P<=2/P+32/N^{2/3}. Consequently |Im a|<=(16+32/N^{1/3})/40^{1/3}<6.1 (N^{1/3}>7,40^{1/3}>17/5). Re theta q>0 implies Re a²<1, so |a|²<1+2(6.1)²<81 and |a-a_A|<11.

Write delta=Q-Q_A and E_k=alpha^{2k-1}(d_v)^k delta. Exact difference lambda v delta_v=(Q+Q_A)delta+R gives
    3beta d_T E_0=-(a+a_A+beta/T)E_0-r_0.
Real damping>=.97. Scalar differential comparison, using Dini derivative of modulus at zeros, gives |E_0|<=11 exp(-.97(T-40)/3)+84000000/T^9, since 3beta<=3 and (.97-27/40)*84000000>R_0. At T=60 bound <.02. On T>=60 improved barrier .02 exp(-.3(T-60))+84000000/T^9 gives Re a>.96,|a|<1.05. Exact rational exponential lower sums validate these comparisons.

For k>=1 differentiate exact difference equation k times, write the top derivative coefficient as 2Q and use dT/dv=-3N alpha v:
    3beta d_T E_k=-[2a-(k d+(2k-1)beta)/T]E_k-F_k,
    F_k=2sum_(j=1)^k binom(k,j) A_j E_(k-j)
        +sum_(j=1)^(k-1)binom(k,j) E_j E_(k-j)+r_k.
Damping>1.8 on T>=60, k<=4. At T=60, v>.8, and recurrence vE_1=T[(a+a_A)E_0+r_0], vE_(k+1)=(2Ta-kd)E_k+T F_k gives initial absolute bounds L=(.02,4,700,120000,22000000). Set C=(84000000,658577778,21484481382,846266783716,35950675194645). Inductive barriers |E_k|<=L_k exp(-.3(T-60))+C_k/T^9 hold. Indeed damping margins .9 and 1.35 follow from 1.8-3*.3 and 1.8-27/60. Inserting lower-derivative barriers into F_k and using exp(-.3(T-60))<=1 and T^-9<=60^-9 separates forcing into FL_k exp(-.3(T-60))+FC_k/T^9. Exact rational comparisons .9L_k>FL_k and 1.35C_k>=FC_k are evaluated including all products and residuals. The same comparison holds up to T<N even as beta->0. At T>=150, exp(27)>2^38 gives |E_2|<4e-9, |E_3|<5e-7, |E_4|<9e-5.

Since x=2Nz, f differs from NQ by a linear term, J=(4Q_zzz²-3Q_zz Q_zzzz)/(64N^4). Multiply numerator by alpha^10. Approximation equals
    4(sum_(j=0)^8 t^j P_(j,3))²-3(sum_(j=0)^8 t^j P_(j,2))(sum_(j=0)^8 t^j P_(j,4)).
Constant term 9 (P_(0,2)=1, P_(0,3)=-3z,P_(0,4)=-3+12z² under alpha²=1+z²). Exact inner checker reduces even powers z²=-beta,alpha²=1-beta for the real part, bounds l1 coefficient sum of every positive t power at T>=150 by <1.5 (1.335623). Normalized approximate second, third, fourth jets have moduli <1.1,3.7,22. Substitution of error bounds gives additional absolute error <.001 (.000281). Thus Re J>0 for T>=150. For X>=45, d/h>=50(1-e^(-.9))>29 and T=(d/h)^(3/2)>150. Covers entire inner tail including origin via (1). ShiftFiveScalars34.lean kernel-checks the barrier arithmetic, final error, and tail scalar inequalities.

## 7. Lifted winding

For N>=360 all positive frequencies covered. Along X increasing from -infinity (y decreasing from infinity), choose argument lift initially centered -pi in negative-real half-plane: J~positive constant x^-10. Each adjacent strict gate overlaps at its closed shared endpoint, advancing center by pi/2. Centers exactly -pi,-pi/2,0,pi/2,pi,3pi/2,2pi,5pi/2,3pi,7pi/2,4pi. This fixes lift despite possible oscillations inside any half-plane. Last positive-real gate extends to y=0, J(0)>0, so lift tends to 4pi, total +5pi as y decreases. Conjugation gives -10pi on the imaginary segment from -iR to iR in limit R->infinity. Clockwise right semicircle contributes +10pi by uniform leading asymptotic. Integer contour winding tends to zero, hence equals zero for sufficiently large R. J has no poles there, so no RHP zeros by argument principle. All gates strict, J(0)>0, so no imaginary-axis zeros. Together N=3..359 finite bridge and N>=360 continuum cover every m>=1.

## 8. Evidence quality and review

All scripts in the exact archive executed locally: 357 finite integer degrees, 6720 exact dyadic ODE steps, 9176 closed sign leaves, 128 outer rational cells, inner derivative-barrier and jet polynomial gates, m=1..12 independent original normalization. Lean 4.36.0-rc2 with --error=hasSorry and warnings-as-errors: ShiftFiveBridge34.lean seven strict algebra/coverage declarations, ShiftFiveScalars34.lean nineteen strict declarations (16 independent 8-cell rational blocks, barriers, final error and coverage), all standard axioms only or axiom-free. This is a computer-assisted analytic proof, not a fully Lean-formalized complex-analysis theorem. The exact checks are part of the proof. Author-level, not internally verified until two independent mathematical reviews. A targeted search for Fisk Laguerre Hankel shift-five stability, higher Wronskian stability and later results found no earlier proof of this exact slice; not comprehensive priority clearance. The 2024 paper DOI 10.1515/math-2024-0085 discusses order-three Hankel stability, not this slice. No original-problem count change. Review focus: fifth-order normalization, modulus phase, Bonferroni k>N, inner differential barriers, outer coefficient majorants and eleven-sector lift.
