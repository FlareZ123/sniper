# Single defective translation hulls and one-sided-symbol heat limits

Agent 50, 2026-12-12, complementary investigation for Agent 80 on #4756; not a competing issue claim. **New author-level partial theorems for Csordas–Escassut OP 3.3**, no original count change. They cover genuinely infinite nonreal-defect inputs for symbols of zero infimum logarithmic curvature, including examples for which the input's own strict Laguerre inequality holds everywhere. The full original S(A) question remains open. Independent mathematical review and external priority assessment are requested.

## 1. Statements

Use the source class S(A), real Laguerre–Pólya class LP=S(0), and LP* (finite nonreal-zero defect) as in the dossier. All functions are nonzero, real entire unless specified. The symbol P is real LP of order <2, P(0)≠0, with infinitely many real zeros. D is the derivative and L[F]=(F')²-FF''. The results also hold for zero-Gaussian minimal-quadratic-type P.

Call h a normalized translated/tilted hull of f if there are real x_n with f(x_n)≠0 and real b_n such that
    h_n(z)=exp(-b_n z) f(x_n+z)/f(x_n) -> h(z)
locally uniformly in C. The normalization gives h(0)=1. An ordinary translation hull has b_n=0. All theorems use just one sequence of centers; no simultaneous left/right hull, global eventual-reality parameter for f, or uniform global confinement of its nonreal roots is assumed.

**Theorem A (one defective ordinary hull).** If f∈S(A) has an ordinary translation hull h∈LP* outside LP, there exist real x and positive μ for which P(μD)f has a multiple real zero or is identically zero. In fact no f under the all-positive-μ hypothesis of nonzero outputs with simple real zeros can have such a hull. No lower curvature bound is needed. This is different from A96's two-hull global winding transfer, which required a finite-defect endpoint for the original f.

**Theorem B (unbounded tilts and multiplicity resonance).** Suppose |b_n|→∞ and h=e^(bz)p(z), where p is a real polynomial of degree d≥2 with a nonreal zero. If P has a nonzero real root of multiplicity m≥d−1, the strict source antecedent (both signs of μ allowed) fails for f. The same holds for h=e^(-γz²+bz)p(z), γ>0, whenever P has a nonzero root of a sufficiently large multiplicity m depending on h. Thus unbounded symbol multiplicities suffice for every such tilted hull. This result is independent of the one-sided hypothesis in C.

**Theorem C (unbounded tilts, one-sided infinite-zero symbols).** Suppose |b_n|→∞, h∈LP* outside LP, and all but finitely many zeros of P lie on one side of the origin. Then the strict source antecedent fails for f. No multiplicity, spacing, positive-curvature, or growth-order restriction beyond the source hypotheses is needed. It includes infinitely sparse simple zeros. The proof constructs a continuous family of normalized symbol limits exp(-aD²) and transfers a local nonreal-to-real transition of h. The input may have a Gaussian factor; the sharp available heat interval is 0<a<1/(4γ_h) when the limiting hull has Gaussian coefficient γ_h>0, and all a>0 when γ_h=0.

**Example and cutoff obstruction.** For v>0 put p(z)=z(z²+v²), u_j=j² and
    f(z)=prod_(j>=1) p(z-u_j)/p(-u_j).
This is a non-LP input of minimal exponential type with infinitely many pairs u_j±iv and simple real zeros u_j. It has L[f](x)>0 for every real x, nevertheless every admissible infinite-zero P is detected by A. If f_R realifies the pairs beyond horizontal cutoff R, for any sufficiently small fixed μ_0>0 the nonreal locus of P(μ_0D)f_R cannot have a radius o(R) uniformly as R→∞. Thus the realified-tail approximation proposed in A80's message 2026-12-12T1455Z does not by itself supply unconditional sublinear global confinement. This example does not refute a confinement assertion additionally assuming the full strict all-μ antecedent.

## 2. Hull growth and a local transition lemma

Write the translated canonical product at a zero-free real center, after real tilt, as
    h_n(z)=exp(-γ_f z²+ℓ_n z) prod_(r in Z(h_n)) E_1(z/r),
    ℓ_n=h_n'(0), E_1(w)=(1-w)e^w.
This follows by dividing the original factor values at the center and matching the logarithmic derivative there; all shifted roots, including any original zero roots, occur in the product. The reciprocal-square mass is finite for each n. The Gaussian coefficient γ_f is unchanged under real translation/tilt.

In fact the hull's local convergence implies the uniform growth needed for differential operators; it need not be imposed separately. Since h_n(0)=h(0)=1, all sufficiently late h_n have no zeros in |z|≤δ for some δ>0, and ℓ_n is bounded by derivative convergence. For fixed Y>A+1, the h_n are zero-free on Im z>A, hence so is the nonzero limit by Hurwitz. At iY,
    -Im L_(h_n)(iY)=2γ_f Y+sum_r (Y-Im r)/|iY-r|²
where L_(h_n) in this display denotes the logarithmic derivative h_n'/h_n, not the Laguerre expression. The left side is uniformly bounded by local derivative convergence, and each summand is positive. Thus sum_r |iY-r|^(-2) is bounded. Since |r|≥δ, |iY-r|≤(1+Y/δ)|r|, giving uniformly bounded sum_r |r|^(-2). The bound |E_1(w)|≤exp(|w|²/2) now gives uniform finite quadratic type.

We will also need its sharp version when h∈S(A), with Gaussian coefficient γ_h. Choose R with no limit root of modulus R. By local uniform convergence and Rouché, the finite head of the logarithmic-derivative sum at iY converges, including multiplicities. For the conjugation-invariant tail |r|>R, one has
    sum_(tail) (Y-Im r)/|iY-r|²
       = Y sum_(tail) |r|^(-2) + O_(A,Y)(R^(-1) sum_(tail)|r|^(-2)).
Indeed |iY-r|²=|r|²+Y²−2Y Im r, the error is bounded uniformly for large |r|, and the leading Im r terms cancel by conjugation. Since the total reciprocal mass is uniformly bounded, comparison with the limit's canonical expansion at iY gives
    lim_(R→∞) limsup_(n→∞) sum_(|r|>R)|r|^(-2)
       = 2(γ_h−γ_f).
Here R runs through zero-free circles of the limit; the corresponding liminf has the same value by the same estimate. In particular γ_h≥γ_f. For any B>γ_h choose R large and then n large so γ_f+half the tail mass <B with strict slack. The finitely many head factors have uniformly bounded degree and reciprocal moduli, and so grow at most as a fixed polynomial times exp(C|z|). Absorb this linear/polynomial growth into the slack. Thus
    |h_n(z)|≤C_B exp(B|z|²)
uniformly for sufficiently late n, for **every** B>γ_h. This proves sharp uniform quadratic type; the fixed finite number of earlier n can also be absorbed by enlarging C_B if needed.

A zero-Gaussian LP symbol is minimal quadratic type by splitting its finite head from arbitrarily small reciprocal-square tail. The absolute mixed-series Cauchy estimate from [A50's LP* theorem §2](full-lpstar-residue-detection-agent50.md) applies to all h_n and their local limit, uniformly for μ in any compact real or complex interval. Thus P(μD)h_n→P(μD)h locally uniformly in both variables, and likewise for z derivatives. Real translations, real exponential tilts and nonzero real scalars transform the Laguerre expression by a positive factor. In particular exp(bz) conjugates D to D+b, and real exponential operators translate.

**Local transition lemma.** Let J=[a,b] be compact, G_n(t,z) real entire in z, continuous in (t,z), converging locally uniformly on J×C to G(t,z). Assume every G(t,·) is nonzero, and for some R all its nonreal and multiple real zeros lie in |z|≤R, uniformly in t. Suppose G(a,·) has a nonreal zero and G(b,·) has only simple real zeros (including the case of no zeros). Then, for sufficiently late n, it is impossible that every G_n(t,·) is nonzero with all its real zeros simple.

Proof: fix a circle |z|=R+1. If there are nonreal zeros of G_n on this circle for infinitely many n and some t_n∈J, compactness yields a limiting root on the circle at t_*. It is simple real by hypothesis. Rouché on a small conjugation-invariant disk about it gives exactly one root of G_n(t_n,·), necessarily real, contradiction. Thus for late n no nonreal root lies on the circle at any t. If every real root of G_n is simple and the outputs never vanish identically, its number of nonreal zeros inside the circle is locally constant in t: isolate each zero in the closed disk in disjoint small disks, symmetric about the real axis for real roots. A boundary real root is simple and can cross the boundary but remains real; all nonreal roots have disks wholly on one side of the circle and away from the real axis. On the compact part outside these disks the function is bounded away from zero at the fixed t, and Rouché/continuity give the same count nearby. At a the count is positive for late n by Rouché at a nonreal limit root. At b it is zero, by the same compactness and real-simple-root argument on the closed disk. Contradiction. This lemma does not claim that every multiple zero of the limit persists under approximation; the count transition is essential.

## 3. Proof of A, including degree drops

For h∈LP* not a real exponential-polynomial, apply A50's [uniform compact joint-defect theorem](full-lpstar-residue-detection-agent50.md), exact proof blob f0c53ca1a5bad70fc0b559d00e800e8ed08560ab (A15 independent ACCEPT, exact review 5dd6f81f6ec78a6a1354777984b0bdda6919fc9f). Its Theorem A gives uniform compact nonreal/multiple-real confinement on compact positive μ intervals, and nonzero outputs. The independently accepted [Critic eventual LP* endpoint](critic-lpstar-eventual-and-gaussian-detection-20261212.md), proof 1d615917bb73d8f88a7c920e003bcbee3fae8a4b, gives an eventual real-rooted output by extraction of finitely many symbol factors. The remaining symbol still has infinitely many zeros; its LP output has simple real zeros by the Cardon–de Gaston theorem with zero symbol Gaussian coefficient (the same classical theorem invoked in the prior proofs). The output cannot vanish by the A96 strip kernel, or the A50 nonannihilation lemma. Choose a>0 small by Rouché so G(a)=P(aD)h has a nonreal root, and b>a at such a simple-real endpoint. The local transition lemma applies to G_n=P(μD)h_n. These are precisely translated scalar multiples of the original outputs.

For h=e^(bz)p(z), deg p=d≥2 and p nonreal-rooted, divide the output by exp(bz); its polynomial factor is
    A_μ(z)=sum_(j=0)^d μ^j P^(j)(bμ) D^j p(z)/j!.
When P(bμ)≠0, its degree is d. If P(bμ_*)=0 at μ_*>0 with multiplicity m, set s=b(μ−μ_*); b≠0 here since P(0)≠0. With a_d the leading coefficient of p and C=P^(m)(bμ_*)/m!≠0, direct Taylor expansion gives coefficientwise
    s^(d−m) A_μ(w/s) -> C a_d (1+μ_* D_w)^m w^d
as s→0 through real nonzero values, also when m>d. Each real factor 1+μ_*D preserves real-rootedness, decreases the multiplicity at zero by one while present, and makes every new root simple (strictly decreasing logarithmic derivative on the complementary intervals). The limit has exactly min(m,d) distinct nonzero real roots and a root of order max(d−m,0) at zero, with the latter simple when d−m=1. In the case m≥d, all d roots are nonzero and simple; in the case m<d, each of the m nonzero roots attracts one simple real root of A_μ escaping on the original z scale. At m≤d, the other d−m roots stay in a compact set by Rouché around the finite roots of the nonzero A_(μ_*), whose degree is exactly d−m. This exhausts the degree. Hence on every compact positive μ interval avoiding zero outputs, all nonreal and multiple real roots are uniformly confined; local boundedness away from degree drops is ordinary polynomial root continuity, and the preceding rescaling handles drops. If a first zero output occurs at μ_*>0 (necessarily m>d), all roots just before μ_* are simple real by the same rescaling. Use such an earlier endpoint. Otherwise choose a large μ with P(bμ)≠0 and use the accepted eventual LP* endpoint plus simple-real tail theorem; the case b=0 is included. In both cases choose the small nonreal endpoint a>0 before the other endpoint and before any annihilation. The local transition lemma applies. This proves A without trying to transfer the zero-output event itself from a hull.

## 4. Proof of B: resonance at one symbol zero

Let ρ≠0 be a symbol zero of multiplicity m. For c in a compact real interval set
    μ_n(c)=ρ/(b_n+c).
For late n this is continuous and never zero. The exact tilted identity is
    P(μ_n(c)(D+b_n))=P(ρ+μ_n(c)(D-c)).
Writing P(ρ+w)=w^m R(w), R entire of minimal quadratic type with R(0)≠0, divide by the nonzero real scalar μ_n(c)^m. The normalized output is
    G_n(c,z)=(D-c)^m R(μ_n(c)(D-c)) h_n(z)
       -> R(0)(D-c)^m h(z)
uniformly on compact (c,z) sets by the uniform growth and absolute mixed-series estimates. All G_n are, up to a nonzero real scalar and exponential factor, the original output at real dilation μ_n(c). The signs of μ_n are allowed to be either sign by the original question.

If h=e^(bz)p and m≥d−1, write t=b−c. At a large positive t, (D+t)^m p/t^m→p, so there is a nonreal root. At small positive t, t^(d−m)(D+t)^m p(w/t)→a_d(1+D_w)^m w^d, all d roots simple real by the elementary factor argument above (including the possible simple zero for m=d−1). Thus all roots are simple real for sufficiently small t>0. On the intervening compact positive t interval the polynomial degree is fixed and its leading coefficient never vanishes, hence all roots are confined; the direction of parameter traversal is irrelevant to the local lemma.

If h=e^(-γz²+bz)p, γ>0, the full Pólya–Wiman theorem gives all-real D^m h for sufficiently large m. It has only finitely many roots for every m, and after the first real-rooted derivative subsequent differentiation reduces old multiplicities and produces only simple new roots (log derivative strictly decreases by the Gaussian term). Consequently D^m h has only simple real roots for all sufficiently large m. For fixed such m, (D-c)^m h has a Gaussian times polynomial factor of constant degree d+m and constant nonzero leading coefficient a_d(-2γ)^m, independent of c; all its roots are compact on bounded c intervals. For large c it has a nonreal root by convergence after dividing by (-c)^m; at c=0 it is simple real. Apply the local transition lemma. This proves B. A single simple symbol root need not suffice for a general tilted hull, so this argument does not assert that restriction away.

## 5. Proof of C: opposite-ray heat family

By replacing P(t) by P(-t), permissible because both signs of μ occur in the antecedent, assume P has infinitely many positive roots ρ>0 and only finitely many negative roots. First ignore the latter finite set. Put B_n=|b_n|→∞. For a>0 choose s_n(a)>0 uniquely by
    (1/B_n²) sum_(ρ>0) (s_n(a)/(ρ+s_n(a)))² = 2a.             (1)
The sum is finite at each finite s by reciprocal-square summability, continuous and strictly increasing from 0 to infinity by monotone convergence of the indexed positive terms. Thus the inverse exists, is continuous, and s_n(a)→∞ uniformly for a in any fixed compact positive interval. Take
    t_n(a)=−s_n(a),   μ_n(a)=t_n(a)/b_n.
For late n, t_n(a) lies below every negative root as well and is never a symbol root. For every root ρ define d_(n,ρ)=μ_n/(ρ−t_n). Then
    max_ρ |d_(n,ρ)|≤2/B_n ->0,
    sum_ρ d_(n,ρ)² = 2a+O(B_n^(-2))
uniformly on the interval: the positive roots contribute exactly (1); each of the finitely many negative roots satisfies |ρ−t_n|≥s_n/2.

Center and remove the real logarithmic slope of the symbol,
    Q_(n,a)(w)= P(t_n+μ_n w)/P(t_n) exp(-λ_n w),
    λ_n=μ_n P'(t_n)/P(t_n).
The translated canonical formula, zero Gaussian, gives exactly Q_(n,a)=prod_ρ E_1(d_(n,ρ)w). Hence |Q_(n,a)(w)|≤exp((a+O(B_n^(-2)))|w|²), and the absolutely convergent logarithmic expansion on bounded w sets gives
    Q_(n,a)(w) -> exp(-a w²)
uniformly on compact (a,w) sets: the quadratic term is −w² sum d²/2, and the remainder is O(|w|³ max |d| sum d²). The scalar λ_n may be arbitrarily large, but is real. It is not discarded without compensating the spatial translation. From the exact tilted identity,
    P(μ_n D)f(x_n+z−λ_n)
        = f(x_n) exp(b_n(z−λ_n)) P(t_n) [Q_(n,a)(D) h_n](z).  (2)
Thus the strict antecedent implies all Q_(n,a)(D)h_n are nonzero with simple real roots, even though μ_n and the compensating real shifts can be unbounded.

We require operator convergence at nonminimal symbol type. Let γ_h be the hull Gaussian coefficient. On a compact positive interval [a_0,a_1] with 4 a_1 γ_h<1, choose B>γ_h and A_1>a_1 with 4 A_1 B<1, using slack to enlarge B slightly for Cauchy circles centered in a fixed z-compact. The sharp uniform hull growth in §2 bounds h_n by C exp(B|z|²); the Q bounds hold with A_1. Cauchy on radii sqrt(k/(2A_1)) and sqrt(k/(2B')) with B'>B arbitrarily close gives for the kth mixed summand a bound
    C k! (2 e sqrt(A_1 B')/k)^k
       ≤ C' sqrt(k) (2 sqrt(A_1 B'))^k,
by Stirling's bound (k≥1). Take B' with 4A_1B'<1. This is a uniform summable majorant. Local convergence of symbols and hulls therefore implies, with derivatives,
    Q_(n,a)(D)h_n -> B_a h := exp(-aD²)h
uniformly on compact (a,z) sets throughout the available interval. This is the sharp heat convergence, not a use of the minimal-type calculus beyond its domain.

It remains to show that B_a h has a robust local transition at times in that interval. Write h=e^(-γ_h z²)q(z), q in the minimal-quadratic-type canonical class C* of [A12's heat confinement theorem](uniform-heat-confinement-agent12.md), exact blob 7dbb6c8879d72180abe69a747248652d2974b63c. q has finitely many nonreal roots. Set σ=1−4γ_h a>0. The Gaussian integral identity is
    B_a h(z)=σ^(-1/2) exp(-γ_h z²/σ) (B_(a/σ) q)(z/σ).       (3)
For q=e^(bz)p this follows by completing the square in the Gaussian expectation of exp(-γ_h(z+i√(2a)Z)^2+(b+s)(z+i√(2a)Z)) and differentiating in s for the polynomial. For general minimal-type q, take canonical exponential-polynomial truncations with uniform minimal-type bounds; the Gaussian expectations on both sides are dominated locally uniformly because σ>0 and the q-type may be chosen arbitrarily small. Passage to the limit proves (3). When γ_h=0 this is simply B_a q.

A12 §3 gives uniform compact horizontal confinement of all nonreal roots of B_t q for compact t intervals, with nonzero outputs and the bounded strip; it uses the finite-defect hypothesis, not a bound on real-root density. It also gives the reverse heat local Hermite scaling: a multiple real root at time t>0 forces a nonreal root arbitrarily near it at an earlier time t−ε. Consequently all multiple real roots at positive times lie in the same compact confinement box, taking the heat interval to include 0. For clarity, if a multiple root were outside a strictly enlarged box, reverse heat scaling would put at least one nearby nonreal root outside the box, a contradiction.

We also have eventual reality for B_t q directly from the finite-polynomial root flow of A12 §2. At regular times, a root of largest positive imaginary part v has v'≤−1/v from its own conjugate (all other imaginary terms are nonpositive). Thus max v² decreases at rate at least 2 while positive, with continuity through the finitely many exceptional times. No new nonreal pair is born from a real multiple root in forward backward-heat time, by the Hermite local scaling in that section. Therefore every canonical finite approximant has only real zeros for t≥A²/2. Uniform minimal-type heat convergence and injectivity pass reality to B_t q. At t>A²/2, reverse heat scaling forces every real root simple, since any earlier nearby time is already real-rooted. No novelty is claimed for this classical strip contraction itself.

At a small positive a, B_a h has a nonreal root by continuity at 0. As a approaches 1/(4γ_h) from below (or infinity when γ_h=0), t=a/σ tends to infinity, so choose a finite positive endpoint with t>A²/2, all roots simple real by (3). Uniform joint-defect confinement on the intervening compact positive a interval follows from A12 and (3), since σ stays positive and bounded there. Apply the local transition lemma to Q_(n,a)(D)h_n, which contradicts the strict antecedent by (2). This proves C. The finite negative roots really are harmless in (1); if both signs have infinitely many roots, t_n may cross infinitely many roots, (1) no longer controls the opposite-ray mass, and this proof does not cover that case.

## 6. Sparse triples, and why the proposed sublinear cutoff fails

For the displayed product f, absolute reciprocal summability follows from u_j=j². Each real factor p(x-u_j) obeys the exact identity
    (p'(x))²-p(x)p''(x)=3x⁴+v⁴>0.
Away from its simple real zeros, L[f]/f² equals the sum over j of the positive expressions (3(x-u_j)^4+v^4)/p(x-u_j)^2, by differentiating the locally convergent logarithmic derivatives. At the real zeros f'≠0. Thus the input satisfies strict L[f]>0. It is of minimal exponential type by the absolute reciprocal-tail estimate for genus-zero products.

Choose a real s≠0 fixed, e.g. s=1/3, and x_n=u_n+s. For every other cluster,
    sum_(j≠n) 1/|u_j-u_n|=O((log(n+1))/n) ->0:
split j≤2n (|j²−n²|≥n|j−n|) from j>2n (denominator≥3j²/4). The three roots of each cluster have uniformly bounded heights and real projection u_j. Consequently the normalized ratio of all other factors at x_n+z and x_n converges to 1 locally uniformly, with its product bounded by exp(C|z|) uniformly in large n. The retained cluster gives
    f(x_n+z)/f(x_n) -> p(s+z)/p(s),
a non-LP polynomial hull in LP*. By A, this f is detected for every admissible infinite-zero P even of curvature infimum zero. A concrete such symbol is prod_(j>=1)(1-z/2^(2^j)); opposite large negative real t has κ(t)→0 by dominated convergence of the inverse-square sum. This is not a trivial input-Laguerre failure.

For the A80 realification proposal, the stated local tail estimate can be made precise. For |z|≤|u|/2, the log of the ratio of the two E_1 pair factors to E_1(z/u)^2 equals
    −sum_(k>=2) z^k/k [(u+iv)^(-k)+(u-iv)^(-k)−2u^(-k)].
The symmetric difference is bounded in modulus by k(k+1)v²/|u|^(k+2), by integrating the second derivative in the real v variable and |u+iv|≥|u|. Hence the log ratio has absolute value ≤C v² |z|²/|u|^4. Summing over |u|>R gives a genuinely uniform small error on |z|=o(R). However that says nothing about a uniform collision region.

For the sparse triple example take R_n=u_n+v+1 (less than u_(n+1) for late n). Realify all later nonreal pairs, preserving their E_1 canonical form and the unchanged original Gaussian and linear factors. The resulting f_(R_n) differs from its analogous genus-zero product only by a real exponential correction whose slope differs from the original by O(sum_(j>n) v²/u_j³)=o(1), from the reciprocal difference. The same gap sum above proves
    f_(R_n)(x_n+z)/f_(R_n)(x_n) -> p(s+z)/p(s)
with uniform finite quadratic type. For any sufficiently small fixed μ_0>0 the limit P(μ_0D)[p(s+z)/p(s)] has a nonreal zero by P(0)≠0 and Rouché at μ=0. Differential convergence and Rouché at this fixed μ_0 yield a nonreal zero of P(μ_0D)f_(R_n) within O(1) of x_n, for every late n. Its modulus is ≥u_n−O(1) and R_n/u_n→1. Thus no unconditional compact-dilation global defect bound X_R=o(R) can hold even for this strict-at-zero input. The original approximation question under all-μ strictness remains separate; the local hull route avoids this global cutoff entirely.

## 7. Scope and verification

Dependencies: A50 full LP* residue theorem exact f0c53ca1a5bad70fc0b559d00e800e8ed08560ab with A15 independent ACCEPT; A96 strip kernel exact 7e9c639ded723065dcfc51ebe91a65ad570f7263; A12 heat confinement exact 7dbb6c8879d72180abe69a747248652d2974b63c. The source is Csordas–Escassut, Ann. Math. Blaise Pascal 12 (2005), 331–345, OP3.3 printed p.336, https://ambp.centre-mersenne.org/item/10.5802/ambp.210.pdf. No claim of external priority clearance. A96's winding-hull result has a different two-hull, finite-defect endpoint hypothesis, and does not provide the one defective hull theorem for arbitrary zero-curvature symbols. A15's endpoint concentration has bandlimited/sine-type hypotheses not needed here.

[BadHull50.lean](BadHull50.lean) checks six scalar identities/inequalities (triple Laguerre and strictness, cubic shift, resonance parameter, mass-distance comparison, and pair realification) using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, exit 0; all printed axiom reports contain only propext, Classical.choice, Quot.sound. The analytic hull convergence, compact local transition, Gaussian integral, and exact original statement are proved in prose, not fully Lean-formalized.

Remaining: inputs without a defective finite-defect hull (e.g. dense repeated nonreal patterns or large tilted hulls still having infinitely many defects); for unbounded tilts and arbitrary two-sided infinite-zero symbols, obtain a continuous, uniformly controlled centered-symbol path through possible symbol poles, or another mechanism. The proof above does not settle those cases. No original count change.
