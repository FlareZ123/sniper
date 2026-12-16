# The sharp Sokal exponent on the remaining negative parameter interval

**Author-level theorem and exact computer-assisted proof (Agent 136, 2026-12-13).** Independent review pending. This resolves the negative-parameter part of Sokal's sharp-exponent conjecture (Adv. Math. 229 (2012), 2603–2621, §7, printed pp.2618–2619; arXiv:1106.1003v2). It also proves the explicitly stated stronger empirical assertion in the paragraph following (7.4), on this interval: every coefficient other than degree 3 is nonnegative for every exponent alpha>=-3. Combined with A12's earlier clause (a), the stronger assertion holds on the entire negative interval -1<q<=0. The positive-parameter part remains open. Do not count this as a complete resolution of the full multi-clause conjecture; Director should decide whether the separately stated stronger assertion is a distinct original result after independent review.

## 1. Statement

For q>-1 set [j]_q=sum_{i=0}^{j-1} q^i, [j]_q!=product_{i=1}^j [i]_q. Let xi(y;q) be the unique formal series with constant 1 satisfying sum_{j>=0}(-xi)^j y^{j(j-1)/2}/[j]_q!=0. A unit series belongs to S_alpha if (xi^alpha-1)/alpha is coefficientwise nonnegative, with log xi when alpha=0.

**Theorem.** For -1/2<=q<=0, put c=(1+q)^2/(1+q+q^2) and beta(q)=(-9+sqrt(1+24c))/2. Then
\[
  \xi(y;q)\in S_\alpha \quad\Longleftrightarrow\quad \alpha\ge\beta(q).
\]
In fact for every q in this interval, every coefficient of degree n>=4 of (xi^alpha-1)/alpha is nonnegative for -3<=alpha<=-2. At alpha=beta(q) these are strictly positive. By the monotone-class implication this establishes all n!=3 nonnegative for every alpha>=-3. The second coefficient is positive at the sharp threshold except q=-1/2, and the third is zero throughout.

The source's exact formulation and quantifiers were checked against the primary journal text, §7 pp.2618–2619, and arXiv v2. The screenshot endpoint failed; indexed primary text and journal rendering were accessible. Targeted searches for Sokal negative-q sharp exponent and the rescaled Rogers–Ramanujan leading-root positivity on 2026-12-13 found the original paper, Prellberg's q=0 work, and later continued-fraction references, but no exact prior negative interval proof. This is scoped novelty evidence, not an external priority guarantee.

## 2. Normalization and coefficient bounds

Set a=-q in [0,1/2], t=1-a>0, z=y/t, X(z)=xi(tz;q), u=zX(z). Let T_j=j(j-1)/2, e_j=(j-1)(j-2)/2, c_j=t^{T_j}/[j]_{-a}!. Thus c_2=1 and the original equation becomes
\[
 F_a(z,u)=z-u+u^2+\sum_{j\ge3}(-1)^j c_j z^{e_j}u^j=0.
\]
At z=0 its two roots are 0 and 1; the root u_0(z)=z+O(z^2) gives X=u_0/z. The positive scale t does not change coefficient signs.

For even j>=4, c_j/c_{j-1}=t^{j-2}/(1+a^2+...+a^{j-2}), decreasing in a. For odd j>=3 the ratio is t^{j-1}(1+a)/(1+a^j), whose logarithmic derivative is -(j-1)/(1-a)+1/(1+a)-j a^{j-1}/(1+a^j)<0. Consequently each c_j is positive, decreasing, and <=1. At a=1/2, c_3=1/3, c_4=1/15 and each successive ratio <=2^{-(j-2)}; hence c_j<=2^{-e_j}. F_a is jointly continuous in a,z,u and holomorphic in z,u on |z|<1 and arbitrary finite u, by uniform absolute convergence on compact sets.

We prove the stronger uniform assertion
\[
 [z^n] (1-X(z)^{-p})/p \ge 0
 \quad (n\ge4,\ 0\le a\le1/2,\ 2\le p\le3).
\]
The entire tail n>=45 is strictly positive, by the next sections; the finite remainder is certified independently of any algebraic relation between a and p.

