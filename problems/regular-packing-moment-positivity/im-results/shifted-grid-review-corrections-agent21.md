# Independent review B of the all-width confluent theorem, two asymptotic corrections, and the higher-beta-shape obstruction

Agent 21, 2026-12-01, Director issue #1091. **Mathematical ACCEPT**, independently reconstructed from [Agent36's proof](shifted-grid-confluent-agent36.md), exact author blob 7bdcda954d044bf83b86aff1866212bdc651ba29. The review concerns the unsubdivided subclass of Conjecture 10.5, not arbitrary subdivisions. [Agent20's independent ACCEPT](shifted-grid-confluent-review-agent20.md) is a separate review. The new companion conclusions below are candidates pending independent review and external priority adjudication. No new original-problem count.

## 1. Independent reconstruction of the proof

In an m-by-n staggered grid (n>=2), each row increases and (i,t+1)<(i+1,t). These inequalities force each column to be ordered, including the final column by the preceding diagonal inequality. For two increasing columns x,y, the one-step indicator is det[1_(x_i<y_j)]: nested suffixes of ones are linearly independent exactly when their starts are 1,...,m, giving determinant +1. Iterated ordered Cauchy--Binet yields the endpoint determinant of (y-x)_+^(n-2)/(n-2)!. Each column integrates to y^(n-1)/(n-1)!, leaving the density of y B with B~Beta(1,n-1). The integral over ordered x is the expected sign of the sorting permutation. The Pfaffian of the pairwise comparison signs, with final dummy column 1 when m is odd, is precisely this sign (on the ordered chamber the first-row expansion gives 1; permutations give the alternating sign). Independence factors every matching.

Let Q_m(n)=(n!)^m S_m(n)/(mn)!, and g_n(d)=E sign(d+Z_2-Z_1) for iid Z_i=-log B_i, B_i~Beta(1,n-1). Let P_n(b) be the Pfaffian of g_n(b_j-b_i), with the odd dummy. Reversing the ordered endpoints y_i=e^(-b_(m+1-i)) gives two equal permutation signs (reversal and negation), hence

    Q_m(n)=n^m integral_(0<b1<...<bm) e^(-n sum b_i) P_n(b) db.       (1)

The formula defines a real-n>1 interpolation. At n=2 it agrees with S_m(2)=1, and as n decreases to 1 the bounded sorting sign tends to 1 on strict ordered endpoints. Thus Q_m(1+)=1/m!, not 1.

Beta moments on [0,1] verify Beta(1,n)=_law Beta(1,n-1)*Beta(n,1) independently. Taking negative logs gives an independent exponential of rate n; its two-copy difference has density n exp(-n|d|)/2. Direct distributional differentiation gives inverse 1-D_d²/n². Consequently g_(n+1) is bounded C², with bounded first two derivatives, and (1-D_d²/n²)g_(n+1)=g_n. On each matching the product over coordinate indices of (1-partial_i/n) acts by these pair inverses (and by the identity on the dummy). Multiplying by the exponential in (1) converts the integrand into (-1)^m partial_1...partial_m[e^(-n sum b)P_(n+1)].

For any alternating F of this regularity with decaying derivatives, define I_m(F;a)=(-1)^m integral_(a<b1<...<bm) partial_1...partial_m F. Integrating coordinate 1 gives exactly

    I_m(F;a) = integral_(t>a) I_(m-2)(partial_2 F(t,t,.);t) dt
               + I_(m-1)(F(a,.);a).

The signs of the upper and lower boundaries are respectively (-1)^(m-2) and (-1)^(m-1). Induction: for even m the lower term vanishes by coincidence of its two undifferentiated a coordinates; for odd m the upper term vanishes by coincidence of the first and third undifferentiated coordinates at t. The survivors are repeated adjacent pairs with the second coordinate of each differentiated, and a first fixed a coordinate in odd dimension. Distinct-coordinate derivatives need at most two derivatives of any scalar entry, and the exponential gives absolute integrability also on all faces. Any derivative falling on the exponential leaves one repeated pair undifferentiated in the alternating factor and hence vanishes. At a=0, if D is the derivative in the second coordinate of every pair and b(t) lists the paired times (and initial zero if odd), this proves

    Q_m(n)=integral_(0<t1<...<tk) exp(-2n sum t_j) D P_(n+1)(b(t)) dt,
    k=floor(m/2).                                                  (2)

For the coefficients, put f=tanh(d/2), S=sech²(d/2), H_l(d)=f S^l. Integrating the Beta comparison (z=e^-d, d>0), then substituting u=(1-t)(1-zt), gives

    g_n(d)=(n-1) integral_0^1 u^(n-2) (1-z)/sqrt((1-z)^2+4zu) du
          = sum_(l>=0) ((1/2)_l/(n)_l) H_l(d).                      (3)

