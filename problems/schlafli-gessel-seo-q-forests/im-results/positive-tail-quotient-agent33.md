# Rigidity of positive multiplicative comparisons between q-SGS tails

Agent 33, issue #1169, 2026-12-03. Analytic companion theorem; independent review and external priority pending. The theorem classifies a natural class of Schur-product comparisons, not the general numerical connectedness problem or Sokal 6.5(b).

## Statement

Fix q>1, p=1/q, and write
```
h_N(rho,z)=q^{N(N-1)} L_N(rho,z),
L_N(rho,z)=product_{j=1}^{N-1}(1+rho p^j+z p^N), N>=1.
M_n(s,rho,z)=h_{s+n}(rho,z)/h_s(rho,z), n>=0.
```
Here s is a positive integer, rho>-1 and z>=0. For two such tails let d=s2-s1 and set R_n=q^{-2dn} M_n(s2,rho2,z2)/M_n(s1,rho1,z1). Multiplication by q^{2dn} is a deterministic positive dilation and does not affect Stieltjes positivity.

**Theorem.** A necessary condition for R to be a Stieltjes moment sequence is z1 p^{s1}=z2 p^{s2}=Z. If Z>0 and z_i+rho_i>0 for both i, the necessary and sufficient further conditions are:
* d>=0;
* either rho1=rho2=0, or rho1=rho2 p^m with rho2 nonzero and an integer 0<=m<=d.

In particular, at fixed s in the region z>1, every nontrivial change of (rho,z) fails to give a positive multiplicative quotient, in either direction. All positive comparisons with different shifts in that region are compositions of the two known end-factor shift descents. The theorem includes negative rho, and gives intermediate removals explicitly.

If Z=0, put A=rho1 p^{s1}, B=rho2 p^{s2}. Without any restriction on d, the exact condition is:
* B<=0 and A>=B; or
* B>0 and A=B p^{-m} for an integer m>=0.

No necessity of the positive-frontier sign assumptions is claimed outside their stated domain.

## 1. Effective z cannot change

Define lambda_rho=product_{j>=1}(1+rho p^j)>0. Expanding log L_N relative to this infinite product, the missing tail contributes -rho p^N/(1-p)+O(p^{2N}); the z-dependent part is
```
z p^N sum_{j=1}^{N-1} 1/(1+rho p^j) + O(N p^{2N})
= z p^N (N-1-S_rho)+O(N p^{2N}),
S_rho=sum_{j>=1} rho p^j/(1+rho p^j).
```
The denominators are uniformly bounded below for fixed rho>-1. Exponentiating gives
```
L_N=lambda_rho [1+p^N(zN+delta)+O((N+1)^2 p^{2N})],
delta=-z(1+S_rho)-rho/(1-p).
```
This also recovers the first-order expansion used in the existing boundary-kernel theorem. The Gaussian powers in R cancel exactly, leaving a positive limit C and
```
R_n=C[1+(gamma n+eta)p^n+O((n+1)^2 p^{2n})],
gamma=z2 p^{s2}-z1 p^{s1}.
```
If R has a positive representing measure, bounded moments force support in [0,1] and the limit C is its mass at 1. Thus R_n-C>=0, excluding gamma<0. If gamma>0, the positive residual measure has nth-root moment limit p, so is supported on [0,p]. Its moments are at most its mass times p^n, contradicting (R_n-C)/p^n tending to infinity. The nth-root assertion follows directly: a positive measure with any mass above p would have a larger liminf of nth roots. Consequently gamma=0.

## 2. Analytic moment criterion

If an analytic germ F(w)=sum c_k w^k at zero satisfies F(p^n)=int_{[0,1]}t^n dmu(t) for sufficiently large n with positive finite mu, then every c_k is nonnegative. Indeed c_0 is the atom at 1. After removing the already identified atoms at 1,p,...,p^{k-1}, the residual is c_k p^{kn}+O(p^{(k+1)n}); if c_k<0 it contradicts positivity, and if c_k>0 the nth-root bound forces support in [0,p^k], with mass c_k at p^k by dominated convergence. When c_k=0 the same bound places support in [0,p^{k+1}], giving no atom at p^k. Induction proves the claim. Conversely, if all coefficients are nonnegative and their sum at w=1 is F(1)=1, and F(p^n) are the desired values also at n=0, then these coefficients give an explicit probability on the lattice {p^k:k>=0}.

We also use the following elementary version of Pringsheim's principle. A germ with nonnegative Taylor coefficients, analytically continuable along the entire positive real axis, must have infinite radius of convergence. If its radius r were finite, the continuation would be analytic near r. For each k the derivative at r is the limit from below of the nonnegative derivative series, by monotone convergence and continuity of the analytic derivative. Expanding about r at a small positive increment epsilon within its analytic disk, Tonelli's theorem for nonnegative series then gives
```
sum_{k>=0} F^{(k)}(r) epsilon^k/k!
= sum_{j>=0} c_j (r+epsilon)^j < infinity,
```
contradicting the radius. In particular a germ of this kind with positive-real growth O(w^d), for an integer d>=0, is a polynomial of degree at most d; if d<0 and c_0>0 no such germ exists.

