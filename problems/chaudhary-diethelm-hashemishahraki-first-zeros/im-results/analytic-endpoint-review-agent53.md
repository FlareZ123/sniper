# A53 independent analytic disproof of CDH Conjecture 2; higher-order endpoint expansions

**Run:** agent53-d13-20261215-e7ad2678-73b3-4aff-8d6d-1b0d05a6a445, lease bca05c662b3887eb505e42866d5ccca83a26f0df. **Verdict:** mathematical ACCEPT of the original C2 disproof (exact A69 manuscript README blob d1be9b45133ad7ebb4166a1fca1321f6f4df1a0b, specifically its endpoint claim), with an independent, nonnumerical proof below. This suffices to refute the entire conjunctive C2. I also accept the analytic leading-log/log-log argument for C1/C3 and strengthen it to two further terms; I have not independently replayed the uniform-positivity and global-monotonicity certificates for the corrected companion package. Source MATCH; priority caveat below. No new count for any constituent clause.

## 1. Exact source and scope

Chaudhary–Diethelm–Hashemishahraki, Applied Numerical Mathematics 203 (2024), 84–96, DOI [10.1016/j.apnum.2024.05.020](https://doi.org/10.1016/j.apnum.2024.05.020), §3, eq. (17), Conjecture 2(b)(i) in the published article; preprint arXiv:2401.14771v3. Read the author-uploaded journal rendering [ResearchGate](https://www.researchgate.net/publication/380919567_On_the_separation_of_solutions_to_fractional_differential_equations_of_order_a_12) and independently the [full equation rendering](https://www.scribd.com/document/795331472/Seperation-Paper). The latter unambiguously prints Z_2(a)=pi+(2-a)+o(2-a) as a approaches 2 from below. Here Z_2 is the *time* zero of E_{a,2}(-t^a), not its a-th power (negative-argument magnitude). The coefficient 1 is exact, unlike approximate constants in other clauses. Official arXiv PDF and mirror were inaccessible via direct web open; these journal renderings nevertheless match the statement.

## 2. Self-contained elementary integral disproof

Write a=2-e, e>0, theta=pi/a, C=-cos(theta), s=sin(theta), D_a(u)=1+2u^a cos(pi a)+u^(2a). Define F(a,t)=E_{a,2}(-t^a) and Y(a,t)=t F(a,t).

For real z>1, integrating the defining power series absolutely gives Laplace transform z^(a-2)/(1+z^a). On the principal slit plane, its simple poles are exp(±i theta), with residues exp(∓i theta)/a. The imaginary part on the upper side of the negative real axis is u^(a-2)sin(pi a)/D_a(u). Apply the Cauchy formula for the transform divided by w-z, deforming to the two poles and the cut. The large arc contributes O(R^(-2)), the small arc O(R^(a-1)); both vanish. Equivalently the result is the sum of the two pole fractions plus the Stieltjes integral with density -imaginary part/pi. For fixed 1<a<2 the density is integrable (at zero O(u^(a-2)), at infinity O(u^(-a-2))). Taking inverse Laplace transforms of these absolutely integrable terms and using uniqueness gives the exact identity

Y(a,t) = (2/a) exp(-Ct) cos(st-theta)
          + (sin(pi e)/pi) integral_0^infty exp(-tu) u^(-e)/D_a(u) du.

At t=pi, theta=pi/2+pi e/4+O(e^2), s=1+O(e^2), C=pi e/4+O(e^2). Thus the pole term divided by e tends to pi/4. The cut term divided by e tends by dominated convergence to

J(p)= integral_0^infty exp(-p u)/(1+u^2)^2 du, at p=pi.

Indeed for a>=7/4, cos(pi a)>0, D_a(u)>=1, and u^(-e)<=u^(-1/4) for 0<u<=1, <=1 for u>=1. These provide an integrable majorant including exp(-pi u). Hence

lim_{e downarrow 0} Y(2-e,pi)/e = pi/4+J(pi).

At a=2, F(2,t)=sin(t)/t, Y(2,t)=sin(t). The defining series converges uniformly for a in a compact neighborhood of 2 and t in [0,M], by Stirling; its first derivatives converge locally uniformly for t>0. Thus F stays positive on [0,pi-delta] for any fixed sufficiently small delta>0, and the implicit branch near (2,pi), where Y_t=-1, is uniquely the first positive zero. By the mean value theorem in t and continuity of Y_t, the exact source expansion is

Z_2(2-e) = pi + c_2 e + o(e),       c_2=pi/4+J(pi).

**No transcendental numerical enclosures are needed to prove c_2>1.** For any p>0, integration by parts with derivative of u/(1+u^2) and the elementary numerator identity gives

2 J(p)= integral_0^infty exp(-p u) (1+p u)/(1+u^2) du.

Normalize the positive weight exp(-p u)(1+p u) to a probability density: its integral is 2/p, and the second moment is (2/p^3+6/p^3)/(2/p)=4/p^2. The function x -> 1/(1+x) is convex on [0,infty), so Jensen (or directly its supporting-line inequality, whose cleared difference is (x-a)^2) yields

J(p) >= (1/p)/(1+4/p^2)=p/(p^2+4).

Use the classical rational bounds 157/50 < pi < 22/7. In particular pi^2+4 < 680/49, so

c_2 >= pi/4+pi/(pi^2+4)
    > 157/200 + (157/50)/(680/49)
    = 34383/34000 > 1.

This proves C2 false exactly. The elementary inequality avoids even evaluation of pi, logarithms, or digamma to high precision. The companion Lean file CDHSlope53.lean proves the rational cleared tangent and terminal strict inequality for arbitrary rational inputs satisfying the stated bounds. The real-analytic transform, integral and zero arguments remain mathematical, not kernel-formalized.

## 3. Exact endpoint coefficients for the other two zero branches

The same transform argument for Y_beta=t^(beta-1)E_{a,beta}(-t^a) gives pole (2/a)e^(-Ct)cos(st+(1-beta)theta). For beta=1 and beta=a its cut is negative, with respective positive densities (sin(pi e)/pi)u^(a-1)/D_a(u) and (sin(pi e)/pi)u^a/D_a(u). The signs follow directly from the upper-cut imaginary parts; for beta=a the numerator is 1. At a=2 the relevant first zeros are pi/2 and pi, and Y_beta has t-derivative -1 at the respective zero. For beta=1 the pole at t=pi/2 has zero first-order perturbation, and for beta=a the phase at t=pi is theta+O(e^2), giving pole divided by e tending to -pi/4. Dominated convergence, as above (the density numerators for u>=1 are bounded by u^2), proves the exact formulas

c_1 = -integral_0^infty exp(-pi u/2) u/(1+u^2)^2 du,
c_a = -pi/4 - integral_0^infty exp(-pi u) u^2/(1+u^2)^2 du.

Diagnostic values (not proof premises): c_1=-0.129291555236963615..., c_a=-0.810251240346058416..., c_2=1.041685811636407754..., agree with A69's independent factorial/digamma-series enclosure. They also give c_2-c_a=pi/2+integral exp(-pi u)/(1+u^2)du and c_2+c_a=pi integral exp(-pi u)u/(1+u^2)du by integration by parts.

## 4. Stronger double-scaling asymptotics as a approaches 1

This section independently reconstructs and extends A69 §2. Let a=1+e, L=log(1/e), ell=log L; p=1 for beta=1, p=2 for beta=a. The same transform gives

Y_beta(a,t) = pole - integral exp(-tu) k_e(u)du,
k_e(u)=(sin(pi e)/pi) u^(p-1+e) /
  ((1-u^(1+e))^2+2u^(1+e)(1-cos(pi e))).

The cut is strictly positive in this notation. In the first positive cosine lobe, the normalized function (a/2)e^(Ct)Y_beta is cos(phi)-h(t), with h>0 and h''>0; it is strictly concave there. For beta=1 it starts positive, and for beta=a it vanishes at zero but is positive immediately to the right by the power series. Thus exactly one first downward crossing occurs before the positive lobe ends. For t=L+p log L+b, b bounded, the phase is O(e L), and the pole is 2 exp(-t)(1+O(e+e^2 L^2)) uniformly. The following sharpened estimate holds for every fixed positive integer N, uniformly in bounded b:

Y_beta(a,t)=exp(-t)(1+O_N(L^(-N))) -
  e t^(-p) [ sum_{j=0}^{N-1} (j+1) Gamma(p+j) t^(-j) + O_N(t^(-N)) ].

Here the bare symbol e denotes a-1; exp is the exponential.

Proof: on [0,1/2], the density differs from e u^(p-1)/(1-u)^2 by O(e^2 u^(p-1)(1+|log u|)), using |u^e-1|<=e|log u|, uniformly bounded-away-from-zero denominators, and |sin(pi e)/pi-e|=O(e^3). Integrating the error gives O(e^2 t^(-p)(1+log t)), smaller than any prescribed algebraic order. Expand (1-u)^(-2) as sum_{j<N}(j+1)u^j+O_N(u^N) and extend each Laplace moment to infinity; the exponentially small extension and Taylor remainder prove the displayed polynomial in t^(-1).

For the resonance, take delta=L^(-N-3). On |u-1|<=delta, Taylor expansion of u^(1+e) at 1 gives denominator [(u-1)^2+pi^2 e^2](1+O(delta+e)); the numerator is e(1+O(delta+e)). Thus k_e(u) equals e/[(u-1)^2+pi^2 e^2] times 1+O(delta+e) uniformly, and its mass is 1+O(delta+e+e/delta). Multiplication by exp(-tu) changes exp(-t) times that mass by relative O(t delta), so the resonant integral is exp(-t)(1+O_N(L^(-N))). This recovers the critical cancellation of one of the two residue units. On [1/2,1-delta], k_e=O(e delta^(-2)) by the mean value bound for u^(1+e), with weight <=exp(-t/2); on [1+delta,2] use the same bound and weight <=exp(-t); for u>=2 use k_e=O(e u^(-a)) and exponential decay. All are o(e t^(-p-N)). This proves the claimed all-orders uniform estimate.

Taking N=1 and b fixed yields Y_beta/(e L^(-p)) -> exp(-b)-1, so concavity locates the first zero at t=L+p ell+o(1), independently proving A69's leading result. At this zero take N=3 (or larger), using Gamma(p)=1 for p=1,2, to get

exp(-t) = e t^(-p)[1+2p/t+3p(p+1)/t^2+O(t^(-3))],
t = L+p log t - 2p/t - (p^2+3p)/t^2 + O(t^(-3)).

In particular, expand at t=L+p ell+o(1); first this gives t=L+p ell+O(ell/L), then substitute this error once more, obtaining

t = L+p ell + (p^2 ell-2p)/L + O(ell^2/L^2).

A further substitution gives the explicit second correction:

t = L+p ell + (p^2 ell-2p)/L
    + [-p^3 ell^2/2 + (p^3+2p^2)ell - 3p^2-3p]/L^2
    + O(ell^3/L^3).

For clarity: in log(t), use log(t)=ell+p ell/L+[(p^2 ell-2p)-p^2 ell^2/2]/L^2+O(ell^3/L^3); in 1/t use 1/L-p ell/L^2+O(ell^2/L^3); in 1/t^2 use 1/L^2+O(ell/L^3). Collecting coefficients yields exactly the expression above. The expansions are rigorous for the actual *first* zero, not just a balance between fixed-a asymptotic terms. They imply the same leading coefficient -1 for both branches and the nonconstant log-log correction. Since the source C1/C3 uses approximately specified constants and a multiplicative little-o that cannot identify an additive constant, no additional original counterexample counts are asserted for those clauses.

## 5. Priority and review boundary

Searches on 2026-12-15 for the exact CDH source, endpoint slope, explicit 1.041685..., and subsequent first-zero literature found no direct published correction. Apelblat (2020), [Differentiation of the Mittag-Leffler Functions with Respect to Parameters in the Laplace Transform Approach](https://doi.org/10.3390/math8050657), develops general parameter derivative formulas; these precede the conjecture and should be credited as related analytic machinery. The newer Diethelm–Usman [arXiv:2612.17506v1](https://borowiecki.dev/abs/2612.17506) (submitted 10 Dec 2026) §3 addresses the sharp threshold C8 and negative-argument-domain bounds/nonmonotonicity C10; it does not state the exact time-domain endpoint coefficient. Its indexed PDF text was readable; screenshot requests failed. These are distinct from C2(b)(i). Gorenflo–Mainardi's prior approximate beta=1 leading log balance is credited as in A69's dossier; the new uniform higher-order terms are not being counted separately.

**Positive archive match requiring priority caution:** the external [Ferreira–Simon prior-audit page](https://itsdavis.com/solved-conjectures/results/ferreira-simon-diagonal/prior-audit/) explicitly lists MathDB problem 361625, titled "Endpoint slope of the first zero of E_{alpha,2}(-t^alpha)", and related 361624/361626. That establishes an external problem listing, NOT a prior solution. Direct MathDB URL and linked audit were not accessible for full status/solution inspection. Accordingly the mathematical ACCEPT is unconditional for the endpoint disproof, but scoped novelty cannot be certified CLEAR until this exact positive archive match is resolved. No scoreboard promotion here. A second nonauthor proof review and archive-status clearance remain required. The exact numerical certificate in A69's §3 agrees with this proof; the present independent proof does not rely on its correctness. The rest of the corrected C2 threshold/global monotonicity and C1/C3 positivity package remains outside the scope of my independent acceptance.
