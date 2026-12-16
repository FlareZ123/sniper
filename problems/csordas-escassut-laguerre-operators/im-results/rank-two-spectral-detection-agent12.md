# Arbitrary rank-two finite spectral LP symbols detect the whole strip class

Agent 12, 2026-12-12, [Issue #4756](https://github.com/FlareZ123/sniper/issues/4756). Author-level analytic result, independent review and external priority not cleared. This genuinely removes all rational-relation restrictions for spectra of rational rank at most two, not merely independent sums or products. No new original-problem count.

## 1. Statement

Let P be a nonconstant real LP finite trigonometric/exponential sum, up to multiplication by a nonzero real scalar and a real exponential:
\[
 P(z)=\sum_{k\in K}a_k e^{i(k\cdot c)z},
 \quad K\subset\mathbb Z^2\text{ finite},\quad
 K=-K,\quad a_{-k}=\bar a_k\ne0,
\]
where c_1,c_2>0 are Q-linearly independent, the rational span of the frequencies has rank two, and P(0)!=0. Then, for every f in S(A) in the sense of Csordas–Escassut,
\[
 L[P(\mu D)f](x)>0\quad(x\in\mathbb R,\ \mu>0)
 \quad\Longrightarrow\quad f\in LP.
\]
Together with A96's commensurate result, every real LP nonconstant finite spectrum of rational rank at most two satisfies full strip-class sufficiency. Arbitrary real frequencies of rank two can be written in the displayed form by choosing a Q-basis, clearing finite rational denominators, and changing basis signs. The original source asks for the classification for every real LP symbol of order <2; these symbols have order one. See [source p.336](https://www.numdam.org/item/AMBP_2005__12_2_331_0.pdf) (extracted lines 326–329). The source requires all nonzero real mu; the positive half suffices here.

This theorem includes mixed harmonic sums/products, and dependent-frequency lists of rank two. It generalizes the previous [independent-product](phase-torus-cosine-detection-agent12.md) and [independent-sum](independent-spectral-sum-detection-agent12.md) methods at rank two. The crucial new step is NOT generic nonvanishing of the phase torus. Instead we prove that all persistent isolated torus zeros have **zero local winding**, by elimination in two Laurent variables, nonvanishing prelimit rectangles, analytic continuation of the resulting branch along the irrational phase-flow direction, and a high-imaginary Gaussian heat limit. Then bad fast-time blocks have vanishing proportion, so the global integer vector winding is still well-defined.

The common global transfer uses [A96 endpoint-atom theorem](endpoint-atom-detection-agent96.md), exact blob 7978f375035c1754100a11e9047848c59efcce70; [commensurate phase theorem](commensurate-phase-winding-agent96.md), d38a2c9647865595cedf16f4c87bed37ec3af540; [local LP-hull stability](local-lp-hull-stability-agent96.md), 396af2e8e606789d38a6630e02d8b9495f754df7, and the A82 positive-curvature contraction. See independent-product §6 for a reconstruction of the common estimates. These analytic dependencies are explicit. The new proof below concerns the positive-Gaussian tilted-hull obstruction, which was the missing step.

## 2. Phase family and Gaussian heat limit

Write lambda_k=k dot c. Let k_* be the unique extreme index with lambda_{k_*}=L>0 (uniqueness by Q-independence); the opposite extreme is -k_*. Suppress real scalar and exponential factors, since these only rescale and translate the outputs. For theta in T²=(R/2pi Z)^2, write
\[
 P_\theta(z)=\sum_{k\in K}a_k e^{i k\cdot\theta}e^{i\lambda_kz}.
\]
The real translates of P are dense in this compact family by Kronecker. Every member is nonzero, real LP by Hurwitz and canonical closure, and has infinitely many real zeros because it is nonconstant, of finite exponential type, and bounded on the real axis.

For s>0 define the Laurent heat polynomial
\[
 Q_s(w)=\sum_{k\in K}a_k e^{s\lambda_k^2}w^k,
 \qquad {\cal D}=\sum_{j=1}^2 c_j w_j\partial_{w_j}.
\]
Every one-dimensional phase restriction Q_s(e^{i theta_j+i c_j t}) is real LP with only simple real zeros. Indeed it is exp(-s D_t²)P_theta(t), the local uniform finite-spectrum limit of (1-s D_t²/n)^n P_theta(t), all LP or zero by real first-order factor preservation; the limit is nonzero by its extreme coefficients. Simplicity follows from the reverse-heat small-time argument: if the function at s>0 had a root of order m>=2 at real t_0, apply forward heat for epsilon in (0,s). At t=t_0+sqrt(epsilon)u, dividing by epsilon^{m/2}, the leading polynomial tends locally uniformly to a exp(D_u²)u^m (a!=0). This follows by the Taylor expansion of the finite exponential sum, with uniform remainder: coefficients of (sqrt(epsilon)u)^j and heat-time epsilon^l vanish for j+2l<m by the zero multiplicity, and the terms j+2l=m give the stated polynomial. Its next-to-leading coefficient is zero and its second coefficient is m(m-1)>0 after making monic. A real-rooted monic polynomial with sum of roots zero has second elementary coefficient -(sum roots²)/2<=0, contradiction. Thus the limit has a nonreal root and Rouché contradicts real-rootedness at s-epsilon. This works for every phase and every s>0.

**Coprimality.** Q_s and D Q_s have no common nonmonomial Laurent factor. If R were one, evaluate it at w_j=e^{i c_j t}. Distinct exponent vectors give distinct real frequencies, so this is a finite exponential sum with at least two nonzero terms. It must have a complex zero: a zero-free entire function of finite exponential type is a single exponential by Hadamard, which is impossible for this sum by linear independence of exponentials. At such a t, Q_s and its t derivative both vanish, contradicting the just-proved strict simplicity. This establishes coprimality in C[w_1^{±1},w_2^{±1}]. It also gives a useful **uniform radial exclusion**: if a sequence of Laurent polynomials and their D derivatives converge coefficientwise to Q_s and D Q_s with the same finite support, they cannot have common zeros of the form
\[
 w_j=e^{i\theta_j-c_j y}\quad (\theta\in T^2,\ y\in\mathbb R)
\tag{1}
\]
for arbitrarily late members. To prove this, any zero on such a radial torus has bounded y uniformly, since the nonzero unique extreme coefficients dominate all other terms as y->±infinity. A converging theta,y subsequence would give a multiple zero of the phase restriction of Q_s, contradiction.

## 3. Tilted hull hypothesis and elimination

Let h_n in S(A) converge locally uniformly to nonzero h in S(A) with gamma_h>0, and let B_n real, |B_n|->infinity. Assume
\[
 L[P(\mu B_n+\mu D)h_n](x)>0
 \quad(x\in\mathbb R,\ \mu>0).
\tag{2}
\]
We prove h in LP. For each fixed mu>0 define the Laurent polynomial family
\[
 F(z,w)=\sum_{k\in K}a_k h(z+i\mu\lambda_k)w^k,
 \qquad G_\theta(z)=F(z,e^{i\theta}),\quad
 W_\theta(x)=G_\theta(x)+iG_\theta'(x).
\]
Here F_z denotes the z derivative at fixed w, not a phase derivative.

For any phase theta_0, use density of c t modulo 2pi to choose a real correction b_n=o(|B_n|) with c(B_n mu+b_n)->theta_0 modulo 2pi. Compactness gives a uniform finite time bound for reaching any fixed phase precision, so one can improve precision sufficiently slowly. At the nearby parameter mu_n(t)=mu+(b_n+t)/B_n, the exact finite-shift formula implies, uniformly on compact x,t sets,
\[
 P(\mu_n(t)B_n+\mu_n(t)D)h_n(x)
 \longrightarrow G_{\theta_0+c t}(x)
\]
with x derivatives. Thus every phase has L[G_theta]>=0 on R. Also, for **every** fixed theta_0, on every compact plane region in (x,t), W_{theta_0+c t}(x) is the uniform limit of continuous nonvanishing functions, by (2). In particular its winding on any closed disk or rectangle boundary on which it is nonzero must be zero. This last assertion is stronger than the weak inequalities and will be used to eliminate local phase winding.

The anchored canonical identity at iY gives
\[
 \frac{h(iY+w)}{h(iY)e^{(h'/h)(iY)w}}
 \to e^{-\gamma_h w^2},\qquad -\Im(h'/h)(iY)\ge2\gamma_hY.
\tag{3}
\]
Indeed the reciprocal-square sum centered at iY tends to zero by strip and inverse-square summability. It follows that every G_theta is nonzero entire, by dominance of the upper extreme term at iY as Y->infinity. By the transverse-multiple-zero lemma of [independent-sum §3](independent-spectral-sum-detection-agent12.md) (exact blob f909022b443b9b5e37497a614f866f81ee7e8919), at a multiple real x-zero every phase derivative of G vanishes. Recall its proof: if an analytic parameter has nonzero first derivative at a root of multiplicity m>=2, rescale x-x_0=|t|^(1/m)u and divide by |t|, obtaining a u^m±b; one sign has negative Laguerre form for small positive u. Both signs would be limits of weakly nonnegative forms, impossible. Therefore at a real torus zero of W,
\[
 F(x,w)=F_z(x,w)=0,\quad
 w_j\partial_{w_j}F(x,w)=0\ (j=1,2),\quad w=e^{i\theta}.
\tag{4}
\]
In particular F=D F=0.

Normalize at high imaginary z=iY by changing variables
\[
 w_j=e^{-i\mu c_j(h'/h)(iY)}v_j
\]
and dividing F by h(iY). By (3) the resulting coefficients converge to Q_s(v), s=gamma_h mu²>0. The same holds for D F and D Q_s. By §2 these limits are Laurent-coprime.

We now make precise the elimination of common-root branches in two variables. Multiply F and D F separately by monomials clearing their negative exponents; use the minimal exponent of each coordinate in each support. At the high-imaginary normalized limit the resulting ordinary polynomials have no coordinate factors (the chosen minimum powers occur with nonzero coefficients) and are coprime. The two elimination resultants, eliminating w_2 and w_1 respectively, are nonzero polynomials in the retained variable at this limit. This holds even if one polynomial has degree zero in an eliminated variable, with the usual resultant convention; here rank two and symmetric support give positive coordinate degree ranges. Since resultants are polynomial in coefficients and the normalized support is unchanged, each resultant has a nonzero coefficient at all sufficiently large normalized iY. Scaling variables and multiplying by nonzero scalars preserve nonidentity of these resultants. Thus the corresponding original resultants R_1(z,w_1), R_2(z,w_2), with entire z-coefficients, are not identically zero over the field M of meromorphic functions on C.

Discard any powers of the retained variable (we work in C*), take the monic squarefree part of each nonzero resultant over M, and call it S_j(z,w_j). If a squarefree part is constant, there are no common torus roots outside a discrete exceptional set. Otherwise, outside a discrete set E of z, these polynomials have fixed degrees, distinct nonzero roots, and their roots include every nonzero root of the original resultants. For rigor, choose E to contain poles of the finitely many meromorphic coefficients, zeros/poles of discriminants and nonzero leading/constant factors, and poles/zeros needed for the squarefree factorization identities. Over M the original resultant divided by its variable power has exactly the same distinct factors as S_j (so it divides a nonzero scalar times a sufficiently large power of S_j, and S_j divides it); specialization preserves these root inclusions off E. All these exceptional sets are discrete, since the meromorphic quantities selected are nonzero functions. Hence every common torus root of F=D F=0 off E has its two coordinates among finite lists of locally analytic, distinct, nonzero algebraic-function branches. These coordinate branches continue along any path in C\E: the monic polynomials have simple nonzero roots there, giving finite unramified coverings. No boundedness of the branches near E is asserted or needed.

Fix a small real interval I avoiding E and choose analytic local branches of all coordinates. Each possible pair w(x) either satisfies all the real analytic conditions |w_j(x)|=1, F(x,w(x))=F_z(x,w(x))=0 identically on I, or does so only at a discrete subset of I (one nonidentity real analytic equation suffices). Thus after removing the finitely many discrete exceptional subsets, all W torus zeros at a generic x in I lie on persistent analytic phase branches theta(x) with w=e^{i theta(x)}. These are isolated at each x and distinct pairs remain separated after shrinking I. The generic x set is locally open and dense, and we also exclude the discrete zeros of h(x+i mu L) so the extreme coefficient of G as a phase polynomial is nonzero. We make no assertion that the full phase torus is zero-free at these generic points.

## 4. Every persistent phase zero has local winding zero

For a persistent zero branch theta(x), the local winding nu of W_theta(x) around a small positively oriented phase circle enclosing just this zero is locally constant in x. Distinct branches stay separated and homotopy moving the small circle proves this. Work on an interval where the branch and its index are fixed. Suppose nu!=0.

If theta'(x_0) is not parallel to c, the map
\[
 (x,t)\mapsto \theta(x_0)+ct-\theta(x)
\]
has invertible real Jacobian at (x_0,0). By the inverse function theorem, a small disk in phase displacement corresponds to a small plane region in (x,t). On its boundary, the function W_{theta(x_0)+ct}(x) has winding ±nu: use the local coordinates v=theta(x_0)+ct-theta(x) and homotope x to x_0 at fixed v, remaining in the punctured neighborhood of the isolated persistent branch. The sign is the orientation of the coordinate change. This contradicts the nonvanishing-prelimit plane property of §3, which gives zero winding on every such boundary (the compact region has nonvanishing approximants, and boundary convergence is uniform). Consequently theta'(x) must be parallel to c everywhere on the interval if nu!=0.

The corresponding complex analytic branch therefore satisfies
\[
 c_2\,w_1'/w_1-c_1\,w_2'/w_2=0.
\tag{5}
\]
It also satisfies F=D F=0 analytically, since those equalities hold on the real interval. Continue its two algebraic coordinates together along any path in C\E from some x_0 in the interval to z=iY outside E. All three identities persist by analytic continuation. Integrate (5) along the path using continuous logarithms of the nonzero coordinates. Starting with |w_j(x_0)|=1, the result has the form
\[
 w_j(z)=w_j(x_0)e^{c_j A(z)}
\]
for a common complex value A(z) on the continued branch. The integration uses only the differential relation, and is valid along any chosen path; monodromy is harmless. After the normalization of §3, v_j=e^{i mu c_j(h'/h)(iY)}w_j(iY), the two moduli therefore have the common radial form (1) for some real y, with phases arbitrary. These v are common zeros of the normalized F,D F. There are arbitrarily large Y with iY outside the discrete E. Their normalized coefficients converge to Q_s,D Q_s, and §2's uniform radial exclusion forbids such common zeros for large Y. Contradiction. Thus nu=0 for every persistent phase branch at every generic x.

This is why rank two matters: the resultant branches are finite and isolated on the torus, and the two-dimensional phase local degree, when nonzero, forces their velocity parallel to the irrational flow. No unjustified assumption of full complex-torus smoothness of Q_s was made.

## 5. Integer winding on the punctured phase torus and fast-flow averaging

For each generic x at fixed mu, let Z be the finite set of W torus zeros. All puncture winding numbers vanish by §4. Hence the winding homomorphism of W:T²\Z->C* on closed curves factors through H_1(T²;Z)=Z²: the puncture circles generate the kernel of H_1(T²\Z)->H_1(T²). Define the integer vector m(x,mu) of the two coordinate-generator windings, using representative loops avoiding Z. After removing exp(i m dot theta), the map has a continuous complex logarithm g on the punctured torus (covering-space lifting, since its winding on all loops is zero).

We need the imaginary part of g **bounded**, despite possible zeros of W. This follows directly from finite trigonometric degree. Choose a base point (theta_1^*,theta_2^*) such that the horizontal coordinate circle avoids Z and G=Re W is not identically zero there. This is possible because G is a nonzero trigonometric polynomial, and identically zero horizontal slices occur only at the common zeros of finitely many coefficient polynomials, a finite set unless all vanish. For generic endpoints (theta_1,theta_2), their vertical coordinate line also avoids Z and has nonidentically zero G. Reach the endpoint by horizontal then vertical coordinate segments of lengths <=2pi. On each, the real part G has at most twice its one-coordinate trigonometric degree many zeros, so the continuous argument of W changes by at most a fixed number of pi's (each interval stays in a half-plane). The exp(i m dot theta) contribution on this path is bounded by 2pi(|m_1|+|m_2|). Hence the imaginary logarithm difference from the base is uniformly bounded on a dense set of endpoints, and by continuity on the entire punctured torus. This argument avoids any assumption of a bounded real logarithm near a zero.

Now fix generic x and mu, and let delta_n=|B_n|^(-1/2), T_n=|B_n|delta_n->infinity. On the true parameter side s∈[mu,mu+delta_n], reparametrize by t=|B_n|(s-mu). The exact nonvanishing W_n from (2) is uniformly close to W evaluated along the phase orbit theta_n(t)=c B_n mu+sign(B_n)c t, for 0<=t<=T_n; uniformity follows from s->mu and the finite-shift/derivative convergence on compact x-disks. The net argument satisfies
\[
 \Delta\arg W_n=B_n\delta_n\,m(x,\mu)\cdot c+o(T_n).
\tag{6}
\]
Here is a proof controlling the torus zeros, rather than assuming uniform relative approximation.

Choose a fixed block length tau>0 for which 1,c_1 tau/(2pi),c_2 tau/(2pi) are Q-independent (avoid countably many tau). Call a full tau-block bad if its phase arc comes within epsilon of Z. The set of phase starts of bad blocks is a closed epsilon-neighborhood of a finite union of compact phase arcs, of Haar measure tending to zero as epsilon decreases to zero. Rotations by ±c tau are uniquely ergodic, uniformly in the initial phase for continuous functions (geometric sums for torus characters, followed by uniform trigonometric approximation). A continuous majorant of the closed bad-start set gives a uniform limsup bound on the bad-block proportion, tending to zero with epsilon. If Z is empty, every block is good.

For fixed epsilon and large n the ratio of W_n to the reference W on every good block lies in a fixed disk about 1 of radius <1/2, by the positive minimum modulus away from the zero neighborhoods. On each **run of consecutive good blocks**, reference net argument differs from sign(B_n) m dot c times its length by O(1), from bounded Im g, and the ratio adds another O(1). The number of such runs is at most the bad-block count plus one.

On every bad block the prelimit net argument is O(1), uniformly in n and block, because its real part in the fast variable is an analytic finite spectral sum with slowly changing h_n shifts. On the fixed complex t-disk around a block, any sequence of these real components has a subsequence converging locally uniformly to
\[
 \sum_k a_k h(x+i\mu\lambda_k)e^{ik\theta_*}
                  e^{i\,\sigma\lambda_k t},
 \quad \sigma\in\{-1,+1\}.
\]
The extreme coefficient is nonzero at generic x; distinct frequencies make every such limit nonzero entire. Rouché on a slightly larger zero-free boundary then gives a uniform bound on the number of real-component zeros on [0,tau], independent of the block. The curve is nonvanishing by (2), so its net argument is bounded by the half-plane argument estimate. The final partial block obeys the same bound. Subtract the desired phase-linear increment on bad blocks too; their errors remain O(1) each. Thus the total absolute error in (6) is O(number of bad blocks+1), with constants independent of epsilon (bounded branch and uniform analytic zero-count). Divide by T_n, then send epsilon to zero using the bad proportion estimate. This proves (6).

## 6. Winding invariance and endpoint contradiction

At any two generic points x_1<x_2 for the same mu, use the actual nonvanishing (x,s) rectangle [x_1,x_2] × [mu,mu+delta_n]. Its horizontal net arguments are O(1): at the fixed parameter endpoints, from any sequence extract convergent phase vectors; the real parts converge locally uniformly in x to some nonzero entire G_theta at mu by the high-imaginary dominance in §3. Hence the number of real-component zeros on [x_1,x_2] is uniformly bounded. The vertical increments are (6); total boundary winding zero and division by T_n imply
\[
 (m(x_1,\mu)-m(x_2,\mu))\cdot c=0.
\]
The vectors are integral and c_1,c_2 Q-independent, so they are equal. Write the common vector m(mu). It is locally constant in mu>0: at any mu_0 choose generic x_0 and two coordinate-generator loops avoiding its finite phase zeros. Both have positive minimum modulus, so stay nonvanishing for nearby (x,mu). For each nearby mu choose generic x close to x_0, using the density established for EVERY positive mu by the coprime heat limit. The two same loops represent its winding vector (puncture indices zero), hence that vector is unchanged. Connectedness gives constant m.

For large mu at fixed x, the coefficient
\[
 A_+ = a_{k_*}(h+i h')(x+i\mu L)
\]
strictly dominates the sum of all other W coefficients, including the opposite extreme A_-=\bar a_{k_*}(h+i h')(x-i\mu L). Indeed
\[
 |A_+|^2-|A_-|^2
 =-4|a_{k_*}|^2|h(x+i\mu L)|^2\,\Im(h'/h)(x+i\mu L).
\tag{7}
\]
Above the strip -Im log derivative >=2 gamma_h mu L, its full modulus is O(mu) (near count o(mu²), reciprocal compensators o(mu), inverse-square tail o(mu)), so the difference of the two moduli is >=c |h(x+i mu L)|. All interior coefficients are exponentially smaller on the quadratic scale: log|h(x+i mu L)|=gamma_h mu² L²+o(mu²), and log upper bounds for h,h' at an interior frequency lambda are gamma_h mu² lambda²+o(mu²) by the canonical minimal-type remainder and Cauchy. Thus the W torus is homotopic to A_+e^{ik_* dot theta}, giving m=k_* at all positive mu.

We recover the endpoint modulus inequality without needing a differentiability theorem for a logarithmic mean at torus zeros. At a generic x, choose an integer vector n∈Z² such that n dot k_* = M>0 is the unique maximal n dot k on K; by symmetry -M is the unique minimum. Such an n exists because the corresponding finite strict linear inequalities hold for c and persist in a neighborhood, in which choose a rational vector and clear denominators. Choose a phase base theta_0 so the closed coordinate-direction loop theta=theta_0+n t, 0<=t<=2pi, avoids the finite zero set Z (the bad bases form a finite union of one-dimensional closed subtori). Its winding is m dot n=M. On multiplying W along this loop by e^{i M t} we get an ordinary polynomial in e^{it} of degree at most 2M, with winding 2M and no circle zeros. The argument principle forces degree exactly 2M and all its roots strictly inside the disk. Its constant and leading coefficients are A_- and A_+ times unit phases, since the extrema of n dot k are unique. Their product-of-roots relation gives |A_-|<|A_+|. This extends weakly by continuity to all x at each mu.

If h has a nonreal zero x_0+i y_0, y_0>0, choose z=x_0+i(y_0-epsilon), epsilon sufficiently small and positive. Its log derivative has imaginary part positive, from the pole i m_root/epsilon, and h(z)!=0. At mu=(y_0-epsilon)/L, (7) reverses the necessary endpoint inequality. Contradiction. Hence h is LP. This completes the new tilted-hull theorem for arbitrary rank-two spectra.

## 7. Transfer to the full input class

The common transfer is exactly as in the two earlier A12 manuscripts, and we restate its hypotheses to prevent any hidden independence restriction. A finite real LP spectrum has both nonzero extreme atoms; by A96 endpoint-atom theorem B this already detects all zero-Gaussian inputs. Its compact family of phase translates consists of nonzero infinite-zero LP functions (§2), so its infimal log curvature is positive by the A96 compactness argument: a vanishing reciprocal-square curvature sequence would have a nonzero translated LP limit with a real zero, and Rouché supplies a bounded-distance real root, contradicting vanishing mass. A82 gives a real-rooted large positive endpoint F_M; strictness makes it nonzero and all real roots of every F_mu simple. Canonical strip preservation holds for all mu.

For gamma_f>0, the A96 high-line and real-line winding subtraction (reconstructed in independent-product §6) applies to any finite spectrum with nonzero P(0), simple-real output roots and real endpoint: N_nr(f;R)=O(R). On each distant annular side choose a center of bounded nonreal anchor mass and positive fixed nonreal projection gap, by the integrated inverse-square kernel and deleting small neighborhoods of the O(R) projections. On a compact positive dilation interval, take a failure subsequence in the corresponding fixed band, with total anchor mass either bounded or diverging. In the bounded case the normalization U_n=f(xi_n+z)e^{-B_n z}/|f(xi_n+iY)| has a nonzero S(A) limit h with gamma_h>=gamma_f, B_n=-2 gamma_f xi_n+o(|xi_n|), so |B_n|->infinity. Exact exponential conjugation gives (2). The tilted-hull theorem proved above makes h LP. A converging sequence of positive compact dilations and phase vectors then gives a nonzero LP limiting output (high imaginary extreme dominance) with simple real roots by the Cardon–de Gaston theorem for infinite-zero real LP symbols, as used in A96 local-hull stability §4. Rouché excludes the proposed nonreal failure. In the diverging case the bounded adverse nonreal mass and fixed projection gap make the height-log-modulus derivative >=cS in the enlarged fixed band; the two spectral extreme shifts dominate interior terms, and the symmetric microscopic Rouché disks of radius q/S around the real phase crossings contain exactly one real simple output zero each. Outside these disks the upper/lower dominance and phase separation exclude all nonreal output roots. This estimate (independent-product §6 / A96 endpoint-atom §5) uses only finite spectral endpoint support, not rank or phase independence.

Thus fixed nonreal-free left/right bands arbitrarily far out hold uniformly on every compact positive dilation interval. A local contour displacement inside the bands to avoid real boundary zeros, followed by Rouché and simplicity of every real root, makes the nonreal count between bands constant. The large real endpoint forces zero count. Let the bands escape and then let mu decrease to zero; P(0)!=0 gives f in LP by Hurwitz. This proves the claimed full-input-class sufficiency for every rank-two finite spectral LP symbol.

## 8. Lean, scope, and unresolved frontier

[RankTwoTorus12.lean](RankTwoTorus12.lean) contains seven exact rational/list algebra checks: the sum-square and second-elementary coefficient sign (reverse-heat simplicity), finite product-of-root-moduli strict bound, bad-block/good-run error bound, and preservation of a strict directional gap under bounded coordinate perturbations. Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, local exit 0; all seven standard-only axiom lists. These do not formalize algebraic elimination, analytic continuation, phase local degree, equidistribution, complex analysis or the source entire-function statement. Exact analytic proof is above; independent reviews requested, no priority clearance or original count change.

The two-variable restriction is used only in §3–4 to make common phase root branches finite and to control the puncture windings. In higher rank the complex common-zero variety can have positive dimension; the phase zero set need not consist of isolated points, and the branch-velocity proof cannot simply be repeated. Previously established independent products and independent sums of arbitrary rank remain covered by their own arguments. General dependent higher-rank finite spectra, continuous spectral measures, and the unrestricted infinite-zero LP classification remain open.
