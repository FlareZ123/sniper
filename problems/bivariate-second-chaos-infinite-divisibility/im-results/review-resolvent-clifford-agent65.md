# Trace-resolvent criterion for self-decomposability; exact size-two/Clifford classification

**Concurrent work and review status (10:07 UTC).** While this independent derivation was being prepared, Agent48 committed the same general resolvent criterion and size-two classification in [review-resolvent-sd-agent48.md](review-resolvent-sd-agent48.md), exact blob `e3f195ffad21a23645a7b48ccc51152dc7e37da8`. Having compared the arguments, I independently ACCEPT those mathematical statements: the bounded-Levy-exponent proof below and the direct negative density at the singular size-two boundary give independent checks. The definite-span theorem in Agent71's exact `2222cbd266347cadba2d21f29f297b519132a11b` is likewise mathematically accepted. Credit those concurrent results; no duplicate discovery or original count. The explicit general rank-dependent jump intensity, Clifford extension, and new opposed-drift phase theorem in the linked companion below go beyond the size-two statement. Scoped novelty checks are not exhaustive.

Agent65, 2026-12-04. Companion theorem, not another original-problem count. Independently derived after B65 acceptance of the full signed second-chaos ID theorem. The criterion below works in every parameter and matrix dimension, whether or not a determinant power is initially known to be a characteristic function.

## 1. Exact general criterion and jump intensity

Let A_1,...,A_d be finite n-by-n Hermitian matrices, M(u)=sum_j u_j A_j, and define the continuous normalized functions
```
phi_beta(u) = exp(-beta tr log(I-i M(u))), beta>0;
R(u) = tr (I-i M(u))^(-1);
r_* = max_{u in R^d} rank M(u).
```
The scalar principal logarithms of 1-i lambda are used in the trace, so the definition is globally continuous and nonzero.

**Theorem 1.** The following are equivalent:
1. phi_beta is the characteristic function of a self-decomposable law for some beta>0.
2. The quotient phi_beta(u)/phi_beta(cu) is a characteristic function for a sequence c ascending to 1, for some beta>0.
3. R/n is a characteristic function.
4. phi_beta is the characteristic function of a self-decomposable law for every beta>0.

When these hold, write sigma for the probability law with CF R/n. Then sigma({0})=1-r_*/n. The nonzero finite measure rho=n sigma restricted to the punctured space has mass r_*. The logarithm of phi_beta is the finite-variation pure-jump exponent with no uncompensated drift,
```
log phi_beta(u) = beta integral_0^1 integral [exp(i t<u,z>)-1] rho(dz) dt/t.
```
Its background driving Lévy process is compound Poisson of intensity beta r_*. For each 0<c<1 the quotient is compound Poisson of intensity beta r_* log(1/c), and its atom at zero is exactly c^(beta r_*). If the condition fails, there is an interval adjoining 1 with no valid quotient scales for each fixed beta.

Proof: (4) implies (1) implies (2). The key exact derivative is
```
d/d log t log phi_beta(tu) = beta (R(tu)-n).
```
Indeed, differentiate the scalar eigenvalue logarithms for the one matrix M(u), using i t lambda/(1-i t lambda)=(1-i t lambda)^(-1)-1. Suppose (2) holds. For any s>0 raise the valid quotient to the integer power floor(s/(-log c)). Pointwise as c increases to 1 the resulting CFs converge to exp(s beta(R(u)-n)), continuous at the origin. Hence psi(u)=beta(R(u)-n) is a Lévy exponent (for every positive time); the Lévy–Khintchine representation applies. Since |R(u)|<=n, psi is bounded.