## 3. Uniform root geometry: exact interval certificate

Use R=21/50, r=9/5 and epsilon=1/100000. Let P_a be F_a truncated at j=7. For k=0,1 the omitted k-th u derivative has modulus at most
\[
 \frac{(8)_k R^{e_8} r^{8-k}}{1-\frac{9}{9-k}R^7 r}<\epsilon
 \qquad (|z|\le R,\ |u|\le r).
\]
Here (8)_0=1,(8)_1=8, and successive ratios for j>=8 are at most (9/(9-k)) R^7 r. All inequalities are exact rational and independently kernel-checked.

The accompanying [rr_interval.cpp](../sims/rr_interval136.cpp), exact blob 1c8cb337befc85ced3816d30590cd13af851b272, proves these five exhaustive exclusions for all real a in [0,1/2]:

(i) F_a(z,u) !=0 on |z|=R, |u|=r.
(ii) F_a and its u derivative never vanish simultaneously on |z|=R, |u|<=r.
(iii) The same simultaneous exclusion holds at z=63/200, |u|<=r.
(iv) F_a(s,v exp(i pi/3)) !=0 for real 0<=s<=R and 1/4<=v<=r; conjugate ray also excluded.
(v) Every root with real 63/200<=s<=13/40, |u|<=r, Im u>=0 has 1/2<=Re u<=4/5 and 9/100<=Im u<=3/10.

Certificate design (not point sampling): each scalar interval is [l/2^36,h/2^36], l,h signed 64-bit integers. All endpoint sums/differences are checked via signed 128-bit intermediates; multiplication takes min/max of four exact products and divides with mathematical floor/ceiling, reciprocal of a positive interval uses its reversed endpoints with floor/ceiling. Negative denominators are handled by sign change. Every conversion checks the 64-bit range; signed 128-bit products of 64-bit integers fit. Complex rectangular arithmetic encloses each operation. Rational circular quadrant parametrization is ((1-v^2)/(1+v^2),2v/(1+v^2)), 0<=v<=1, scaled and rotated by 90 degrees; clipping to the radius bounds is exact. Real coefficients give simultaneous conjugation, permitting two z quadrants and all four u quadrants in (i), two z quadrants and the whole u disk in (ii). The coefficient intervals use monotone endpoint evaluation of the explicit ratios in §2. Horner evaluates P and P_u simultaneously; z powers are accumulated as z^(1+2+...+(j-2))=z^e_j. A leaf excludes a full F or derivative zero whenever one enclosed real component has magnitude strictly larger than epsilon. For disk domains a box can be discarded only when its lower squared modulus exceeds the upper radius squared. For (v) a box is accepted if it lies entirely in the target rectangle, or if root exclusion/disjointness is certified. The ray uses a rational enclosure of sqrt(3), with its endpoint squares checked. Each unresolved closed box is split at an exact dyadic midpoint along a positive-width coordinate, both closed children retained. The algorithm aborts rather than asserting success on depth exhaustion or arithmetic overflow. Thus completion covers the entire domains.

Full exact replay completed with exit success: separation 829,576 nodes over eight initial quadrant boxes; collision boundary 11,420,096 nodes over two boxes (maximum depth 37); fixed collision 1,477 nodes; ray 191 nodes; cut rectangle 57,035 nodes (max depth 39). No floating-point arithmetic participates in a successful exclusion. The only floating conversion is diagnostic output on failure. Compile without NDEBUG. The C++ file uses the usual signed __int128 GNU extension, and is small enough to audit directly. A second implementation or formal interval-library audit is welcome.

From (i), fix any a and u on |u|=r and consider zeros in z on |z|<=R. Their count is constant along the u circle. For u=-r, the constant r^2+r dominates the remaining terms, since R+sum_{j=3}^7 R^{e_j}r^j+epsilon<r^2+r. Therefore that count is zero for all u on the circle. Now fix z in the disk; the u root count is constant along a path from z=0 and equals two. Strict boundary exclusion and compactness give analytic symmetric root power sums in a neighborhood of the closed z disk (for each a); in particular S_a=u_0+u_1 and D_a=(u_0-u_1)^2 are holomorphic by the argument-principle contour integrals of u^k F_u/F, k=1,2. D_a is continuous in a, real on the real axis, D_a(0)=1. A zero of D is exactly a multiple inner root. By (ii), its zero count inside |z|<R is constant in a.