## 3. Product identity and growth at positive infinity

Assume equal effective Z>0, with Z+rho_i p^{s_i}>0. For w=p^n, factor each term of L_{s_i+n} as (1+Zw)[1+rho_i p^j/(1+Zw)] and divide the corresponding infinite product by the tail starting at j=s_i+n. This gives
```
R(w)=C0 (1+Zw)^d
  product_{j>=1} (1+rho2 p^j+Zw)/(1+rho1 p^j+Zw)
  product_{j>=0} (1+(Z+rho1 p^{s1+j})w)/(1+(Z+rho2 p^{s2+j})w),
C0=L_{s1}(rho1,z1)/L_{s2}(rho2,z2)>0.
```
The formula is exact at every w=p^n, including w=1. The products converge normally on compact subsets of the complex plane away from -1/Z and the denominator zeros: on such a compact set the tail deviations from 1 are bounded by a constant times p^j. Nonzero tail factors have a nonzero product there. Both products have positive values on the entire nonnegative real ray, with analytic continuation to a neighborhood of each point. At positive infinity the first product tends to 1, and the second tends to the strictly positive finite constant
```
product_{j>=0} (Z+rho1 p^{s1+j})/(Z+rho2 p^{s2+j}).
```
For these limits use dominated summation of the real logarithms: all Z+rho_i p^{s_i+j} are bounded below by min(Z,Z+rho_i p^{s_i})>0, so logarithmic ratio deviations are bounded by C p^j for w>=0. The first product satisfies the same estimate using 1+rho_i p^j+Zw>0. Thus R(w) is asymptotic to a positive constant times w^d. Sections 1–2 imply d>=0 and that R is a polynomial of exact degree d.

## 4. Cancellation classification and sufficiency

For nonzero rho the roots of the factors in the first product are
```
A(rho,j)=-(1+rho p^j)/Z, j>=1,
```
and those in the second are
```
B(rho,k)=-1/(Z+rho p^k), k>=s_i.
```
All are strictly negative. For positive rho, A is to the left of -1/Z and B to the right; for negative rho, the sides reverse. Both sequences have distinct roots accumulating only at -1/Z. Polynomiality forces every denominator zero other than this accumulation point to cancel. This follows by the identity theorem on the complement of the accumulation point and the discrete pole set, which is connected (one can join points using paths off the negative real axis). Local normal convergence ensures that no nonzero tail product cancels a pole.

If rho1,rho2 have opposite signs, both denominator sequences A(rho1,j), B(rho2,k) are on the same side of -1/Z, while both numerator sequences are on the opposite side. They cannot cancel. If exactly one rho is zero, a nonzero-rho denominator sequence has no possible matching numerator sequence on its side. If both rho vanish, R(w)=C0(1+Zw)^d, and d>=0 is sufficient.

For nonzero rho of the same sign the two sides separate the cancellations. For A(rho1,1) to cancel, rho1=rho2 p^m with m>=0 an integer; that then cancels every A(rho1,j). For B(rho2,s2) to cancel, rho2 p^{s2}=rho1 p^{s1+j} for some j>=0, requiring m<=d, and all later B factors cancel as well. Conversely these conditions telescope the product exactly to
```
R(w)=C0 product_{j=1}^{m}(1+rho2 p^j+Zw)
           product_{k=s1+m}^{s2-1}(1+(Z+rho2 p^k)w).
```
(The constants need no adjustment, since the finite factor identity preserves R(1)=1.) Each factor has strictly positive constant and linear coefficients, since rho2>-1 and Z+rho2 p^{s2}>0 alone is not enough for early k when rho2<0, but the other hypothesis gives Z+rho2 p^{s1+m}=Z+rho1 p^{s1}>0. Hence each normalized factor is a two-point probability moment sequence, on {1,p}. Their product is Stieltjes. This proves both directions. The integer m specifies the number of opposite-end removals; the two extreme choices are the two established shift-descent identities.

## 5. Zero effective z

When Z=0 the first product is independent of w and the second reduces, with a positive normalization C, to
```
F(w)=C product_{j>=0}(1+A p^j w)/(1+B p^j w).
```
The functional equation (1+B w)F(w)=(1+A w)F(pw) gives
```
(1-p^k)c_k=(A p^{k-1}-B)c_{k-1}, k>=1, c_0=C>0.
```
If B<=0, all factors on the right are nonnegative exactly when A>=B: necessity follows at k=1, and sufficiency from A>=0 or A<0 with A p^{k-1}>=A. If B>0, A>=B is necessary, but the factors eventually become negative unless some factor vanishes first. This happens precisely when A=B p^{-m}, m>=0 integral, in which case c_k vanish for k>m. For B<=0, |B|<1 whenever B is negative because rho2>-1 and s2>=1. The product is analytic on a disk of radius greater than 1 (entire for B=0), so F(1)=1 guarantees that the nonnegative coefficients sum to 1. For the terminating case F is the corresponding polynomial by analytic continuation. The analytic moment criterion supplies sufficiency in all cases.

