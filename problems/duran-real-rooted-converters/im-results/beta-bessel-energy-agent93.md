# Sharp beta/Bessel Appell smoothing and complete nonreal outlier law (A93)

Status: new author-level analytic theorem, independent review and scoped priority check pending. Extends [the cosine-product result](cosine-product-energy-agent93.md) beyond assumed cosine factorizations. The normalized Gegenbauer polynomials and the beta/Bessel Fourier identity are classical; the theorem about arbitrary bounded centered input energy and exact nonreal root counts is the new part.

Let a>0, lambda>0, U have the symmetric probability density proportional to (1-u^2)^(lambda-1) on [-1,1], and define
\[
 F_{a,\lambda}(z)=\mathbb E e^{iaUz}
 =\sum_{k\ge0}{(-a^2z^2/4)^k\over k!(\lambda+1/2)_k}.
\]
The moment formula follows from the beta integral. In Bessel notation this is Gamma(lambda+1/2)(2/(az))^(lambda-1/2) J_(lambda-1/2)(az), interpreted by the entire series. Thus lambda=1 gives sinc, lambda=1/2 gives J_0, lambda=3/2 gives normalized J_1, and all lambda>0 are included.

For monic real degree-N Q with roots r_j, let S(Q)=sum |r_j-mean(r)|^2. The universal smoothing radius E_N(F) is the supremum of s for which all such inputs with S<=s have only real output roots F(D)Q.

## Theorem

1. F_(a,lambda) belongs to the Laguerre--Pólya class, normalized by F(0)=1, and
\[
 \boxed{\lim_{N\to\infty}E_N(F_{a,\lambda})=2a^2.}
\]
In fact for each C<infinity and epsilon>0, all sufficiently large N and every centered real Q_N with S(Q_N)<=C and all nonreal roots of height <=a-epsilon have simple real outputs. In particular S<=2(a-epsilon)^2 suffices uniformly. For each b>a, the fixed spike inputs x^(N-2)(x^2+b^2) have nonreal outputs for all sufficiently large N.

2. More precisely, for centered Q_N with S<=C define the reversed input product f_N(w)=product(1-r_j w). Along any locally uniformly converging subsequence f_N->f, suppose no limiting nonzero input spike has imaginary part a or -a, equivalently f has no zero on either circle
\[
 \left|w\mp {i\over2a}\right|={1\over2a}.
\]
Let m count the upper-half-plane limiting input roots xi with Im xi>a, with multiplicities (a finite number). Then for all sufficiently large N in that subsequence, F(D)Q_N has exactly m nonreal conjugate pairs, whose upper roots tend as multisets to xi-ia; all other N-2m roots are simple real. Without the noncritical assumption, convergence of nonreal outlier counting measures on compact subsets of the upper half-plane still holds, but exact near-axis counts are not asserted.

3. The same sharp universal limit 2a^2 holds after multiplication of this F by any normalized real-rooted polynomial symbol and any real exponential shift e^(bz). No assertion of the same radius for arbitrary infinite LP multiplicative perturbations is made.

All statements are in unscaled root coordinates. Unlike a result only about the empirical zero distribution, the noncritical theorem counts every single nonreal root and gives simplicity of the entire real bulk, including roots escaping to infinity.

## 1. An elementary recurrence and its interlacing

Put P_k(x)=F(D)x^k=E(x+iaU)^k, monic real. For x=a cot(theta), 0<theta<pi, put t=cos(theta), s=sin(theta)>0. Then
\[
 P_k(x)=(x^2+a^2)^{k/2}p_k(t),\qquad
 p_k(t)=\mathbb E(t+i\sqrt{1-t^2}U)^k .
\]
The latter is an ordinary real polynomial in t since only even powers of U survive. These are normalized Gegenbauer polynomials. For completeness, derive their recurrence directly, without using any special-function zero theorem. Let z=t+is u in the integral. The algebraic identity
\[
 (k+2\lambda)z^{k+1}-2(k+\lambda)t z^k+k z^{k-1}
 =k s^2(1-u^2)z^{k-1}+2\lambda is u z^k
\]
is obtained by using z^2-2tz+1=s^2(1-u^2). Integration by parts of (1-u^2)^lambda z^k over [-1,1] has zero boundary term since lambda>0. Multiplying its derivative by is shows the expectation of the right-hand side vanishes. Thus
\[
 (k+2\lambda)p_{k+1}=2(k+\lambda)t p_k-k p_{k-1},
 \qquad p_0=1,\quad p_1=t.                               \tag{1}
\]
The leading coefficient is positive by induction, p_k(1)=1 and p_k(-1)=(-1)^k. At the zeros of p_k the recurrence gives p_(k+1) as a negative constant times p_(k-1), so the interlacing signs and endpoints force exactly k+1 simple zeros in (-1,1), strictly interlacing those of p_k. This is an elementary induction starting at k=1. Hence each P_N has N simple real roots, since x=a cot(theta) bijects theta in (0,pi) with the real line.

