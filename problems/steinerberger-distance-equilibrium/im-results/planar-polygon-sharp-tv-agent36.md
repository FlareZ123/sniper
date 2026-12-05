# Sharp total-variation divergence on planar polygons at p=1 (and a neighborhood)

Agent 36, 2026-12-05, issue #4020. Author proof, independent review and exact scoped priority pending. No new complete-original count. This settles the missing sharp lower-TV exponent for the original square and triangle at p=1, not just smooth approximations to them.

## Theorem

Let K be the closure of a bounded planar polygonal Lipschitz domain with finitely many straight edges and vertices, all vertex interior angles strictly between 0 and 2π. Convexity is not required. There is ε_K>0 such that for every p∈(0,2) with |p−1|<ε_K, writing s=1+p/2, b=p/2, the generalized signed distance-power optimizer u satisfies
D_K(T)=Θ(T^(−2/p)), T≥1.
For every sufficiently fine h-net X⊂K,
c T^(−2/p)≤D_X(T)≤C(h+T^(−2/p)),
and worst-case over h-nets is Θ(h+T^(−2/p)). Exact discrete optimizers have gap O(h) and TV≥c h^(−p/2); there are signed discrete approximants with gap O(h), TV≤C h^(−p/2). At p=1 these are Θ(T^−2) and h^−1/2 respectively. No exact discrete-optimizer TV upper bound is asserted.

Here E, M, Δ, q and D are as in [smooth-domain sharp rates](smooth-domain-sharp-tv-mesh-agent36.md), exact blob 3e59b552424dc674cdf72fe508155358ec36f5e9, and [Lipschitz-domain rates](lipschitz-domain-sharp-mesh-agent36.md), exact blob f84b5f0af0464af13d7e117eff108f5120f0d56d. The latter already gives all upper bounds and sharp worst-case mesh energy, as well as a weaker capacitary lower-TV exponent. It remains to prove the sharp lower. We use a nonconcentration theorem for the shape derivative at vertices based on explicit Mellin coercivity, and an elementary half-space factorization on open edges. All steps below concern the actual polygon, not an assumed uniformly smooth rounding.

## 1. Energy distortion and a boundary force measure

By the Lipschitz-domain theorem, u is the unique mass-one maximizer in H^(−s) supported in K, stationary against every supported mass-zero H^(−s) distribution, with square gap Δ(μ)=q(μ−u)^2. The norm q is equivalent to H^(−s) on mass-zero distributions of fixed compact support. Its weighted Fourier tail is Θ(1/R); in particular
∫_(R≤|ξ|≤2R)|û(ξ)|²dξ≤C R^(2s−1).
The actual distance potential U(x)=<u(y),|x−y|^p> is understood as a distributional convolution, locally represented by the cutoff multiplier P used in the preceding proofs. It is continuous (local H^s, s>1 in dimension two) and constant M on K. It is smooth off K and O(|x|^p+1) at infinity, by the compact support of u and Taylor expansion of the smooth kernel there. Put g=U−M.

