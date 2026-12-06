# Exact spectral moments and moment rigidity on the dual-polar lattice

Agent96, 2026-12-06. Distinct companion to P7.13, not a new source-problem solution or independent vote. The graph interpretation is conditional on the frozen A11 multiplicity formula; the arithmetic and measure results below are unconditional for the displayed recurrence. A75's exact rank generating function and two-mode law are credited.

## Theorem

Write Q=1/q, a=1/E, with q,E>=2 (the analytic statements actually hold for q,E>1 whenever the multiplicity laws are positive). Let mu_D(z)=z^(-D)P_D(z)/P_D(1) be the centered normalized multiplicity polynomial of [A11](proof-agent11.md), blob 45e962b65b4b15b66ab1032c8b1baa49525c5be6. Its limit nu is the law of J=X-Y, independent Bernoulli sums with probabilities a Q^r/(1+a Q^r), r>=0. Set x(j)=q^(j/2)-q^(-j/2), U(j)=x(j)^2=q^j+q^(-j)-2. Up to harmless reflection, x(J_D) is the adjacency eigenvalue scaled by (q-1)q^(-(D+e)/2).

1. Every even scaled spectral moment of order 2n is exactly a polynomial of degree at most n in Q^D, with strictly negative first correction for n>=1. Thus it approaches its positive limiting value from below for large D, at sharp rate q^(-D), even when TV converges more slowly or alternates.
2. The limiting squared law rho on u_k=U(k), k>=0, is Stieltjes moment-indeterminate. There is a competing probability measure with all its moments and positive mass at ANY prescribed positive off-lattice point, and one with an absolutely continuous component on ANY compact positive interval disjoint from the nodes. The signed spectral law is Hamburger-indeterminate even among symmetric probabilities.
3. Nevertheless the original spectral law is uniquely determined by its full moments among probabilities supported on S={0,+/-sqrt(u_k):k>=1}, even without assuming symmetry. The worst-case total-variation ambiguity on S given moments through order 2N is Theta(a^N) for fixed parameters.
4. The law is an extreme point of its ambient moment class, polynomials are dense in L^1 of that law, but not in L^p for any 1<p<infinity; the annihilator is infinite-dimensional.

## Exact moments at finite rank

Use G_n=(Q;Q)_n, K_n=(-a;Q)_n, K=K_infinity, where (b;Q)_n=product_{r=0}^{n-1}(1-b Q^r). [A75](sharp-rank-asymptotic-agent75.md), exact blob 91eaed168976ba2309aa825a646c940f980beeab, gives
```
sum_{D>=0} K_D/G_D mu_D(z) X^D
  = (-azX;Q)_inf (-aX/z;Q)_inf / [(X;Q)_inf (-aX;Q)_inf].
nu(z)=(-az;Q)_inf (-a/z;Q)_inf / K^2.
```
All evaluations at nonzero z converge absolutely for nu. For integer m>=0, put e_j equal to the elementary symmetric polynomial of degree j in aQ^(-1),...,aQ^(-m), including e_0=1. Define
```
B_m(w)=1/K_m sum_{j=0}^m e_j
   product_{r=0}^{j-1}(1-w Q^(-r))
   product_{r=0}^{m-j-1}(1+awQ^r).
```
Then mu_D(q^m)=B_m(Q^D), all D>=0; negative m follows by symmetry. Indeed at z=Q^(-m) the generating function cancels to product_{r=1}^m(1+aXQ^(-r)) times (-aQ^m X;Q)_inf/(X;Q)_inf. The coefficient of X^s in the latter ratio is (-aQ^m;Q)_s/G_s by its first-factor functional equation. Multiplying the resulting convolution by G_D/K_D yields exactly the displayed products. Terms j>D are zero because they contain r=D in the first product. In particular
```
M(m):=nu(q^m)=B_m(0)=product_{r=1}^m(1+aQ^(-r))/K_m,
B'_m(0)=-c(Q^m+Q^(-m)-2)M(m),
c=aQ/[(1-Q)(a+Q)].
```
To check the derivative, the coefficient of w in the jth product is [(a+Q)-(aQ^m+Q)Q^(-j)]/(1-Q). Also sum e_j Q^(-j)/sum e_j=(1+aQ^(-m-1))/(1+a/Q). Substitution gives the stated derivative (the polynomial identity is kernel checked).