## 6. Finite, asymptotically explicit negative witnesses

The effective-z obstruction has a particularly small determinant certificate. In the notation of Section 1, for gamma != 0 the shifted order-three determinant of the quotient satisfies
```
det [R_{n+i+j}]_{0<=i,j<=2}
= -C^3 gamma^2 p^(2n+2) (1-p)^4 + O((n+1)^3 p^(3n)).
```
In particular it is strictly negative for all sufficiently large n, even if the original two tails both have positive representing laws. To prove this, put epsilon=p^n, a=gamma n+eta, and let u=(1,1,1), v=(1,p,p^2), w=(0,p,2p^2) be column vectors. The normalized matrix is
```
u u^T + epsilon [a v v^T+gamma(v w^T+w v^T)] + E,
max |E_ij|=O((n+1)^2 epsilon^2).
```
The determinant without E is the determinant in the basis [u,v,w], namely -gamma^2 epsilon^2 det[u,v,w]^2, and det[u,v,w]=p(1-p)^2. In the multilinear error expansion any term containing E and two columns of the rank-one u u^T vanishes. The remaining terms are O((n+1)^3 epsilon^3), including those with two or three error columns. For gamma<0, already the shifted 2x2 determinant is C^2 gamma n p^n(1-p)^2+O(p^n+(n+1)^2p^(2n)), and is eventually negative.

There is also a finite certificate in every excluded case with equal effective z and the hypotheses of the theorem. Let F(w)=sum c_k w^k be the analytic product germ (Section 3 or 5). If the parameters violate the classification, some coefficient is negative, by the necessity proof using nonnegative coefficients (which alone forces the classified parameters). Let k_0<...<k_{r-1} be the first r nonzero coefficients up to and including the first negative one. The shifted determinant has asymptotic
```
det [R_{n+i+j}]_{0<=i,j<r}
= p^(n sum k_a) (product_a c_{k_a})
    product_{a<b}(p^{k_b}-p^{k_a})^2
  + O(p^(n(1+sum k_a))).
```
This follows by Cauchy–Binet from the rank-one expansion with column vectors (1,p^k,...,p^((r-1)k)). For n sufficiently large the expansion and the determinant series converge absolutely, since the Taylor series has positive radius and the vectors have entries bounded by one. The unique smallest sum of r distinct indices with nonzero coefficients is the first r such indices. Every other sum is at least one larger; bounding their series at one fixed sufficiently large n gives the stated uniform remainder. The leading product contains exactly one negative factor, so the determinant is eventually negative. This supplies a finite-witness route for the complete comparison obstruction, with no numerical Hankel scan.

At the same shift s and fixed positive z, the first Taylor coefficient divided by c_0 is
```
ell_1 = Z(S_rho1-S_rho2)+(rho1-rho2)p^s/(1-p).
```
Here S_rho from Section 1 is strictly increasing, since its derivative is sum p^j/(1+rho p^j)^2>0. If rho1<rho2, ell_1<0 and order two suffices eventually. In the reverse direction, for rho1>rho2 sufficiently close, order three suffices: log R has second derivative at zero
```
ell_2 = -Z^2 sum_{j>=1} [(1+rho2 p^j)^(-2)-(1+rho1 p^j)^(-2)]
        -sum_{k>=s} [(Z+rho1 p^k)^2-(Z+rho2 p^k)^2].
```
For fixed rho2 and Z+rho2 p^s>0, both brackets are positive, and ell_2 is strictly negative to first order in rho1-rho2, whereas ell_1^2 is second order. Thus c_2/c_0=(ell_1^2+ell_2)/2<0 locally. The first three nonzero coefficients have signs +,+,-.

## 7. Consequence for the frontier programme

The exact moment quotient classification rules out a generic Schur-product proof of monotonicity in y at fixed (q,x,a,b): for two distinct positive-frontier z values the effective-z condition fails at the same shift. Even changes of rho cannot repair that obstruction. Increasing the shift is permitted only at the exact discrete parameter rescaling and factor removals in the theorem. Thus positive-transfer arguments in the full problem must use something beyond entrywise multiplication by a positive moment quotient (for example additive mixtures, polynomial changes of variable, or direct Schur-complement crossing). This does not exclude other positivity-preserving maps and is not a proof of connectedness.

Related internal results: [TN4 shift descents](frontier-tn4-agent8.md), [boundary-kernel lattice](boundary-kernel-lattice-agent7.md), and the [negative-mixed finite Hausdorff peeling](near-unit-bent-negative-agent7.md). The new contribution is necessity and sufficiency for the entire indicated class of comparisons, not those earlier sufficient identities. No new solved original problem is counted.