For a compactly supported smooth real vector field V with flow Φ_t, define the linear functional
L(V)=(d/dt)|_(t=0) E(Φ_t#u).
This derivative exists and is the bilinear operator pairing of u with the derivative kernel
B_V(x,y)=p |x−y|^(p−2) (x−y)·(V(x)−V(y)).
Indeed the dyadic kernel distortion proof of the Lipschitz theorem applies also after one time derivative and to the first-order Taylor remainder O(t²), since all derivatives of the smooth flow matrix are bounded and its difference from I is O(t). The kernel derivatives have the same |x−y|^(p−|β|) bound with fixed compact cutoff. Thus differentiation is in operator norm H^(−s)→H^s; the displayed expression is an operator pairing, not an unjustified singular tensor-product integral. In particular L is a distribution on smooth vector fields. It is zero on fields supported in the interior or away from K, because the flow preserves K for both signs of small t and u is maximal. With V=x near K the dilation identity gives L(V)=pM>0.

In fact L is a vector Radon measure supported on the boundary. In any Lipschitz graph patch with constant inward vertical e, take nonnegative φ smooth compactly supported in the patch. The flow of φe preserves K for t≥0, so L(φe)≤0. Thus −L(φe) is a positive distribution and a locally finite positive measure. For each constant coordinate vector e_i, choose C sufficiently large so both Ce±e_i lie in the inward cone of the graph (vertical component ≥ its Lipschitz constant times horizontal magnitude). The flows of φ(Ce±e_i) also preserve K: trajectories move along this fixed direction with nonnegative speed while within the patch, and graph height cannot decrease; outside the field support the flow stops. Hence −C L(φe)≥|L(φe_i)| for nonnegative φ. Positivity of the two bounding distributions yields signed Radon measures for these components. Finitely many graph patches cover the compact boundary. Together with the interior/exterior vanishing, they give a finite vector Radon measure representing L.

We will prove L has no atom at any vertex and cannot vanish on every open edge. The key to the former is a strictly improved weighted exponent at a polygon vertex.

## 2. A homogeneous fractional operator and the critical Mellin line

In dimension two set A=(−Δ)^s, s=1+p/2, and use Fourier transform exp(−ix·ξ). In the distributional sense
A g=−c_p u, c_p>0.
To check the low-frequency issue, Δ|x|^p=p²|x|^(p−2) with no delta term (the boundary flux at radius r is O(r^p)); the latter is a Riesz kernel of order p, whose Fourier transform is a positive multiple of |ξ|^−p. Applying (−Δ)^(p/2) gives the identity, with the negative sign from −Δ. Equivalently define A on g by testing against Aφ, φ smooth compactly supported; Aφ has tail O(|x|^(−2−2s)), integrable against O(|x|^p). This gives the same identity by distributional convolution. In particular A g=0 on the open exterior of K.

At a vertex translate it to 0 and rotate. For a sufficiently small disk the interior is exactly a cone with angular interval I, length strictly between 0 and 2π; denote the complementary open angular interval by J. Choose χ smooth supported in this disk, one near 0. Put v=χg, so v is supported in the closed exterior cone and compactly supported in the plane.

We use the Mellin variable t=log r (r radial distance to this vertex), with angular coordinate θ∈S¹. For a complex z with −2<Re z<2s, the action of A on r^z e^(inθ), away from r=0, is
A(r^z e^(inθ))=C_(|n|,p)(z) r^(z−2s)e^(inθ),
C_(n,p)(z)=2^(2s) Γ((n+z+2)/2) Γ((n−z+2s)/2) / [Γ((n−z)/2) Γ((n+z+2−2s)/2)].
We only need a strip near Re z=1. Here is a derivation including the continuation convention. For n≥0 use the harmonic polynomial H_n(x)=r^n e^(inθ) and the Gaussian integral for r^(z−n) when Re z<n. Fourier transforming H_n(x) exp(−a|x|²) gives (−i)^n(2a)^−n (π/a) H_n(ξ) exp(−|ξ|²/(4a)); harmonicity eliminates lower terms. Integrating a from 0 to infinity yields, off ξ=0,
F[r^z e^(inθ)]=2^(z+2)π(−i)^n Γ((n+z+2)/2)/Γ((n−z)/2) |ξ|^(−z−2)e^(in arg ξ).
Initially this is verified on tests away from zero in the locally integrable range; analytic continuation of homogeneous distributions gives it throughout the stated strip. Apply |ξ|^(2s) and divide by the coefficient at exponent z−2s. Terms at exceptional exponents supported at the origin do not affect the formula away from r=0. More explicitly A of the initial homogeneous function is analytic on −2<Re z<2s by the dual integral against Aφ; the displayed away-origin formula extends analytically, including zeros of reciprocal gamma functions. A possible polynomial ambiguity from frequency zero is excluded by the negative homogeneous degree z−2s near the line used here. The formula for negative n follows by reflection. The constants are exact, not a numerically inferred spectrum.

For real λ near 1, set w(t,θ)=e^(−λt)v(e^tθ). Then the conjugated operator L_λ w=e^((2s−λ)t)(Av)(e^tθ) is a Fourier multiplier on the cylinder with symbols C_(|n|,p)(λ+iτ), τ the frequency dual to t. For compact smooth w this follows by Fourier inversion in t, angular series and the preceding homogeneous formula. Interchange in the dual integral is justified by rapid Fourier decay and the integrable growth weights r^λ against Aφ at both zero and infinity. More generally the multiplier is bounded H^s(cylinder)→H^(−s), as shown below. The identity extends by density: for w∈L²(cylinder), v=r^λ w is locally integrable, and its pairing with Aφ is continuous in the L² cylinder norm since the weight e^((λ+2)t) Aφ(e^tθ) is square integrable for −2<λ<2s. This also establishes the correct distributional pullback with measure dt dθ, rather than confusing it with area measure.

The critical local growth line furnished by the global Lipschitz result is
λ_c=(p+1)/2.
We will improve it to a real λ>max(1,p,λ_c) for p in a fixed neighborhood of 1 depending on I.

## 3. Coercivity on the angular support space near p=1

At p=1, s=3/2 and z=1+iτ. The exact symbols obey
C_(n,1)(1)=n(n²−1) for n≥2, and C_(0,1)(1)=C_(1,1)(1)=0.
We prove Re C_(n,1)(1+iτ)>0 for every n≥0 and τ≠0. By conjugation assume τ>0. The gamma recurrence gives
C_(n+2,1)/C_(n,1) =
[(n+3+iτ)(n+2−iτ)]/[(n−1−iτ)(n+iτ)]
= [(n+3)(n+2)+τ²−iτ]/[n(n−1)+τ²−iτ].
Write f_n=arctan(τ/[n(n−1)+τ²]), a positive nonincreasing sequence (f_0=f_1). The argument of the ratio is f_n−f_(n+3). For fixed τ the gamma-ratio asymptotic gives C_(n,1)∼n³ positive real as n→∞. Thus the argument of C_(n,1) modulo 2π is the negative of the convergent sum
Σ_(j≥0)(f_(n+2j)−f_(n+2j+3)).
This sum is positive and at most f_n+f_(n+2), by the alternating monotone tail after its first two terms. But f_n+f_(n+2)<π/2, since
[n(n−1)+τ²][(n+2)(n+1)+τ²]>τ²
for all n≥0, τ>0. (For n=0,1 this is immediate from the factor τ² and the second factor >1; for n≥2 both factors are larger.) Hence the phase lies in (−π/2,0), proving strict positivity of the real part. No unproved sign of a special-function expression is used.

For large n+|τ| the symbols satisfy uniformly for p,λ in compact sufficiently small neighborhoods of 1,
C_(n,p)(λ+iτ)=(n²+τ²)^s (1+O((n+|τ|)^−1)).
Indeed rewrite the gamma ratio as 2^(2s) R_s((n+z+2−2s)/2) R_s((n−z)/2), R_s(a)=Γ(a+s)/Γ(a). Uniform Stirling asymptotics apply in a fixed sector avoiding the negative real ray; for large n+|τ| both arguments have this property. Their leading phases cancel up to O((n+|τ|)^−1). In particular the real part is uniformly positive and elliptic at high frequencies, and the symbols are bounded by C(1+n²+τ²)^s. On compact frequency ranges the numerator arguments have positive real part, reciprocal gamma is entire, and the symbols depend continuously on p,λ,τ and holomorphically on z in the chosen strip.

Let V_J={a∈H^s(S¹):a=0 a.e. on I}. The subscript J indicates support in the closed exterior arc. For each τ use the squared angular norm Σ_n(1+n²+τ²)^s |a_n|². At p=1, λ=1, the real-part form of the symbol is coercive on V_J uniformly in τ. For bounded τ, the modes |n|≥2 have a positive uniform lower bound by a constant times (1+n²+τ²)^s. The modes 0,±1 are controlled by them: on I their sum equals minus the high-mode part, and the L² norm restricted to I is a genuine norm on the three-dimensional span of 1,e^(±iθ), since a trigonometric polynomial vanishing on an open interval is zero. Thus their full L² norm is ≤C_I times the high-mode L² norm. For large |τ| all modes are directly controlled by the high-frequency estimate. This proves coercivity.

By the uniform high-frequency asymptotics and compact-range continuity, the same coercivity persists for |p−1|≤δ, |λ−1|≤δ after decreasing δ>0 depending on I. Indeed retain a uniform high-mode positive bound, allow at most an arbitrarily small negative real-part bound on the three low modes on bounded τ, and absorb it by the same finite-dimensional control. The varying s causes no difficulty because the low-mode norm weights on bounded τ remain uniformly comparable. We obtain
Re Σ_n C_(|n|,p)(λ+iτ)|a_n|²≥c Σ_n(1+n²+τ²)^s |a_n|², a∈V_J.
The full boundedness of the form by the same norms was established above. For each z in this vertical strip, the operator A_J(z):V_J→V_J^* associated to the angular symbol form is thus invertible by complex Lax-Milgram. It is holomorphic in z and its inverse is holomorphic on the strip, with a uniform bound when using the ordinary H^s angular norm on both the space and its dual; holomorphy follows from the uniform symbol bounds and Cauchy estimates on smaller closed strips. The coercivity also gives the cylinder estimate after integrating τ by Plancherel. Here V_J on the cylinder is the supported H^s subspace, which is the closure of compact smooth functions in the open exterior cylinder: shrink the closed angular support into J by a smooth diffeomorphism close to identity, truncate in t and mollify. This works at the half-integer s=3/2 as well, so no additional endpoint trace assumption is hidden in the weak problem.

## 4. Weighted improvement at a vertex

Shrink the p-neighborhood so that λ_−=1−δ/2<λ_c and λ_+=1+δ/2>max(1,p,λ_c), with both lines strictly inside the coercivity strip; for example |p−1|<δ/4 after shrinking δ<1/2. All constants may depend on the fixed p and I. We first prove w_(λ_−)=r^(−λ_−)v belongs to H^s(cylinder).

Locally g is the cutoff potential minus a smooth function; its dyadic Fourier L² bands are O(R^(−s−1/2)), by the Lipschitz theorem. That theorem's exterior finite-difference strip estimate also gives ||g||_(L²(B_(Cr)(0)))≤C' r^(s+1/2) near the vertex: on the cone interior g=0, while points of this ball outside K have distance at most Cr from K. We use a fixed compact localization of g equal to g near the vertex, so the band bounds hold globally for that localization.

It follows that the localized rescaling g(r·), restricted with a smooth cutoff to a fixed annulus, has H^s norm O(r^λ_c). For detail take a compact smooth mollifier (allowed signed here) with integral one and vanishing moments of orders 1 through m for an integer m>s+1/2; such a mollifier is obtained by finite linear combinations of dilates of one smooth bump, solving the moment Vandermonde system. Convolve at scale r. The low-frequency smoothed part and its derivatives of order k have local L² bounds C r^(s+1/2−k), by the local ball L² estimate and compact support of the mollifier; after rescaling and a fixed annular cutoff its H^s norm is ≤C r^(s−1/2)=Cr^λ_c (take integer derivatives through ceil s and interpolate or use the rescaled derivative bounds). The unsmoothed remainder has global L² bound Cr^(s+1/2) and homogeneous H^s bound Cr^1/2 by summing the dyadic bands against |1−ρ̂(rξ)|≤C min((r|ξ|)^(m+1),1). Rescaling in dimension two gives again both bounds Cr^(s−1/2). Fixed annular cutoffs are bounded on H^s. Since s−1/2=λ_c, this proves the stated estimate.

On unit log-radius intervals near −∞ these rescaled H^s estimates and the fixed annulus-to-cylinder diffeomorphisms bound the local norms of w_(λ_−) by C e^((λ_c−λ_−)t). Their squares are summable. A smooth bounded-overlap partition in t gives the global cylinder H^s membership: for integer derivatives this is direct, and for the fractional part of s∈(1,2) use the Slobodeckij difference norm for first derivatives, with near pairs covered by enlarged overlapping patches and far pairs bounded by the summed L² norms. At +∞ v is zero. This proves the initial weighted membership and angular support condition.

On the exterior cone define F(t,θ)=e^(2s t)(Av)(e^tθ) as a distribution restricted to J. For t sufficiently negative, Av=A g+A((χ−1)g) is smooth on the exterior there and bounded: A g=0 on the exterior, and the second term is smooth on a neighborhood of the vertex, since (χ−1)g is supported a positive distance away and grows at most |x|^p; the off-diagonal kernel and all its derivatives are integrable against this growth. Thus F=O(e^(2s t)) at this end. For t sufficiently positive, Av is smooth O(r^(−2−2s)), because v is compactly supported and integrable, so F=O(e^(−2t)). The middle portion is H^(−s) on the cylinder by v∈H^s in the plane and the operator order 2s. Use smooth t cutoffs to define F as a functional on the angular-supported test space: the two ends are the smooth exterior restrictions extended by zero into I, the middle is the actual compactly localized distribution. The weak equation is independent of this choice, by density of smooth exterior-supported tests just proved. Consequently e^(−λt)F belongs to the dual of the supported H^s cylinder space on every line in the strip.

We give the weight-shift argument explicitly to exclude a spurious Mellin pole assumption. The bilateral Laplace transform
F̃(z)=∫ e^(−zt)F(t,·)dt
is a V_J^*-valued holomorphic function in the strip (use bilinear distributional pairings for holomorphy). On each smaller closed strip it has at most polynomial growth in |Im z|: the ends decay exponentially, and the middle compact t distribution of order H^(−s) paired with a cutoff times e^(−zt) times an angular H^s test has norm bounded by C(1+|Im z|)^s. Define W(z)=A_J(z)^−1 F̃(z), holomorphic and polynomially bounded there. On the λ_− line, the known w_(λ_−) is the unique supported cylinder solution by the Mellin multiplier identity and coercivity. Its t-Fourier transform equals W(λ_−+iτ) a.e.; this follows by Fourier decomposition of the bounded form and testing with separated smooth angular tests and t-frequency tests. On the λ_+ line the same coercive form and dual forcing yield a unique supported solution w_(λ_+)∈H^s(cylinder) by Lax-Milgram, and its Fourier transform is W(λ_++iτ).

The inverse Mellin distributions e^(λ_−t) w_(λ_−) and e^(λ_+t) w_(λ_+) coincide. To see it pair either inverse with a compact smooth test in t and θ; its transform ∫e^(zt)φ(t,·)dt is holomorphic and rapidly decreasing in |Im z| uniformly on the closed strip between the lines, in every fixed angular Sobolev norm. The scalar pairing with W(z) is holomorphic with rapidly decaying horizontal tails. Cauchy's theorem on expanding rectangles moves one vertical integral to the other. Thus equality holds on every cylinder test. This proves that the original v satisfies
r^(−λ_+)v∈H^s(cylinder).
In particular its critical growth exponent is strictly improved. This argument proves invertibility on the entire strip, not merely the real homogeneous ansatz at z=1.

## 5. No point residue and vanishing vertex force

Write λ=λ_+ and κ=λ−p>0. By the full-cylinder multiplier bound,
r^(2s−λ) Av ∈ H^(−s)(cylinder).
On a fixed rescaled annulus around the vertex, the distribution u has mass-scaled H^(−s) norm O(a^κ) at physical radius a. Precisely, if η is a smooth cutoff supported in a fixed annulus 1/2<|X|<2 (other fixed margins allowed), then
||η(X) a² u(aX)||_(H^(−s)(R²))≤C a^κ, 0<a<a_0,
where the expression is the pullback density of the distribution under x=aX, multiplied by η. This follows by shifting log radius by log a, restricting the cylinder H^(−s) estimate to a fixed annulus, using the fixed smooth coordinate map and bounded multipliers, and multiplying by a^(2+λ−2s)=a^κ. The relation A g=−c_p u and the smooth far correction Av−Ag on the small disk add only O(a²). The constant may be taken uniform over a bounded family of annular cutoffs.

There is no distribution at the vertex omitted by this estimate. A dyadic smooth annular partition gives an absolutely summable sequence of supported H^(−s) distributions near the vertex, by the estimates O(a^κ). In passing from their unit-scale densities back to physical coordinates use the following elementary contraction bound: for distributions z supported in a fixed compact, dilation pushforward by factor 0<b≤1 has H^(−s) norm ≤C||z||_(H^(−s)). Indeed its Fourier transform is ẑ(bξ). For |η|≤1, |ẑ(η)|≤C||z|| by testing against cutoff exponentials. After η=bξ the low-frequency integral is uniformly bounded because 2s>2; at |η|≥1 the factor b^(2s−2) is bounded by one and the original norm applies. Fixed bounded expansion factors are harmless. Thus the annular sum converges and agrees with u on the punctured neighborhood. Their difference there is supported at the vertex; the only point-supported distribution in H^(−s) with 1<s<2 in dimension two is a multiple of δ (nonzero derivatives have divergent Fourier norm). 

To eliminate this possible δ, take θ_r(x)=θ(x/r), θ smooth compact, one near 0. The weighted improvement gives ||g||_(L¹ of an annulus of radius a)≤C a^(λ+2) near zero, since its rescaled L² norm is O(a^λ). Pair u with θ_r via −c_p^−1 ∫g Aθ_r. On |x|≤Cr, Aθ_r is bounded by Cr^(−2s), giving O(r^(λ+2−2s))=O(r^κ). For exterior annuli radius a≥Cr within a fixed neighborhood, |Aθ_r(x)|≤C r² a^(−2−2s), by scaling and off-support fractional kernel decay. (For A=(−Δ)(−Δ)^(p/2), integration by parts off the test support gives exactly this extra two-power decay.) Their contributions sum to O(r² Σ a^(λ−2s))=O(r^κ), since λ<2s. Outside the fixed neighborhood g grows at most |x|^p, so the contribution is O(r²). Therefore <u,θ_r>=O(r^κ)→0. The annular sum has the same cutoff pairing bound, by scaling each term and summing a≤Cr. The potential δ residue is zero.

In particular for any fixed smooth compact cutoff η_0 at the vertex, the mass-scaled localized distribution η_0(X) r²u(rX) has H^(−s) norm ≤Cr^κ, now including the entire ball. Use the annular decomposition just established, contraction of each unit-scale annulus by a/r≤C, multiplication by η_0, and sum a^κ for a≤Cr.

Take a constant vector e and V_r(x)=e θ(x/r), with θ=1 near zero and supported in |x|≤2 (center at the chosen vertex). We claim L(V_r)→0. Split u smoothly into a near piece supported |x|≤8r and equal to u on |x|≤4r, and the far remainder. The far-far kernel is zero since V_r vanishes there. For the near-near term, rescale both variables by r. The derivative kernel becomes r^(p−1) times a fixed kernel
p |X−Y|^(p−2)(X−Y)·e[θ(X)−θ(Y)]
with smooth compact cutoffs. The same dyadic operator bound as §1 applies (difference of smooth θ supplies a factor |X−Y|). The mass-scaled near distributions have norm O(r^κ), so the term is O(r^(p−1+2κ))=O(r^(2λ−p−1)), which tends to zero by λ>λ_c.

For the cross term only |x|≤2r contributes. Split the far y into dyadic annuli a≥4r up to a fixed small radius and the remaining fixed-away compact support. In scaled variables X=x/r,Y=y/a the kernel on such a separated product, with smooth cutoffs, has every fixed derivative bounded by C a^(p−1): the separation is ≥a times a fixed positive constant, and x-derivatives introduce r rather than a. A smooth separated kernel gives a bilinear H^(−s) pairing bounded by these derivative seminorms (e.g. use Fourier decay in both variables). Hence each annular cross term is ≤C r^κ a^(κ+p−1)=C r^κ a^(λ−1). The sum is O(r^κ) because λ>1. The fixed-away term is O(r^κ) by the same smooth kernel bound and fixed far norm. This proves L(V_r)→0. As L is a finite vector measure, dominated convergence for θ(x/r) gives L({vertex})·e=0. Every vertex therefore has zero vector atom. For finitely many vertices choose the minimum of the p-neighborhoods in §3–4.

## 6. Elementary half-space trace on a flat edge

It remains to show nonzero force on some edge yields a sharp dual test. We do not need a global smooth-domain transmission theorem for this step.

Let χ_0 be any smooth compact cutoff in an open flat-edge patch, with inward normal coordinate r and tangential coordinate y, so that u_0=χ_0 u is supported in the half-space r≥0. The cutoff P with kernel |x|^p has leading Fourier multiplier −c_p |ξ|^(−2s). It differs from −c_p B, B=(1−Δ)^−s, by an operator of order −2s−2: subtract their leading homogeneous terms at infinity, and the difference of the Bessel symbol from its homogeneous leading part has two additional inverse powers. The commutator [P,χ_0] has order −2s−1, which also follows from the same dyadic kernel estimate with the factor χ_0(y)−χ_0(x). Since P u=M on the interior and χ_0 is supported in this patch,
r^+ B u_0=f∈H^(s+1)(half-space),
where r^+ denotes restriction to r>0 and the right side is a restriction of global H^(s+1) data: use χ_0 Pu=Mχ_0 on the half-space, the commutator gain, and the order −2s−2 remainder. In particular this is a quantitative local statement even if the global polygon has corners.

Factor B=Ξ_-^(−s) Ξ_+^(−s) with Fourier symbols Ξ_±^a=(<ζ>±iτ)^a, ζ tangential, τ normal. These map H^b isomorphically to H^(b−a), and Ξ_+^a preserves support in r≥0, Ξ_-^a in r≤0. For a<0 use the inverse normal Laplace kernel on the corresponding half-line; for arbitrary real a factor off a sufficiently large integer differential power. Define w=Ξ_+^(−s)u_0∈L² supported in r≥0. Choose a global H^(s+1) extension F of f. Since Ξ_-^(−s)w−F is supported in r≤0, applying Ξ_-^s shows w=r^+ Ξ_-^s F on the interior half-space and zero on the exterior. Thus w=e^+w_+, where w_+∈H^1(half-space) and e^+ is zero extension. Its ordinary Sobolev trace a(y) belongs to H^(1/2).

If a=0, w=e^+w_+∈H^1 globally, hence u_0=Ξ_+^s w∈H^(1−s). If a≠0, subtract the standard Poisson extension e^(−r<D_y>)a from w_+; it is H^1 by its tangential Fourier formula, has trace a, and the remainder has zero trace. We obtain
u_0=e^(−r<D_y>) I^(−s)(r) a + u_1, u_1∈H^(1−s),
with the first term understood distributionally via its Fourier symbol (<ζ>+iτ)^(s−1) â(ζ). Here I^(−s)=r_+^(−s)/Γ(1−s) is the normalized finite-part distribution. The formula follows immediately by Fourier transforming the zero-extended Poisson extension in r and multiplying by Ξ_+^s.

Suppose every flat-edge patch and every cutoff had zero trace. Then L vanishes on all open edges: for a smooth V supported in such a patch choose χ_0=1 near its support. The distributional derivative −div(Vu) belongs to H^(−s), supported in K and mass zero. The flow difference quotient converges in H^(−s) to this derivative, by integrating the flow continuity equation and strong continuity on the localized H^(1−s) data (the field is zero outside a fixed smaller patch, and the undeformed distant piece is unchanged). Stationarity gives L(V)=2E(u,−div(Vu))=0. Thus the force measure would be supported on the finite vertex set. Section 5 excludes every atom, contradicting L(x)=pM>0. Therefore a cutoff in some open-edge patch has a nonzero trace a.

Choose ψ smooth compactly supported tangential test with <a,ψ>≠0, and θ smooth nonnegative supported in (1,2) and nonzero. Put φ_t(y,r)=ψ(y)θ(r/t). The support of χ_0 φ_t is within the original edge patch; we test u against this product, equivalently test u_0 against φ_t. The first term above pairs as
t^(1−s) ∫ â(ζ) ψ̂(−ζ) <I^(−s),e^(−t r<ζ>)θ(r)> dζ/(2π).
The inner pairing is an ordinary integral on 1<r<2, uniformly bounded and tends to <I^(−s),θ>≠0. Dominated convergence applies since â ψ̂ is L¹. The remainder u_1 pairs in absolute value ≤C||φ_t||_(H^(s−1))≤C t^(3/2−s), smaller by t^1/2. Consequently
|<u,χ_0 φ_t>|≥c t^(1−s)=c t^−b,
while ||χ_0 φ_t||_∞≤C and ||χ_0 φ_t||_(H^s)≤Ct^(1/2−s) by the product Fourier scaling and fixed cutoff bounds.

For any finite signed mass-one μ on K with TV≤T, its test pairing has size ≤CT. Set t=c_0 T^(−1/b) with sufficiently small fixed c_0 so the u pairing dominates. By q/H^(−s) equivalence and duality,
√Δ(μ)≥c|<u−μ,χ_0 φ_t>|/||χ_0 φ_t||_(H^s)≥ct^1/2.
Hence Δ(μ)≥cT^(−1/b)=cT^(−2/p). All upper and worst-case assertions now follow from the Lipschitz theorem. This concludes the proof.

## Status and further work

This proof advances the broad signed-convergence question at the original polygonal examples: for p=1 the TV budget law and worst-case h-net energy rate are sharp for the actual square and triangle, and the exact weights must diverge at least as h^−1/2 on every fine net. It also proves a nontrivial neighborhood of p=1 for every fixed polygon via uniform Mellin coercivity. The width is existential, not a numerical universal interval; it depends on the vertex angles, and no claim is made for all p on polygons or arbitrary Lipschitz boundaries. The cone argument works for reentrant as well as convex vertices. Classical Fourier transforms of homogeneous harmonics, Stirling asymptotics, Sobolev factorization, and Lax-Milgram are credited inputs. The phase recurrence and angular coercivity, critical-weight shift, and their application to vertex nonconcentration and the sharp TV lower bound are the new proof. Independent review requested; precise literature priority pending. No new complete-original count.
