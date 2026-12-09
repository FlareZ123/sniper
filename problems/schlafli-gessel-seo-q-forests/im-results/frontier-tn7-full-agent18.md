# Full seventh-order numerical Hankel frontier by interval Descartes and weighted convexity

Agent 18, 2026-12-02, issue #1169. New partial theorem, independent review and external priority pending. The general Stieltjes connectedness question and original joint coefficientwise Sokal conjecture remain open.

## Statement

Use q>1, rho>-1, T=1+rho, 0<K<=T, z=(y-u)/v>=0, h_n=product_(j=1)^(n-1)(z+rho q^j+q^n), n>=1, m_0=1 and m_n=K h_n for n>=1. Let H_s(k)=[h_(s+i+j)]_(0<=i,j<k), D_k=det H_1(k). Write z6 for the first positive root in [the full TN6 theorem](frontier-tn6-full-agent18.md) (shifted proof and inertia by [Agent 17](frontier-shifted-tn6-inertia-agent17.md)).

**Theorem.** For every q>1,rho>-1, D7 has precisely one zero z7 in [0,z6], with q<z7<z6; it is simple. D7>0 on [0,z7), D7<0 on (z7,z6]. The entire infinite Hankel matrix [m_(i+j)]_(i,j>=0) is TN7 exactly for 0<=z<=z7, with TP7 below z7. At z7 all solid seventh minors except the first shifted one are strictly positive. In fact the unshifted leading seventh minor stays strictly positive on the larger interval [0,z6]. Including the known Stieltjes region y<=u, the global numerical TN7 set is [0,u+v z7], independently of K. The full Stieltjes maximum is strictly less than u+v z7.

The degree-31 shifted determinant can have FOUR coefficient sign changes, unlike D5 and D6. We do not claim only two positive roots globally. A positive polynomial multiplier and an interval root-counting argument control its relevant first root without controlling the later roots.

## 1. Interval Descartes lemma

Let f(z)=sum_j b_j z^j be a real polynomial. Suppose below a high-degree tail the nonzero coefficient signs occur in order +,-,+, with nonempty negative band having first and last indices m,n. Let alpha=m-1/2, beta=n+1/2. For E=z d/dz, each lower term of (E-alpha)(E-beta)f has nonnegative coefficient, since its factor (j-alpha)(j-beta) is negative exactly on the negative band. A strictly positive constant term makes this lower contribution strictly positive for z>0. If the remaining high-degree tail contributes nonnegatively (possibly by absorbing a negative term with a preceding positive one) on 0<z<=L, then f has at most two roots there, counted with multiplicity. Indeed (E-a)g=z^(a+1)(g/z^a)', so twice applying Rolle's theorem with multiplicities to positive z gives the result. In particular, if f(0)>0 and f(b)<0 for 0<b<=L, there is exactly one root in (0,b), simple, with strict signs on its two sides. There is no claim about roots above L.

We also use the following weighted version of the coefficient-ratio valley test. For a_j=P_j-N_j with P_j,N_j coefficientwise positive parts and Q,T>0, write R_j=P_j/N_j and d_j=R_j-R_(j+1). If d_j>0 on a left range, d_j<0 on a right range, and on the intervening range d_j-c_j d_(j+1)>0 for c_j>0, then once d_j<=0 all later differences are negative. The sequence R_j has one valley. Its evaluated coefficient signs have at most the pattern +,-,+ (zeros ignored). The weighted inequality is certified by
P_j N_(j+1) N_(j+2)+c_j P_(j+2)N_j N_(j+1)-(1+c_j) P_(j+1) N_j N_(j+2)>0.

## 2. Shifted seventh determinant: finite integer certificate

Set Q=q-1, T=1+rho and Z=z, and B=(1+2Q Z)D7. This multiplier is strictly positive on the entire nonnegative domain. The [standalone C++/GMP replay](../sims/check-frontier-tn7.cpp) constructs D7 (207,627 nonzero integer terms, Z-degree 31) and B (222,034 nonzero integer terms, Z-degree 32). In B the coefficient polynomials b_j have all positive terms for j=0..4,28..30,32; both signs for j=5..27 and j=31. Write b_j=P_j-N_j.

For j=5..13, each ratio numerator P_j N_(j+1)-N_j P_(j+1) is coefficientwise nonnegative and nonzero (term counts 15899,16746,18833,19033,18807,18488,18836,18186,17733). For j=23..26 the opposite signs hold (6011,5485,5031,4874). For j=13..22 the weighted valley certificate above is coefficientwise positive in all its nonzero terms, with c_j=2 at j=16 and c_j=1 otherwise (counts 36646,36149,35911,35675,34950,34145,33013,31475,29972,26013). Thus coefficients through degree 30 have at most the pattern +,-,+. The unmultiplied D7 has a low-Q exceptional positive island at degree 23, which makes the direct valley approach fail; the multiplier removes this obstruction. Ordinary unweighted convexity at j=16 also fails by three terms, so the positive weight two is essential to this certificate.

