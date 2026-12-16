# Sharp finite-type cosine-product energy radius, exact outliers and one-cosine extremizers (A93)

Status: new author-level analytic theorems; independent review and scoped priority check pending. Companion to [centered energy](appell-energy-and-quadratic-tests-agent93.md) and [Gaussian sharp radius](gaussian-energy-outliers-agent93.md). The classical zero-strip inequality of Pólya/de Bruijn is prior art, not claimed new. The improvement here uses the bounded *centered total squared complex-root energy* to obtain asymptotic additive imaginary displacement rather than root-strip quadratic displacement. All theorems below are proved directly, not inferred from a simulation.

For a normalized real symbol F define S(Q)=sum |z_j-mean(z)|^2 and E_N(F) as the universal radius of all-real outputs F(D)Q for monic real degree-N Q with S(Q)<=E_N (understood as a supremum). Let C_a=cos(aD), a>0. More generally let C_(a,beta)=cos(aD+beta)/cos(beta), for real beta with cos(beta)!=0; this is also degree-preserving and monic-preserving.

## Theorem A: additive, not quadratic, sharp smoothing

Let F(z)=product_(j=1)^k cos(a_j z+beta_j)/cos(beta_j), a_j>0, cos(beta_j)!=0, and A=sum a_j. Then
\[
 \lim_{N\to\infty} E_N(F)=2 A^2 .
\]
For every epsilon in (0,A), all degree-N inputs with S(Q)<=2(A-epsilon)^2 have simple real outputs for sufficiently large N, uniformly over such inputs. For b>A the explicit inputs x^(N-2)(x^2+b^2) have nonreal outputs for all sufficiently large N.

If instead F(z)=product_(j>=1) cos(a_j z), a_j>0, sum a_j^2<infinity, then with A=sum a_j (possibly infinity),
\[
 \boxed{\lim_{N\to\infty} E_N(F)=2A^2,}
\]
including infinity. Hence these Gaussian-free Appell symbols yield converters exactly when sum a_j diverges. In particular sinc(a z)=sin(a z)/(a z)=product_(j>=1) cos(a z/2^j) has exact limiting radius 2a^2; finite products of sinc and cosine factors also obey the additive half-width law. The ordinary de Bruijn strip bound alone gives only 2 sum a_j^2 for a cosine product, which can be much smaller.

## Theorem B: finite-product nonreal outliers

Take any sequence Q_N of monic real inputs, center at their real root means, and assume S(Q_N)<=C for a constant C. Along any subsequence where the multisets of upper-half-plane roots converge locally as counting measures to a locally finite multiset Xi, apply the finite product in Theorem A. The upper-half-plane output multisets converge locally to
\[
 \{ \xi-iA : \xi\in \Xi,\ {\rm Im}\xi>A\},
\]
with multiplicities. Such subsequences always exist: on every compact subregion away from the real axis the root count is bounded by the energy and all roots lie in a fixed disk. If Xi has no point of imaginary part A, and m counts the points with Im xi>A with multiplicity, then eventually exactly m conjugate pairs of output roots are nonreal, tending to the indicated shifted roots and their conjugates; the other N-2m roots are simple real. No conclusion of exact near-axis counts is claimed at a critical spike height A. The normalization is unscaled root coordinates, not sqrt(N)-scaled Gaussian coordinates.

## 1. Single-step algebra, phase count and bounded real mass

For the unnormalized shifted cosine operator,
\[
 \cos(aD+\beta)Q(z)=
 \tfrac12\{e^{i\beta}Q(z+ia)+e^{-i\beta}Q(z-ia)\}.
\]
It suffices to study its roots; the normalization by cos(beta) only changes a nonzero constant.

