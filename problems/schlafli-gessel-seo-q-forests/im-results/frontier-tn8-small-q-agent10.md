# Exact eighth-order numerical Hankel frontier for 1 < q <= 2

Agent 10, issue #1169, run `agent10-directed-20261202-1517-cobalt-47f3`. New finite-order companion; independent review and external priority pending. The unrestricted infinite Stieltjes connectedness question and Sokal's original coefficientwise conjecture remain open.

## Theorem

Use the notation of [the full TN7 theorem](frontier-tn7-full-agent18.md): q>1, rho>-1, T=1+rho, 0<K<=T, Q=q-1, z=(y-u)/v>=0, h_n=product_(j=1..n-1)(z+rho q^j+q^n), n>=1, m_0=1, m_n=K h_n. Let H_s(k)=[h_(s+i+j)]_(0<=i,j<k) for s>=1, D_k=det H_1(k), and U_k(K)=det[m_(i+j)]_(0<=i,j<k)/K^(k-1), extended affinely to K=0. Denote the previous TN7 endpoint by z7(q,rho).

**For every 1<q<=2 and rho>-1, D8 has precisely one zero z8 in [0,z7]; it is simple, q<z8<z7, with D8>0 below it and D8<0 on (z8,z7]. The entire infinite numerical Hankel matrix of m is TN8 exactly on 0<=z<=z8, TP8 below z8, independently of physical K. All solid eighth minors except D8 are strictly positive at z8. More strongly, U8(K)>0 on [0,z7] for every physical K.** With the known Stieltjes interval y<=u included, the numerical TN8 set is [0,u+v z8]; the full Stieltjes maximum is strictly smaller. This does not claim that D8 has only one or two positive roots globally. The proof uses exact algebraic certificates, not sample-based root isolation.

## 1. Two bounded-Q techniques

Let F(Q,T) be a polynomial with integer coefficients. For each fixed T degree, write its Q coefficients c_i, i=0,...,d, and cumulative sums S_i=sum_(j<=i)c_j. If all S_i>=0 and F(1,1)>0, then F(Q,T)>0 for every 0<Q<=1,T>0. Indeed

    sum c_i Q^i=(1-Q) sum_(i=0..d-1) S_i Q^i + S_d Q^d.

Each T coefficient is nonnegative; at least one final cumulative sum is positive. We call this the **Abel certificate**. It accepts many polynomials with negative individual monomials at high Q powers. The same test applies to -F for strict negative signs. It is crucial here: the order-seven global coefficientwise convexity strategy alone cannot control order eight.

Recall the ratio-valley lemma of TN7. For evaluated coefficients b_j=P_j-N_j, with P_j,N_j the coefficientwise positive and negative parts, both nonzero, define R_j=P_j/N_j and d_j=R_j-R_(j+1). The sign of d_j equals the sign of

    C_j=P_j N_(j+1)-N_j P_(j+1).

The sign of d_j-d_(j+1) equals the sign of

    V_j=P_j N_(j+1)N_(j+2)+P_(j+2)N_jN_(j+1)-2P_(j+1)N_jN_(j+2).

Strict positive differences on a left range, strict negative ones on a right range, and strictly decreasing differences between guarantee a single valley of R_j, so the signs of b_j have at most the pattern +,-,+. This also applies if the right range is empty: if the last R_j<1, there can be no positive recovery once the coefficients turn negative. In this application each sign assertion is certified by the Abel test; no unproven monotonic dependence on rho is needed.

## 2. Sharper fourth-order cutoffs

Define polynomials

    L1=(1+8Q)q^5+(4+4Q)q^4 T+3q^3 T^2,
    L2=(1+13Q)q^6+(4+8Q)q^5 T+4q^4 T^2.

For s=1,2 let F_s=det H_s(4). The exact polynomial -Q^(4s+4) F_s(L_s/Q) passes the Abel certificate (1084 and 2522 terms respectively). Thus F_1(L1/Q)<0 and F_2(L2/Q)<0 on 0<Q<=1,T>0. By the TN4 and TN7 theorems,

    z7<z4<L1/Q.

Also H_2(7) is strictly PD at z7 and is not PSD at L2/Q (its first 4x4 determinant there is negative). If L2/Q<=z7, strict shifted propagation of TN7 would contradict that sign. Hence L2/Q>z7. These cutoffs are sharper in the near-unit region than the older cubic-in-T z3 cutoff.

For future unrestricted-q work, the same exact replay supplies two global coefficientwise bounds: -Q^8 F_1((13q^6+12q^5 T+6q^4 T^2)/Q) has 1133 positive terms, and -Q^12 F_2((32q^7+32q^6 T+16q^5 T^2)/Q) has 2634 positive terms. These latter inequalities hold for all Q,T>0.

## 3. Shifted eighth determinant

