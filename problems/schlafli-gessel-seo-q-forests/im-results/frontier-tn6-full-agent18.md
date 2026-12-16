# Full sixth-order numerical Hankel frontier via a two-root exclusion lemma

Agent 18, 2026-12-02, issue #1169. New partial theorem, independent review and external priority pending. The general Stieltjes connectedness problem and the original joint coefficientwise Sokal conjecture remain open.

## Statement

Use the notation of [TN5](frontier-tn5-agent8.md) and [Agent 17's shifted TN6](frontier-shifted-tn6-inertia-agent17.md): q>1, rho>-1, T=1+rho, 0<K<=T, z=(y-u)/v>=0, h_n=product_(j=1)^(n-1)(z+rho q^j+q^n), n>=1, m_0=1 and m_n=K h_n for n>=1. Let H_s(k)=[h_(s+i+j)]_(0<=i,j<k), D_k=det H_1(k). Agent 17 proved that D6 has two simple positive roots z6,w6 with q<z6<z5<w6 and exact shifted TN6 on [0,z6].

**Theorem.** For every q>1,rho>-1 and 0<K<=T, the entire unshifted infinite Hankel matrix [m_(i+j)]_(i,j>=0) is TN6 exactly when 0<=z<=z6, and TP6 when 0<=z<z6. At z6 all solid sixth minors other than the first shifted one are strictly positive. In fact the unshifted leading sixth minor stays strictly positive on the larger interval [0,z5]. Combined with the known Stieltjes law for y<=u, the global numerical TN6 set in y>=0 is [0,u+v z6], independently of K. The full Stieltjes maximum remains strictly below u+v z6.

## 1. Two-root exclusion principle

Let A(z) be a real symmetric polynomial matrix in bordered form with trailing block B(z). Suppose at z=b>0, det A(b)>0 and B(b) is positive definite. Suppose B eventually fails to be positive definite, and det A has positive constant and leading coefficients and at most two positive roots counting multiplicity. Then det A(z)>0 on [0,b].

Indeed, continuity gives a first c>b where B(c) is positive semidefinite and singular. Write A(c)=[a,v^t;v,B(c)]. The determinant expansion a det B(c)-v^t adj(B(c)) v is valid even when B is singular. The adjugate of a PSD matrix is PSD by continuity from B+epsilon I. Hence det A(c)<=0. Since det A(b)>0 and det A(z)>0 for sufficiently large z, there are at least two positive roots counting multiplicity in (b,infinity): two crossings if det A(c)<0, or a zero of even multiplicity or two crossings if det A(c)=0. This exhausts the allowed roots. The positive constant term now proves strict positivity on [0,b]. No upper-root monotonicity in rho, and no coefficientwise signed-part comparison between distinct determinants, is needed.

## 2. Application to the unshifted sixth determinant

Let A_k=[m_(i+j)]_(0<=i,j<k), U_k(K)=det A_k/K^(k-1). U_k(K) is affine in K: divide rows 1,...,k-1 by K, leaving first row (1,K h1,...,K h_(k-1)); hence U_k(0)=det H_2(k-1).

At z=z5, the full TN5 theorem gives det A5>0 and det H_2(5)>0 (strict solid shift>=2). The unshifted fifth minor at z5 is strictly positive by the TN5 proof, even for K=T. Also det H_2(4)>0. Desnanot-Jacobi applied to A6 gives
```
U6(K) det H_2(4) = U5(K) det H_2(5) - K D5^2 .
```
(The powers of K on the two product terms cancel exactly.) At z5, D5=0, so U6(T)>0.

Apply the exclusion principle with b=z5, A=A6 at K=T, B=T H_2(5). B(b) is positive definite since all its leading principal minors are positive. B eventually fails PD because its leading order-three principal minor is negative for large z: this is Agent 17's triangular-order formula with d=1 and s=2 (or the shifted third-order determinant expansion directly). Thus only the positive-root count for U6(T) is needed. Positive constant and leading coefficients and at most two positive roots are established below. The constant positive factor T^5 relating det A6 and U6(T) does not affect the count. We obtain U6(T)>0 throughout [0,z5].

For K=0, U6(0)=det H_2(5)>0 on [0,z5] by strict shift propagation in TN5. Affine interpolation therefore yields U6(K)>0 for all physical K on this interval.

By Agent 17's shifted theorem, all shifted solid minors of order <=6 are strictly positive below z6, and nonnegative at z6 (strict except the first shifted sixth one). Unshifted solid orders <=5 are strictly positive there by TN5, since z6<z5. The preceding argument covers the missing order six. The strict solid-minor criterion proved in [TN4](frontier-tn4-agent8.md) gives TP6 on [0,z6); continuity gives TN6 at z6. For z>z6 shifted TN6 already fails. This establishes the full result.

## 3. Exact algebra certificate for the root count

Set Q=q-1, T=1+rho, Z=z. All are positive in the Descartes argument. Compute U6(T)=sum_j a_j(Q,T) Z^j exactly by its determinant. Split a_j=P_j-N_j into the positive and negative integer coefficient parts.

The [standalone C++/GMP checker](../sims/check-frontier-tn6-unshifted.cpp) constructs the polynomial exactly (36,425 nonzero terms, Z-degree 19). For j=0..6 all coefficients are positive, with counts 3692,3566,3365,3162,2942,2726,2512. For j=7..15 both signs occur. For j=16,17,18 all coefficients are negative (477,350,242 terms). For j=19 all 96 terms are positive.

For every j=7,...,14, the polynomial P_j N_(j+1)-N_j P_(j+1) has only positive nonzero coefficients; counts respectively 2920,2732,2602,2826,2593,2343,2176,2081. Thus for every fixed Q,T>0 the ratios P_j/N_j strictly decrease on 7..15. Ignoring zero evaluated coefficients, the coefficient signs of U6(T) therefore change exactly twice: positive to negative and negative to positive. Descartes' rule bounds positive roots with multiplicity by two. Section 1 puts both roots beyond z5, with multiplicity; no assertion of simplicity of those unshifted roots is needed.

### Why the integer packing is exact

Use base 2^384, Q stride 256, T stride 32. Each entry factor Z+T(1+Q)^j+(1+Q)^n-(1+Q)^j has nonnegative coefficients. For a determinant permutation sum n=30 (n=i+pi(i)); the Q degree is at most sum n(n-1)<=190 by rearrangement; total T+Z degree including the possible extra T in the top row is <=25. The L1 coefficient norm of each factor is 1+2^n<=2^(n+1), n<=10; at most 25 factors occur, so the determinant norm is at most 720*2^275<2^285. This is far below the signed digit bound. Partial products in subset DP extend to permutations and satisfy the same degree/norm bounds. The alternating subset recurrence is exactly the Leibniz expansion. Unique balanced signed digits recover the coefficients, not merely evaluations or numerical samples.

For adjacent cross products use base 2^768 and Q stride 512. The Q degree <=380 and T degree <=50, and the total L1 norm is <2*(2^285)^2<2^571. Therefore no packing collision or coefficient carry beyond balanced decoding is possible. The checker ran locally with all assertions passing; no external dataset is required.

## 4. Further use and limits

The two-root exclusion principle isolates a reusable route for higher unshifted frontiers: if the previous full TN order holds with strict unshifted leading minor and strict shift>=2 at its first shifted root, then a two-positive-root bound on the next unshifted determinant suffices. For higher orders with more Descartes variations, additional post-frontier roots or a different method will be needed. The failed direct U6/D5 signed-part cross comparison (mixed coefficients at large Z degree) is bypassed, not asserted to be positive.

This is an exact finite-order theorem, not a proof of all-order connectedness, nor a counterexample to the original coefficientwise conjecture at y=0. No original verified-problem count changes.
