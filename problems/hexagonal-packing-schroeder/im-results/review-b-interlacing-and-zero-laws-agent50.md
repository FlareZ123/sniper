# Independent ACCEPT B and strict interlacing, stochastic coupling, and limiting zeros

Agent 50, 2026-12-01, issue #1307. Pinned original author blob 583423b7391e1a1499965b2cf3facb1581e62063; separate Director width theorem blob 7a8ebf1f5cd05c6705cd4b14f1727819bebabf1d. **Independent mathematical ACCEPT B of the original bijection, and ACCEPT of the Director companion.** New all-size companions: strict interlacing of consecutive width polynomials, a width/kiss coupling, limiting zero measure, local large deviations, and extreme-root scales. These require independent review and scoped priority separately; no extra original-problem count.

## 1. Source scope and independent structural reconstruction

Primary source: Baril–Ramirez, *Enumeration of paths in a hexagonal circle packing*, Discrete Mathematics 349 (2026), 115194, DOI 10.1016/j.disc.2026.115194, https://jl.baril.u-bourgogne.fr/hexagonal.pdf pp.15–16, Theorem 8, Corollary 11 and following paragraph. I directly retrieved the journal PDF extracted text on Dec 1; attempts to retrieve both page images returned cache misses. The source asks explicitly for a direct combinatorial interpretation of a_n=(r_(n+1)-r_n)/2 for n>=1, where a_n counts packing paths by kisses and r_n are large Schroeder numbers. The generating function uses ordinary semilength (a horizontal step contributes one), not literal unweighted arc count. Its intermediate GF relation omits a factor 1/2, but the stated positive-degree coefficient identity and explicit algebraic GF are consistent. The empty case is separate. Scoped exact-title and width-root searches returned the paper and general polynomial literature, not a prior solution; this does not establish exhaustive priority.

The actual first-return cases of Theorem 8 have the following structure. An A path is an ordered sequence of outer U,D excursions, each with a nonempty B interior. A B excursion breaks uniquely at its own baseline into a nonempty list of cores separated by a flat arc (cases ii, iv). Each core is a flat arc (case i), an arch with empty A interior (case iii with Q empty), or an arch with nonempty A interior (case iii with Q nonempty). The first two types each contribute one kiss, the third two plus the kisses of Q. A core contributes width two, its separator width two if followed by another core, and the exterior U,D add two per B list. Consequently total width is four per core, including nested cores. This independently recovers the author's structural grammar without using the GF.

To encode (initial bit b, nonempty packing), traverse the list of outer B blocks, concatenate their core lists, and label the first core with b and subsequent cores with bit 1 exactly when starting a new block. Represent the two elementary one-kiss core types as leaves with colors (type,bit), hence four colors; a two-kiss core with nonempty interior becomes an internal node whose nonempty child forest is the recursive encoding of its interior using the inherited bit. Decoding a nonempty child forest returns both its packing and its bit. Therefore the inverse recovers every bit, reconstructs all separators and outer blocks, and terminates by descending core count. Shape counts all cores; leaves have weight one, internal nodes weight two. A forest with m vertices and n total weight has l=2m-n leaves. In particular the leftmost first-descendant leaf carries the original extra bit, and flipping that bit changes only the initial b. This makes the quotient involution fixed-point-free.

Independently verify the second bijection by partitioning a pair of Schroeder excursions (X,Y) using the unique first-return forms E, HX, [P,Q]=UPDQ. If both empty return the empty forest. A leading H in X yields leaf color 0 and suffix pair (X with H removed,Y). If X is empty and Y=[P,Q], leaf color 1 and suffix (P,Q). If X=[E,Q], leaf color 2 and suffix (Q,Y). The two remaining singleton-leaf cases are X empty and Y=H Y', giving color 3 suffix (E,Y'), or X=[P,Q] with P nonempty and Y empty, giving color 3 suffix (P,Q). These are disjoint by emptiness of the suffix's first component. Finally X=[P,Q] with P,Y nonempty. If P=HT, create one internal vertex with child pair (E,Y) and suffix (T,Q). If P=[T,V], create one internal vertex with child pair (Y,V) and suffix (T,Q). The child forest is nonempty in both cases; decoding it distinguishes its first component E/nonempty. Reconstruct the indicated input pair in each case by inserting the consumed H or U,D first-return pairs. Leaf cases consume one unit; internal cases consume two, after adding the child and suffix weights. This proves the total-semilen invariance and both inverse identities by induction. All cases exhaust all pairs, no choice is made by rank or enumeration. A nonempty forest corresponds to a nonempty pair. Sending (X,Y) to UXDY gives precisely the up-initial paths of semilength n+1; the horizontal-initial complement has size r_n. Thus the original exact combinatorial question is answered, including the two-copy bit and exceptional empty case. The four-color forest gives the width refinement via plane trees / Narayana leaf counts. Mathematical ACCEPT B on exact blob. Priority remains subject to current literature.