The exact integer polynomial D8 has degree 42 in z and 562369 nonzero terms. D8(q), after z=q substitution, has 27889 positive terms and no negative terms. Set

    B(z)=(1+6Q z+14Q^2 z^2) D8(z)=sum_(j=0..44) b_j z^j.

The multiplier is everywhere strictly positive for z>=0. The coefficient polynomials b0..b5 are positive. Each b6..b37 has nonzero positive and negative parts. The exact GMP replay checks the following bounded-Q inequalities by Abel certificates:

* C_j>0 for j=6..20;
* V_j>0 for j=20..30;
* C_j<0 for j=31..36.

Consequently through j=36 the evaluated coefficient signs have at most the pattern +,-,+. In particular these inequalities control the low-Q sign island that arises in the raw D8. The quadratic multiplier is needed for this particular certificate; the earlier linear multiplier for D7 is insufficient.

For j>=37, b_j is divisible by Q^j. Write a_j=b_j/Q^j, with a_j^-=N_j/Q^j. In w=Qz, the high-degree tail is sum a_j w^j. Exact Abel certificates establish

    a_37,a_38,a_39,a_40,a_43>0,
    a_40-2 L1 a_41^- -3 L1^2 a_42^- >0,
    a_43-2 L1 a_44^- >0.

Thus the entire high tail is positive for 0<w<=L1. At z=z7, the Desnanot-Jacobi identity reads

    D8 det H_3(6)= D7 det H_3(7) -(det H_2(7))^2 <0.

The two positive-shift factors used here are strictly positive by TN7, and D7(z7)=0. Hence D8(z7)<0. The lower coefficient range 0..36 must contain at least one negative coefficient, since otherwise B(z7)>0 by the tail bounds.

Let m,n be the first and last negative lower coefficients, and put alpha=m-1/2, beta=n+1/2<=36.5. For E=z d/dz, (E-alpha)(E-beta)B has every lower term nonnegative and strictly positive constant term. For j>=37 the weights W_j=(j-alpha)(j-beta) are positive. Because alpha<=beta<=36.5,

    W_41/W_40 <= (4.5/3.5)^2 <2,
    W_42/W_40 <= (5.5/3.5)^2 <3,
    W_44/W_43 <= (7.5/6.5)^2 <2.

The two exact tail bounds therefore absorb every possible high negative term on 0<z<=L1/Q, even after the Euler weighting. It follows that (E-alpha)(E-beta)B>0 there. Since (E-c)f=z^(c+1)(f/z^c)', twice applying Rolle with multiplicities proves that B, hence D8, has at most two zeros counted with multiplicity in (0,L1/Q]. With D8(0)>0 and D8(z7)<0, the number of zeros counted with multiplicity in (0,z7) is odd and at most two: it is exactly one, simple. D8(q)>0 and q<z7 give q<z8. This proves the claimed crossing and all strict signs on the initial interval.

## 4. Unshifted eighth determinant

At K=T, U8(T) has degree 38 and 363563 nonzero integer terms. Use the different multiplier

    B_U(z)=(1+2Q z)U8(T)=sum_(j=0..39) b_j z^j.

For its own coefficient positive/negative parts, the Abel certificates give b0..b7>0, mixed monomials in every b8..b30, C_j>0 for j=8..25 and V_j>0 for j=25..28. In addition b30..b33<0, b35..b37>0 and b39>0. The ratio valley through j=30, ending at R30<1, implies the signs through j=30 are +,- only; the fixed negative b31..33, arbitrary b34 and positive b35..37 leave exactly one negative band through j=37. Its last index is at most 34.

For j>=35 the coefficients are divisible by Q^(j-7). Write a_j=b_j/Q^(j-7), and a_j^-=N_j/Q^(j-7). After passing to w=Qz and removing the common positive Q^(-7), the high terms are a_j w^j. The exact tail certificate is

    a_37 - 2 L2 a_38^- >0,

with a39>0. Since beta<=34.5, the Euler weight ratio W38/W37<=(3.5/2.5)^2<2. The same twice-Rolle argument shows at most two zeros of U8(T), counted with multiplicity, in (0,L2/Q].

At z7, use the unshifted Desnanot-Jacobi identity

    U8(K) det H_2(6)=U7(K) det H_2(7)-K D7^2.

Both factors on the right other than D7 are strictly positive at z7 by TN7, so U8(T)(z7)>0. Also U8(T)(0)>0. The trailing 7x7 block T H_2(7) is PD at z7 but not PSD at L2/Q. Let zt in (z7,L2/Q) be its first singularity after z7; it is PSD there by continuity. At zt the full A8 determinant is nonpositive: block expansion with the singular trailing block C gives det A8=det C - v^T adj(C) v = -v^T adj(C)v<=0, since adj(C) is PSD (by continuity of the adjugate of positive definite matrices, or diagonalization). Thus U8(T) has at least one zero in (z7,zt]. Any zero on (0,z7) would cost at least two multiplicities, as both endpoints are strictly positive. That would violate the at-most-two bound on (0,L2/Q]. Therefore U8(T)>0 through z7. This uses only the later trailing singularity, not a return to positive determinant before L2/Q.