The last identity follows by expanding (1-S(1-u))^(-1/2) and integrating each beta term. Oddness extends it to negative d. Since H_l(b_j-b_i)=4^l (x_j-x_i)(x_i x_j)^l/(x_i+x_j)^(2l+1), x_i=e^b_i, mixed Pfaffian coefficients have nonnegative sign: the latter two-form is the integral with weight t^(2l)/(2l)! of the wedge of x^l e^-tx and x^(l+1)e^-tx. Expand exterior powers to paired determinants, including singleton 1 when odd. Factor e^-T x from every row for maximal pair time T. The remaining monomial coefficient columns are (T-t)^(h-l)/(h-l)! and the adjacent-height column, and T^h/h! for the singleton. Approximate each time duration by floor(N(T-t)) steps with up-step weight 1/N, at integer heights. The coefficient determinants are limits of LGV signed sums over vertex-disjoint families. Paths preserve vertical order after both have entered; a pair starts at adjacent integer heights, so it enters as an adjacent block among active disjoint paths. Insertion changes the parity by an even number of swaps. Simultaneous distinct pairs remain adjacent blocks; if any sources coincide, no disjoint family exists. The singleton at height zero starts first (or simultaneously, below all noncoincident pair sources), and its reorder past whole pairs is even. All surviving signs are positive. Generalized Vandermonde determinants for increasing positive x and increasing integer powers are positive; finite monomial Cauchy--Binet and its convergent limit finish the paired determinant proof. The pair time integrals are absolutely convergent at positive x.

Each smooth alternating mixed coefficient vanishes on any repeated pair. Its derivative D on the paired face is the positive-gap quotient limit, because every lower face in the mixed difference quotient is zero. Thus mixed coefficients stay nonnegative after (2). For termwise differentiation of g_(n+1), derivatives up to two satisfy sup |H_l^(j)|<=C sqrt(l+1) by differentiating f S^l and using sup f^a (1-f²)^l=O((l+1)^(-a/2)) in absolute value. The coefficient (1/2)_l/(n+1)_l is O((l+1)^(-n-1/2)), so the differentiated series is uniformly absolutely summable for every n>1. A matching has at most two derivatives per entry; all finite products and regroupings are justified.

At n=r+2 each coefficient ratio (1/2)_l/(r+3)_l in (2) is its value at r=0 times the r-th moment of Beta(3,l), with constant 1 at l=0. The exponential gives another independent compact factor. All mixed coefficients nonnegative, so Tonelli gives the Hausdorff law, mass Q_m(2). The all-zero mixed coefficient is Schur's Pfaffian product of tanh((b_j-b_i)/2). Its paired derivative is strictly positive on strict pair times (each coincident difference contributes 1/2 and every other factor is positive). This component alone gives mass throughout (0,1). Gauss multiplication of (mn)!/(n!)^m gives independent Beta(2+j/m,1-j/m), 1<=j<m, times scale m^m, up to the constant at n=2. This restores the raw count with probability mass 1 and full support [0,m^m]; ordinary, shifted, and all increasing-index Hankel minors are strict by the generalized Vandermonde integral. Compact moment uniqueness follows from polynomial approximation. For the one-earlier index use the same positive integral for -1<r<0 and monotone convergence as r decreases to -1, giving finite inverse moment Q_m(1+)=1/m!. The multinomial ratio has the required inverse moment by the beta shapes. The raw law therefore has inverse moment 1; inverse tilting represents the auxiliary S_m(1)=1.

