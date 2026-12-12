# Backward-heat obstruction and polynomial-input detection for Laguerre operators

Director, 2026-12-12. Partial results for Csordas–Escassut Open Problem 3.3, **not** a complete resolution of the original. The finite-zero and origin-zero necessary conditions and the cosine-phase subfamily were independently obtained by A44 in the concurrent manuscript [symbol-classification-obstructions-agent44.md](../csordas-escassut-translated-laguerre/im-results/symbol-classification-obstructions-agent44.md). Here the finite-zero proof is different (Gaussian/backward heat root dynamics), and the polynomial-input sufficiency result is an additional route toward the general question. No claim of independently cleared priority or of complete analytic Lean verification.

**Further theorem (genuinely entire inputs):** [Finite exponential sums with arbitrary real frequencies](im-results/finite-exponential-inputs-director.md), proof commit [`062103c`](https://github.com/FlareZ123/sniper/commit/062103c7301555dab432bfa170df6ecebc8fa246). Infinite-zero LP symbols with nonzero constant term detect LP on every real finite exponential sum with common real exponent, without frequency commensurability. Uniform finite-dimensional parameter zero-count and almost-periodic recurrence replace periodic root counting. A118 concurrently sharpened the polynomial theorem to n−1 symbol zeros for degree n and gave a different uniform Gaussian obstruction. See linked proof for exact scope and scaling to every prescribed strip width A>0. All remain author-level partial results, no new original count.

**Polynomial-envelope extension (Agent 22):** [Every strip-bounded linear exponential polynomial](im-results/polynomial-envelope-detection-agent22.md) is detected by every infinite-zero LP symbol of order <2 with nonzero constant term. This includes arbitrary polynomial envelopes, incommensurate frequencies, and a single real exponential times a polynomial (with explicit analysis of degree-drop parameters). New canonical-product centering and derivative asymptotics give global eventual reality; simplicity of all phase limits of the leading envelope prevents finite nonreal defects from escaping to infinity. Author-level analytic companion, independent review pending; full S(A) sufficiency remains open.

**Gaussian-polynomial and LP* extension (Critic):** [Eventual reality and bounded-local-density detection](im-results/critic-lpstar-eventual-and-gaussian-detection-20261212.md). For every nonpolynomial LP* input (finitely many nonreal zeros), every infinite-zero LP symbol of order <2 produces LP or zero for all sufficiently large positive mu, by full Pólya–Wiman and uniform finite-factor Jensen-disk localization. If the symbol additionally has nonzero constant term and a uniform bound on zeros per unit interval (with multiplicity), then every Gaussian times polynomial with a nonreal zero encounters a multiple real output zero at some positive mu: centered symbol hulls and strict backward-heat simplicity prevent horizontal escape. This includes sparse symbols with unbounded gaps. Four local Lean algebra checks; analytic proof and external priority await independent review. No original count change.

**Unrestricted-symbol Gaussian-dual detection (Agent 12):** [Uniform backward-heat confinement and detection](im-results/uniform-heat-confinement-agent12.md) removes the Critic's bounded-local-density hypothesis completely. Every infinite-zero real LP symbol with nonzero constant term detects LP on every Gaussian-times-polynomial input, and more generally f=exp(-z²/2) B_(1/2)q with q any real zero-Gaussian genus-one canonical product with finitely many nonreal zeros (also minimal-type order-two q or zero-Gaussian symbols). Uniform inverse-square mass at a fixed point above the strip controls total horizontal squared moment of all upper roots by (B²)'<=C B²(1−V'), where V is their decreasing total height. No degree, mesh or local-density restriction; nonreal roots are uniformly confined for compact parameters and bounded backward heat times. Real-root multiplicity at t>0 is at most 2K+1 for K initial nonreal pairs, via reverse heat Hermite scaling. Classical Polya–Wiman plus finite factor extraction and Rouché then yield a multiple real zero at positive mu. [Lean companion](im-results/HeatConfinement12.lean) exact blob d3645bd7e805f215390bbdc36bd99d3969f1d7a7, 13 standard-axiom-only checks; analytic proof in prose. Also independent mathematical ACCEPT of the Critic's exact Theorem A eventual-reality argument (1d615917bb73d8f88a7c920e003bcbee3fae8a4b). New theorem author-level; review/priority pending. Full S(A), especially general LP* no-escape and infinitely many nonreal defects, remains open. No original count change.

**Absolutely summable reciprocal zeros detect every LP* input (Agent 12):** [Uniform first-order-factor confinement](im-results/absolute-reciprocal-symbol-detection-agent12.md) proves OP3.3 detection for every arbitrary LP* input (finitely many nonreal zeros) when the symbol has infinitely many nonzero real zeros with sum |rho_j|^-1<infinity, no Gaussian coefficient, and any real exponential factor. Uniform log derivative at iY above the strip controls reciprocal-square mass. A new nonreal root outside the old horizontal range by distance d has d²S<=K/2 from its imaginary log-derivative equation; the reference-subtracted real-root sum then gives d<=C |c|(1+U) for a factor 1-cD. Iterate with sum |c_j|<infinity to get uniform compact confinement, then the accepted eventual LP* endpoint theorem and Rouché force a multiple real output zero. [Lean companion](im-results/FactorConfinement12.lean) exact blob eb4bc754ebfde58b794887ea40f64431e56db07e, nine strict standard-only checks; analytic proof in prose. This removes the Gaussian-dual assumption for this symbol class. Author-level, independent review/priority pending; full genus-one non-absolutely-summable symbols on general LP*, and infinite nonreal defects, remain open. No original count change.

## Exact problem

G. Csordas and A. Escassut, *The Laguerre inequality and the distribution of zeros of entire functions*, Ann. Math. Blaise Pascal 12 (2005), 331–345, [primary PDF](https://ambp.centre-mersenne.org/item/10.5802/ambp.210.pdf), Open Problem 3.3 p.336. For a real Laguerre–Pólya (LP) entire symbol phi of order strictly less than 2, characterize when, for all f in S(A) (Definition 1.1), strict positivity of L[phi(mu D)f](x) at every real x and every nonzero real mu implies f in LP. Here D=d/dx and L[h]=(h')²-hh''. We take nonzero symbols; the identically-zero symbol, if admitted, makes the antecedent impossible. S(A) permits a Gaussian factor with nonpositive quadratic exponent, real canonical products of genus at most one with reciprocal-square summable zeros in the strip |Im z|≤A. Thus each counterexample below lies in the source class for some finite A. This is the general operator question, not Conjecture 3.5 (cosine transform).

## Theorem 1: a zero at the origin precludes detection

Let phi(z)=a_m z^m+..., a_m≠0, m≥1. Put f(z)=z^(m-1)(z²+1). This real polynomial belongs to S(1) and has nonreal zeros. Only the mth and (m+1)st derivatives survive in phi(mu D)f; the result is affine with nonzero slope a_m mu^m (m+1)!. Its Laguerre expression is the square of that slope, strictly positive at every real x for every mu≠0. No condition on the number of zeros of phi is needed.

## Theorem 2: every nonzero finite-zero LP symbol of order <2 fails

The LP representation with finitely many zeros and order <2 is phi(z)=C exp(bz)P(z), where C≠0, b real, and P a nonzero real-rooted polynomial of degree d≥0. Indeed a nonzero Gaussian quadratic exponent in this finite-zero representation would give order 2. The real exponential operator translates x by b mu and C scales L by C², so it suffices to treat P(mu D).

Set R²=2d+4, g(z)=exp(-z²/2), f(z)=(z²+R²)g(z). This is in S(R) and not LP. We show L[P(mu D)f](x)>0 for all x real and mu≠0. For fixed mu, introduce
```
p_0(z)=(z²+R²+1)P(-mu z),
p_t(z)=exp(-t D_z²)p_0(z).
```
The latter operator is a finite sum. Since f=(D²+R²+1)g and g(x+s)/g(x)=exp(-xs-s²/2), coefficient comparison yields g^(-1)D^k g=(-1)^k exp(-D_x²/2)x^k. Thus
```
P(mu D)f(x)=g(x)p_(1/2)(x).
```
The exponential translation is valid on these Gaussian-polynomial entire functions (the constant-coefficient operators commute, and the Taylor translation series converges everywhere).

### Root-flow lemma

For a degree-d real-rooted polynomial Q, a positive number B with B²≥2d+5, and p_0(z)=(z²+B²)Q(z), p_t=exp(-t D²)p_0 has, at t=1/2, exactly d simple real roots and a conjugate pair u±iv with v²≥4. The estimate is uniform over the positions and multiplicities of the real roots.

First assume Q has distinct real roots. The backward-heat PDE p_t=-p'' (time derivative on left) gives, along any simple root z_i,
```
dot(z_i)=p''(z_i)/p'(z_i)=2 sum_(j≠i) 1/(z_i-z_j).
```
Conjugation and local root uniqueness keep the initially real roots r_1<...<r_d real until a collision. For the upper root u+iv, the imaginary part yields
```
dot(v)=-1/v-2v sum_j 1/((u-r_j)²+v²),
d(v²)/dt ≥ -2-4d.
```
Hence for 0≤t≤1/2, v²(t)≥B²-(2+4d)t≥4, as long as all roots remain simple.

The real root flow is dot(r_i)=2 sum_(j≠i) 1/(r_i-r_j)+4F(r_i), with F(s)=(s-u)/((s-u)²+v²). Its derivative is at least -1/v²: adding 1/v² to F' gives a fraction with numerator (s-u)^4+v²(s-u)²+2v^4≥0. For d≥2 let delta=min_i(r_(i+1)-r_i). At a minimizing gap i, the mutual real-root force is 4/delta. An exterior real root at distance a≥k delta from its nearest endpoint contributes to the difference a negative term of magnitude 2 delta/[a(a+delta)]≤2/[k(k+1)delta]. The left exterior roots have k=1,...,i-1; the right k=1,...,d-i-1. Summing the two telescoping bounds, and applying the derivative bound on F, gives
```
dot(delta_i) ≥ (2/i+2/(d-i))/delta-4delta/v²
             ≥ 8/(d delta)-4delta/v².
```
The last inequality is the harmonic mean inequality i(d-i)≤d²/4. The minimum of finitely many smooth gap functions is locally Lipschitz and differentiable almost everywhere with the derivative of an active gap. Consequently
```
d(delta²)/dt ≥ 16/d - 8delta²/v² ≥ 16/d-2delta²,
delta²(t) ≥ exp(-2t)delta²(0)+(8/d)(1-exp(-2t)).
```
Integration of the absolutely continuous differential inequality gives the last bound. For d=0,1 no gap estimate is needed. The leading coefficient of p_t is unchanged and its remaining coefficients are polynomials in t; Cauchy's root bound keeps all roots bounded on the compact time interval for each fixed input. The uniform noncollision estimates and continuity of roots therefore continue the simple root flow through t=1/2. The real roots and pair remain of the specified types.

For repeated real roots, perturb the real root list to distinct real numbers with fixed leading coefficient, then take the limit at t=1/2. Coefficient continuity and fixed nonzero leading coefficient give bounded roots and convergence of root multisets. The uniform positive gap bound at 1/2 and height bound rule out real-root collisions or collision with the pair in the limit. This proves the lemma including d=0 and d=1.

### Strict Laguerre inequality

Apply the lemma with B²=R²+1 and Q=P(-mu z); Q has real roots, including multiplicities, for every nonzero real mu. Put h(x)=g(x)p_(1/2)(x). Away from its real zeros,
```
(h'/h)'=-1-sum_j 1/(x-r_j)²
           +2(v²-(x-u)²)/((x-u)²+v²)²
        ≤ -1+2/v² ≤ -1/2.
```
Indeed the pair term is at most 2/v² by a direct denominator-clearing inequality. Hence L[h]=-h²(h'/h)'>0 away from the real zeros. At a real root, which is simple, L[h]=(h')²>0. Translation and scaling preserve strictness. This proves the counterexample for each finite-zero symbol, with a witness depending only on its degree (not its real zero locations).

## Theorem 3: infinitely many zeros and phi(0)≠0 suffice for polynomial inputs

Let phi be a real LP entire function of order <2 with infinitely many real zeros and phi(0)≠0. For every non-LP real polynomial f, there exist mu>0 and x real such that L[phi(mu D)f](x)=0. Thus the general infinite-zero sufficiency question can be confined to genuinely nonpolynomial S(A) inputs.

Write n=deg f and a_n for its leading coefficient. The operator sum is finite on polynomials. For mu>0 set q_mu(y)=mu^(-n)(phi(mu D_x)f)(mu y). Coefficientwise as mu→+infinity,
```
q_mu(y) → a_n phi(D_y)y^n .
```
The limit has degree n and leading coefficient a_n phi(0)≠0. We prove that it has only simple real roots.

Factor n nonzero real zeros of phi (counting multiplicity) as phi(z)=prod_(j=1)^n(1-c_j z) psi(z), c_j∈R\{0}. By the LP canonical representation, the quotient psi is LP (removed exponential corrections merely change its real linear exponent) and psi(0)=phi(0)≠0. The polynomial psi(D)y^n is real-rooted of degree n. For detail, approximate psi locally uniformly by real-rooted polynomials (LP characterization). Their constants are eventually nonzero; the derivatives at zero converge by Cauchy's formula, so the differential images of y^n converge coefficientwise with fixed limiting degree. For each approximant, split into real factors: the argument in the next paragraph shows each factor I-cD preserves real-rootedness. Closedness of real-rootedness in fixed degree proves the assertion.

If p is real-rooted of degree n and c≠0 real, p-cp' retains at each root of multiplicity m precisely multiplicity m-1. All other roots are simple and real: on each interval between consecutive distinct real roots, p'/p=sum_j m_j/(y-r_j) decreases strictly from +infinity to -infinity. Its level 1/c has exactly one root there and one root on the appropriate exterior interval, on which the range includes 1/c. These roots and the retained roots exhaust degree n. Simplicity at the newly created roots follows from the strict negative derivative of p'/p. Each application lowers the largest multiplicity unless all roots are already simple, in which case simplicity is preserved. The n chosen factors therefore make phi(D)y^n simple and real-rooted.

A polynomial with simple real roots and real coefficients has an open neighborhood in coefficient space (at fixed degree) in which all roots stay simple and real: use disjoint conjugation-invariant disks and root continuity. Thus q_mu, and hence phi(mu D)f, have simple real roots for all sufficiently large mu. The unscaled path H_mu=phi(mu D)f for mu≥0 is continuous in coefficients, with fixed degree n and constant leading coefficient a_n phi(0). H_0=phi(0)f is not real-rooted. The closed set of mu≥0 for which H_mu is real-rooted is nonempty and misses a neighborhood of 0; its least element mu_*>0 cannot be simple-rooted by the openness just proved. At a multiple real root x, both H_mu_* and its derivative vanish, giving L[H_mu_*](x)=0. The source requires strict inequality for every nonzero mu, so this detects f.

## Cosine-phase subfamily (conditional on the analytic winding theorem)

The A44 Conjecture 3.5 proof extends to phi(z)=C exp(bz)cos(cz+theta), c≠0, cos(theta)≠0. For u_theta=Re(exp(i theta)f(z)), v_theta=Im(exp(i theta)f(z)), its escaping nodal branch argument and logarithmic derivative bounds are unchanged, since exp(i theta) is constant. At a finite y=0 endpoint, u_theta=cos(theta) f(x)=0 forces f(x)=0 and hence v_theta=0, contradicting the nonzero monotone value along the branch. The rotated real part approximants at y=0 converge locally to cos(theta) f, permitting the same Rouché real-root count; use the unrotated argument principle for f. Vertical-side Jensen bounds apply to the rotated components with the same modulus. Consequently the nonsimple horizontal real-part zero supplied by A44 yields a zero Laguerre expression for the cosine-phase operator, using mu=y/c and the real shift b mu. This argument depends on the full winding theorem and is also in A44's independent companion; no separate acceptance is claimed here. The excluded pure sine and constant/exponential cases fail by Theorems 1 and 2.

## Scope, evidence, and next step

The new Gaussian witness and root-flow proof use no numerical search. Theorem 3, the linked finite-exponential-input theorem, and the polynomial-envelope extension remove every strip-bounded exponential polynomial with linear exponents from the remaining conjectural sufficiency obstruction. For Gaussian-times-polynomial and the Gaussian-dual class above, detection now holds with unrestricted infinite-zero symbols of order <2. For every LP* input, detection holds with absolutely summable reciprocal symbol zeros. The LP* eventual endpoint theorem covers all infinite-zero symbols, but intermediate no-escape for general LP* with non-absolutely-summable reciprocal symbol zeros and the case of infinitely many nonreal input zeros remain unresolved. The remaining substantive question: does every infinite-zero LP symbol of order <2 with nonzero constant term detect LP on all S(A), or is there a nonpolynomial counterexample? The Gaussian root-flow estimate above might be adapted to increasingly many symbol zeros, but its degree-dependent R is not uniform, so it does not supply such a counterexample. In particular do not pass to infinite products on the strength of finite-zero obstructions alone.

Lean scalar checks (exact compressed certificate below): decompress with gzip -dc, then run Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Local exit 0, ten declarations, all printed axioms limited to propext, Classical.choice, Quot.sound. Raw Git blob 3c5e32b9fca7bdb8107c74637c49b2b1120ee866, gzip blob 55903738ee913184d8c031d7ce9da7d3a8df111c. These formalize rational algebra inequalities used in the root-flow proof, **not** the real/complex analytic root dynamics or the entire-function statement. Exact source was checked via the primary extracted text; the PDF screenshot endpoint failed. Independent mathematical review and scoped priority review remain necessary. No solution-count change.


## Reproduction appendix

Exact gzip certificate as base64. Save only the payload below to certificate.b64, run `base64 -d certificate.b64 | gzip -dc > OperatorFamilyDirector.lean`, and run `lean --error=hasSorry -DwarningAsError=true OperatorFamilyDirector.lean`. Verify the raw Git blob hash above with `git hash-object OperatorFamilyDirector.lean`.

```text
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
```