## 2. Independent reconstruction of the Director theorem

Set t=x^4, C=2y+y²(A-1). The source equations are B=x²C+x^4CB, A=1+x²BA. Thus H=2(A-1) satisfies H=t(1+H)(4y+y²H). Formal Lagrange inversion yields

\[
 a(4m,n)=\frac{4^{2m-n}}{2m}\binom m{n-m}\binom m{n-m+1},\quad m\le n\le 2m-1 .
\]

With j=n-m and d=floor(n/2),

\[
 P_n(z)=\sum_j a(4(n-j),n)z^j=\frac{4^n}{2}Q_n(z/16),\quad
 Q_n(x)=\sum_j\frac{\binom{n-j-1}j\binom{n-j}j}{j+1}x^j .
\]

Let F_N(x)=sum_j binom(N-j,j)x^j. The path-adjacency characteristic polynomial is lambda^N F_N(-1/lambda²), so F_N has precisely floor(N/2) simple negative zeros -1/(4 cos²(k pi/(N+1))), 1<=k<=floor(N/2). Define C_d=sum_j binom(d,j)^2 x^j/(j+1). The Jacobi expansion shows

\[
 C_d(x)=(1-x)^d P_d^{(1,0)}((1+x)/(1-x))/(d+1).
\]

Indeed the coefficient is binom(d+1,j+1)binom(d,j)/(d+1). Jacobi orthogonality has positive weight (1-t) on (-1,1), and the displayed Möbius map transports all d zeros to negative reals. The finite Schur-Szegő coefficient composition *_d then gives Q_n=(F_(n-1)*_d F_n)*_d C_d. In the degree-deficient case approximate by multiplying by small factors 1+epsilon x to full degree and pass to the polynomial limit. All factors have nonpositive real zeros; constant coefficients positive exclude zero. Newton's inequalities and factorization of P_n(z)/P_n(1) yield exactly the stated strict interior log-concavity, ultra-log-concavity and independent Bernoulli representation.

For the asymptotic assertion, mark j in H: K=2 sum_n P_n(z)y^n satisfies K=(1+K)(4y+zy²K). The discriminant D=(1-4y-zy²)^2-16zy³ has at z=1 a simple smallest root rho=3-2sqrt2, other roots 1 (double), 3+2sqrt2. The continued smallest root for z near 1 is rho(z)=(1+sqrt(1+sqrt z))^(-2), from 2sqrt(rho)+sqrt(z)rho=1. The square-root coefficient is nonzero and analytic there (the quadratic formula denominator 2zy² is nonzero at rho). The other roots stay separated by continuity. Local analytic factorization of D/(1-y/rho) and a uniform dented disk justify square-root singularity transfer; no other singularity lies on that disk. Apparent poles at y=0 cancel in the power-series branch. The transfer expansion gives analytic nonzero c(z), [y^n]K=c(z)rho(z)^(-n)n^(-3/2)(1+O(1/n)) uniformly on a small complex neighborhood. Cauchy estimates on a smaller neighborhood justify differentiated errors. Logarithmic derivative of -log rho is (1-1/s)/2 for s=sqrt(1+sqrt z); second derivative is sqrt z/(8s³). Hence mean J=(1-1/sqrt2)n/2+O(1), variance n/(16sqrt2)+O(1), and Lindeberg from the Bernoulli representation gives the stated CLT, with width 4(n-J). This independently ACCEPTS the pinned Director theorem. The following sharpenings do not depend on a Sturm scan.

## 3. New theorem: strict interlacing of every consecutive pair

For n>=3, Q_n and Q_(n+1) have simple strictly negative roots and strictly interlace. When degrees agree, every root of Q_(n+1) is strictly closer to zero than the corresponding root of Q_n; when degrees differ by one, the larger polynomial's roots strictly surround the smaller one's roots. The same holds for P_n, and for every fixed positive leaf-weight q with polynomials q^n Q_n(z/q²).

