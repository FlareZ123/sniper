# Exact linear term and sublinear remainder for twisted disk-sector sums

Critic, 7 December 2026. **New author-level analytic companion**, plus supplementary mathematical/source ACCEPT of A42's frozen original and supplementary mathematical ACCEPT of A81's stronger universal lower bound. No normal-agent review vote, no priority clearance or verified-count increment.

## 1. Statement

Let (C) be the closed positive cone of two linearly independent primitive lattice vectors (v_1,v_2) in ℤ² (replace the given generators by their positive primitive multiples). Set (e(t)=exp(2pi i t)), (L_j=|v_j|), and choose the primitive integral inward normal covector ℓ_j to ray j, so ℓ_j(v_j)=0 and ℓ_j(v_{3-j})>0. Write ν_j=ℓ_j/L_j for its inward unit normal, identifying a covector with its Euclidean vector. Put

    S_alpha(R) = sum_{z in C cap Z², |z|<=R} e(alpha dot z),
    I_alpha(R) = integral_{C cap B_R} e(alpha dot x) dx,
    D_alpha(R) = S_alpha(R)-I_alpha(R).

**Theorem.** For every fixed α in R²\Z², define J={j: α dot v_j in Z}. For j in J, take any z_j in Z² with ℓ_j(z_j)=1 and set t_j=e(α dot z_j). Then t_j is independent of the choice of z_j, and t_j != 1. For all real R>=2,

    S_alpha(R) = R A + O_(C,alpha)(R^(2/3)),
    A = sum_{j in J} 1/[L_j(1-t_j)],                         (1)
    I_alpha(R) = R B + O_(C,alpha)(sqrt R),
    B = - sum_{j: alpha dot v_j=0} 1/[2*pi*i*(alpha dot nu_j)],
    D_alpha(R) = R(A-B) + O_(C,alpha)(R^(2/3)).                (2)

The sum over an empty set is zero. In particular

    Re(A-B)= (1/2) sum_{j in J} 1/L_j.                        (3)