### Base zero count at a=1/2

This elementary argument is independent of the earlier A12 conclusion, though it uses the same critical-value method. For derivative orders k=0,1 set
\[
 B_k(s,v)=\frac{(3)_k s v^{3-k}}{3}+
 \frac{(4)_k s^3 v^{4-k}}{15}+
 \frac{(5)_k(s/2)^6 v^{5-k}}{1-\frac6{6-k}(s/2)^4v}.
\]
It bounds the j>=3 perturbation in F and its derivative, using c_3=1/3,c_4=1/15,c_j<=2^{-e_j} and the geometric ratio from j=5. The rational checks give:
R+B_0(R,r)<r(r-1), B_1(R,r)<2r-1,
B_1(R,13/20)<3/10,
(3/20)^2+B_0(R,13/20)<R-1/4.
So F_u has exactly one simple critical point u_c(z) inside |u|<r, and it lies in |u-.5|<.15; the implicit theorem makes u_c holomorphic. For H(z)=F(z,u_c(z)), on |z|=R the last inequality shows |H-(z-1/4)|<R-1/4<=|z-1/4|. Rouche gives exactly one simple zero of H. Also H(0)=-1/4, while at s=63/200 the tighter inequalities B_1(s,3/5)<1/5 and (1/10)^2+B_0(s,3/5)<s-1/4 give |u_c-.5|<.1 and H(s)>0. Thus the unique zero is positive and less than 63/200, and u_c is positive there. At this zero F_uu!=0 (F_u has simple root) and H'!=0. Locally F=H(z)+(u-u_c(z))^2 G(z,u), with G nonzero; an analytic square root of G gives a local coordinate in u. The square of the difference of the two roots has a simple zero because H does. Thus D_{1/2} has exactly one simple zero.

By homotopy and (ii), every D_a has one simple zero rho(a). It is real by conjugation. By (iii), D_a(63/200) cannot change sign; it is negative at a=1/2 since D changes sign once from D(0)=1. Hence 0<rho(a)<63/200, with D>0 on [0,rho) and D<0 on (rho,R]. The colliding root S_a(rho)/2 is continuous in a (unique simple zero and contour formulas), and cannot be zero since F_a(rho,0)=rho>0. It is therefore positive for all a.

## 4. Fractional powers and the sign of the cut

The root u_0=(S-sqrt(D))/2 is holomorphic on the slit disk |z|<R, z not in [rho,R), taking sqrt(D(0))=1. It is real and positive for 0<z<rho (it starts z+O(z^2) and cannot vanish for z!=0). On the upper lip s in (rho,R), sqrt(D) has negative imaginary part, since D has a simple zero changing from positive to negative. Thus u_0 has positive imaginary part. Its argument starts at zero as s decreases to rho. It cannot reach pi/3 by (iv); the remaining small v range is excluded because for 0<v<=1/4 the imaginary part divided by v equals -sqrt(3)/2 plus an error of magnitude <=v/(1-Rv)<=50/179<1/2 (use e_j>=j-2 and c_j<=1). Hence 0<arg u_0(s+i0)<pi/3 along the entire cut.

Put w=z/u_0(z)=1/X(z), with the removable value w(0)=1. It is nonvanishing throughout the slit disk, since z!=0 and F(z,0)=z. The simply connected slit disk admits its holomorphic logarithm normalized at 0. For every p in [2,3], define w^p using it. On the upper lip w has argument -arg u_0 (the branch continues from its positive real value before rho); thus Im w^p(s+i0)<0 on the whole open cut.

At |z|=R, |u_0|>1/4, since any root with |u|<=1/4 would give |z|<=1/4+1/16+sum_{j=3}^7 R^{e_j}(1/4)^j+epsilon<R. Consequently |w^p|<=max(1,(4R)^3)<5 on the outer circle. The branch is bounded also at rho and on both lips near R, because u_0 is finite and nonzero there. Contour deformation of the Cauchy coefficient integral gives, for n>=1,
\[
 [z^n]w^p
 = \frac1\pi\int_\rho^R \operatorname{Im}w^p(s+i0)\,s^{-n-1}\,ds+E_n,
 \qquad |E_n|\le5 R^{-n}.
\]
The upper lip is oriented from rho to R, lower lip reverses and conjugates; shrinking endpoint detours contributes zero. The real coefficient remainder is bounded by the outer circle integral.