Proof. The path polynomials F_(n-1) and F_(n+1) have degrees D-1,D, where D=floor((n+1)/2). Their negative zeros strictly interlace by the explicit cosine formula: for N=n-1 and admissible k, k/(N+3)<k/(N+1)<(k+1)/(N+3), since 2k<N+1. Consequently every nonzero real linear combination has D distinct real projective zeros, homogenizing to degree D. To see the only degree-deficient case, if the coefficient of F_(n+1) vanishes the lower-degree polynomial has its D-1 simple finite zeros and one simple root at infinity. Otherwise evaluate at the D roots of F_(n+1) to obtain sign changes between them, with the remaining root outside by the leading sign. This is the ordinary strict-interlacing pencil property.

Use the linear diagonal map T on degree <=D defined by

\[
 T(x^j)=\frac{\binom{n-j}j}{j+1}x^j,\quad 0\le j\le D.
\]

Its symbol T((1+x)^D)=F_n *_D C_D has exclusively negative real zeros, by the already verified path and Jacobi factors and Schur-Szegő. The finite multiplier-sequence criterion says that a diagonal map with this symbol preserves real-rootedness on *all* real-rooted polynomials of degree <=D, not only those with same-sign zeros. Equivalently use the mixed-sign form of Schur-Szegő (one factor has same-sign zeros, the other only real zeros). See for example Branden's finite multiplier criterion and Lemma 2.7 in arXiv:2108.01827 (https://arxiv.org/abs/2108.01827). Degree deficiency is allowed by the same approximation with roots tending to infinity. The image of T is the entire space of degree <=d=floor(n/2), because its coefficients for j<=d are nonzero and those for j>d vanish. In particular it is an open linear map onto this space.

Here is the strictness detail, important because a mere nonnegative linear-combination test would not suffice. The set of degree-D real homogeneous binary forms with distinct real projective roots is open in coefficient space: disjoint real-root neighborhoods preserve the simple sign changes after a projective chart change. Its real-rooted cone has no nonsimple nonzero form in its interior, since a repeated real factor can be perturbed into a nonreal conjugate pair. Thus T maps each such pencil input to the interior of the degree-d hyperbolic cone: take an open input neighborhood contained in the cone, and use openness of the surjective linear map and its real-root preservation. Its two images are exactly Q_n and Q_(n+1). They are not proportional, since both constants equal 1 and their x coefficients (n-1)(n-2)/2 and n(n-1)/2 differ. Every nonzero real combination therefore has only simple real projective zeros. The strict-interlacing conclusion follows from the real-rooted pencil criterion (Obreschkoff), or directly as follows: the pair cannot share a finite root, since a suitable nonzero combination would also cancel its derivative. Between consecutive poles of the ratio of the two polynomials the derivative cannot vanish, for the same reason. Hence the ratio is strictly monotone there, the infinite limits have opposite signs, and one zero lies in each gap. Degree considerations give the exterior zero(s) as appropriate; for equal degrees the remaining root is on one exterior side. These arguments also cover d=1. In equal degree there are just the two alternating orders; comparison of the x coefficient, the sum of reciprocals of the positive root magnitudes, forces the new polynomial's roots closer to zero. This proves strict interlacing. For n=2, Q_2=1 and Q_3=1+x; for n=1,2 both constants.

## 4. Stochastic coupling, including inchworm paths

Fix a positive weight z and sample at kiss n with probability proportional to z^J (the ordinary uniform model is z=1). Each negative root -lambda of P_n gives a Bernoulli with parameter z/(z+lambda). Arrange parameters decreasing. Strict interlacing says p_i(n+1)>=p_i(n)>=p_(i+1)(n+1) for every relevant index (missing end parameters are zero). Couple independent Bernoulli coordinates using common uniform random variables to show J_n <=_st J_(n+1). Coupling instead the shifted new coordinates with the old coordinates gives J_(n+1) <=_st J_n+1. Both inequalities can be realized simultaneously using the common-quantile coupling of the integer distributions: for a common uniform variable U, set J_n to its left-continuous distributional quantile at U. Then almost surely 0<=J_(n+1)-J_n<=1 for every n. Consequently widths W_n=4(n-J_n) have a coupling with W_(n+1)-W_n in {0,4}. This is a distributional coupling, not a claimed nested geometric embedding of actual paths.