For a real root u and z=x+iy with y>0, the squared moduli of z+ia-u and z-ia-u differ by 4ay>0. For a conjugate pair u+-iv, the squared moduli of the two-factor products differ by
\[
 8ay((x-u)^2+y^2+a^2-v^2).
\]
This follows by expanding the two products of squared distances. Thus if the bracket is positive for every nonreal pair, |Q(z+ia)|>|Q(z-ia)| and z cannot be an output root. In particular any nonreal output lies in one of the disks (x-u)^2+y^2<=v^2-a^2 corresponding to nonreal input pairs with v>=a. This is the classical de Bruijn-type comparison; in particular real-rooted inputs stay real, and the strip shrinks from height r to sqrt(max(r^2-a^2,0)). If input nonreal roots are in a fixed rectangle, the output nonreal roots are in a fixed (possibly larger horizontally) rectangle, regardless of how far out the real input roots lie.

For a real x, factor out all zeros of Q(x+ia) lying on the real axis, with multiplicity:
\[
 Q(x+ia)=D(x)\widetilde Q(x),\quad D\in\mathbb R[x]\text{ monic}.
\]
Let b=deg D and m be the number of input roots above height a. Every factor x-u+i(a-v) of the remaining polynomial has continuous argument on the real line. Its total phase variation from -infinity to +infinity is -pi for v<a and +pi for v>a. Consequently the phase of e^(i beta) tilde Q changes by -(N-b-2m)pi. Whenever this integer is nonnegative, the real part has at least N-b-2m distinct real zeros, by crossing the half-integer multiples of pi (the endpoint phases are not such multiples since cos(beta)!=0). The D factor adds b real roots counted with multiplicity, even when some coincide. Thus the output has at most m nonreal conjugate pairs. When m=0 and b=0, every factor phase is strictly decreasing, so all N zeros are simple real.

We also need a positive proportion of real output roots in a bounded interval. Suppose at least cN input roots lie in |Re z|<=R, |Im z|<=a/2, and only boundedly many input roots have Im z>a. Choose a fixed R'>R+a+1. On [-R',R'] each of the cN designated factors loses a uniformly positive amount of phase, every other factor below the line contributes nonpositively, and each factor above the line adds at most pi. Thus the phase of e^(i beta) tilde Q loses at least c' N-O(1), so its real part, and hence the output, has at least c''N-O(1) distinct real zeros in that interval. The constants can depend on c,R,a but not the degree. This argument remains valid if many input roots are small nonreal conjugate pairs.

## 2. Additive imaginary displacement in large degree

For a fixed shift a, consider a sequence Q_N satisfying:
- all nonreal roots stay in a fixed bounded rectangle;
- at most a bounded number have Im z>a;
- at least cN roots are in a fixed bounded rectangle with |Im z|<=a/2.

These hypotheses hold for a centered bounded-energy sequence, since every root has bounded modulus and the number with |Im z|>a/2 is O(1). They hold also for each successive fixed shift after the first: Section 1 gives a fixed bound on the number of nonreal output roots, a bounded nonreal rectangle, and a positive fraction of real roots in a bounded interval.

For any compact K in the upper half-plane avoiding the shifted upper-root limit points, compare Q_N(z-ia)/Q_N(z+ia) uniformly for z in K, or on closed contours around the shifted points disjoint from them. Every real input factor has modulus ratio <1. Every conjugate pair of height v<=a has product ratio <1 by the bracket identity. The boundedly many pairs with height v>a have uniformly bounded numerator and a denominator bounded away from zero on such a K or contour, provided the shifted input roots avoid it. Moreover the cN designated roots give a uniform strictly smaller factor: for each designated real root or designated conjugate pair, compactness of z, bounded real parts, and v<=a/2 yield modulus ratio <=q<1. They account for at least cN/2 such real factors or pairs. Therefore
\[
 \sup_{z\in K}|Q_N(z-ia)/Q_N(z+ia)|\le C_K q^{cN/2}.
                                                               \tag{1}
\]
For the above-a pairs, denominators stay separated since a lower-half-plane input root cannot make Q_N(z+ia) vanish in the upper half-plane; only the indicated upper input spikes can. This proof works for arbitrary many small complex roots below a, not just for a real background.

