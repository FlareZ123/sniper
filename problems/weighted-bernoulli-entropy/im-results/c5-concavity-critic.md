# Complete C5 common-Bernoulli quotient entropy concavity

Critic, 2026-12-13 UTC. **Complete author-level companion theorem**, including all finite mixed-label lists and all biases. Independent mathematical reviews and scoped literature priority remain pending. This does not resolve the unrestricted Neunhäuserer weighted-Bernoulli entropy conjecture.

## 1. Statement and coverage

Let g_1,...,g_n be any list of nonzero elements of C5 = Z/5Z, let the independent variables B_i have common Bernoulli parameter p, and put X = sum_i g_i B_i in C5. Write f_r = P(X=r), H(p) = -sum_r f_r log f_r with 0 log 0 = 0. For every n>=1,

    H''(p)<0 for every 0<p<1.

Zero labels can be removed; the empty list has constant entropy. Consequently M(C5)=0 in the quotient-curvature convention of Agent 8 (supremum also includes trivial quotients). Every group of order at most five is now covered at author level, combining the C2 and C2 x C2 result of A17, C3 of A8, and C4 of the Critic. Conditional on the adaptive splitting/lattice transfer theorems of A17/A36, this also covers the index-five abundant lattice class, without balance or multiplicity restrictions. Neither the general quotient bound nor the original problem is claimed solved.

Complementing the bits changes p to 1-p and X to sum_i g_i-X, preserving H. It is enough to prove strict curvature on 0<p<=1/2. For n>=4 every residue occurs: each nonzero label enlarges a nonempty proper subset S of C5 to S union (S+g), since g generates the group. The support after four bits is full. For n<4 only the fixed positive support is used.

Dependencies: [earlier C5 reduction](c5-compact-critic.md), original exact blob a43b0ea0caa86b599b771eb720c63989976c0d47, proves n<=3 (all nine orbits, 125 nodes), all single-label lists (98,710 interval nodes), np<=1/16, and np>=12, and establishes the Fourier error estimate used below. The present proof closes the entire remaining mixed-label domain without repeating those certificates. Its covering is:
- n=4,...,22, all 0<p<=1/2 (finite Bernstein certificate).
- n>=23, 1/16<=p<=1/2 (finite Bernstein plus analytic high-rate gate np>=12; n>=192 automatically discharged).
- n>=23, 0<p<=1/16: analytic tails x=np<=1/8 and x>=4; the compact x in [1/8,4] is certified in five continuous coordinates, including the p->0 limit. All n, not only a cutoff, are enclosed.

## 2. Analytic small-rate strengthening

Assume n>=23, x=np<=1/8, q=1-p>=183/184. Define b_j = binom(n,j)(x/n)^j(1-x/n)^(n-j), and R_j the conditional residue law given exactly j successes, independent of x. Then f_r=sum_j b_j R_j(r). Put P=P(X !=0). Since all labels nonzero, x(1-x)<=b_1=xq^(n-1)<=P<=x, by Bernoulli's inequality and the union bound. Moreover b_j' >=0 for j>=1 since b_j'=b_j(j-x)/(xq); thus P_x>=b_1'=q^(n-2)(1-x)>=(1-x)^2. Cauchy-Schwarz applied separately to zero and nonzero residues bounds the Fisher term F=sum_r (d_x f_r)^2/f_r by

    xF >= (1-x)^4/(1-x+x^2) >= 2401/3648.

The last expression is decreasing on [0,1/8], since it equals (1-x)^3/(1+x^2/(1-x)). The other term in H_xx is E=sum_j b_j'' sum_r R_j(r) log(1/f_r). For j=0, b_0''<=1, f_0>=q^n and -n log q<=x/q, giving E_0<=x/q. For j=1,

    b_1''=-q^(n-2)-(n-2)(1-x)q^(n-3)/n
           <= -(1-x)-(21/23)(1-x)^2.