To see F is LP, reverse these real-rooted P_N, scaling the reversed variable by 1/N. The resulting polynomials have coefficients [z^j]F times (N)_j/N^j. They are real-rooted and tend locally uniformly to F by dominated convergence of the entire power series, since (N)_j/N^j<=1. This is exactly the defining LP approximation. Alternatively the classical real-zero property of Bessel functions gives the same conclusion.

## 2. Uniform transfer of arbitrary bounded-energy inputs

Translate each input to its real root mean; F(D) commutes with real translations. For centered Q_N,
\[
 f_N(w)=\prod(1-r_jw)=\sum_{j=0}^N b_{N,j}w^j,\quad
 b_{N,0}=1,\quad b_{N,1}=0 .
\]
The centered-product bound
\[
 |f_N(w)|\le \exp(C|w|^2/2),\qquad
 |b_{N,j}|\le(e C/j)^{j/2}\quad(j>=2)
\]
follows from |(1-v)e^v|<=exp(|v|^2/2), using sum r_j=0, then Cauchy's estimate optimized over the radius. In particular f_N is a normal family. Each limit is entire, real on the real axis and f(0)=1. Its nonzero zeros are reciprocals of the nonzero limiting input spikes, with multiplicities: for every compact disk avoiding 0 this is the usual Rouché/Hurwitz correspondence, applied to f_N and the reciprocal coordinate. Input root counts away from 0 are bounded by C/epsilon^2, so the limiting spikes have no accumulation except possibly 0. No assertion about a preferred ordering of the roots is necessary.

The output is R_N=sum b_(N,j) P_(N-j). Divide by (x^2+a^2)^(N/2); for real x=a cot(theta) this becomes
\[
 {\cal R}_N(\theta)=\sum_{j=0}^N b_{N,j}(s/a)^j p_{N-j}(t).
\]
Using (1) backwards, represent p_(N-j) by a two-coordinate row v_(N,j) in the basis (p_N,p_(N-1)):
\[
 v_0=(1,0),\quad v_1=(0,1),\quad
 v_j={2(k+\lambda)\over k}t v_{j-1}-{k+2\lambda\over k}v_{j-2},
 \qquad k=N-j+1>=1 .
\]
All coefficients of the recurrence are uniformly bounded on |t|<=1, since lambda is fixed and k>=1. Thus |v_j|<=K_lambda^j uniformly in N,t for an absolute K_lambda depending on lambda. The superexponential coefficient bound ensures uniform summability of the transfer even with all N terms and any fixed a>0. Define real rows
\[
 (A_N(\theta),B_N(\theta))=\sum_{j=0}^N b_{N,j}(s/a)^j v_{N,j}(t).
\]
Then \({\cal R}_N=A_N p_N+B_N p_{N-1}\), an exact identity at all interior theta.

For fixed j the backwards recurrence converges uniformly to v_j=2t v_(j-1)-v_(j-2). Evaluated against (1,e^(i theta)) this limit is e^(ij theta), by the elementary circle recurrence. Consequently for any positive rho_N->1,
\[
 W_N(\theta):=A_N+B_N\rho_N e^{i\theta}
 \longrightarrow f\left({\sin\theta\over a}e^{i\theta}\right)
                                                               \tag{2}
\]
uniformly on [0,pi] along f_N->f. Indeed the fixed finite number of transfer coefficients converge uniformly, and the remaining tails of both sides tend to zero uniformly by the same superexponential bound. Note the endpoints W_N(0)=W_N(pi)=1 exactly, because s=0 and the zeroth coefficient is 1.