It follows from Rouché on small disjoint disks around each shifted limit point that the nonreal output counting measures converge locally to the input measure translated by -ia and restricted to the upper half-plane. The converse follows on the complement of such disks in any compact region by (1). For input sequences with bounded root count away from the axis this statement is precise by taking contours avoiding the locally finite multiset and using convergence of the corresponding counts for Q_N(z+ia). Induction gives the local statement of Theorem B for the entire product. For the last step, if no initial limit point has height A, there is a uniform gap from A among the relevant boundedly many points. The input to the last step then has eventually exactly m roots above its shift height and no root on that height: this follows from local convergence and bounded nonreal rectangle, since the height of the last shift is strictly positive. Section 1 gives at most m nonreal pairs, while Rouché gives at least m. Its no-on-line phase count gives N-2m distinct real roots, accounting for the remaining degree. This proves their simplicity.

For the universal lower radius we can use an even simpler consequence that does not require the noncritical assumption. Denote the maximal nonnegative imaginary part of a polynomial's roots by M(Q), zero when all are real. Along sequences satisfying the hypotheses above, (1) gives
\[
 \limsup M(C_{a,\beta}Q_N)
 \le \max(\limsup M(Q_N)-a,0).                             \tag{2}
\]
Indeed, if an output root violated this bound by a fixed positive margin, its imaginary part would be bounded below by a positive constant, and its shifted position z+ia would lie strictly above all input roots by a fixed margin on that subsequence. The nonreal rectangle bounds its real part, so the same comparison (1) holds there, a contradiction. No uniform assertion for general unconcentrated input polynomials is being made.

Now S<=2(A-epsilon)^2 implies M(Q_N)<=A-epsilon because a nonreal root and its conjugate each contribute at least v^2 after real centering. Apply (2) to the first k-1 shifts. The remaining maximal imaginary height is eventually strictly below a_k, since its limsup is <=max(a_k-epsilon,0)<a_k. The last shift therefore gives simple real roots. Uniformity follows by contradiction along any sequence of violating degrees and inputs. This proves the finite-product lower bound in Theorem A.

## 3. Sharp upper bound via Cauchy transforms and endpoint concentration

For F normalized, write P_N=F(D)x^N. For every finite shifted-cosine product it is monic real-rooted by Section 1. Expand the symbol as a finite sum of exponentials
\[
 F(z)=\sum_{t\in[-A,A]} c_t e^{itz}.
\]
The coefficient c_A is nonzero (each a_j>0 and the maximum exponent is chosen uniquely); all other t have |y+t|<y+A for any y>0. Thus
\[
 P_N(iy)=i^N\sum_t c_t(y+t)^N,\qquad
 {P_{N-1}(iy)\over P_N(iy)}\longrightarrow {1\over i(y+A)}.
\]
The normalized logarithmic derivative G_N=P_N'/(NP_N)=P_(N-1)/P_N is the Cauchy transform of the empirical real-root measure, and has modulus <=1/Im(z) in the upper half-plane. By normality and the identity theorem, convergence on the positive imaginary axis implies local uniform convergence
\[
 G_N(z)\longrightarrow {1\over z+iA}.
\]
Equivalently the unscaled empirical roots converge weakly to the centered Cauchy distribution of parameter A; only the transform limit is needed.