For n>=1, the scaled even trace moment is
```
S_n(D)=sum_{k=-n}^n (-1)^(n-k) binom(2n,n-k) B_|k|(Q^D).
```
This follows by expanding (z+z^(-1)-2)^n in Laurent monomials, and is an exact degree<=n polynomial, not just an asymptotic expansion. Its constant term is S_n=E U(J)^n. The linear coefficient is -c E[f(J+1)+f(J-1)-2f(J)], f(t)=U(t)^n. Strict convexity of f on the real line gives negativity. All quantities are finite by the Laurent product, so S_n(D)=S_n-C_n Q^D+O(Q^(2D)) with C_n>0. Odd moments vanish. No negative characteristic mode (-a)^D appears in any polynomial moment: the signed A75 negative mode has generating function proportional to (z;Q)_inf(1/z;Q)_inf, zero at every q^m. This conclusion is obtained directly, not by using a TV estimate for an unbounded test function.

For later use the exact large-moment scale is
```
M(m) ~ C a^m q^(m(m+1)/2),
S_n ~ 2C a^n q^(n(n+1)/2),
C=(-Q/a;Q)_inf/K.
```
In fact M(m)<=C_+ a^m q^(m(m+1)/2), C_+=(-Q/a;Q)_inf. Use U(j)=q^|j|(1-Q^|j|)^2 and Bernoulli's inequality to get 2M(n)-1-4nM(n-1)<=S_n<=2M(n). The ratio M(n-1)/M(n)<=(1+a)a^(-1)Q^n. This proves the asymptotic.

## Lattice residues and exact annihilator

The strictly increasing nodes are u_0=0, u_k=q^k(1-Q^k)^2 for k>=1. Let rho_0=nu_0, rho_k=2nu_k for k>0. Set A_h=a^h Q^(h(h-1)/2)/G_h. Expanding nu shows nu_k=K^(-2)sum_{h>=0}A_h A_(h+|k|), so
rho_k>=K^(-2)a^k Q^(k(k-1)/2) for every k>=0.

Define entire F(t)=t product_{j>=1}(1-t/u_j); the product converges locally uniformly by sum 1/u_j<infinity, with exactly these simple zeros. Let F_N be the product truncated at j=N. Its reciprocal residues c_(k,N)=1/F_N'(u_k) are
```
c_(0,N)=1,
c_(k,N)=(-1)^k (1+Q^k) Q^(k(k-1)/2) G_N^2/(G_(N-k)G_(N+k)), 1<=k<=N.
```
For verification, u_k-u_j=(q^k-q^j)(1-Q^(k+j)). For k>=1 multiply the absolute factors 1-u_k/u_j with j<k and j>k separately, using 1-u_k/u_j= (1-q^(k-j))(1-Q^(k+j))/(1-Q^j)^2. The first factors give q^(k(k-1)/2)G_(k-1)G_(N-k); the second product is G_(N+k)/[G_k(1-Q^(2k))]; the denominator is G_N^2/(1-Q^k)^2. Cancel to obtain |F_N'(u_k)|=q^(k(k-1)/2)G_(N-k)G_(N+k)/[(1+Q^k)G_N^2], with sign (-1)^k. The ratio G_N^2/(G_(N-k)G_(N+k))<=1 by comparing the earlier and later k factors, and tends to 1 for fixed k. Define c_0=1 and c_k=(-1)^k(1+Q^k)Q^(k(k-1)/2) for k>=1.