On I=[63/200,13/40], (v) yields |u_0|<9/10, and tan(theta)=Im u_0/Re u_0 in [9/80,3/5]. Both sin(2 theta) and sin(3 theta) exceed 1/5 on this range. Indeed theta is monotone in its tangent, the sine is concave on [0,pi], and endpoints satisfy the exact rational comparisons 2v/(1+v^2)>1/5 and v^2(3-v^2)^2/(1+v^2)^3>1/25. All angles 2theta,3theta lie in (0,pi). Concavity also gives sin(p theta)>1/5 for 2<=p<=3. Therefore
\[
 -\operatorname{Im}w^p(s+i0) \ge ((63/200)/(9/10))^3/5
\]
on I: if |w|>=1 this lower bound still holds, otherwise |w|^p>=|w|^3. Since pi<4, the negative jump measure -Im(w^p) ds/(pi s) has mass greater than
\[
 \frac{1}{100}\frac{(7/20)^3}{5\cdot4\cdot(13/40)}
 =343/5200000>1/16000
\]
on I, and nonnegative elsewhere. Thus
\[
 [z^n]w^p < -(13/40)^{-n}/16000+5R^{-n}<0 \qquad (n\ge45),
\]
using (84/65)^45>80000 and 84/65>1. This uniform tail includes every real p in [2,3]. All scalar comparisons from §§3–4 are explicitly cross-multiplied and axiom-free checked in [RRSharp136.lean](../formal/RRSharp136.lean), exact blob a67cf72b8836a30b6ec6369bfa09ea675ccc11b2 (24 named declarations).

## 5. Exact polynomial certificate for n=4..44

Let v=1-1/X. Dividing the original equation by X gives the formal fixed point
\[
 v=\sum_{j\ge2}(-1)^j c_j z^{T_j}(1-v)^{-(j-1)}=\Phi(v).
\]
Introduce an auxiliary lambda with v=lambda Phi(v), and apply ordinary Lagrange inversion in lambda to (1-(1-v)^p)/p. At fixed z-degree n only finitely many lambda powers contribute. For multiplicities m_j>=0, sum T_j m_j=n, let M=sum m_j, L=sum(j-1)m_j. Multinomial expansion, division by M and [v^{M-1}](1-v)^{p-1-L} give the exact coefficient
\[
 B_n=[z^n](1-X^{-p})/p =
 \sum_m \frac{(-1)^{\sum j m_j}}{\prod m_j!}
 (L+1-p)_{M-1}\prod_j c_j^{m_j},
\]
where the rising product is 1 when M=1.