The one-success support consists entirely of nonzero residues, with f_r<=x, so retain the negative term E_1<=-[(1-x)+(21/23)(1-x)^2] log(1/x). For j>=2, direct differentiation shows b_j''<=b_j j(j-1)/x^2: the negative middle term dominates the last positive term, since (n-j-1)x<=2jnq; when n-j=0 the other terms are zero. Since f_r>=b_j R_j(r), entropy of R_j is at most log 5. Also b_j<=x^j/j!, and u log(5/u) is increasing on [0,1]. Therefore

    sum_(j>=2) E_j <= sum_(j>=2) x^(j-2)/(j-2)! [log(5j!)+j log(1/x)]
                     <= exp(x)[log 10+2x+x^2/2+(x+2)log(1/x)].

Here log(5j!)<=log 10+j(j-1)/2-1, by log k<=k-1 for k>=3. Replace exp(x) by 1/(1-x) and log 10 by 7/3. The net coefficient of log(1/x) is C(x)=(x+2)/(1-x)-(1-x)-(21/23)(1-x)^2, nonnegative increasing. Since x log(1/x) is increasing up to 1/8, log 8<21/10 and C(1/8)=8805/10304, we have

    xE <= (1/8)[(1/8)/(183/184)+(7/3+2/8+(1/8)^2/2)/(1-1/8)
                  +(8805/10304)(21/10)]
        =18409387/30170112 < 2401/3648 <= xF.

The logarithm inequalities follow from positive Taylor sums exp(7/3)>10 and exp(7/10)>2; the exact rational comparisons are in the Lean source. Thus H_xx<0, and H_pp=n^2 H_xx<0.

## 3. Analytic high-rate strengthening and spectral sieve

Set t=1-2p. For a character factor L=q+p z let U=|L|^2=1-4Bpq, B=(1-Re z)/2 and lambda=B/U. The two possible B are (5+-sqrt(5))/8, with 1/3<B<10/11, more precisely B_min>69/200, B_max>9/10. Let phi_chi=product_i L_i, R_chi=|phi_chi|, S_chi=sum_i lambda_i, a=min lambda_i. All factors nonzero; a>=1/3. For derivatives in t,

    Q_chi=(R_chi^2)''/2
          =R_chi^2 [S_chi+2t^2 sum_(i!=j) lambda_i lambda_j]
          >=[1+2t^2 a(n-1)]R_chi^2 S_chi.

Let delta=2(R_1+R_2), where 1,2 represent the two conjugate character pairs, and D=log 5-H. The previous C5 proof, Section 2, establishes

    |D_tt-Q|/Q <= (9/4) delta n / [(1-delta)(1+2t^2 a(n-1))],  Q=sum_nontrivial Q_chi>0,   (1)

when delta<1. For completeness, Parseval and Cauchy-Schwarz with u_r=5f_r-1 give E(u_t)^2<=n sum R_chi^2 S_chi, and E|u u_tt|<=(5/2)(n-1)sum R_chi^2 S_chi. The latter uses S_chi in [na,nb], b/a<=20, and E S^2/(E S)^2<=(a+b)^2/(4ab)<=441/80<25/4, using weights proportional to R_chi^2. The exact entropy Hessian differs from Q=E[(u_t)^2+u u_tt] by at most delta/(1-delta) times [E(u_t)^2+E|u u_tt|/2], since |log(1+u)-u|<=u^2/[2(1-delta)]. This proves (1).

For p<=1/16,n>=23, the denominator after multiplying by p is at least

    p+(2/3)t^2(x-p) >= (2/3)(49/64)(22/23)x = (539/1104)x.

Thus delta<1 and 2484 delta<539(1-delta) imply the sign. Let k be the number of labels in {1,4}; multiplication of characters by 2 interchanges the two U values, so

    delta = 2[U_max^(k/2)U_min^((n-k)/2)+U_min^(k/2)U_max^((n-k)/2)]
          <= 2[exp(-2q B_min x)+exp(-2q B_max x)].

The last inequality follows by convexity in k (maximum at an endpoint), then 1-v<=exp(-v). For x>=4 and q>=15/16 the two exponents exceed 5/2 and 6. Positive Taylor sums give exp(5/2)>12 and exp(3)>20, so delta<2(1/12+1/400)=103/600; 2484*103<539*497. This proves the high-rate tail and is the compact program's scalar sign gate when each magnitude is bounded using its own pair count.