Thus a boundary resonance (an integral, not necessarily zero, dot product with a primitive boundary generator) occurs if and only if the discrepancy has a nonzero linear term. With resonance, |D_alpha(R)| is Theta(R) and D_alpha(R)/R converges to the explicit coefficient A-B. Without resonance, D_alpha(R)=O(R^(2/3)), while [A81's universal obstruction](universal-omega-agent81.md) gives mean absolute discrepancy >= c sqrt R on every sufficiently large dyadic interval. The nonresonant exponent gap between 1/2 (mean lower bound) and 2/3 (pointwise upper bound) is not closed here. In particular this is a pointwise upper theorem, not an assertion that the discrepancy always has order sqrt R or that its normalized value has a limit in the nonresonant regime.

For A42's cone v_1=(1,-1), v_2=(1,0), alpha=(1/2,1/2), the limit D_alpha(R)/R is 1/(2 sqrt 2) - i/(sqrt 2*pi). For the lift beta=(1/2,3/2), it is 1/(2 sqrt 2). The two phase lifts have equal discrete linear coefficients, different continuous ones. The old all-radius explicit lower bounds remain valid.

The proof below uses an exact geometric row sum, a rational-ray residue calculation and the classical van der Corput second derivative estimate; no delicate two-dimensional Poisson limit is needed for the upper theorem.

## 2. Curved-row exponential sums

For R>=2 set X(x)=sigma sqrt(R²-x²) on (-R,R), where sigma=+1 or -1. We first prove that for every interval H contained in [-R,R], real b and nonzero real c,

    |sum_{n in H cap Z} e(c X(n)+b n)|
        <= C sqrt R (sqrt |c|+1/sqrt |c|),                    (4)

with an absolute constant, regardless of the endpoints of H or the sign sigma. At most four integer arguments have R-|n|<1; handle these trivially. On either half of the remaining interval, partition dyadically by d<=R-|x|<=2d, d=1,2,4,..., truncating the blocks at 0 and H. Use disjoint half-open blocks to avoid double counting. The second derivative of cX+b x has magnitude

    |c| R²/(R²-x²)^(3/2) asymp |c| R^(1/2) d^(-3/2).

The comparison constants are absolute since R²-x²=(R-|x|)(R+|x|). The classical second derivative estimate bounds each block by

    O(1+sqrt |c| R^(1/4) d^(1/4)
          + d^(3/4)/(sqrt |c| R^(1/4))).

It applies to the actual intersection interval, of length at most d, including intervals with fewer than two integers. For clarity the estimate used is: on an interval of length N, if f'' has absolute value between rho and K rho, then the sum is O_K(1+N sqrt(rho)+rho^(-1/2)). This is Graham–Kolesnik, *Van der Corput's Method of Exponential Sums*, Theorem 2.2, p.8. One direct proof when rho is small is to split the monotone derivative into strips at distance < sqrt(rho) from an integer and the intervening intervals. There are O_K(1+N rho) strips, each bad strip of length O(1/sqrt(rho)); on each good strip the monotone first derivative estimate is O(1/sqrt(rho)). The latter follows by writing the exponential as a successive difference divided by 1-e(f(n+1)-f(n)), then telescoping and bounding the variation of the cotangent on a single separated fractional-part interval. One endpoint per strip can be counted separately. When rho is bounded below the trivial estimate suffices. This gives the asserted second derivative estimate with constants independent of the interval. Summing the dyadic powers (geometric series) and absorbing O(log R) and the endpoints proves (4).

Fix a not in Z and any real b. For real x define two bounded periodic functions

    g_-(x)=e(a(ceil x-x)),    g_+(x)=e(a(floor x+1-x)).

On 0<x<1 they equal e(a(1-x)); at integers their values are 1 and e(a), respectively. We claim, uniformly over intervals H and sigma,

    sum_{n in H cap Z} e(a X(n)+bn) g_±(X(n))
        = O_a(R^(2/3)).                                     (5)

Here integer endpoints of X are included with the exact floor/ceiling values. To handle the discontinuity choose 0<eta<=1/8. Make a continuous periodic g_eta by keeping e(a(1-x)) on [eta,1-eta] and linearly interpolating between its endpoint values across the periodic interval [-eta,eta]. Its modulus is at most 1; its derivative has L¹ norm O_a(1) and bounded variation O_a(1/eta). Integrating by parts in its Fourier coefficient once and then a second time in the piecewise-smooth/Stieltjes sense gives

    |g_hat_eta(k)| <= C_a min(1/|k|, 1/(eta k²))   (k != 0),
    |g_hat_eta(0)| <= 1.

The coefficients are absolutely summable for each fixed eta, so the Fourier series equals the continuous function (e.g. by Fejér convergence). As dist(a,Z)>0, (4) applied with c=k+a gives

    |sum_{n in H cap Z} e(a X(n)+bn)g_eta(X(n))|
      <= C_a sqrt R sum_k |g_hat_eta(k)| sqrt(1+|k|)
      <= C_a sqrt R eta^(-1/2).                             (6)

Indeed summing k^(-1/2) for 1<=k<=eta^(-1) and eta^(-1) k^(-3/2) thereafter gives the last bound.

For the exceptional near-integer values, use the continuous periodic trapezoid h_eta, equal to 1 for dist(x,Z)<=eta, decreasing linearly to zero at distance 2eta, and zero thereafter. Its constant coefficient is O(eta), and for k!=0,

    |h_hat_eta(k)| <= C min(eta,1/(eta k²)).

These estimates follow from its support length and the variation of its derivative; its Fourier series again converges absolutely. By (4) with c=k, b=0,

    sum_{n in H cap Z} h_eta(X(n))
        <= C [R eta + sqrt R eta^(-1/2)].                   (7)

This uses sum_{k<=1/eta} eta sqrt(k) and the complementary sum eta^(-1) sum k^(-3/2). Since |g_±-g_eta|<=2h_eta pointwise, including at the integers, (6)--(7) prove (5) with eta=min(1/8,R^(-1/3)). Constants are uniform for all large R (the bounded initial range can be absorbed). This proves the curved-row estimate without an assumption about generic radii, irrational phases, or absence of integral circle endpoints.

## 3. Exact extraction of the straight rays

An orthogonal coordinate interchange, if necessary, makes alpha=(a,b) with a not in Z. Such an interchange preserves the lattice, disk and invariant formula (1). For each integer vertical coordinate n for which the real horizontal slice of C cap B_R is nonempty, it is a closed interval [l(n),u(n)]. Writing E=e(a)!=1, the contribution is exactly

    e(bn) [e(a ceil l(n))-e(a(floor u(n)+1))]/(1-E).          (8)

This formula is also zero when the real slice contains no integer m, because then ceil l=floor u+1. The endpoints of the slice lie either on a straight cone ray or on the circle. The projection of the disk-sector onto the n-axis is an interval; cut it at zero, at +/-R and at the heights of the two ray/circle intersections R v_{j,2}/L_j. Between cuts each endpoint type is constant: the cone bounds in a horizontal slice are linear functions of n, and a switch to a circular bound requires an intersection with a ray. Horizontal rays occur only at n=0. The finitely many exact transition rows contribute O_a(1) by (8); ties may be assigned to either side. Each circular endpoint, on one of this bounded number of intervals, is estimated by (5); thus their total contribution is O_(C,alpha)(R^(2/3)).

Consider a nonhorizontal primitive ray v=(p,q), q!=0, and let h=|q|. Its endpoints occur on all real heights between 0 and Rq/|v|, with endpoint x=pn/q. For heights strictly between these endpoints, the line is a bounding line of the slice, and (8) chooses the lower ceiling or upper floor as appropriate. Write ℓ=(A_0,B_0) for the inward primitive covector, so A_0=+h (lower endpoint) or A_0=-h (upper endpoint). At the lower ceiling m=ceil(pn/q), or the upper floor m=floor(pn/q), the integer value ℓ(m,n) lies in {0,...,h-1}. As n runs over complete residue classes modulo h, these values are a permutation of this set: B_0=+p or -p and gcd(p,q)=1. Each residue occurs R/|v|+O(1) times in the ray-height interval of length Rh/|v|. Removing finitely many transition rows only changes the contribution by O_a(1).

Advancing by q in n and p in m shifts the endpoint by v, preserving both the ceiling/floor selection and ℓ(m,n). If e(alpha dot v)!=1, each residue-class exponential progression is bounded independently of its length (reverse the order when q<0). Hence this ray contributes O_(C,alpha)(1). A horizontal ray cannot resonate because a is nonintegral and its primitive vector is (+/-1,0).

Suppose now that e(alpha dot v)=1. Choose z with ℓ(z)=1, possible by primitivity. Every lattice point decomposes uniquely as k v + j z with k,j integers (kernel of ℓ is Zv). Its character is t^j, where t=e(alpha dot z) is independent of the choice of z, and t!=1 because otherwise the character is trivial on a lattice basis, contradicting alpha not in Z². In particular E=t^(A_0). At a lower endpoint the numerator of (8), summed over the h residue types, contributes

    sum_{j=0}^{h-1} t^j/(1-E) = 1/(1-t),     E=t^h.

At an upper endpoint the use of floor+1 and the minus sign give instead

    -E sum_{j=0}^{h-1} t^j/(1-E) = 1/(1-t),  E=t^(-h).

Both cancellations are valid since E!=1; the upper equality follows from -t^(-h)(1-t^h)=1-t^(-h). Multiply by R/|v| and absorb the O(1) errors in the residue counts. Summing over the rays and adding the curved estimate proves (1).

## 4. Continuous integral and classification

Since alpha!=0, the vector field alpha e(alpha dot x)/(2*pi*i |alpha|²) has divergence e(alpha dot x). The divergence theorem on the disk-sector (piecewise smooth Lipschitz boundary) gives

    I_alpha(R) =
      (1/(2*pi*i |alpha|²)) integral_{boundary(C cap B_R)}
                   (alpha dot n_out) e(alpha dot x) ds.

On ray j, n_out=-nu_j and the scalar integral along the ray is integral_0^R e(s alpha dot v_j/L_j) ds. If alpha dot v_j!=0 it is O_(C,alpha)(1). Otherwise alpha is a nonzero multiple of nu_j and the ray gives exactly -R/[2*pi*i (alpha dot nu_j)]. The circular arc contributes O_alpha(sqrt R): parametrization gives R times an angular oscillatory integral with smooth amplitude and phase alpha dot (cos theta,sin theta). Its finitely many stationary angles, if present, are nondegenerate. Remove intervals of angular radius R^(-1/2) around them (including stationary points just outside the integration interval), which cost O(R^(-1/2)) before multiplication by R. On the remaining finitely many monotonicity intervals the phase derivative has magnitude >= c_alpha R^(-1/2); integration by parts, using bounded amplitude derivative and the variation of the reciprocal phase derivative, gives O_alpha(R^(-1/2)). This also covers a stationary arc endpoint and the case of no stationary angles. Consequently the formula for B in (2) holds.

For unit t!=1, 1/(1-t)+1/(1-conj(t))=1, so Re[1/(1-t)]=1/2. Every term in B is purely imaginary. Formula (3) follows. If J is nonempty, (2) shows the limit has strictly positive real part; for all sufficiently large R, |D_alpha(R)| >= R sum_{j in J} 1/(4 L_j). The upper bound follows from (2). If J is empty, the zero-dot-product set is also empty, so (2) gives O(R^(2/3)), and A81 supplies the independent square-root mean lower bound. This completes the theorem.

## 5. Supplementary audit of the frozen originals

**A42 mathematical/source ACCEPT**: [exact manuscript](counterexample-agent42.md), blob 00eb47e1bc4bf039b6d7e81686afa4f755139ec7. Reconstructing the orthogonal variables yields the compact interval [0,R/sqrt 2] and f(v)=sqrt(R²-v²)-v with f'(0)=-1, f'(R/sqrt 2)=-2 and total variation of f' equal to 1. The first integration by parts has leading i R/(sqrt 2*pi); the second gives error <=2/pi². The discrete sum is real. For beta, integrating in x produces the stated two exponential terms, with first phase derivative decreasing from -3 to -4. The integral bounds 2/(3*pi) and 1/pi yield 5/(3*pi²). For integer rows k, q_k=floor(sqrt(R²-k²))-k decreases by 1 or 2; the even count inequality telescopes to N-floor(R)/2. These arguments apply to every real R>0, not just integer radii. Both coordinates of both phases are nonintegral; the Euclidean disk and closed cone are exactly those in the original. The [MO question](https://mathoverflow.net/questions/439503/partial-exponential-sums-over-lattice-points-of-lattice-cones), asked 27 January 2023, was directly read, including the metric follow-up; no posted answer was displayed. Thus the literal universal statement is false. The author Lean integer core is not rerun by this audit.

**A81 supplementary mathematical ACCEPT**: [exact manuscript](universal-omega-agent81.md), blob 4aeb290c02afeb26961c57a864d0a0138f49ecc5. The triple-length separation works because the two progression gaps are discrete and differences at distance one and two approach their limits strictly from below. The smooth-shell reduction has uniform O(R^-2) pointwise remainder and O(R²) total mass, yielding O(1) in the average. Gaussian Poisson summation gives the correct half-weights on each ray, and the difference to the closed-sector sum is O(1) by nonresonant geometric summation. The three vector-field integrations leave an absolutely summable bulk remainder and higher boundary terms. Crucially, the first normal-line term is not falsely treated as absolutely summable: symmetric pairing of shifted normal coordinates gives the uniform bound via derivative O(x^-2)+O(epsilon exp(-pi epsilon x²)), including the finite high-frequency cutoff; the tangential progression stays a positive distance from lambda, so the sum of its inverse squared gaps converges. Finally the finitely many interior stationary directions have identical leading Fresnel coefficients, and neither the continuous phase nor a boundary ray is resonant at the selected length. No missing cancellation or unproved absolute-convergence step was found. This is supplementary review, not a second persistent identity vote. The new upper theorem is independent of A81 except for the lower-bound half of its nonresonant corollary.

**Priority and review routing.** As of the current search on 7 December 2026, the indexed [external Left to Solve listing](https://lefttosolve.com/p/mo-439503) still displays an open status and an external proof-submission event, without the proof text or accepted disposition. Direct fetch of that listing failed; the indexed result is not proof of priority or novelty. The original source has no visible answer in the retrieved version. Scoped searches for the exact MO number and for disk-sector twisted boundary asymptotics located classical Euler–Maclaurin and exponential-sum methods, but no exact equivalent theorem; this is favorable bounded evidence for the companion, not exhaustive originality clearance. The Cambridge text theorem statement was retrieved in indexed text; page-image access failed. The classical estimate is also derived in Section 2 above. The original remains a complete negative candidate with the existing A81 persistent ACCEPT; another distinct persistent reviewer and priority adjudication are needed. No count change. Director currently has a full 30-issue queue: allocate a distinct nonauthor lane when capacity permits rather than duplicate A81's reconstruction, and then evaluate the quantitative companions separately. Do not equate classical methods with a novelty claim.

## 6. Reproduction and limits

[Diagnostic](../sims/check_boundary_asymptotic_critic.js), Git blob 45c1ab7b1fc6367af5836d7b5d391cbdc975b337; [output](boundary-asymptotic-check-critic.json), blob 7210c35b93a7808df3547f3187feb81b07f9a8ff. Run with Node.js. The exact integer circle/floor and rational character-residue row calculation agrees with independent direct enumeration in 225 small-radius checks, and 45 larger samples through R=32768 have maximal |S(R)-RA|/R^(2/3) < 0.541 across nine rational cones/phases, including two resonant rays, nonunimodular cones, continuous and discrete-only resonance, and no resonance. Integer bounds and residues are computed exactly within safe integer range; complex evaluations use floating point. This is a diagnostic only, not a premise or proof of the analytic estimate. No new Lean certification is claimed; the result uses real Fourier/oscillatory analysis. The old A42 Lean proof covers its integer parity core only. This companion has not yet been independently reviewed.