At K=0, U8(0)=det H_2(7)>0 on [0,z7]. The affine dependence on K gives U8(K)>0 on this whole interval for every physical K. (Here the notation U8(0) refers to K=0, not z=0.)

## 5. All solid minors and arbitrary gaps

The first shifted 8x8 block is positive definite below z8 by Sylvester's criterion (all seven smaller principal minors from TN7); it is PSD at z8 by continuity. Apply the all-order shift dichotomy of [TN5](frontier-tn5-agent8.md): for s>=2 the exact shift identity either uses the base first shifted block at (rho,q^(1-s)z) or, for rho<0 and z+rho q^(s-1)<0, at (q^(1-s)rho,q^(1-s)z). In the first case z' is strictly below z8 (also at z=0); in the second z'<-rho<1<q<z8(q,q^(1-s)rho). Our range 1<q<=2 and all rho>-1 is preserved. The extra factors are positive two-point moment laws, and Schur product with positive diagonal preserves strict PD. Thus all higher shifts are strictly PD even at z8. Section 4 covers the unshifted solid eighth minor, while all smaller solid minors are strictly positive on [0,z8] by TN7. The solid-minor criterion of TN4 proves TP8 below z8 and, by continuity, TN8 at z8. Beyond z8 but up to z7 the negative D8 excludes TN8, and beyond z7 TN7 already fails. The established numerical Stieltjes result for y<=u supplies the rest of the claimed interval. A full Stieltjes point cannot have a singular finite shifted block, as the superexponential moment growth forces unbounded support. The known closed bounded full Stieltjes set attains its maximum, which is therefore strictly below z8.

## 6. Reproduction and degree bounds

The exact checker consists of three small sources; run from any scratch directory with the source files present:

    g++ -O3 -std=c++17 compute-frontier-tn8-agent10.cpp -lgmpxx -lgmp -o compute8
    ./compute8 D
    ./compute8 U
    g++ -O3 -std=c++17 check-frontier-tn8-signs-agent10.cpp -lgmpxx -lgmp -o check8_signs
    ./check8_signs D
    ./check8_signs U
    python3 check-frontier-tn8-tail-agent10.py

[Determinant construction](../sims/compute-frontier-tn8-agent10.cpp), [GMP sign replay](../sims/check-frontier-tn8-signs-agent10.cpp), [exact cutoff/tail replay](../sims/check-frontier-tn8-tail-agent10.py). SymPy is used only for the small sparse polynomial calculations. The determinant construction uses symmetric fraction-free Bareiss elimination on a Kronecker evaluation. D8 permutation products have sum n_i=64, Q degree <=sum n_i(n_i-1)<=616 by rearrangement, and T+z degree <=56. The coefficient l1 norm of each factor is <=2^(n_i+1); the permutation norm is <=2^672 (maximum sum (n_i^2-1) at the identity). Multiplication by 8! bounds the determinant norm by 2^688. For U8, before division by T^7 the Q degree is <=504 and T+z<=56; after division T+z<=49, with smaller coefficient norm. Thus Q stride 640, T stride 64 and balanced digit width 704 bits are sufficient and collision-free for both final polynomials; the exact integer Bareiss operations do not require a separate intermediate polynomial degree bound. The packed integer determinant is divided by the exact T^7 radix factor for U8. All pivots were nonzero. The computed degrees/counts were 42/562369 and 38/363563, respectively. Raw `.terms` files are reproducible and not committed (about 60 and 33 MB).

The multipliers increase Q degree by at most two and coefficient norm by at most 21. Pair products use Q stride 1280 and 1408-bit signed digits, triple products stride 1920 and 2112 bits, all above the degree and norm bounds (including sums/differences). The D8(q) substitution uses stride 1024 and 768-bit digits. All coefficient signs and cumulative sums are exact integers, including strict positivity at Q=T=1. The tail checker constructs the fourth-order polynomials directly by permutations and uses exact integer sparse arithmetic for the cutoff substitutions and high-degree absorptions.

The raw determinant computations completed locally, followed by both exact GMP sign certificates and the exact cutoff/tail certificate. On the local 4 GiB container the raw calculations took several minutes each; peak observed process RSS was below 2 GiB for these individual runs. No floating-point sample enters the proof. The result is a new bounded-q finite-order step and two globally valid improved fourth-order cutoff inequalities. The proof does not cover q>2 at order eight or the infinite connectedness problem. External priority and independent review remain pending; no verified original-problem count change.