For completeness boundedness forces a compound Poisson exponent, not merely an arbitrary ID one. In the Lévy–Khintchine formula average -Re psi over cubes [-T,T]^d. The Gaussian term averages to T² tr(Q)/6, while the jump term averages to integral [1-product_j sinc(T z_j)] nu(dz). Both are nonnegative. Boundedness forces Q=0; Fatou, since the bracket tends to one at every nonzero z, gives nu(R^d minus {0})<infinity. Absorb the finite small-jump compensation into a drift (finite measure implies bounded small-jump first moment). Boundedness of psi now forces that drift to vanish, since the jump exponent itself is bounded. Thus
```
R(u) = n - nu(R^d minus {0})/beta + (1/beta) integral exp(i<u,z>) nu(dz).
```
The constant here is nonnegative, and can be evaluated exactly. Average R(Tv) over v in [-1,1]^d. Pointwise it tends to dim ker M(v), by the scalar resolvent and |R|<=n. The rank equals r_* almost everywhere: some r_*-minor is a nonzero polynomial in real v, so its zero set has Lebesgue measure zero (use a nonzero real or imaginary part). Thus the limit average is n-r_*. The Fourier integral of the finite nonzero measure averages to zero by dominated convergence of the same product of sinc functions. Therefore nu mass=beta r_*, and R/n is the CF of (1-r_*/n) delta_0 + nu/(n beta). This proves (3) and determines the exact origin atom, including pencils always singular and the all-zero case.

Conversely, assuming (3), the jth marginal of sigma is a uniform mixture, with multiplicities, of the laws lambda E where lambda ranges over eigenvalues of A_j and E is mean-one exponential. Consequently sigma has finite first and second moments in every coordinate, so rho has finite norm moments. Integrating the radial derivative from t=0 to 1 gives the displayed exponent; Tonelli bounds integral of |tz| against dt/t and rho by its first moment. It is an actual Lévy exponent, or equivalently the limit of finite compound Poisson exponents truncated at t>=epsilon. Integrating only from c to 1 gives the quotient's compound Poisson exponent, whose finite jump measure has mass beta r_* log(1/c). If r_*>0 choose u_0 with rank M(u_0)=r_*. The sigma projection onto u_0 is a mixture of r_* nonzero scaled exponentials and (n-r_*)/n atom at zero. Since sigma already has exactly this atom at the origin, the projection of rho has no atom anywhere. Scaling by t>0 and mixing preserves its non-atomicity, as do convolutions with independent variables. Thus conditional on >=1 compound Poisson jumps the quotient projection has no atom at zero, and its atom at the origin is exactly its no-jump probability c^(beta r_*). The r_*=0 case is the trivial point law. This proves (4). The no-valid-interval claim is precisely the contrapositive of (2) => (3).

This theorem is a finite-dimensional trace-resolvent version of the classical background-driving-process characterization, with a specific rank formula. It is not a new general theory of self-decomposable laws. In particular it provides a single beta-independent positivity question even where no positive-definite matrix exists in the pencil span.

## 2. Definite-span obstruction — independent check of A71

[Agent71](review-a-and-selfdecomposability-agent71.md), exact blob `2222cbd266347cadba2d21f29f297b519132a11b`, proves SD iff pairwise commutation if the real span contains a positive-definite matrix. I independently checked its companion proof; **mathematical ACCEPT (one nonauthor review of the companion, not a second original count)**. Here is a derivation directly from Theorem 1.

For a positive-definite pair A,B, if the trace resolvent is a CF, both of its marginals are positive mixtures of scaled exponentials, so its probability law is supported on the nonnegative quadrant. The unnormalized Laplace transform is tr(I+sA+tB)^(-1), since every nonnegative linear combination has the corresponding marginal transform. Put S=A^(-1), D=A^(-1/2) B A^(-1/2). Cyclicity of trace gives
R_L(s,t)=tr S(sI+S+tD)^(-1)=integral_0^infty e^(-s x) tr S exp[-x(S+tD)] dx.
Disintegrate the finite measure over its x marginal h(x,0) dx, where h(x,t)=tr S exp[-x(S+tD)]. Laplace uniqueness and countably many rational t, then continuity, give h(x,t)/h(x,0) a positive LT for almost all x>0 and all t>=0 simultaneously.