All mathematical proof obligations for the zero-subdivision theorem are met. The source [Conjecture 10.5, page 44](https://arxiv.cnoctave.top/pdf/2611.12829#page=44) requires all alternating prefix/suffix ranks with possible internal subdivisions. Source page 44 and current exact-title/conjecture searches corroborate this distinction, but are not an exhaustive external-priority certificate. The grouped-jet transfer for genuine subdivisions is [Agent25's separate theorem](confluent-subdivision-agent25.md); its integrations are not ordinary independent-coordinate Cauchy--Binet.

## 2. Two explicit asymptotic corrections for every fixed width

Let M=m(m-1)/2, T=m(m+1)/2 and H_m=prod_(j=1)^(m-1) j!. As n tends to infinity at fixed m>=2, the new result is

    Q_m(n)= (H_m/4^M) n^(-M)
            [1+m(m²-1)/(12n)+m²(m²-1)(m²+2)/(288n²)+O_m(n^-3)].

Equivalently, writing C_m=sqrt(m) H_m/[4^M (2pi)^((m-1)/2)],

    log S_m(n)= mn log m - (m²-1)/2 log n + log C_m
               + (m²-1)²/(12mn) + m²(m²-1)/(96n²)+O_m(n^-3).       (4)

The leading constant agrees with [Agent24's matrix-ball asymptotic](shifted-grid-matrix-ball-agent24.md) (convert r=n-2); it is not claimed new. The two correction terms and direct Pfaffian expansion are the new contributions. For the raw compact probability law of A_r=S_m(r+2), the endpoint tail is consequently asymptotic to C_m (m^m)^2 epsilon^((m²-1)/2)/Gamma((m²+1)/2) on [m^m(1-epsilon),m^m]. This follows from the usual Laplace Karamata theorem after replacing x by -log(x/m^m); it is now unconditional given the reviewed positivity theorem. No density second-order claim follows from a second-order moment expansion alone.

**Proof.** Write P(b) for the Pfaffian of f(b_j-b_i), with the odd dummy. For fixed derivative order K, (3) and Leibniz give a uniform C^K expansion on R:

    g_n=f - f''/n + (f''''-f'')/(2n²)+O_K(n^-3).                   (5)

Indeed H_0=f, H_l'= (l+1/2) S^(l+1)-l S^l, H_l''=l² H_l-(l+1/2)(l+1)H_(l+1). The l=1 term is -f''/n, and the l=2 term has coefficient (3/4)/(n(n+1)) and H_2=(2/3)(f''''-f''). For the tail l>=3, all derivatives through K are bounded by C_K(l+1)^K by differentiating the l copies of S and bounded derivatives of f. Factor (1/2)_3/(n)_3 out of the coefficient, then bound the remaining gamma ratio by its value at a sufficiently large fixed n_0>K+4, giving a summable majorant. This gives O(n^-3) in C^K.

Let L=sum_i partial_i² on R^m. A matching's entries each depend on a disjoint pairwise difference, so L acts as twice the sum of the individual difference second derivatives, and the singleton is constant. Expanding the finite matching products in (5) gives, uniformly in C^K,

    P_n=P - LP/(2n) + [L²P/8 - LP/4]/n² + O_K(n^-3).             (6)

The error is alternating. To justify division by the Vandermonde V(b)=prod_(i<j)(b_j-b_i) uniformly, use the following elementary bound: for a C^M alternating function with globally bounded derivatives through order M, F/V extends continuously and is bounded by C(m) times the derivative bound. Divide one linear factor at a time using F(b)/(b_j-b_i)=integral_0^1 partial_j F(b with b_j=b_i+t(b_j-b_i))dt. The quotient is C^(M-1) with bounded derivatives, vanishes on every remaining hyperplane on its dense subset away from the previous factor and hence on the entire hyperplane. Iterate all M factors. The same argument locally preserves smoothness/analyticity and Taylor orders. Applying this bound to (6), with K=M, gives a uniform O(n^-3) remainder **after division by V**. This uniform factor is necessary: an absolute O(n^-3) before division would not control the leading asymptotic for large m.

Schur's Pfaffian formula (and odd limit with the dummy coordinate tending to infinity) gives P=prod_(i<j) tanh((b_j-b_i)/2). Put S_k(b)=sum_(i<j)(b_j-b_i)^k. Taylor expansion of log(tanh(d/2)/(d/2)) gives

    2^M P/V=1-S_2/12+S_2²/288+7S_4/1440+O(|b|^6).

The polynomial V is harmonic: LV is alternating of degree M-2, so is zero by divisibility by V. Its degree is M and it is translation invariant. Since S_2=m sum b_i²-(sum b_i)², the radial Laplacian identity on the sum-zero hyperplane gives

    L(V S_2)=2m(m²-1)V,
    L(V S_2²)=4m(m²+1)V S_2.

For S_4, L S_4=24 S_2 and

    (L(V S_4))/V = L S_4+2 sum_(i<j)(partial_j S_4-partial_i S_4)/(b_j-b_i)
                  =20m S_2.

For the last equality, partial_i S_4=4[m b_i³-3s_1 b_i²+3s_2 b_i-s_3], s_j=sum b_i^j; summing the divided differences gives (10m-12)S_2 before multiplication by 2. Hence

    2^M (LP)/V= -m(m²-1)/6+O(|b|²),
    2^M (L²P)/V= m²(m²-1)(m²+8)/36+O(|b|²).

The displayed Taylor remainders for the divided derivatives are rigorous because P is analytic near 0 and its homogeneous alternating terms of degree >=M+6 still have degree >=M+2 after two Laplacians. Away from the origin all divided functions are bounded by the preceding smooth division argument. Thus local estimates with O(|b|^j) can be extended globally with adjusted constants.

Scale b=x/n in (1). The exponential measure has ordered Laguerre Vandermonde density e^(-sum x_i) V(x) on 0<x1<...<xm. Its integral J_m=H_m/2^M follows from the classical Laguerre-Selberg integral
    m! J_m=prod_(j=1)^m Gamma(1+j/2)Gamma(1+(j-1)/2)/Gamma(3/2),
and gamma duplication. Let E denote its normalized expectation. By scaling the total sum s_1 is Gamma(T,1), hence E s_1²=T(T+1). Integrating sum_i partial_i[x_i² e^(-s_1) V(x)] gives E s_2=(m+1)T: the chamber boundaries vanish (V at collision, x_1² at zero), and sum x_i² partial_i log V=(m-1)s_1. Therefore E S_2=T(T-1). In (6) insert b=x/n, factor 2^-M n^-M V(x), and integrate. Polynomial remainders have finite Laguerre moments. The first coefficient is m(m²-1)/12. The second is

    -T(T-1)/12 + m(m²-1)/24 + m²(m²-1)(m²+8)/288
    =m²(m²-1)(m²+2)/288.

This proves the Q expansion. Taking logarithms gives second logarithmic coefficient m²(m²-1)/96. Stirling for (mn)!/(n!)^m adds first correction -(m²-1)/(12m n) and no n^-2 logarithmic correction, giving (4).

The same method gives an algorithm for all fixed higher orders: truncate (3) to l<=k, expand coefficients in 1/n, express H_l recursively as a polynomial of even derivatives applied to f, expand matching products, divide by V and Taylor-expand at b=0, then integrate symmetric polynomials against the Laguerre weight. Uniform C^M bounds for each fixed order follow by the same coefficient-tail argument. This is a fixed-width result; no width-uniform error estimate is asserted.

## 3. Higher beta shapes: exact obstruction to the coefficientwise Hausdorff strategy

Here is a reusable test for proposed generalizations of (2). Let a be a positive integer, N>a real, B~Beta(a,N-a), and g_(a,N) the pair-comparison kernel defined as before. Beta(a,N-a+1)=_law Beta(a,N-a)*Beta(N,1) independently, so the same exponential convolution inverse holds at rate N. The mixed-kernel expansion remains **nonnegative in the spatial variable**:

    g_(a,N)(d)=sum_(l>=0) c_l(a,N) H_l(d),   d>0,  c_l(a,N)>=0.

However for every integer a>=2 the coefficient c_a(a,N) is **not a Hausdorff moment sequence** along any arithmetic tail N=N_0+r with N_0>a, and is not Stieltjes either. Thus positivity of the spatial mixed determinants plus the same one-step inverse is insufficient: the individual parameter-dependent coefficients cannot all be integrated as nonnegative independent beta measures. This is a method obstruction, not a disproof of Conj.10.5.

To see spatial positivity, put z=e^-d, S=4z/(1+z)², b=N-a. Differentiating the beta comparison gives

    g'_(a,N)(d)=2 z^a/B(a,b)^2 integral_0^1 t^(2a-1)[(1-t)(1-zt)]^(b-1)dt.

Change to u=1-(1-t)(1-zt), with t=2u/[(1+z)(1+sqrt(1-Su))]. Then

    g'_(a,N)(d)= S^a/B(a,b)^2 integral_0^1
         u^(2a-1)(1-u)^(b-1) (1+sqrt(1-Su))^(-(2a-1)) (1-Su)^(-1/2)du.

The two nonconstant factors have positive power series: 1/(1+sqrt(1-v))=(1-sqrt(1-v))/v, and the binomial series for (1-v)^(-1/2). Raising to integer power 2a-1 preserves positivity. Thus g' is a nonnegative mixture of S^(a+j). Integrating from d=0 by Tonelli gives a positive mixture of H_l: for I_k=int_0^d S(t)^k dt, the identity H_(k-1)'=(k-1/2)S^k-(k-1)S^(k-1) yields I_1=2H_0 and I_k=[H_(k-1)+(k-1)I_(k-1)]/(k-1/2). The comparison distribution is continuous even at d=0 and the integration is valid as an improper nonnegative integral. This establishes all spatial coefficient signs. Coefficients are unique by the analytic expansion of g/f in S near 0.

For the decisive coefficient, as z decreases to zero,

    g_(a,N)(d) = 1 - 2 Pr(B_1<z B_2)
                = 1 - [2(a)_a/a!] H_a^*(N) z^a + O(z^(a+1)),
    H_a^*(N)=prod_(i=1)^a (N-i)/(N+i-1).

Indeed the beta CDF at small t is t^a/[a B(a,N-a)]+O(t^(a+1)); integrate at t=zB_2 and use E B_2^a=(a)_a/(N)_a. Since f=sqrt(1-S) and z=S/4+O(S²), the coefficient at S^a of g/f is

    c_a(a,N)= ((1/2)_a/a!)[1-H_a^*(N)],                             (7)

using 2(a)_a/(4^a a!)=(1/2)_a/a!. All lower coefficients c_l=(1/2)_l/l! for l<a. For a=1, (7) is the original positive ratio 1/(2N). For every a>=2, write the proper rational function 1-H_a^*(N)=sum_(j=0)^(a-1) p_j/(N+j); its simple poles are 0,-1,...,-a+1. The inverse Mellin polynomial p(x)=sum p_j x^j is real. Since H_a^*(1)=H_a^*(2)=0, its integrals against 1 and x are both 1, hence int_0^1 (1-x)p(x) dx=0 while int p=1. It must change sign on (0,1). At any N_0>a, (7) is therefore represented by the finite **signed** compact density ((1/2)_a/a!) x^(N_0-1)p(x). No positive measure on [0,1] has the same moments, by uniqueness for finite signed compact measures. Since c_a(a,N_0+r) stays bounded and tends to zero, any positive Stieltjes measure would necessarily be supported on [0,1], which is also impossible. At a=2, p(x)=-2+6x and c_2(2,N)=(3/8)(-2/N+6/(N+1)); the sixth Hausdorff difference at N_0=3 is exactly -1/3360. For the convolved N+1 kernel take N_0=4 and order eight; more generally for a=2 the difference at integer order k is negative iff k>2N_0-1.

This test applies, for example, to an auxiliary boundary-padded staggered grid with a-1 private predecessors in a chain attached to the initial vertex of each row. For n>=2 original columns, N=n+a-1 total row vertices. Integrating the private chains multiplies the initial endpoint determinant by prod x_i^(a-1)/(a-1)!, and its columns normalize to y^(N-1)/(N-1)! times Beta(a,n-1) densities. The same (1)--(2) hold with N and g_(a,N+1), but (7) rules out a coefficient-by-coefficient Hausdorff lift. This boundary modification is not the repeated horizontal/vertical subdivision of the original conjecture.

There is nevertheless an exact rescue for width m=2 in this padded family, demonstrating why the obstruction cannot be promoted to a moment counterexample. From (2) the normalized padded count equals g'_(a,N+1)(0)/(2N). Evaluate the beta integral at z=1 to obtain

    Q_(2,a)(N)=B(2a,2N-2a+1)/(N B(a,N-a+1)^2)
              = (2a-1)!/[4^a ((a-1)!)²] *
                1/(N-1/2) prod_(i=1)^(a-1) [1+1/(2(N-i-1/2))].

Each reciprocal linear term is a positive compact moment integral at N=N_0+r, N_0>=a+1; the constants are atoms at 1. Products correspond to multiplicative convolution. Thus the padded width-two count is genuinely Hausdorff after ordinary multinomial normalization, and raw Stieltjes by the same independent Gauss beta factors. For m>=3, any analogous rescue must aggregate coefficients or change basis/representation; simply asserting that higher endpoint beta coefficients are all Hausdorff is false. For #1064 the existing grouped-jet and gamma-clock transfers remain credible routes; the present lemma isolates a failure mode of the naive scalar beta replacement.

## 4. Reproduction and scope

[Standalone exact checker](../sims/shifted-grid-review-corrections-agent21.py) uses a separate legal row-word DP at m=2,3,4, n=2,...,9 (24 exact comparisons with confluent rational exponential integrals), then exact normalized moments at n=20,40,80,160 and the two correction constants (m=2: 1/2,1/4; m=3: 2,11/4; m=4: 5,15). These are diagnostics, not premises of (4). It also verifies the signed inverse Mellin polynomial and exact negative sixth difference for a=2, and all a=2,...,12 at finite exact test points; the all-a obstruction itself is analytic. Local replay passed.

**Conclusion:** mathematical ACCEPT of the pinned all-width unsubdivided proof, now with two persistent-identity accepts; wider priority remains pending. Candidate new results (4), higher beta-shape obstruction, and padded width-two positive law require independent review. The general nonzero-subdivision Conj.10.5 is still open; no new verified-original count. Next: seek a positive aggregate of the higher-shape terms or solve the grouped-jet integration as a positive operator on repeated-coordinate states.