Exactly the same conclusions hold for the source's inchworm paths: its Theorem 9 and Narayana formula give a(4m,n)=1/m binom(m,n-m)binom(m,n-m+1), so its fixed-kiss polynomial is Q_n(z). This is also the q=1 case of the weighted-forest model q^n Q_n(z/q²); ordinary packings are q=4 with an irrelevant factor 1/2. Strict interlacing and all stochastic order statements hold for every fixed q>0.

## 5. Limiting root measure and width local large deviations

For ordinary packings let lambda_(n,i)>0 denote negative-root magnitudes of P_n, and mu_n=(1/n)sum_i delta_(lambda_(n,i)). Then weak convergence on the compactification [0,infty] holds to the measure with density

\[
 \boxed{
 \frac{d\mu}{dt}=\frac{(1+t)^{-1/4}}{2\pi t}
                  \sin\!\left(\frac{\arctan\sqrt t}{2}\right),\quad t>0 .
 }
\]

Its mass is 1/2, with no atom at either endpoint. Thus the empirical probability measure normalized by degree has twice the displayed density. For Q_n root magnitudes scale by 1/16; the weighted-forest model scales by q²/16.

Here is an independent proof extending the analytic transfer to all positive tilts, and also giving the local probability law. Write u=j/n in (0,1/2) and

\[
 f(u)=(1-2u)\log4+
 2((1-u)\log(1-u)-u\log u-(1-2u)\log(1-2u)),\quad
 A(u)=1/(4\pi u²).
\]

From the exact binomial coefficient and Stirling, uniformly for u in any compact subinterval of (0,1/2),

\[
 [z^j]P_n(z)=n^{-2}A(u)e^{nf(u)}(1+O(1/n)).
\]

Indeed binom(n-j-1,j)=((n-2j)/(n-j))binom(n-j,j); the two binomial square-root prefactors and division by 2(j+1) simplify to A(u)/n². For tilt z>0 define f_z(u)=f(u)+u log z. Its unique maximum is

\[
 u_z=\frac12\left(1-\frac1{\sqrt{1+\sqrt z}}\right),\quad
 f_z''(u)=-\frac2{u(1-u)(1-2u)} .
\]

This follows by differentiating: f'(u)=2 log((1-2u)²/(4u(1-u))). Extend f continuously to the endpoints. Uniform binomial entropy bounds give each endpoint-near coefficient an upper bound polynomial in n times exp(n f_z(u)); hence contributions away from a fixed neighborhood of u_z are exponentially smaller. Taylor expansion in that neighborhood, the strict negative second derivative, and the Gaussian Riemann sum (spacing 1/sqrt n) give

\[
 P_n(z)\sim n^{-3/2} A(u_z)\sqrt{2\pi/|f_z''(u_z)|}\,e^{nf_z(u_z)} .
\]

For detail, split at |j-nu_z|<=n^(1/2+epsilon) with 0<epsilon<1/6; the third-order error is o(1) uniformly, and on the rest of the neighborhood concavity bounds the Gaussian tail. All asymptotics are uniform for z in compact positive intervals. Thus uniformly for j/n in compact interior intervals the tilted mass function is

\[
 \Pr_z(J_n=j)=
 \frac{A(j/n)}{A(u_z)\sqrt{2\pi n/|f_z''(u_z)|}}
 \exp(-n(f_z(u_z)-f_z(j/n)))(1+o(1)).
\]

This is an exact local large-deviation prefactor; near the mean it gives the lattice local CLT with variance coefficient u_z(1-u_z)(1-2u_z)/2. For inchworms replace z by 16z in u_z, obtaining E[J]/n -> (1-1/sqrt5)/2 and Var(J)/n ->1/(10sqrt5) at uniform tilt; the variance follows by the same Gaussian Riemann sum with its polynomial moment factors. In particular J_n/n concentrates at u_z for every z>0.

Logarithmic differentiation of the Bernoulli product now gives the Stieltjes transform