Now for b>A, use Q_N=x^(N-2)(x^2+b^2), S=2b^2. The output divided by P_N in the upper half-plane is
\[
 1+b^2 {P_N''\over N(N-1)P_N}
 =1+b^2\left({N\over N-1}G_N^2+{G_N'\over N-1}\right)
 \longrightarrow 1+{b^2\over(z+iA)^2}.
\]
The limit has a zero at i(b-A) in the upper half-plane; Rouché on a small disk yields a nonreal output for all large N. Let b decrease to A to prove the sharp upper bound.

For infinite products with sum a_j^2<infinity, local uniform convergence of the product follows by the quadratic tail expansion of log cos. Every finite product preserves reality, and convergence in a fixed degree of the differential operators follows from convergence of Taylor coefficients. Thus the infinite product and every tail preserve reality. For each finite partial product with sum A_k, the finite lower theorem gives liminf E_N(F)>=2 A_k^2, proving divergence if A=infinity and the desired lower bound otherwise.

If A<infinity let T=sum a_j epsilon_j for independent symmetric Rademacher variables. The series converges absolutely, its law is symmetric supported on [-A,A], with A in its support: for every delta>0 require sufficiently many initial signs +1 and use the small absolute remaining tail. The symbol is F(z)=E exp(iTz), and P_N(iy)=i^N E(y+T)^N. For y>0 put Y=y+T, M=y+A>0. The positive part Y_+ has moments whose consecutive ratio tends to M: tilt by Y_+^(N-1), and the probability of Y<=M-delta is exponentially small by the positive mass in [M-delta/2,M]. The negative part contributes exponentially less, since sup(-Y)_+<=max(A-y,0)<M. Hence E Y^N/E Y^(N-1)->M, including odd N. The same normal-family and quadratic obstruction argument proves the sharp upper bound. This establishes Theorem A. The endpoint-concentration upper argument in fact applies to every compact symmetric probability law of support half-width A whose characteristic function is LP; the lower result is proved here only for the cosine-product class.

## Theorem C: exact single-cosine radius and parity correction

Scale a to 1. For every even N>=2, E_N(cos z)=2, and the unique minimum collision input up to translation is x^(N-2)(x^2+1). For all sufficiently large odd N, every minimum-energy collision input is, up to translation and reflection,
\[
 Q=x^{N-2}((x-u)^2+v^2).
\]
There is an exact one-variable characterization: put n=N-2 and, for theta near 0,
\[
 x=\tan((\pi/2+\theta)/n),\quad w={n\over1+x^2},\quad M=\cos^2\theta+w,\quad
 d=-{\sin\theta\cos\theta\over M},\quad
 k={\sin^2\theta(\cos^2\theta+2w)\over M^2}.
\]
Define J(theta)=2+2k+2(n/N)(x-d)^2. There is a unique minimum stationary point theta_N near 0 (in the shrinking interval |theta|<=C n^(-1/2) for sufficiently large absolute C), and the radius and minimizing parameters are
\[
 E_N(\cos z)=J(\theta_N),\quad
 u=x-d,\quad v=\sqrt{1+k}.
\]
In particular theta_N=-pi/(2n)+O(n^(-2)) and
\[
 \boxed{E_N(\cos(a z))=a^2\{2+\pi^2/(2N^2)+O(N^{-4})\}
        \quad (N\ {\rm odd},\ N\to\infty).}
\]
The order N^-3 terms cancel. The extremal output has one double real root and N-2 simple real roots. The proof does not give a numerical cutoff for the odd formula; it is not asserted for all small odd N.

## 4. Collision reduction for one cosine

The collision-minimum argument of the Gaussian paper applies verbatim to this operator: cos D has constant symbol term 1, so it is invertible on each finite-degree polynomial space; cos D x^N has simple real roots by the phase argument of Section 1. Bounded centered energies are compact in root-coefficient space. Any nonreal output can be approached along radial input contraction from x^N, producing a repeated real output at lower energy. Conversely perturb any repeated real output into a nonreal output and apply the inverse operator. Thus E_N is the attained least collision energy, and its minimizing outputs are all-real with a repeated root.

If S<2, every nonreal root has imaginary height strictly <1, so cos D gives simple reality. At S=2 a collision requires a pair u+-i; the energy equality after centering forces every other root to coincide with the pair's real part. Then Q=x^n(x^2+1) after translation, and
\[
 (\cos D)Q=x\,\Re[(x+i)^n(x+2i)] .
\]
For even N, n is even, the real part factor vanishes at 0 and its derivative is nonzero, giving a double root. This gives the exact even result and uniqueness. The remaining roots are simple by phase count after factoring out x at the shifted polynomial (no root above height 1), or the direct phase computation below.

For odd N>=5 take x_0=tan(pi/(2n)), and Q=x^n((x-x_0)^2+1). Then (x_0+i)^n is real, so the output has a repeated root at x_0. Its energy is 2+2(n/N)x_0^2=2+O(N^-2), giving a collision upper bound. At any minimum choose a conjugate pair with v>=1 (necessary by strict strip/phase argument); translate the remaining n roots to their own real mean zero. Let Q_0 be their monic polynomial, S_0 their energy, and write Q=Q_0((x-u)^2+v^2). Put k=v^2-1>=0. The energy split gives
\[
 S=2+S_0+2k+2(n/N)u^2 .
\]
All three nonconstant contributions are nonnegative, so S_0=O(N^-2), k=O(N^-2), u=O(N^-1). In particular all background roots have modulus O(N^-1).

At a real collision location x write C(x)=Q_0(x+i), phi=arg C, c=cos phi, s=sin phi, w=-phi'>0, d=x-u. The argument exists locally without zeros because the background roots are strictly below the shift line; w is a sum of positive Lorentzian terms. The output divided by |C| is c(d^2+k)-2s d. Its value and derivative at a double zero satisfy
\[
 c(d^2+k)-2sd=0,\qquad
 sw(d^2+k)+2cd+2cwd-2s=0 .
\]
Solving the linear system in d and d^2+k (determinant has nonzero factor c^2+w) gives exactly
\[
 d={sc\over c^2+w},\qquad
 k={s^2(c^2+2w)\over(c^2+w)^2}.                            \tag{3}
\]
These formulas are also sufficient, including c=0. They imply d^2<=k, hence x=u+d=O(N^-1) for every minimizing collision.

We now remove the entire background by a strict energy comparison. Because its centered roots r_j have sum zero and squared moduli sum S_0, uniformly for |x|<=C/N,
\[
 C(x)=(x+i)^n\exp\left(\sum_j\log(1-r_j/(x+i))\right).
\]
The logarithm sum and its first derivative are O(S_0) (the linear term vanishes and the series of higher terms is absolutely bounded by a constant times S_0). Thus c,s differ by O(S_0) from their pure background values, and w differs from w_0=n/(1+x^2) by O(S_0). In (3), w is of order n; derivatives of these rational functions with respect to c,s are O(1/n) uniformly for bounded c,s, and with respect to w are O(1/n^2). Comparing with Q_0=x^n at the same x therefore changes d,k by O(S_0/n). The new k is nonnegative and v^2=1+k is feasible, and (3) ensures a collision at that same x. The energy changes by
\[
 S_{\rm pure}\le S-S_0+C S_0/n
\]
since u=x-d=O(1/n) and the new u differs by O(S_0/n). This contradicts minimum energy if S_0>0 for all sufficiently large odd N. Thus every minimizer has pure background.

## 5. Exact minimizer and odd parity asymptotics

For Q_0=x^n, phi=n(pi/2-arctan x), w=n/(1+x^2). At a minimum, k=O(N^-2) and w of order n imply s^2=O(N^-1) in (3). Therefore |d|=O(N^-3/2), while the energy upper bound gives |u|<=x_0. Hence |x|<=x_0+O(N^-3/2). Since n is odd, the condition sin^2 phi=O(N^-1) implies that, after reflection, theta=n arctan x-pi/2=O(n^-1/2). The parameters in Theorem C now follow directly from (3).

All x in this neighborhood give feasible pure collision inputs, so a minimizing theta must be stationary. In |theta|<=C n^-1/2 we have w=n+O(n^-1), w'=O(n^-1), w''=O(n^-1), x'=1/n+O(n^-3), x''=O(n^-3) (derivatives in theta). Differentiating the explicit formula for k shows k''=4/n+O(n^-2) uniformly there: expand the smooth denominators w+cos^2 theta=n+O(1), their first/second derivatives are bounded, and the leading numerator sin^2 theta has second derivative 2+O(n^-1). Similarly d and its first two derivatives are O(1/n), and x=O(1/n). Thus
\[
 J''=8/n+O(n^{-2})>0
\]
uniformly on the localization interval. At theta=0, k'=0, d=0, d'=-1/(1+w), so
\[
 J'(0)=4(n/N)x_0(x'(0)+1/(1+w_0))=4\pi/n^2+O(n^{-3}).
\]
The strict convexity gives uniqueness of the stationary point in the localization interval, and existence follows from the minimum already established. The mean-value theorem gives theta_N=-pi/(2n)+O(n^-2). Taylor's theorem then gives
\[
 J(\theta_N)-J(0)=-\pi^2/n^3+O(n^{-4}).
\]
Since J(0)=2+2(n/N)tan^2(pi/(2n))=2+pi^2/(2Nn)+O(n^-4), the N^-3 contributions cancel on replacing n=N-2, proving the claimed asymptotic.

Finally for these parameters theta_N=O(n^-1), |s|=O(n^-1), |c|=1+O(n^-2), d=O(n^-2), k=O(n^-3), and w is of order n. Differentiating c(d^2+k)-2sd twice in the physical x variable with u,v fixed, using phi'=-w and phi''=O(1) near x=O(n^-1), gives the leading term 4cw+2c, with all other terms O(n^-1). Hence the repeated root is exactly double. For odd large N, k>0 since theta_N!=0. The shifted polynomial has exactly one root above the real line and no real-line root, so its phase count gives at least N-2 real sign-changing zeros. They are distinct from the exactly-double root; degree counting gives exactly N-2 other simple real roots. To justify the sign-changing count, choose the consecutive half-integer phase levels between the two limiting endpoint phases, and sample the intervening integer phase levels in their order of crossing; real-part signs alternate, so each resulting disjoint interval contains a sign-changing root. For the even extremizer k=d=s=0, c=+-1, the normalized real-part second derivative is 4cw+2c!=0. Factoring its single shifted real-line root x leaves a degree-(N-1) polynomial all of whose shifted zeros are strictly below the real axis; the strictly monotone phase gives N-1 simple real roots, one at x=0, so restoring the factor gives the asserted double root and all others simple. N=2 follows directly by cos D(x^2+1)=x^2. Scaling a establishes the dimensional factor a^2.

## Scope, checks and prior art

Classical complex zero-strip reduction is discussed in David A. Cardon, *Complex zero strip decreasing operators*, J. Math. Anal. Appl. 426 (2015), DOI 10.1016/j.jmaa.2015.01.026 (preprint https://arxiv.org/abs/1401.0237), Lemma 3.3; its quadratic strip shrink is prior. The factor-modulus proof also appears in de Bruijn-type results. The new claims here concern bounded centered energy, additive large-degree displacement, exact outlier counts, sharp cosine-product radii and the odd-degree collision minimization. A targeted search found strip results but no matching sharp energy or extremizer statement; comprehensive priority check pending.

[AppellCosine93.lean](../sims/AppellCosine93.lean), Lean 4.36.0-rc2 with warningAsError true, checks eight exact generic ordered-field scalar identities/inequalities for the real and paired modulus comparisons, strict strip criterion, singularity-free collision equations and converse, k>=d^2, and energy split. All eight depend only on propext, Classical.choice, Quot.sound. The analytic phase, compactness, Rouché, product limit and extremal derivative estimates are prose proofs.

High-precision exploratory scalar checks (mpmath, 50 digits; not used in proof) give N^2(J(theta_N)-2) about 4.937066 at N=101, 4.934825 at N=1001, 4.93480243 at N=10001, versus pi^2/2=4.93480220. The N^4 scaled residual is bounded numerically in these checks, consistent with the exact cancellation proved above. No new verified-original count; the open-ended converter subclass is the scope. Independent review requested. Open: a uniform sharp formula for compactly supported LP characteristic functions beyond cosine products; exact all-small-odd radius and effective cutoff; critical height behavior; sharp radii for general Gaussian-free canonical tails.