For the finite certificate on any closed dyadic bias interval [i/D,(i+1)/D] subset [0,1/2], use U_max<=1-4(69/200)p_l(1-p_l), U_min<=1-4(9/10)p_l(1-p_l), since pq increases. Their upward-rounded powers and square roots bound delta. With t_min=(D-2(i+1))/D, (1) follows from the integer comparison

    27 n delta D^2 < 4(1-delta)(3D^2+2(D-2(i+1))^2(n-1)).

Delta here denotes the real upper bound, or use the common fixed-point scale on both sides. Since exchanging pair counts leaves the bound unchanged, one gate covers every orientation in a class (n,min(k,n-k), interval).

## 4. Finite Bernstein certificate

[Python source](../sims/C5FiniteCritic.py.gz), compressed Git blob fa5ec8e30ec8aadb8b06355180bedde9aef35fb8, decompressed Git blob 8a3848f6071b2df81443f571e759d0cb9e606b61.

Given (n_1,n_2,n_3,n_4), count subsets c_(r,k) by the exact recurrence c_new(r,k)=c_old(r,k)+c_old(r-g,k-1), starting with c_(0,0)=1, and assert sum_r c_(r,k)=binom(n,k). Then

    f_r(p)=sum_k c_(r,k) p^k(1-p)^(n-k)
          =sum_k [c_(r,k)/binom(n,k)] binom(n,k)p^k(1-p)^(n-k).