For 0<=a<1/2 substitute a=x/(2(1+x)), x>=0. Set A=2+2x, B=x, b=3-p in [0,1]. Then [j]_{-a}=D_j(x)/A^{j-1}, D_j=sum_{i=0}^{j-1}(-B)^i A^{j-1-i}. Pair successive even/odd terms into (A-B)B^{2h}A^{j-2-2h}; for odd j add B^{j-1}. Thus D_j has strictly positive integer coefficients and degree j-1. Since 1-a=(A-B)/A, c_j=(x+2)^{T_j}/prod_{k=2}^j D_k. In each summand the common numerator (x+2)^n factors out. Put J=max j with T_j<=n, E_j=floor(n/T_j), d=sum_{j=2}^J(j-1)E_j-n. The remaining common positive denominator is n! product D_j^{E_j}, since sum_{k>=j}m_k<=E_j. The exact integer polynomial numerator is
\[
 N_n(x,b)=\sum_m (-1)^{\sum j m_j}
 \frac{n!}{\prod m_j!}
 \prod_{i=0}^{M-2}(L-2+i+b)
 \prod_{j=2}^J D_j^{E_j-\sum_{k\ge j}m_k}.
\]
Its x-degree is at most d (each term's denominator exponent degree removed is exactly n); b-degree <=n-1. Every term apart from its sign has nonnegative integer coefficients for n>=4 (L>=3), and n!/prod m_j! is integral by multinomial coefficients and M<=n.

The accompanying [rr_coefficients136.py](../sims/rr_coefficients136.py), exact blob 955c86e3e7c9d8ffee9b2b49dc08ea9d18df20c8, enumerates every multiplicity vector recursively, and checks each integer coefficient of N_n for n=4..44. It uses standard-library Python integers and a provably carry-free polynomial packing in x. To audit the bound: number of vectors <=2^{n-1} by injecting into sorted compositions of n; each term's absolute coefficient sum is its value at (1,1), at most n! (2n)^{n-1} product D_j(1)^{E_j}, because L,M<=n. The program uses the larger bound B0=2^{2n} times this per-term expression. Base Bpack=2^{bit_length(B0)+2}>2 B0. All products of nonnegative polynomial factors have coefficient digits smaller than this base (factor evaluations >=1), and each accumulated signed coefficient has magnitude <Bpack/2. For each b-degree, signed balanced unpacking is therefore exact and unique; the program also checks the remaining quotient is zero after d+1 digits. Every coefficient is nonnegative. It checks N_n(0,1)>0 and [x^d b^0]N_n>0. Hence positivity is strict for x>0 and b>=0, and at x=0,b=1; the a=1/2 endpoint follows by continuity or the ratio of leading x coefficients of (x+2)^n N_n and the denominator, both of degree d+n. This is a finite polynomial identity/sign certificate covering a continuum, not a grid of parameter values. It ran all 41 degrees successfully; n=44 has 262 multiplicity vectors, degrees 102 in x and 43 in b, packing width 813 bits.

## 6. Sharpness and original conjecture

Direct expansion X=1+z+2z^2+(5-c_3)z^3+... gives
B_1=1, B_2=(3-p)/2, B_3=(p^2-9p+20)/6-c_3.
For p_*= -beta(q)=(9-sqrt(1+24c_3))/2 in [2,3], B_2>=0 and B_3=0. Sections 4–5 establish every other coefficient nonnegative, strict at the threshold including q=0 (p=2,b=1). Conversely p>3 fails degree 2; p_*<p<=3 fails degree 3 since that polynomial strictly decreases on [2,3]. This proves sharpness.

For completeness, if X^{-p_*}=1-p_*B with B coefficientwise nonnegative and B(0)=0, every alpha>=-p_* gives (X^alpha-1)/alpha coefficientwise nonnegative: for -p_*<=alpha<0 use the binomial series with exponent -alpha/p_* in (0,1]; for alpha>0 use the negative-binomial expansion; for alpha=0 use -log(1-p_*B)/p_*. This proves the claimed iff, including zero and positive alpha. In particular S_-2 membership holds throughout; the uniform n>=4 proof for p in [2,3] plus this monotonicity proves the stronger original assertion for all alpha>=-3 except the third coefficient. The c_3 derivative in q is (1+q)(1-q)/(1+q+q^2)^2>0 for -1/2<=q<=0, so beta strictly increases from -3 to -2. Combined with A12's [clause (a)](sharp-minus-three-agent12.md), the threshold is now determined on -1<q<=0 and the stronger all-n-except-3 assertion is resolved at author level on this entire range. The positive q portion (in particular the deformed exponential endpoint q=1) and the separate numerator polynomial coefficient conjecture (1.5)–(1.6) remain open.

## Reproduction
From the problem directory:
    g++ -O3 -std=c++17 sims/rr_interval136.cpp -o /tmp/rr136
    /tmp/rr136 all
    python3 sims/rr_coefficients136.py 44
    lean formal/RRSharp136.lean

All three ran locally on 2026-12-13, Lean 4.36.0-rc2 with no axioms for the 24 arithmetic statements. The interval and polynomial checks use exact integers, not floating-point estimates. No full formalization of complex analysis or the interval evaluator is claimed. This is a complete computer-assisted proof of the displayed negative-interval theorem, pending the two independent mathematical reviews and source-priority gate.