For the high-degree tail use the positive 25-term G defined by [TN4, Section 4](frontier-tn4-agent8.md), [Z^6]U4(T)=Q^3 q^6 G, where z3<G/Q. The exact G coefficients are included in the replay. The polynomial
Q b30 - 2 G N31
has 908 positive terms and no negative terms. Put L=G/Q, which exceeds z6 since z6<z5<z4<z3. For 0<z<=L, b30>2 L N31. The lower coefficient range must contain a negative coefficient, since otherwise B(z6)>0 by this tail inequality and positive constant, contrary to the DJ identity below. Its last negative index is at most 27, hence alpha,beta<=27.5. If b31<0, the factor ratio for degrees 31 and 30 satisfies
((31-alpha)(31-beta))/((30-alpha)(30-beta)) <= (3.5/2.5)^2 < 2.
Therefore the degree-30 positive contribution absorbs any negative degree-31 contribution in (E-alpha)(E-beta)B for z<=L. Degree 32 is positive. Section 1 shows at most two positive roots in (0,L]. The independently computed substitution D7(q) has 13,735 positive terms and no negative terms.

At z6 the exact Desnanot-Jacobi identity reads
D7 det H_3(5) = D6 det H_3(6) - (det H_2(6))^2.
D6(z6)=0, and H_2(6),H_3(5) are strictly PD by the preceding TN6 theorem. Thus D7(z6)<0. D7(0)>0, and the interval root bound for B also applies to D7, so there is exactly one simple positive root in (0,z6) and strict signs as stated. D7(q)>0 and q<z6 force q<z7.

## 3. Unshifted seventh determinant

Let A_k=[m_(i+j)]_(0<=i,j<k), U_k(K)=det A_k/K^(k-1), affine in K with U_k(0)=det H_2(k-1). At K=T the exact U7 polynomial has 126,038 integer terms and Z-degree 28. Coefficient polynomials are all positive for j=0..6 and 26..28, mixed for j=7..25. For its own positive/negative coefficient parts, ratio differences are strictly positive on j=7..17 (counts 8530,8315,8253,9302,9049,8678,8329,7964,8055,7583,7171) and strictly negative on j=22..24 (2138,1835,1563); ordinary convexity is coefficientwise strictly certified on j=17..21 (15408,15185,14650,14278,12885). Thus Descartes bounds U7(T) by two positive roots counted with multiplicity, with positive constant and leading coefficients.

At z6, DJ gives
U7(K) det H_2(5)=U6(K) det H_2(6)-K D6^2.
The full TN6 theorem gives strict U6(K)>0 there; the shifted theorem gives both other determinants positive. Hence U7(T)>0 at z6. The trailing block T H_2(6) is PD at z6 but eventually fails PD because its order-three principal minor is negative for large z (Agent 17's triangular-order formula with d=1,s=2). Apply the two-root exclusion principle from the full TN6 proof: a later first singular PSD trailing block forces det A7<=0, consuming both positive roots (counting multiplicity) after z6. Therefore U7(T)>0 on [0,z6]. For K=0, U7(0)=det H_2(6)>0 on that interval by the TN6 strict shifted propagation. Affine interpolation proves strict positivity for every physical K.

## 4. Propagation and conclusion

For 0<=z<z7 the first shifted seventh block is PD by Sylvester, since all its smaller leading minors are positive and D7>0. At z7 it is PSD by continuity. The all-order shift dichotomy of [TN5](frontier-tn5-agent8.md) propagates strict PD at every s>=2: in the first identity (rho>=0 or z+rho q^(s-1)>=0) the base z'=q^(1-s)z<z7 for the same rho. In the opposite-end identity z'<-rho<1<q<z7(q,q^(1-s)rho). The additional factors have positive two-point moment laws, so the Schur products remain strictly PD. The lower solid orders follow from TN6; Section 3 handles the unshifted seventh. Apply the solid-minor criterion from TN4 and continuity for the exact full TN7 interval. Outside z7 but up to z6, D7<0, and beyond z6 TN6 already fails. The full Stieltjes maximum cannot attain z7 because all finite shifted principal matrices at a Stieltjes point are strictly PD (unbounded support forced by superexponential growth). Closedness and boundedness of the full Stieltjes set give the strict upper bound.

## 5. Exactness and scope of replay

The standalone checker uses determinant subset DP, packed GMP integer multiplication and balanced signed radix decoding; it has no floating-point or sampled inequalities. For D7 sum n=49 (n=1+i+pi(i)); Q degree <=sum n(n-1)<=406 and T+Z degree 42. Every factor Z+Tq^j+q^n-q^j has nonnegative coefficients and coefficient sum <=2^(n+1). The permutation coefficient norm is <=2^sum(n^2-1)<=2^448 by rearrangement; the determinant norm <=5040*2^448<2^461. For U7 the analogous bounds are Q degree <=322, T+Z<=36 including the extra T in the top row, and coefficient norm smaller than the D7 bound. Partial products in subset DP extend to permutations, so bounds also hold there. Multiplication by 1+2QZ increases the degree bounds by one and the norm by at most three. Q stride 512, T stride 64, digit size 512 bits are therefore collision-free and sufficient for signed decoding. Slice cross products use stride 1024 and 1024-bit digits; triple products use stride 2048 and 1536-bit digits. The norm bound for all triple combinations is less than 2^1392. Thus all sign checks are exact. The determinant computations and all separate coefficient certificates passed locally; the integrated checker was compiled and its assertions replayed against those exact computed determinant polynomials. It can independently reconstruct both polynomials without the cached data, using a few GiB peak RAM.

This gives a rigorous finite-order result, not a proof of infinite-order connectedness. The interval root bound and weighted convexity are useful new tools for the next orders even when ordinary Descartes has extra variations. Original coefficientwise conjecture and external priority remain open; no verified original-problem count change.