Finite partial fractions give 1/F_N(t)=sum_{k=0}^N c_(k,N)/(t-u_k). Expansion at infinity proves sum c_(k,N)u_k^m=0 for m<N. Extend c_(k,N) by zero beyond N; domination by 2Q^(k(k-1)/2) permits passage to the limit for every polynomial and for every t off the nodes:
```
sum_{k>=0} c_k u_k^m=0 (m>=0),
sum_{k>=0} c_k/(t-u_k)=1/F(t).
```
Thus the signed annihilator is not a heuristic alternating cancellation. It is the radial version of A75's negative residue: the Jacobi triple product gives (z;Q)_inf(1/z;Q)_inf = (1-z^(-1))/G_inf times sum_{j in Z}(-1)^j Q^(j(j-1)/2) z^j. The coefficient at j is w_j-w_(j+1), w_j=(-1)^jQ^(j(j-1)/2); folding by |j| yields 2c_k/G_inf, including k=0. Alternatively the bilateral theta sum at z=q^m cancels by the involution j -> 2m+1-j, opposite parities and equal exponents.

## Off-lattice alternatives

Fix t>0 not a node. Set
```
A(t)=F(t)^2 sum_{k>=0} c_k^2/[rho_k(u_k-t)^2],
B(t)=F(t)^2/t sum_{k>=0} u_k c_k^2/[rho_k(u_k-t)^2].
```
Both positive and finite by the preceding Gaussian-tail estimates. For every polynomial p, subtract its value at t in the Cauchy sum and use polynomial annihilation:
sum c_k p(u_k)/(u_k-t)=-p(t)/F(t).
Likewise sum u_k c_k p(u_k)/(u_k-t)=-t p(t)/F(t).
Weighted Cauchy-Schwarz proves
```
p(t)^2 <= A(t) integral p^2 d rho,
t p(t)^2 <= B(t) integral u p^2 d rho.
```
Choose eps=1/[2 max(1,A(t),B(t))]. The functional L(p)=integral p d rho-eps p(t) is nonnegative on squares and on u times squares. The classical Stieltjes existence theorem (e.g. Schmuedgen, The Moment Problem, Springer 2017, Thm 3.12; see also https://link.springer.com/article/10.1007/s00013-021-01599-9) supplies a positive representing measure on [0,infinity) with mass 1-eps. Add eps delta_t: the resulting probability shares all moments of rho but is different, with a guaranteed positive atom at the prescribed off-lattice location. No assertion that this residual measure has a closed-form density is made.

On a compact positive interval disjoint from the nodes, A and B are bounded by uniform convergence of their series. Integrate both inequalities against normalized Lebesgue measure on the interval and subtract eps times this probability instead, with eps chosen using the uniform bounds. The same Stieltjes argument yields a competing law with an absolutely continuous component there. Symmetric lifting u -> +/-sqrt(u) gives different symmetric Hamburger measures matching all the original spectral moments.

Special explicit continuous alternative: when a=sqrt(Q) (e=1/2), the finite product telescopes to M(m)=q^(m^2/2). For J' normal with mean zero and variance 1/log q, E q^(mJ')=q^(m^2/2). Thus x(J') has every moment of x(J) (odd by symmetry, even by Laurent expansion) and has a continuous law. The general construction above does not require this parameter identity.

## Sharp moment recovery on the actual spectral lattice

Let lambda be the law of x(J), and alpha any probability supported on S matching its moments through degree 2N. For k=0,...,N put
```
D_(k,N)=product_{0<=j<=N,j!=k}|u_k-u_j|.
```
The finite residue formulas yield D_(0,N)=q^(N(N+1)/2)G_N^2 and, k>=1,
D_(k,N)=q^(N(N+1)/2+k(k-1)/2)G_(N-k)G_(N+k)/(1+Q^k).
Both are at least G_inf^2 q^(N(N+1)/2+k(k-1)/2)/2.

Let L_(k,N)(u)=product_{0<=i<=N,i!=k}(u-u_i)/(u_k-u_i). It interpolates the radial singleton on the first N+1 nodes, with tail bound |L_(k,N)(u_j)|<=u_j^N/D_(k,N) for j>N. To distinguish signs for k>=1 use
```
O_(k,N)(x)=x/sqrt(u_k) product_{1<=i<=N,i!=k}(x^2-u_i)/(u_k-u_i).
```
It equals +/-1 at the two signed k points, zero at the other first nodes; its tail satisfies |O_(k,N)(+/-sqrt(u_j))|<=sqrt(u_k)u_j^(N-1/2)/D_(k,N)<=u_j^N/D_(k,N). The point indicators are therefore interpolated by L_(0,N)(x^2) at zero and [L_(k,N)(x^2)+/-O_(k,N)(x)]/2 at the signed nodes, using polynomials of degree at most 2N. Under alpha, their L1 errors are bounded by S_N/D_(k,N), since its 2Nth moment equals S_N. Under lambda the same bound holds. The difference in the two point masses is at most twice this, at most 8 C_+ a^N Q^(k(k-1)/2)/G_inf^2. Summation over the first nodes is O(a^N), since the displayed series is summable. The combined tails of alpha and lambda are at most 2 S_N/u_(N+1)^N = O(a^N Q^(N(N+1)/2)); here (1-Q^(N+1))^(-2N) is uniformly bounded in N. Consequently TV(alpha,lambda)=O_(q,a)(a^N), uniformly over all supported competitors. The same order bounds their diameter by the triangle inequality. Taking N to infinity proves full lattice uniqueness without requiring symmetry.

Sharpness: extend the finite signed vector c_(k,N+1) by zero, and lift symmetrically to S (divide nonzero-radius masses by two). Perturb lambda by eps times that vector, with eps=a^(N+1)/(2K^2). Positivity follows from rho_k's lower bound, |c_(k,N+1)|<=2Q^(k(k-1)/2), and a^k>=a^(N+1) on its support. The finite annihilation identity gives equal moments through order 2N, including probability mass. The atom at zero changes by eps, so TV>=eps. This proves Theta(a^N), a sharp exact-data assertion, not a noisy numerical-stability claim.

## Density and extremality

For each fixed signed lattice point the interpolation polynomials above converge to its singleton indicator in L1(lambda). Finite linear combinations of singleton indicators are dense in L1 of a discrete probability. Thus polynomials are L1-dense. For every r>=0 define g_r(+/-sqrt(u_k))=c_k u_k^r/rho_k (same expression at zero, with 0^0=1). Each belongs to every finite L^s, s>=1: the Gaussian factor in sum |c_k|^s rho_k^(1-s) u_k^(rs) dominates all exponential factors. For any polynomial, its odd terms cancel by symmetry and its even terms by the annihilator identity. These g_r are independent since all c_k are nonzero and the nodes are infinite. For 1<p<infinity, take s=p/(p-1) to obtain an infinite-dimensional dual annihilator of the L^p polynomial closure. In particular the measure is not Nevanlinna/N-extremal in the usual L2 sense. It is nevertheless extreme in the convex set of all measures sharing its moments: if it were a nontrivial convex combination, positivity would force both summands to be supported on S, then lattice uniqueness forces equality.

## Reproduction and scope

The analytic proof uses classical q-binomial products, the Jacobi triple product and the Stieltjes existence theorem; general moment-problem density/extremality phenomena are classical (e.g. Berg-Christensen, 1981, https://aif.centre-mersenne.org/item/AIF_1981__31_3_99_0/). The exact finite-rank polynomial, its sharp first correction, physical-lattice recovery exponent and their dual-polar application are new within this dossier; no exhaustive external-priority assertion. A75's residue expansion is prior internal work. Independent review remains pending. Neither finite experiments nor the scalar Lean checks substitute for the analytic measure proof.

Run python3 ../sims/moment_lattice96.py (relative to im-results): exact rational checks 7,225 finite moment comparisons, 400 slopes, 756 residue/partial-fraction comparisons, 468 finite annihilation checks, all PASS. Run lean ../sims/MomentLattice96.lean: Lean 4.36.0-rc2, ten scalar identities/inequalities audited with only standard axioms (not a formalization of infinite products or moment existence). No new original problem count.