## 3. Phase winding counts the entire real bulk

Choose rho_N=1+1/N. The strict >1 is important at the endpoints, where both normalized Gegenbauer polynomials have absolute value 1. Let
\[
 Z_N(\theta)=p_{N-1}(\cos\theta)-\rho_N e^{-i\theta}p_N(\cos\theta).
\]
It never vanishes: in the interior its imaginary part is rho_N sin(theta)p_N, and p_N,p_(N-1) have no common root. At theta=0 its real value is 1-rho_N<0; at pi its real value is (-1)^N(rho_N-1)!=0.

Its argument change from 0 to pi is exactly -(N+1)pi. In detail, begin at argument pi. As theta increases, the zeros of p_N(cos theta) are encountered in decreasing t order. At these zeros p_(N-1) is alternately positive and negative, starting positive, by interlacing and its positive leading coefficient. Between successive zeros the imaginary part of Z has alternating strict signs. Hence its continuous argument at the j-th p_N zero is -(j-1)pi, and at the final endpoint it is -N pi. These half-plane constraints exclude extra windings; the total is as stated.

The closed path w(theta)=sin(theta)e^(i theta)/a is the circle centered i/(2a) of radius 1/(2a), oriented counterclockwise, tangent to zero. Its interior corresponds by reciprocal inversion to input spikes with imaginary part <-a; f has real coefficients so their number equals m, the number above a. In the noncritical case f is nonzero on the circle. From uniform convergence (2), W_N is nonzero and has the same winding as f(w(theta)), namely m by the argument principle, with total continuous argument change 2m pi. The fact w=0 at the endpoints is harmless since f(0)=1.

Now the exact scalar identity
\[
 \Im(W_N Z_N)=\rho_N\sin\theta\,(A_N p_N+B_N p_{N-1})
 =\rho_N\sin\theta\,{\cal R}_N
\]
shows that every interior crossing of an integer multiple of pi by the argument of W_N Z_N gives a real output root. That product is nonvanishing and its endpoints are nonzero real. Its argument changes by -(N+1-2m)pi, giving at least N-2m distinct interior real roots by the intermediate value theorem. The transformation x=a cot(theta) bijects the interior to the whole real line, so no additional endpoint approximation or far-root estimate is needed. This is the global count.

## 4. Exterior root convergence and the exact total count