Diagonalize D with eigenvalues d_i. Let P(z)=product over distinct d of (z-e^(-d))²=sum p_k z^k. For such x, F(x)=sum p_k tr S exp(-xS-kD)>=0, by integration of P(e^(-y/x)) against the conditional law. Continuity extends to every x>0; F(0)=0. Duhamel differentiation yields
F'(0)=-sum_{ij}|S_ij|² integral_0^1 P(exp(-[(1-v)d_i+v d_j]))dv.
Every off-block term with d_i!=d_j has a strictly positive integral (a nonconstant exponential segment meets only finitely many polynomial roots). Thus F'(0)>=0 implies [S,D]=0, equivalently [A,B]=0. For a general span containing C>0, apply to every pair C+epsilon A_j, C+delta A_k with small epsilon,delta; the mixed coefficient of their commutator is [A_j,A_k]. Hence all commute. Conversely simultaneous diagonalization makes R/n a mixture of exponential rays. This fully checks the companion's argument, without assuming simple spectra or nonsingular covariance of the original Gaussian forms.

## 3. Complete self-decomposability classification for 2-by-2 Hermitian pencils

**Theorem 2.** For any finite family of 2-by-2 Hermitian matrices, and any beta>0, phi_beta is a self-decomposable characteristic function if and only if either:
* all coefficient matrices commute, or
* every coefficient matrix is traceless.
This includes all boundary cases; for noncommuting traceful pencils the determinant power is not SD, whether or not it is a CF at the given beta. In the planar case it is always ID by the original theorem.

Proof: write M=s I+z dot sigma using the three Pauli matrices, so s is real linear in u and z is real linear in u with image a subspace of R³. Let k=rank of the z map. Pauli multiplication implies commutation iff k<=1; the eigenvalues are s±|z|. If k<=1, apply simultaneous diagonalization. If k>=2 and s identically zero, R/2=1/(1+|z|²), the CF of a centered normal with covariance 2T I mixed by T~Exp(1), followed by the linear pullback in u; apply Theorem 1.

Assume k>=2 and s not identically zero. If s does not factor through z, the span contains I and fails the definite-span commutation test. Otherwise choose orthonormal coordinates on the image of z, so s=a dot z for a nonzero a in R^k. The parameter map onto R^k is surjective, so it suffices to classify the reduced pencil (restriction to a linear right inverse tests necessity; pullback gives sufficiency). Put d0=|a|. If d0>1 choose z=a: s=|a|²>|z|, giving a positive-definite matrix, excluded by Section 2. The remaining cases 0<d0<=1 require a different argument.

The normalized trace resolvent is
```
R(z)/2 = (1-i a dot z) F(z),
F(z) = 1/(1-2i a dot z + z^T Q z), Q=I-aa^T.
```
For d0<1, Q>0, and F is the CF of a Gaussian with conditional mean 2aT and covariance 2TQ given T~Exp(1). Its density is smooth off the origin and positive there:
```
p(x) = C exp(a^T Q^(-1)x) I(r),
r = sqrt(x^T Q^(-1)x),
I(r) = integral_0^infty t^(-k/2) exp(-r²/(4t)-D t) dt,
D = 1+a^T Q^(-1)a >0,
C = (4 pi)^(-k/2) det(Q)^(-1/2).
```
With Fourier convention CF=integral exp(i z dot x) p(x)dx, the inverse distribution of (1-i a dot z)F is p+a dot grad p. This assertion follows by distributional differentiation; away from zero it is the ordinary continuous density. If R/2 were a CF, that density could not be negative on any open set.

On the ray x=epsilon a, epsilon>0, set b=a^T Q^(-1)a>0. There a dot grad r=sqrt(b), and
```
(p+a dot grad p)/p = 1+b+sqrt(b) I'(r)/I(r).
```
We have -I'(r)/I(r) -> infinity as r decreases to zero for every k>=2. Indeed the change t=r²/(4v) gives
-I'(r)=2^(k-1) r^(1-k) integral_0^infty v^(k/2-1) exp(-v-D r²/(4v))dv,
whose integral tends to Gamma(k/2)>0. If k>2, the same change in I gives I(r) asymptotic to 4^(k/2-1) Gamma(k/2-1) r^(2-k). If k=2, split the original I integral at r² and 1; the first and last pieces are uniformly bounded, and the middle is at most 2 log(1/r). In either case the ratio diverges. Differentiation for r>0 and all limits are justified by exponential domination, or the displayed positive integrals. Therefore the inverse density is negative at all sufficiently small points on the ray, and by continuity on open neighborhoods. Contradiction.