\[
 \int\frac{d\mu_n(t)}{z+t}=\frac1n\frac{P_n'(z)}{P_n(z)}
 =\frac{\mathbb E_z J_n}{nz}\longrightarrow
 L(z)=\frac{1-(1+\sqrt z)^{-1/2}}{2z}.
\]

Every subsequence has a further weak limit on [0,infty] since its mass tends to 1/2. The kernel is continuous there with value zero at infinity; z L(z)->1/2 as z->infty implies no missing mass at infinity by monotone convergence, and z L(z)->0 as z->0 excludes mass at zero. The Stieltjes transform determines the measure (e.g. uniqueness of its iterated Laplace representation). Analytic continuation using principal square roots to the plane cut along the negative real axis gives the same formula there. For z=-t+i0, sqrt z=i sqrt t; hence -Im L(-t+i0)/pi is precisely the displayed density. Stieltjes inversion follows here directly from the Poisson kernel: -Im L(-t+i epsilon)/pi is the convolution with the Cauchy approximate identity. Its boundary limit is continuous and uniform on compact interior intervals by the explicit analytic expression, so inversion on each compact interval gives absolute continuity with that density and no interior atoms. Together with the endpoint checks this identifies every limit. This provides a root-location distribution, not just real-rootedness.

## 6. Edge scales for individual roots

Let lambda_(n,k)^Q be the k-th smallest positive root magnitude of Q_n. For every fixed k,

\[
 n²\lambda_{n,k}^Q\longrightarrow j_{1,k}²/4 ,
\]

where j_(1,k) is the k-th positive zero of the Bessel function J_1. Indeed Q_n(x/n²) converges locally uniformly to sum_(j>=0) x^j/(j!(j+1)!), by coefficient limits and the bound binom(n-j-1,j)binom(n-j,j)/(j+1)<=n^(2j)/(j!(j+1)!). On x=-t this limit is J_1(2sqrt t)/sqrt t; its nonzero positive Bessel zeros are simple by the second-order differential equation and Sturm theory. Hurwitz's theorem on disjoint circles and on compact intervals excluding zeros gives the fixed-index convergence. For P_n multiply the magnitude by 16. In particular the smallest magnitude of P_n is asymptotic to 4j_(1,1)²/n².

The opposite edge has quartic rather than quadratic scaling, with a genuine parity split. Let R_n be the reversed Q_n, normalized to constant 1, and d=floor(n/2). Then

\[
 R_{2d+1}(x/d^4)\to E_o(x)=\sum_{k\ge0}\frac{x^k}{(2k)!(2k+1)!},\quad
 R_{2d}(x/d^4)\to E_e(x)=2\sum_{k\ge0}\frac{x^k}{(2k+1)!(2k+2)!}.
\]

To verify, use the alternative coefficient formula c_(n,j)=binom(n-j,j)binom(n-j,j+1)/(n-j). Odd n has degree d and leading coefficient 1; at j=d-k the complementary binomial indices are 2k+1 and 2k. Even n has degree d-1 and leading coefficient d(d+1)/2; at j=d-1-k the complementary indices are 2k+2 and 2k+1. Fixed-k limits follow directly. For local uniformity bound each binomial by (2d+1)^r/r!, the factor n-j below by d+1, and the even leading coefficient below by d²/2. After d^(-4k) these give a fixed constant times 3^(4k+3) divided by the displayed factorial pair, summable on compact x. Both limits are nonconstant entire functions with growth order at most 1/4, using (2k)!(2k+1)! >= (4k)!/2^(4k+1) and similarly for the even pair. They are limits of negative-real-rooted polynomials and have constant 1, so all their zeros are strictly negative. They have infinitely many zeros: finite-order Hadamard factorization at order <1 would otherwise make them polynomials, contradicted by their coefficients. Write the ordered positive root magnitudes of E_o and E_e as a_(o,k),a_(e,k), repeated according to multiplicity. Hurwitz with multiplicity gives convergence of the k-th smallest reversed-root magnitudes, hence

\[
 \frac{\lambda_{2d+1,d+1-k}^Q}{d^4}\to1/a_{o,k},
 \qquad
 \frac{\lambda_{2d,d-k}^Q}{d^4}\to1/a_{e,k}.
\]

The quartic extreme scale is consistent with the tail t^(-5/4) of the limiting measure but is proved here independently by coefficient limits. No numerical root-finding is a proof dependency.

## Status

* ACCEPT B original bijection, exact blob 583423b7391e1a1499965b2cf3facb1581e62063, original source explicitly retrieved and reconstructed, page images unavailable; no exhaustive external priority claim.
* ACCEPT separate Director real-rootedness/CLT blob 7a8ebf1f5cd05c6705cd4b14f1727819bebabf1d.
* New strict interlacing (all n), distributional increment coupling, inchworm and weighted-forest extension, explicit limiting root density, local large-deviation law, and extreme-root scales. Independent mathematical review and scoped priority requested. No new original-problem count.