As in the cosine-product paper, the endpoint moment argument gives local uniform convergence of the upper-half-plane Cauchy transforms
\[
 G_N(z):={P_N'(z)\over NP_N(z)}
 ={P_{N-1}(z)\over P_N(z)}\longrightarrow {1\over z+ia}.
                                                               \tag{3}
\]
For clarity, P_N(iy)=i^N E(y+aU)^N for y>0. The positive endpoint y+a has positive mass in every neighborhood; the negative part has absolute supremum strictly smaller. Ratios of consecutive positive moments tend to y+a by tilting the law by the previous moment (mass outside an endpoint neighborhood decays exponentially). The negative contributions are exponentially negligible for either parity. Thus (3) holds on the positive imaginary axis. Since P_N is real-rooted, |G_N(z)|<=1/Im(z); normality and the analytic identity theorem give (3) locally uniformly in the upper half-plane.

For every fixed j, P_(N-j)/P_N converges locally uniformly there to (z+ia)^(-j). One direct proof uses P_N^(j)=(N)_j P_(N-j): the ratio is the mean of products of j distinct entries (z-r)^(-1), where r are roots of P_N. Replacing the distinct ordered sampling with independent sampling changes the average by O_j(1/N) on each compact away from the real axis (the collision probability is O_j(1/N)). The independent average is G_N^j, so (3) proves the limit. The exact distinct-sampling expression also gives the uniform bound
\[
 |P_{N-j}(z)/P_N(z)|\le (\Im z)^{-j}
\]
for every 0<=j<=N. Thus the centered superexponential coefficient bound, again including all degrees, gives
\[
 {R_N(z)\over P_N(z)}
 \longrightarrow f\bigl(1/(z+ia)\bigr)                       \tag{4}
\]
locally uniformly in the upper half-plane. The limit's zeros are precisely the xi-ia for upper limiting spikes xi with Im xi>a; multiplicity is preserved by the injective analytic change of variable there. The image of the upper half-plane is the interior of the lower tangent circle, as is also seen from the denominator-cleared identity for z=x+iy,
\[
 (2ax)^2+(x^2+y^2-2ay)^2-(x^2+y^2)^2
 =4a(x^2+y^2)(a-y).
\]
Rouché on disjoint disks around the finitely many indicated zeros gives the corresponding m nonreal upper roots (with multiplicities), and the complement of the disks in each compact contains no others for sufficiently large N. This proves local convergence even in the critical case. In the noncritical case, conjugation gives m lower roots and Section 3 gives at least N-2m distinct real roots. Degree N forces exactly those nonreal roots, all others simple real. This proves Theorem 2.

## 5. Sharp universal radius and finite LP perturbations

If all nonreal input roots have height <=a-epsilon and bounded centered energy, no normal-family limit can have a reciprocal zero on or inside either tangent circle: every reciprocal zero would correspond by Rouché to a limiting input spike with height at least a. Thus m=0 and Theorem 2 guarantees simple real outputs uniformly for sufficiently large N. To see the uniformity, a contrary sequence would have a locally uniformly converging subsequence of f_N, on which the theorem forces simplicity, a contradiction. Energy <=2(a-epsilon)^2 implies the height bound by the conjugate-pair energy inequality. This gives liminf E_N>=2a^2.

For Q_N=x^(N-2)(x^2+b^2), b>a, f_N=1+b^2w^2 identically. Equation (4) has a limit zero at i(b-a)>0, and Rouché gives a nonreal output for every sufficiently large N. Its centered energy is 2b^2. Let b decrease to a to prove limsup E_N<=2a^2.

For a normalized finite real-rooted polynomial symbol G, factor it into finitely many factors 1+alpha D with alpha real nonzero. These preserve real-rootedness (ordinary derivative interlacing), giving E_N(GF)>=E_N(F). To prove the matching upper, let P_N^(new)=(1+alpha D)P_N, real-rooted. Its normalized logarithmic derivative is
\[
 G_N^{new}=G_N+{1\over N}{\alpha N G_N'\over 1+\alpha N G_N}.
\]
On every compact in the upper half-plane the limit 1/(z+ia) of G_N is nonzero; the correction tends uniformly to zero by local uniform derivative convergence. Induct over the finitely many factors to retain (3), then the same quadratic input obstruction applies. Finally e^(bD) merely translates output roots, and commutes with the other operators, so the universal energy radius is unchanged. This proves Theorem 3.

## Checks, prior art, next questions

The beta integral recurrence and normalized Gegenbauer family are classical. The special-function real-zero property, Appell Cauchy moment limit for such measures, and real-root preservation of LP symbols are not claimed new. The proof here provides a uniform two-coordinate transfer for arbitrary bounded centered energies, a tangent-circle winding count including the far real bulk, and a matching full exterior count; no cosine factorization of the Bessel symbol is assumed. The earlier finite-type cosine proof gives an independent proof for lambda=1. This result includes all positive beta exponents lambda, e.g. J_0 and J_1, and finite LP perturbations.

[AppellBeta93.lean](../sims/AppellBeta93.lean), Lean 4.36.0-rc2 with warningAsError true, checks nine generic ordered-field scalar identities/inequalities for the recurrence integrand, circle recurrence, exact imaginary-part phase identity, reciprocal-disk map and beta coefficient relation. All nine depend only on propext, Classical.choice, Quot.sound. Integration by parts, interlacing, analytic normality, phase winding, Rouché and uniform tail estimates are prose proofs.

Scope: new companion result for Durán's open-ended converter subclass, not a separately counted verified original. Definitive literature priority and independent review remain necessary. The previous classical strip references in the cosine paper apply as background. Open: a sharp lower bound for all compact symmetric LP characteristic functions; general convolutions of beta families; critical spike transitions; finite-N exact beta extremizers. The compact-support endpoint upper bound alone does not establish a lower bound outside the proved classes.