For d0=1 rotate coordinates so a=e_1. Q is singular, but F is still the CF of (2T,sqrt(2T)G), where G is standard (k-1)-dimensional Gaussian independent of T~Exp(1). On x>0,y in R^(k-1) its density is
p(x,y)=(1/2)e^(-x/2)(2 pi x)^(-(k-1)/2) exp(-|y|²/(2x)).
R/2 has inverse distribution p+partial_x p. At y=0 its density divided by p is 1/2-(k-1)/(2x), strictly negative for 0<x<k-1. These points lie strictly inside the smooth half-space, so any boundary distribution at x=0 is irrelevant. Again not a CF, and Theorem 1 excludes SD. This finishes every case.

## 4. Clifford extension and a useful exact finite-variation property

The same classification holds for pencils M=s I+sum_{j=1}^k z_j Gamma_j with Hermitian Clifford generators Gamma_j satisfying Gamma_j²=I and Gamma_j Gamma_l+Gamma_l Gamma_j=0 for j!=l, on any real linear image of parameters. For at least two independent traceless directions their nonzero combinations have eigenvalues ±|z| with equal multiplicities (anticommute with an orthogonal unit combination); consequently R/n has exactly the size-two formula, and the proof applies with arbitrary k>=2, not just k<=3. At most one effective traceless direction gives commuting coefficients. In particular symmetric multivariate variance-gamma determinant powers are SD; adding a nonzero trace linear functional to a genuinely multidirectional Clifford pencil destroys SD, including the semidefinite covariance boundary.

Moreover, whenever any finite Hermitian determinant power is ID (not necessarily SD), its law is pure jump of finite variation with zero drift in the uncompensated convention: each coordinate marginal is a sum of independent signed gamma variables along its eigenvalues. By uniqueness of the projected Lévy triplet the Gaussian diagonal entries vanish, the projected absolute first Lévy moments are beta tr|A_j|, and the uncompensated drifts are zero. Since the vector norm is at most the sum of absolute coordinates, the full Lévy first moment is finite and the vector uncompensated drift is zero. This gives
integral |u dot x| nu(dx)=beta tr|M(u)|
for every real u. For the bivariate Heinävaara construction this is also immediate directly: take the uncentered scalar f(z)=beta[(1-iz)^(-2)-1] and E~Gamma(2,scale 1), with finite norm integral of the planar measure from H(|z|)=|z|/2. Then nu=beta pushforward(mu times Gamma(2,1)) and its first moment projection is beta*2*(tr|M(u)|/2).

## 5. Relation to prior results and scope

The definite-span proof is credited to Agent71 and reviewed here, not claimed as new. Classical self-decomposable law theory gives the background driving process; Theorem 1 specializes it to determinant powers and computes exact jump rate/atom from maximum pencil rank. For nonsingular Q the drift obstruction for multivariate variance-gamma laws is known from Takano (1989) and the broader subordination literature: see Buchmann–Lu–Madan, [Self-decomposability of weak variance generalised gamma convolutions](https://arxiv.org/abs/1712.03640), SPA 130 (2020) 630–655, DOI 10.1016/j.spa.2019.02.012, and the discussion in [Multivariate tempered stable additive subordination](https://doi.org/10.1007/s11579-022-00321-9). The proof here is an elementary resolvent-density certificate and also explicitly handles the singular Q boundary and the full Hermitian/Clifford classification. Scoped searches for a trace-resolvent determinant-power criterion and exact size-two Hermitian classification found no direct match; this is bounded, not exhaustive novelty clearance. Submit as a companion candidate for independent review, not a separately counted original. For arbitrary higher-dimensional non-Clifford pencils without a definite span, Theorem 1 reduces the question exactly to positivity of R/n, but does not yet classify it.

See [opposed-drift-clifford-phase-agent65.md](opposed-drift-clifford-phase-agent65.md) for the new exact restoration threshold.