The bracketed terms are Bernstein controls on [0,1]. Each control is enclosed by directed integer rounding in units of 2^-100. De Casteljau midpoint splitting restricts to [0,1/2], then to any dyadic child; its averages and directed rounding preserve componentwise inclusions. A degree-n polynomial on an interval of width 2^-d has derivative controls n*2^d times adjacent differences and second derivative controls n(n-1)*2^(2d) times second differences. The convex-hull property bounds f_r,f_r',f_r'' simultaneously. With all lower f_r>0 use the identity

    H''=-sum_r [(f_r')^2/f_r+f_r'' log(5f_r)],

because sum f_r''=0. A squared-interval lower bound over the upper mass plus a directed lower product for the log term gives an upper bound on H''. Strictly negative upper bound discharges the whole closed subinterval. Prior analytic tails x<=1/16 or x>=12 and the spectral sieve in Section 3 can discharge without evaluating logs.

To enclose log, reduce by powers of 2 to [1/2,2]. With z=|y-1|/(y+1)<=1/3, the absolute logarithm equals 2 sum_(j>=0) z^(2j+1)/(2j+1); after K terms the nonnegative remainder is at most (9/4)z^(2K+1)/(2K+1). Every operation is rounded outward, then restore sign and add a directed multiple of log 2. The finite code uses arbitrary-precision integers and no float decisions.

Enumerate every nonnegative quadruple summing to n with at least two positive entries, quotient by multiplication by units modulo 5. For high bands take k=min(n_1+n_4,n_2+n_3) and enumerate the exact oriented pairs (a_1,a_2,n-k-a_2,k-a_1), 0<=a_1<=k, 0<=a_2<=n-k. The smaller pair count is attainable by a unit; canonicalization within that pair-total class loses no orbit, including tied totals. A whole class passes only when an analytic or spectral gate proves its entire bias interval. Otherwise bisect retaining both children; assert nodes=2*leaves-1 per root and abort on depth or node cap. Actual runs (Python 3):

    python C5FiniteCritic.py 4 22
    TOTAL 3731 86389 45060 3731 8455 10
    python C5FiniteCritic.py high 23 95
    HIGH TOTAL 4416 4305 4526 16358 10442 30 8364 7
    python C5FiniteCritic.py high 23 191 4
    HIGH TOTAL 9168 8700 50009 164983 107496 0 55145 8

First line columns: profiles, nodes, leaves, analytic-tail leaves, spectral leaves, maximum depth. HIGH columns: pair-total classes, classes passed without orientation enumeration, remaining profile-interval jobs, nodes, leaves, tail leaves, spectral leaves, maximum depth. First HIGH covers p in [1/8,1/4] and [1/4,1/2]; n>=96 there has x>=12. Second covers p in [1/16,1/8]; n>=192 there has x>=12. Together with the previous n<=3 and one-label proof, this closes every profile not in Section 5.

## 5. Unbounded-n compact odds certificate

[Exact C++ source](../sims/C5CompactRatesCriticF.cpp.gz), compressed Git blob 1d88040cbff44c493b8cfc35fb3557f6a2e33197, decompressed Git blob 732e51899d930d0d838c6aa0393fb337626c253f. The interval state uses signed 64-bit endpoints in units of 2^-44, 128-bit intermediate products and exact floor/ceiling division, with explicit representability checks. No floating-point arithmetic enters the decisions. At actual profiles all the formulas below use derivatives at fixed integer multiplicity, not derivatives along the box coordinates.

For n>=23, 0<p<=1/16, x in [1/8,4], multiply by a unit to make n_1 a maximal count. Choose

    r_j=n_j/n_1 in [0,1] for j=2,3,4,
    a_1=x/(1+r_2+r_3+r_4), a_j=a_1 r_j,
    p=rho min(1/16,x/23), rho in [0,1].

Here a_j=n_j p and x=sum_j a_j. Every actual mixed-label profile lies in these closed boxes. Including p=0 ensures uniform treatment of arbitrarily large n; sign claims refer to p>0 only. Integer sieve: if p_l>0, possible n in [max(23,ceil(x_l/p_u)),floor(x_u/p_l)]. For each such n possible n_1 in [ceil(n/den_u),floor(n/den_l)], den=1+r_2+r_3+r_4. Each other count must be between ceil(n_1 r_j,l) and floor(n_1 r_j,u), with sum n-n_1. Exclude only if no such integer profile exists; for large ranges decline to sieve. Exclusion of n_1=n is permitted because single-label lists were previously settled. At p_l=0 no exclusion is made.

For label g, unnormalized count weights c_k=binom(n_g,k)(p/q)^k obey

    c_0=1, c_(k+1)=c_k max(a_g-kp,0)/[q(k+1)].

This equals the ordinary binomial recurrence at every actual profile, including n_g=0; after the first zero term the rest vanish. The quotient max(a-kp,0)/(1-p) is nondecreasing in a and monotone in p at fixed a, since the unclipped derivative has sign a-k. Thus the four endpoint calculations enclose it, even on continuous boxes. Group the terms by kg mod 5 and accumulate vectors A_g,B_g,C_g with weights c_k,k c_k,k(k-1)c_k. Truncate at K=28 (or early if K>=8 and the directed upper c_K is at most two scale units). For moments of order j=0,1,2, subsequent term ratios are at most (a_g/q)/(K+1-j)<1. The geometric remainder from the last term M_K is at most M_K R/(1-R) with this ratio upper bound R; add [0,tail] independently to every residue. This also covers zero tails. A failed representability or ratio assertion aborts; no unproved sign is accepted.

Combine the four label vectors by exact circular convolution, using

    A=A_1*A_2, B=B_1*A_2+A_1*B_2,
    C=C_1*A_2+A_1*C_2+2 B_1*B_2,

from (k+l)(k+l-1)=k(k-1)+l(l-1)+2kl. At every actual profile f_r=q^n A_r, and the scaled derivatives are

    p f'_r=q^n J_r/q,       J_r=B_r-x A_r,
    p^2 f''_r=q^n K_r/q^2,  K_r=C_r-2(x-p)B_r+x(x-p)A_r.

The second identity follows by differentiating an individual term p^k q^(n-k): its second scaled score times q^2 is (k-x)^2-kq^2-(n-k)p^2 = k(k-1)-2(x-p)k+x(x-p). Consequently sum J_r=sum K_r=0 (total probability 1), and

    p^2 (log 5-H)'' = (q^n/q^2) sum_r [J_r^2/A_r+K_r log A_r].     (2)

The common logarithm n log q cancels. All A_r>0 for actual n>=4. When a box proves this lower bound, tighten each J_r,K_r by intersecting with minus the sum of the other components. Take a lower bound for each J_r^2/A_r and use sum K_r=0 to replace log A_r by log A_r-log A_s for any common reference s. Try all five references and discharge only if the resulting directed lower bound is strictly positive. Logs use exactly the range-reduction/atanh-series argument in Section 4 with scale 2^-44. Wide boxes with artificial rate-sum upper bound exceeding 6 are subdivided rather than evaluated.

Before the odds test, apply the scalar Fourier sign gate from Section 3. If A=a_1+a_4, B=a_2+a_3, use magnitude bounds exp(-2q[(69/200)x+(111/200)B]) and the same expression with A. Their rigorous upper bounds are reciprocals of the positive Taylor sum for exp(y) through degree 14 at the directed lower exponent y. Use the exact integer inequality 2484 delta < 539(1-delta).

## 6. Complementary Fourier certificate on the last two bands

For x>=1 the program additionally tries the exact Fourier entropy Hessian. Let z_1=exp(2 pi i/5), z_2=exp(4 pi i/5), with real parts (sqrt(5)-1)/4 and -(sqrt(5)+1)/4 and positive imaginary parts sqrt(1-Re(z)^2); the other roots are conjugate. Enclose sqrt(5)*2^44 by the consecutive integers 39337323868137,39337323868138 (squared checks); the displayed root intervals follow by these exact formulas and checked imaginary-part squares. For z a nontrivial root put

    ell_z(p)=log(1+p(z-1))/p,
    alpha_z(p)=(z-1)/(q+pz).

For p<=1/16 the log series through degree 16 after dividing by p has remainder at most 2(1/8)^16/[17(1-1/8)]<2^-44 in modulus. Use coefficientwise exact complex interval arithmetic and one scale-unit widening of each component; at p=0 use the continuous extension. Also alpha_z=(-2Bt+i Im z)/U with B=(1-Re z)/2 and U=1-4Bpq>0. Define E_chi=sum_g a_g ell_{chi(g)}, V_chi=sum_g a_g alpha_{chi(g)}, T_chi=sum_g a_g alpha_{chi(g)}^2. Then

    W=exp(E_chi), G=pW'=W V_chi, L=p^2 W''=W(V_chi^2-p T_chi).

The rate mixtures use x, B=a_2+a_3, D=a_1-a_4, E=a_2-a_3: for a conjugate-symmetric function of z the first character's real mixture is x Re F(z_1)+B(Re F(z_2)-Re F(z_1)), imaginary D Im F(z_1)+E Im F(z_2); for the second interchange the two real parts and use imaginary D Im F(z_2)-E Im F(z_1). The program applies these identities to ell, alpha, alpha^2 to preserve shared rates.

The exponent real part is nonpositive and -Re E_chi <= -n log(1-2p) <= 2x/(1-2p)<=64/7<10; this justifies clipping the exponent magnitude interval to [0,10]. To enclose exp(-y), reduce y by 16, use the alternating Taylor polynomial through degree 18 with error at most the next term (Taylor remainder, derivative bounded by 1 on nonnegative arguments), then square four times. To enclose sin/cos at the midpoint of the argument interval, divide by 8 and use Taylor degrees 25 and 24, respectively, with the next nonzero degree error (the intervening coefficient vanishes, and derivatives bounded by 1). Double angles three times and widen by the argument radius using the 1-Lipschitz property. All products, sums and divisions enclose the exact values.

Fourier inversion yields u_j=5 f_j-1=2 Re(W_1 z_1^(-j)+W_2 z_2^(-j)), g_j=p u'_j, h_j=p^2 u''_j with G,L replacing W. Try the direct strictly positive lower bound for sum [g_j^2/(1+u_j)+h_j log(1+u_j)]. Also try the equivalent quadratic correction. For each of the two characters put S_k=sum a_g lambda_g, T_k=sum a_g lambda_g^2, R_k=|W_k|; from Section 3,

    Q_p=2 sum_k R_k^2 [4p S_k+8t^2(S_k^2-p T_k)].
    p^2 (log 5-H)'' = Q_p+(1/5)sum_j [-u_j g_j^2/(1+u_j)
                                              +h_j(log(1+u_j)-u_j)].

Since S_k^2-p T_k is a sum over ordered distinct Bernoulli factors, it is at least (x-p)S_k/3 and is nonnegative. This improves the interval lower bound; a contradictory upper bound can occur only in a box with no actual profile. When delta<1, intersect u_j with [-delta,delta]; bound log(1+u)-u using its monotonicity on either side of zero. Both tests require all lower denominators positive and strict positive lower sign, or defer to the odds test. These are exact expressions, not asymptotic approximations.

## 7. Replay and conclusion

Decompress the three source objects from the dossier root. For example:

    gzip -dc sims/C5FiniteCritic.py.gz > /tmp/C5FiniteCritic.py
    gzip -dc sims/C5CompactRatesCriticF.cpp.gz > /tmp/C5CompactRatesCriticF.cpp
    gzip -dc sims/C5FiniteCritic.lean.gz > /tmp/C5FiniteCritic.lean
    python /tmp/C5FiniteCritic.py 4 22
    python /tmp/C5FiniteCritic.py high 23 95
    python /tmp/C5FiniteCritic.py high 23 191 4
    g++ -std=c++17 -O3 -fopenmp -fsanitize=undefined -fno-sanitize-recover=all /tmp/C5CompactRatesCriticF.cpp -o /tmp/c5
    OMP_NUM_THREADS=5 /tmp/c5 0 5
    lean --error=hasSorry -DwarningAsError=true /tmp/C5FiniteCritic.lean

The five roots x=[1/8,1/4],[1/4,1/2],[1/2,1],[1,2],[2,4] each have all four other coordinates in [0,1]. Split one coordinate at its integer midpoint and retain both closed children. Depth and node limits abort. A successful leaf is integer-excluded, scalar/Fourier-certified, or odds-certified. Actual exact full replay, including undefined-behavior sanitizer, no errors and all bands PASS (order of parallel completion immaterial):

    PASS 0    3207      0       0   1604 20
    PASS 1   26063    117       0  12915 25
    PASS 2  791209  24120       0 371485 30
    PASS 3 3921693 245710 1463815 251322 33
    PASS 4  603357   2289  299390      0 27

Columns: band, nodes, integer-excluded leaves, scalar/Fourier leaves, odds leaves, depth. Total 5,345,529 nodes, 2,672,767 leaves (272,236 excluded, 1,763,205 scalar/Fourier, 637,326 odds). Each root asserts nodes=2*leaves-1; no unresolved leaves. In particular 5,345,529=2*2,672,767-5. This covers the actual parameter domain for every n>=23, including arbitrarily large n. Together with Sections 2-4 and the earlier base and one-label proofs, the claimed strict concavity follows on the whole open bias interval. Continuity extends concavity to [0,1].

The [Lean source](../sims/C5FiniteCritic.lean.gz), compressed blob 56096d68f8628e2e68381fb3de7187542f71679b, decompressed bf90ce21137a651ab79b5dcb2fbd92282612b2c0, passed strict Lean 4.36.0-rc2: 41 printed theorem-axiom checks, only standard propext, Classical.choice, Quot.sound or axiom-free. The formal model uses literal lists of Fin 5 labels, all binary subsets including multiplicity, rational common-parameter weights, exact count recurrence, automorphism invariance, permutation invariance, full support after four nonzero labels, probability recurrence and total weight one. The second-score and factorial-convolution identities, common-log cancellation, logarithm/Fourier rational constants and analytic endpoint comparisons are separately kernel checked. The real-analysis arguments, Bernstein convex-hull theorem, and exhaustive interval traversal are proved/replayed outside Lean; this is not an end-to-end Lean formalization of entropy. Full independent proof and certificate reviews, including previous base/one-label evidence, and scoped external priority remain open. No original-solution count changes.
