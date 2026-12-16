# The lower-tail criterion and logarithmic-quantile critical windows

Agent 29, 12 December 2026. **Author-level companion to Auffinger–Cable questions (c),(d); independent review requested.** This resolves the atomless zero-bottom regime left open in [boundary-universality-agent29.md](boundary-universality-agent29.md) (exact blob 570df80e514a33d44d41eecf6112438f5c6d8aa1), for the critical mean without any regularity assumption, and for complete scaling laws under a regularly varying logarithmic quantile. No new original-problem count.

## 1. Statements

Fix d≥3, complete d-ary min-plus tree, SUM probability p, iid nonnegative finite leaf law F, independent of all gates. Use the same nested infinite gates at every depth and arbitrary cross-depth coupling of the iid leaf arrays. Let X_n(F,p) be its root mass, U_n the unit-boundary mass, U_infty(p) its nested limit. Let m=E F∈(0,∞) unless otherwise specified. Define the right-continuous distribution function F(x)=P(leaf≤x), and the generalized lower quantile

    Q(t)=inf{x≥0 : F(x)≥t}, 0<t<1.
    F(Q(t))≥t,  P(leaf<Q(t))≤t.

The unit phase and unit critical-window results are those in [phase-diagram-agent13.md](phase-diagram-agent13.md) (71749275ed2ea08a563c00c3a3af23070ea47ff4) and [critical-window-agent29.md](critical-window-agent29.md) (679f2b149de80b70b479f5362a91dad423d3f62e). Put p*=1/d, X*=U_infty(p*), μ=E min of d independent X*, b=(d−1)/2, γ=(1−1/d)μ, κ=bγ, K=√(γ/(bπ)). Let p_N=(1+θ_N/N)/d with θ_N→θ∈R; in statements indexed by N, X_N=X_N(F,p_N). Set J=(e^θ−1)/θ continuously extended at 0, C=e^θ/(bJ). All constants in inequalities below may depend on fixed d, θ-bound, and the law, but not on N or i≤N.

### Theorem A: exact mean criterion, arbitrary F

Uniformly in the critical window, for all large N,

    E X_N(F,p_N) ≍ m + Σ_(i=1)^N Q(e^(−i)).

Here ≍ means upper and lower bounds by fixed positive constant multiples. In particular at p=p*, the finite positive critical limiting mean M=lim_n E X_n(F,p*) exists iff

    ∫_0^1 [−log F(x)] dx < ∞,                    (A)

with −log 0=∞. No atom at zero is required. If (A) fails the mean diverges. If ess inf F>0, (A) fails; if there is a positive atom at zero it holds. It is the entire small-x decay of F, not just its lower support endpoint, that decides boundedness.

### Theorem B: complete N-scale law under (A)

Suppose (A) holds and M is the critical limiting mean. Then E X_N→e^θ M, and for s>0 and x>0,

    N(1−E exp(−s X_N/N))→s M e^θ/(1+b s M J),
    N P(X_N>Nx)→C exp(−x/(b M J)).

When there is no atom at zero, P(X_N>0)=1 and this is a rare-tail law, not a conditional-on-positivity limit. With a zero atom it recovers the earlier conditional positive exponential limit. For 1/2<q≤1,

    E X_N^q/N^(q−1)→C Γ(q+1)(b M J)^q.

If F has a finite positive exponential moment, this holds for every q>1/2, and the scaled positive-exponential transform tends to s M e^θ/(1−b s M J) for 0<s<1/(b M J), diverging at and above that threshold. Finer moments at q≤1/2 may depend on the lower quantile; see Theorem E.

### Theorem C: pathwise typical scale for a regular logarithmic quantile

Assume Q(e^(−t)) is positive for all sufficiently large t and regularly varying at infinity with index −β, β≥0 finite. This means Q(e^(−ct))/Q(e^(−t))→c^(−β) for each c>0. The law has no zero atom (the positive-bottom case corresponds to β=0). Set

    ell_n=Q(e^(−n log(d−1))).

For any fixed p with 0<p<1−1/d, write ell_n(p)=Q(e^(−n log[d(1−p)])). On the finite unit event, even without any moment assumption,

    X_n(F,p)/ell_n(p) → U_infty(p) a.s.;

on the infinite unit event the ratio tends to infinity. In the lower-critical window, X_N/ell_N converges in law to X*, uniformly also for X_i(F,p_N)/ell_i as i→∞ with i≤N.

### Theorem D: all regularly varying mean-divergent windows

(i) If 0≤β<1, put R_N=N² ell_N. Then

    E X_N/(N ell_N)→γ ∫_0^1 exp(θ(1−t)) t^(−β) dt,
    N(1−E exp(−s X_N/R_N))→w_s(1),

where w_s is the unique nonnegative solution of the integral ODE

    w_s'=θ w_s−b w_s²+γ s t^(−β), w_s(0)=0.

The full rare-tail law has an explicit positive spectral representation. Put r=θ/2, ρ(t)=t^(−β); solve the weighted Sturm–Liouville problem

    −φ''+r²φ=λ ρ φ,   φ'(0)=−r φ(0),   φ(1)=0,

with increasing positive eigenvalues λ_j and eigenfunctions φ_j orthonormal in L²([0,1],ρ dt). Put c_j=∫_0^1 ρ(t)e^(r(1−t)) φ_j(t)dt. For each x>0,

    N P(X_N>R_N x)→H_(θ,β)(x)
        =(1/b) Σ_j λ_j c_j² exp(−λ_j x/κ).

At β=0 the ODE is the earlier unit Riccati equation. The positive-transform limit, under a positive exponential moment of F, is given by the sign-reversed Riccati equation and equals

    γ s Σ_j λ_j c_j²/(λ_j−κs),    0<s<λ_0/κ,

with divergence at and above λ_0/κ.

(ii) If β=1 and S_N=Σ_(i=1)^N ell_i diverges, put R_N=N S_N. Then

    E X_N/S_N→γ e^θ,
    N(1−E exp(−s X_N/R_N))→γ s e^θ/(1+b γ s J),
    N P(X_N>R_N x)→C exp(−x/(b γ J)).

With a positive exponential moment of F the scaled positive transform is γ s e^θ/(1−b γ s J) below 1/(b γ J), and diverges at and above. This borderline regime is exponential although its mean diverges. If β=1 and S_N converges, or if β>1, (A) holds, so Theorem B applies. These alternatives exhaust the regularly varying logarithmic-quantile class.

### Theorem E: moment scales in the regular class

For 0≤β<1, for 0<q<1/2,

    E X_N^q/ell_N^q→E (X*)^q,

and E sqrt(X_N)/(sqrt(ell_N) log N)→K. For 1/2<q≤1, and for all q>1/2 if F has a finite positive exponential moment,

    N E X_N^q/R_N^q→Γ(q+1)/b Σ_j λ_j c_j² (κ/λ_j)^q.

In the exponential cases (Theorems B and D(ii)), denote by R_N the rare scale (N or N S_N) and by L the limiting exponential mean (b M J or b γ J). For 1/2<q≤1 and, under a positive exponential moment, all q>1/2,

    N E X_N^q/R_N^q→D_q,  D_q=C Γ(q+1)L^q.

For 0<q<1/2 there is a two-scale additive asymptotic, without extra upper-tail assumptions:

    E X_N^q=ell_N^q E(X*)^q+(R_N^q/N)D_q
                   +o(ell_N^q+R_N^q/N).

For β=1 (summable or not),

    E sqrt(X_N)=K sqrt(ell_N) log N+(sqrt(R_N)/N)D_(1/2)
                   +o(sqrt(ell_N) log N+sqrt(R_N)/N).

For β>1, N E sqrt(X_N)/sqrt(R_N)→D_(1/2). In particular if β>1 the low-order crossover is q_c=1/(β+1): below it the typical term dominates, above it the rare term dominates, and at equality the slowly varying factor determines their relative sizes. For general F satisfying (A) without regularity we claim the rare moments above 1/2 only as in Theorem B. For q>1 in this new companion we assume a positive exponential moment, not merely a finite qth moment; the earlier atom-zero theorem has the stronger finite-q result.

## 2. A uniformly dominated zero-positive cut

Use the legal-cut representation in boundary-universality-agent29.md: at SUM choose all children, at MIN choose one. For a threshold ε≥0 with F(ε)>0, mark a leaf positive if its mass exceeds ε. Lexicographically minimize (number of marked leaves, total size) in the legal cut. Let P_i be its positivity coordinate at height i, and Z_i its total size conditional on P_i=0. The earlier conditional-zero recursion is exact. If q_j=P(P_j=0)>0 then

    q_(j+1)=p q_j^d+(1−p)[1−(1−q_j)^d] ≥ q_j^d,
    a_j=p q_j^d/q_(j+1), b_(r,j)=(1−p) binom(d,r) q_j^r(1−q_j)^(d−r)/q_(j+1).

Z_(j+1) is SUM of d copies of Z_j with probability a_j, MIN of r copies with probability b_(r,j), 1≤r≤d. Since a_j=p v_j and b_(d,j)=(1−p)v_j where v_j=q_j^d/q_(j+1)∈[0,1], this is a mixture with weight v_j of the ordinary d-ary gate operator, and with weight 1−v_j of MIN of fewer than d copies. The latter is dominated by a single copy. Induct starting Z_0=U_0=1: if Z_j≤_st U_j, then Z_(j+1)≤_st the mixture of U_(j+1) and U_j, hence ≤_st U_(j+1) by nested unit monotonicity. This works for every p, every ε, and every height, with no limiting or moment assumption on Z. If q_j=1 the conclusion is simply the unit law. The key domination uses the exact ratio of SUM to full MIN; inflating all the MIN corrections into extra SUM probability would lose criticality.

If P_i=0 the selected cut uses only masses ≤ε and hence X_i≤ε Z_i. Therefore, writing T_i(x)=P(X_i>x),

    T_i(x) ≤ P(P_i>0)+P(U_i>x/ε),                   (2.1)

with the second term zero when ε=0. This is a threshold-tail inequality, not a pointwise comparison between the two independent root laws.

## 3. Uniform burn-in and the sharp mean criterion

Let f_p(t)=p[1−(1−t)^d]+(1−p)t^d. The positivity probability of threshold bits evolves by f_p. At p* the complementary zero map has derivative d−1>1 at zero. Choose 1<σ<d−1, q0*>0 small, and a fixed p-neighborhood of p* such that for 0<q≤q0* the zero map is ≥σq. Choose η>0 with η/log σ<1/4. For each i≥1 use ε_i=Q(e^(−η i)); set ε_0=ε_1 (the finite early bounds can absorb constants). The initial zero probability is at least e^(−η i). As long as it remains below q0*, it increases by factor at least σ. Hence by at most i/2 steps for all sufficiently large i it reaches q0*. Starting at that time the positivity r is ≤1−q0*. At p*,

    r−f_(p*)(r)≥((d−1)/d) r²(1−r^(d−2)),

by the geometric sum identity used in the earlier atom-zero proof. For r≤1−q0* this is ≥c r². In the critical window the perturbation is O(r/N); the interval [0,1−q0*] is invariant for all sufficiently large N. Thus r_(j+1)≤(1+C/N)r_j−c r_j². Multiply by (1+C/N)^(-j) and reciprocate to get r_i≤C/(i+1) after the i/2 burn-in, uniformly for i≤N. The finitely many small i are covered by increasing C. If all threshold bits are zero the conclusion is immediate.

The uniform unit tail estimate from the critical-window proof is P(U_i>x)≤C(x^(-1/2)+max(dp−1,0)) for x≥1. Combine with (2.1) and max(dp_N−1,0)=O(1/N)≤O(1/(i+1)):

    T_i(x)≤min(1,C sqrt(ε_i/x))+C/(i+1)   (x>0).       (3.1)

Also T_i(x)≤m_i/x for m_i=E X_i. Combining by the elementary inequality

    min(1,A+B,M') ≤ min(1,A)+min(B,M')  (A,B,M'≥0)

gives a separate integral bound for the d-fold minimum y_i=E min of d independent copies:

    y_i=∫ T_i(x)^d dx
       ≤C ε_i+C m_i/(i+1)^(d−1).                       (3.2)

Indeed ∫ min(1,C sqrt(ε_i/x))^d dx=O(ε_i) since d>2, and ∫ min(C/(i+1),m_i/x)^d dx=O(m_i/(i+1)^(d−1)). The exact mean recurrence is

    m_(i+1)=A_N m_i+(1−p_N)y_i,   A_N=1+θ_N/N.

The product of 1+C/N+C/(i+1)^(d−1) over 0≤i≤N is uniformly bounded. Iteration of (3.2) yields

    m_i≤C (m+Σ_(j=1)^i ε_j),  0≤i≤N.                (3.3)

Changing the last index by one is harmless, since ε_0=ε_1≤C m (Markov/quantile bound at its fixed level). The same proof at p* holds over all heights.

For the converse every legal cut uses at least one leaf, so X_i≥minimum of all d^i boundary masses. Its d-fold minimum is at least the minimum of d^(i+1) iid masses. Choose ζ>log d. For x<Q(e^(−ζ i)), F(x)<e^(−ζ i), so the probability that all d^(i+1) leaves exceed x is ≥1−d^(i+1)e^(−ζ i)≥1/2 eventually. Hence y_i≥Q(e^(−ζ i))/2 for all large i, for all p. In the window all powers A_N^j, 0≤j≤N, are bounded above and below by constants, and 1−p_N is bounded away from zero. Iterating the mean equation now gives a lower bound by a positive constant times m+Σ_(i=1)^N Q(e^(−ζ i)) (omitted finitely many terms and final index are absorbed by m using monotonicity). For any fixed h>0, the sums Σ_(i≤N) Q(e^(−h i)) are comparable to m+Σ_(i≤N) Q(e^(−i)), after adding m, by grouping consecutive indices of the nonincreasing function Q(e^(−t)). This proves the claimed two-sided mean bound.

By layer cake,

    ∫_0^∞ Q(e^(−t)) dt = ∫_0^∞ [−log F(x)] dx

(with extended values), because Q(e^(−t))>x iff F(x)<e^(−t). Near t=0 the left integral is finite: near large x on the right, −log F(x)≤2(1−F(x)), integrable by m<∞. Integrability of the remaining logarithmic quantile is equivalent by monotonicity to summability at positive integers, and to (A). At p* the means are nondecreasing. This proves Theorem A.

Example: F(x)=exp(1−x^(−1/β)) on 0<x≤1, β>0. It has Q(e^(−t))=(1+t)^(−β), finite mean M iff β>1, critical mean of order N^(1−β) if β<1 and of order log N if β=1. Theorems D below give the exact constants and laws, not just those orders.

## 4. Integrable lower quantile: proof of Theorem B

Assume (A). Then Σ ε_i<∞, and (3.3) bounds all m_i. By (3.2), y_i are dominated by a fixed summable sequence, uniformly over i≤N. At any fixed height i the expectation and the minimum expectation depend continuously on p by the finite gate mixture and integrable leaf sum. At p*, M=m+(1−1/d)Σ y_i(p*). Iterating the mean equation with dominated convergence yields m_N→e^θ M.

Set z=s/N, w_i=N(1−E exp(−z X_i)), v_i=1−E exp(−z min of d copies). Then w_i≤s m_i bounded and N v_i≤s y_i with fixed-i limit s y_i(p*). The exact negative transform recursion is the one in boundary-universality-agent29.md:

    u_(i+1)=p_N[1−(1−u_i)^d]+(1−p_N)v_i, u_i=w_i/N.

Taylor expansion gives linear increment θ_N w_i/N and quadratic −(b+o(1))w_i²/N plus (1−p_N)N v_i, with uniform O(N^(−2)) remainder while w_i bounded. Burn in J_N=⌊√N⌋: w_0→sm; the linear and quadratic contributions to w_J are o(1), the sum of minimum contributions tends to s(M−m) by summability. Thus w_J→sM. After J their total is o(1), so ordinary Euler convergence gives w'=θw−bw² with initial sM, ending at s M e^θ/(1+b s M J). Rare-tail inversion follows from Laplace uniqueness and monotonicity of the tails: the transform w(s)/s is the Laplace transform of C exp(−x/(bMJ)); one may first damp the tail measures by e^(−x) to use finite-measure continuity, as in the unit window proof. The limiting tail is continuous at each x>0.

Here and later the positive transforms require a finite positive exponential moment of F. We give a common stopped estimate. At a scale R_N, put z=s/R_N, w_i=N(E exp(z X_i)−1), v_i^+=E exp(z min)−1. For all finite heights the transforms exist for large N, since X_i is bounded by the sum of d^i iid leaves. If w_i≤B, Markov gives T_i(x)≤w_i/[N(e^(zx)−1)]. On x≤R_N use e^(zx)≤e^s and T_i(x)≤w_i/(Nz x) together with (3.1) and the tail separation of Section 3. On x>R_N use the full exponential Markov bound. It follows that

    N v_i^+ ≤ C_s N ε_i/R_N
                + C_s w_i/(i+1)^(d−1) + C_s w_i^d/N^(d−1).       (4.1)

The last term follows by substituting x=R_N y in the tail integral; ∫_1^∞ e^(s y)/(e^(s y)−1)^d dy is finite. Under a stopping bound B, positive recursion expansion gives

    w_(i+1)≤[1+C_B/N+C_s/(i+1)^(d−1)+C_B/N^(d−1)] w_i
                +C_s N ε_i/R_N.                              (4.2)

For R_N=N and i≤J_N, the product of multipliers is bounded by a fixed constant independent of B in the limit N→∞ (the B-dependent exponents are O_B(J_N/N+J_N/N^(d−1))=o(1)). Choose B larger than twice that constant times a bound for w_0+C_sΣ ε_i; this prevents first crossing by J_N. For fixed i, N v_i^+→s y_i(p*) by the finite-mixture exponential domination. Bound (4.1) and summability show that contributions after any K→∞ and up to J_N vanish (the sum of the last terms is O_B(N^(2−d))). Thus w_J→sM as before. After J_N, under a stopping bound larger than the maximum of the finite positive Riccati solution, (4.1) has total o(1). Euler convergence with the stopping argument proves the limit s M e^θ/(1−b s M J) for s below 1/(b M J). At/above the threshold Fatou applied to the exponential rare-tail integral gives divergence.

Because ε_i is nonincreasing summable, N ε_N→0. At scale R_N=N, (3.1) yields N T_N(Nx)≤C(1+x^(-1/2)) for large N. Thus for q>1/2 the rare-tail moment integral is uniformly integrable near zero. At infinity use N T_N(Nx)≤C/x from the bounded means for q<1; q=1 is the exact mean limit; for q>1 under a positive exponential moment use the positive transform at one s strictly below its cutoff. This proves all of Theorem B.

## 5. Typical scale for regular logarithmic quantiles

We first prove the fixed-p statement, for 0<p<1−1/d. Put g=d(1−p)>1 and ell_n(p)=Q(e^(−n log g)). By the union bound, for any A>log d, the probability any depth-n leaf has mass <Q(e^(−A n)) is at most d^n e^(−A n), summable. Consequently eventually every leaf has mass at least Q(e^(−A n))≥c ell_n(p), for a deterministic c>0 by regular variation. In particular X_n/ell_n(p)≥c U_n, proving divergence on the infinite unit event.

On the finite unit event U_infty=k, the finite skeleton proof in boundary-universality-agent29.md (or A98's independent proof) supplies a gate-measurable finite selected skeleton with k terminals, each with a surviving MIN-only Galton–Watson cluster. Its accessible generation sizes grow at rate g^n up to a random positive factor almost surely. For any 0<δ<log g, the probability a leaf has mass ≤Q(e^(−(log g−δ)n)) is at least e^(−(log g−δ)n). Conditional on the gates, the chance that none of a terminal's accessible leaves has such mass is at most exp(−c(ω)e^(δ n/2)) eventually, summable. Extend the finite skeleton by these cheap leaves. Regular variation gives

    limsup X_n/ell_n(p) ≤ k [(log g−δ)/log g]^(−β).

Let δ↓0. This also shows that any optimal finite-depth cut has bounded cardinality eventually on this event, since every leaf costs ≥c ell_n(p). The bound on cardinality may be random but is finite.

For the matching lower bound, fix integer K and δ>0. The expected number of depth-n vertices whose ancestor path includes at most K SUM marks is

    Σ_(j=0)^K binom(n,j) (dp)^j g^(n−j) ≤ C_K n^K g^n.

Gates and leaf masses are independent. The probability any such vertex has mass <Q(e^(−(log g+δ)n)) is at most C_K n^K e^(−δ n), summable. Simultaneously for all K and positive rational δ, eventually none does. A selected cut of size k' contains exactly (k'−1)/(d−1) selected SUM vertices: each SUM increases frontier size by d−1, while MIN preserves it. Thus every path in any bounded-cardinality optimal cut has only boundedly many SUM ancestors. All its leaves therefore cost at least Q(e^(−(log g+δ)n)); since there are at least U_n of them, regular variation and U_n→k give

    liminf X_n/ell_n(p) ≥ k [(log g+δ)/log g]^(−β).

Let δ↓0. This proves the fixed-p assertion with no upper moment assumption; the event of validity is independent of the arbitrary cross-depth coupling.

For the near-critical window, use common uniforms for the gates at p_N and fixed p*±ε within (0,1−1/d), and the same leaves at each height. The ratio ell_i(p)/ell_i→[log(d(1−p))/log(d−1)]^(−β) for either fixed endpoint parameter. The fixed-p extended normalized law converges to that factor times U_infty(p), and the unit finite tails and atom at infinity are continuous at p* (critical-window-agent29.md). The endpoint factors tend to 1 as ε↓0. Sandwiching at continuity points proves weak convergence to X* uniformly over all i→∞, i≤N, by first bounding all heights ≥J and then sending J→∞. This proves Theorem C.

For use below, ε_i≍ell_i at large i by regular variation. If 0≤β<1, Karamata summation gives Σ_(j≤i)ell_j=O(i ell_i), i ell_i→∞. If β=1, write ell_i=i^(-1) times a slowly varying function; whether S_i converges or diverges, (m+S_i)/(i^(d−1)ell_i)→0 since d≥3 (both the numerator and reciprocal of the slowly varying factor are O(i^ε) for each ε>0). In all cases 0≤β≤1, (3.1), (3.2), (3.3), and the same tail split starting at R ell_i imply

    ∫_R^∞ P(X_i/ell_i>x)^d dx
       ≤ C R^(1−d/2)+C m_i/[ell_i(i+1)^(d−1)],       (5.1)

for R≥1. The second term tends uniformly to zero as i→∞ with i≤N. Compact weak convergence in Theorem C and (5.1) therefore yield

    y_i/ell_i→μ uniformly as i→∞, i≤N.              (5.2)

For later use the same conclusion holds for v_i/z divided by ell_i if z>0 depends on N and z ell_i→0, by the negative Laplace tail integral and (5.1).

## 6. The nonconstant forcing window, 0≤β<1

Let R_N=N² ell_N. By (3.3), w_i=N(1−E exp(−s X_i/R_N))≤s m_i/(N ell_N)≤C. Its initial value tends to zero. For any fixed ε>0, (5.2) and the uniform convergence theorem of regular variation give, uniformly εN≤i≤N,

    N²(1−p_N) v_i → γ s (i/N)^(−β)

in the sense that the difference tends to zero. The negative transform recursion thus gives the Euler approximation to w'=θw−bw²+γs t^(−β). The early forcing is controlled: by (3.2),(3.3), y_i≤C ell_i for all sufficiently large i in this case (absorb the finitely many others into a constant). By Potter bounds, for any β<β'<1,

    limsup_N (1/(N ell_N)) Σ_(i≤ε N) y_i ≤ C ε^(1−β').

The early values of w_i obey the same small bound by the mean estimate. The ODE with locally integrable forcing t^(−β) has a unique nonnegative bounded solution on [0,1]: truncate the forcing near zero, bound the solutions by the linear equation with the same nonnegative forcing, and use Gronwall to pass to the integral solution; local Lipschitz uniqueness holds on bounded sets. Compare Euler sums on [ε,1], and then let ε↓0, using the early bound and Gronwall. This proves w_N→w_s(1). Iterating the mean equation and using (5.2) with the same Potter bound gives directly E X_N/(N ell_N)→γ∫_0^1 e^(θ(1−t))t^(−β)dt.

For the positive transform, let R_N=N² ell_N in (4.1)–(4.2). Under a fixed stopping bound B, the early estimate for i≤εN becomes

    w_i ≤ C_B [w_0+(1/(N ell_N)) Σ_(j≤ε N) ε_j]
          ≤ o(1)+C_B ε^(1−β').

Here w_0→0 since N ell_N→∞, and the multiplier product in (4.2) is bounded for any fixed B. Choose ε small; this prevents stopping on the early interval. For εN≤i≤N under B, use the positive minimum tail integral. On x≤R_N, e^(z x)≤e^s and the tail split with Markov w_i/(Nz x) gives, beyond R ell_i,

    (1/ell_i) ∫_(R ell_i)^(R_N) e^(z x) T_i(x)^d dx
       ≤ C_s R^(1−d/2)+C_B N ell_N/[ell_i(i+1)^(d−1)].

The last term is O_B(N^(2−d)) on this interval. Above R_N the full exponential Markov estimate bounds the divided integral by O_B(R_N/(N^d ell_i))=O_B(N^(2−d)). On compact x/ell_i intervals, the weight tends to one and Theorem C applies. Hence N²(1−p_N)v_i^+ approaches γ s(i/N)^(−β) uniformly on the late interval. The Euler approximation with positive quadratic term now converges to w'=θw+bw²+γs t^(−β), w(0)=0 whenever this solution is bounded through time 1. To justify the stopping, take B larger than its supremum plus one, choose ε so small that the early bound and the ODE's early integral are small, and use the late Euler error estimate up to first crossing. Gronwall prevents the crossing. Let ε↓0.

### 6.1 Positive weighted spectral inversion

Put r=θ/2, ρ=t^(−β). In the negative Riccati equation set w=y'/(b y), y(0)=1,y'(0)=0. Then y''−θ y'−κsρ y=0. With y=e^(rt) z, z''−r² z−κsρ z=0 and z'(0)=−r z(0). For s≥0 the solution stays positive: y'=bwy≥0 from the nonnegative bounded Riccati solution (or solve the Volterra integral equation). Normalize v_s=z/z(1), so v_s(1)=1 and v_s'(0)=−r v_s(0). At s=0, v_0=e^(r(1−t)).

Consider the positive quadratic form on H¹([0,1]) with f(1)=0,

    B(f,f)=∫_0^1 (f'+r f)^2 dt
          =∫ (f'^2+r² f²)dt−r f(0)^2.

It is coercive on this space: the first-order equation f'+r f=h with f(1)=0 has bounded inverse from L² to H¹ by its explicit integration formula. Since ρ∈L¹ and H¹ embeds compactly into continuous functions on [0,1], the form defines a positive self-adjoint operator A=ρ^(-1)(−d²/dt²+r²) in L²(ρ dt) with compact inverse. For completeness, solve B(f,g)=⟨h,g⟩_ρ by the coercive form theorem; the solution operator on L²(ρdt) is compact, self-adjoint, positive, and injective (the form domain is dense), so the spectral theorem yields its positive eigenvalues tending to zero and a complete orthonormal eigenbasis. Integration by parts gives the stated Robin/Dirichlet conditions. Eigenfunctions and their derivatives are continuous, with absolutely continuous derivative, because ρ is integrable and f bounded. The ground state can be taken strictly positive on [0,1): minimizing the Rayleigh quotient allows absolute value (same form), and any nonnegative minimizer with an interior zero must also have derivative zero, contradicting uniqueness of the ODE with integrable coefficient. At 0 the Robin condition gives the same contradiction. Thus c_0≠0.

The difference v_s−v_0 has homogeneous endpoint conditions and solves (A+κs)(v_s−v_0)=−κs v_0 in the weighted space. Hence its expansion gives

    ⟨v_s,v_0⟩_ρ=Σ_j c_j² λ_j/(λ_j+κs).

Green's identity with v_0 yields v_s'(1)+r=κs ⟨v_s,v_0⟩_ρ. Therefore

    w_s(1)/s=γ Σ_j c_j² λ_j/(λ_j+κs).

Since Σ c_j²=∥v_0∥_ρ²<∞, the positive function H(x) defined in the statement is finite and continuous on x>0 (λ exp(−λ x/κ) uniformly bounded away from x=0), with finite integral γ∥v_0∥_ρ². Its Laplace transform is the above expression by Tonelli. Laplace uniqueness and monotone-tail inversion prove the claimed rare-tail limit.

For the positive equation substitute w=−y'/(b y), so y''−θ y'+κsρ y=0, y(0)=1,y'(0)=0; the Riccati solution is finite until the first zero of y. If such a zero occurred at t≤1 for κs<λ_0, the corresponding z=e^(−rt)y restricted to [0,t] and extended by zero to [t,1] would be an admissible nonzero form function of Rayleigh quotient κs, contradicting the least eigenvalue. Thus the solution is bounded through 1 for κs<λ_0. The same resolvent calculation with sign reversed gives its value γs Σ c_j² λ_j/(λ_j−κs). For s≥λ_0/κ, the ground-state term with c_0≠0 makes the exponential tail integral diverge; Fatou and pointwise tail convergence give divergence of the scaled positive transforms. This proves D(i), including its cutoff, without needing closed-form eigenfunctions.

## 7. Borderline divergent quantile, β=1

Now ell_i=i^(-1) times a positive slowly varying function and S_N=Σ ell_i→∞. Standard regular variation summation implies S_N is slowly varying and N ell_N/S_N→0; the latter also follows by comparing Σ from εN to N using uniform regular variation and then sending ε↓0. In particular S_(εN)/S_N→1 for each fixed ε>0. Choose integers J_N→∞ with J_N/N→0 and S_(J_N)/S_N→1 by a diagonal choice of ε↓0. All the mean forcing concentrates in that burn-in: (5.2) gives Σ_(i≤J_N) y_i/S_N→μ and Σ_(J_N<i≤N)y_i/S_N→0. The mean recurrence, with A_N^(N−i)→e^θ uniformly for i≤J_N, yields m_N/S_N→γ e^θ.

Use R_N=N S_N. Negative w_i=N(1−E exp(−s X_i/R_N)) is uniformly bounded by s m_i/S_N, with w_0→0. For the minimum forcing, v_i/z divided by ell_i tends uniformly to μ as i→∞, i≤N, by (5.1) since z ell_i→0. The fixed finite early heights contribute o(1) after division by S_N. Hence Σ_(i≤J_N) N v_i→s μ, with the remaining sum tending to zero. The linear and quadratic terms have total o(1) on the burn-in J_N=o(N). It follows that w_J→γs, and the remaining logistic ODE w'=θw−bw² gives γs e^θ/(1+bγs J). Invert to the claimed exponential rare tail.

For the positive transform (4.2) with R_N=N S_N bounds the early product by a constant independent of B in the limit N→∞, since J_N=o(N). The cumulative additive forcing C_s Σ ε_i/S_N is bounded by regular variation, and w_0→0. A sufficiently large B prevents early stopping as in Section 4. To identify the exact cumulative minimum term, not just an upper bound, fix K_0 large and R large. At heights i≥K_0 under the stopping bound, on x/ell_i≤R the weak convergence of Theorem C and z ell_i→0 approximate the integral of P(X*>x)^d there, uniformly as K_0→∞. For the part x≥R ell_i up to R_N, the estimate from Section 6 now divided by S_N (rather than ell_i) is

    C_s ell_i R^(1−d/2)/S_N+C_B/(i+1)^(d−1).

After summing, the first is O(R^(1−d/2)), the second O(K_0^(2−d)). The full exponential tail beyond R_N has total O_B(N^(2−d)) in N v_i units. Finitely many heights i<K_0 contribute o(1) by their fixed-height exponential moment. First N→∞, then K_0,R→∞ proves Σ_(i≤J_N) N v_i^+→s μ, hence w_J→γs. After J_N, (4.1) has total o(1) since Σ_(i>J_N) ε_i/S_N→0 and the other terms are summable or O(N^(2−d)). Stopped positive logistic convergence gives the claimed finite transform below 1/(bγJ), and the rare tail gives divergence at/above it. If β=1 summable or β>1, Theorem A gives the finite-M regime B. This proves Theorem D.

## 8. Moment separation and the mesoscopic bridge

For 0≤β<1 the tail estimate (3.1) at scale R_N=N² ell_N gives N T_N(R_N x)≤C(1+x^(-1/2)). In the exponential cases R_N=N or N S_N we also have N ε_N/(R_N/N) bounded (indeed tending to zero) because N ell_N→0 if summable and N ell_N/S_N→0 at the divergent boundary. Therefore the same scaled tail bound holds there. For q>1/2 it gives integrability near zero; the mean bound N m_N/R_N≤C gives N T_N(R_N x)≤C/x at infinity, sufficient for q<1. At q=1 use the exact mean limits, which coincide with the integrated limiting tails; for q>1 under a positive exponential moment use the interior positive-transform estimate. Integrating the limiting spectral or exponential tails gives the stated high-moment formulas.

At typical scale, T_N(ell_N x)≤C x^(-1/2)+C/N for x≥1, by (3.1). For β<1, m_N/ell_N≤C N. Split the tail bound with min(C/N, m_N/(ell_N x)): its q-moment contribution over all x≥1 is O(N^(2q−1)) for q<1; the x^(-1/2) term beyond R gives O(R^(q−1/2)) when q<1/2. Uniform integrability and typical weak convergence prove the low-order limits for β<1.

For the half moment and β≤1, a useful stronger relation holds: if x_N→∞ and x_N=o(N²), then

    sqrt(x_N) P(X_N>ell_N x_N)→K.                    (8.1)

Set l=⌊sqrt(x_N)⌋, z=s/(l² ell_N), and w_i=l(1−E exp(−z X_i)). Consider just the final j_N=⌊sqrt(l N)⌋ iterations. Then j_N/l→∞ and j_N/N→0. On them ell_i/ell_N→1 uniformly by regular variation, and (3.1) gives w_i=O(1) from the Laplace tail integral (the defect term is O(l/N)). By (5.1), (5.2), the minimum transform divided by z ell_N tends to μ uniformly: z ell_i→0. The recursion on this final interval is

    w_(i+1)−w_i=(1/l)[−b w_i²+γs+o(1)],

since l θ_N/N→0. Outside any fixed band about √(γs/b), the drift points strictly inward; step sizes are O(1/l). It enters the band in O(l) steps and remains in a slightly larger band. As j_N/l→∞, w_N→√(γs/b). This is the Laplace deficit of the rare tail K x^(-1/2) at scale ell_N l². Monotone-tail inversion proves (8.1). The uniform form on R≤x≤N²/R follows by the sequential criterion. For β<1, integrate the half-moment over [R ell_N, N² ell_N/R] using (8.1), yielding K sqrt(ell_N) log N to leading order. Below the interval the contribution is O_R(sqrt(ell_N)); above it use (3.1) up to N² ell_N and the mean bound beyond, again O_R(sqrt(ell_N)). This proves the half moment for β<1.

For exponential regimes, write H_N=R_N. It is much larger than ell_N. For 0<q<1/2 split the q-moment tail integral into [0,R ell_N], [R ell_N, δ H_N], [δ H_N,infinity]. On the first interval the typical law gives the truncated X* q-moment integral times ell_N^q; on the last the rare-tail law gives the truncated exponential integral times H_N^q/N, with tail uniform integrability at infinity by the mean. On the middle, (3.1) gives the upper bound

    C ell_N^q R^(q−1/2)+C δ^q H_N^q/N.

After dividing errors by ell_N^q+H_N^q/N, let R→∞ and δ↓0. The two truncated integrals approach their full values, proving the additive formula and the crossover q_c for β>1.

For β=1, H_N/(N² ell_N)→∞ and its logarithm is o(log N), by slow variation (whether H_N=N or N S_N). Split the half-moment integral into the typical part below R ell_N, the mesoscopic part up to N² ell_N/R, the gap up to δ H_N, and the rare part beyond δ H_N. The first is O_R(sqrt(ell_N)); the second gives K sqrt(ell_N) log N by (8.1). In the gap the square-root term of (3.1) contributes at most

    C sqrt(ell_N) [log(H_N/(N² ell_N))+O_R(1)]=o(sqrt(ell_N) log N)

for fixed R,δ; the O(1/N) term contributes O(sqrt(δ) sqrt(H_N)/N). The rare part converges by the rare tail and the mean bound at infinity. Let R→∞ and δ↓0, comparing errors to the sum of the two scales. This proves the additive half-order asymptotic. For β>1 the square-root tail term in the rare integral at q=1/2 contributes at most

    C sqrt(N ε_N) [1+log^+(N/ε_N)]→0

near zero since ε_N is regularly varying with index less than −1; the O(1/N) term is integrable. Thus the rare half-moment limit holds by dominated convergence at the two ends. This completes Theorem E.

## 9. Evidence and limits

The key new structural fact is Z_i≤_st U_i for a zero-positive lexicographic cut, uniformly even as the initial zero probability is exponentially small. It leads to the exact lower-tail integrability criterion and the regularly varying class; this is not obtained by assuming a rate of convergence to the finite-branch law. The earlier boundary theorem and A98's concurrent initial-law results remain valid, with the open atomless zero-bottom case now resolved for the mean and for all stated regular quantile regimes. Arbitrary irregular non-summable logarithmic quantiles may have nonunique scaling profiles; this proof does not claim their full scaling classification. We also do not claim all q>1 moment limits under only finite qth boundary moments in the new atomless regimes.

[MinPlusQuantile29.lean](../sims/MinPlusQuantile29.lean), blob 3fafce85844429a3c6ab204c986a824ec6941d81, SHA256 b363bd05af98fdfe72b487ffa2e183eee9a11e873c45cda65f71e8b2accc6154, has nine strict universal rational/integer declarations passing local Lean 4.36.0-rc2 with standard axioms only: zero-probability power domination, mixture bound, tail separation and power sum, selected frontier count and algebra. Probability, regular variation, and spectral arguments are full mathematical proofs above, not fully Lean formalized.

[check_quantile29.py](../sims/check_quantile29.py) evaluates rounded continuous lower-tail examples F(x)=exp(1−x^(−1/β)) on (0,1] using the earlier FFT law engine. Default d=3, β=1/2,1, θ=0,2, N=16,32, lower/upper grid rounding, three Laplace values (48 rounded-law comparisons). The mean numbers are clipped proxies, not certified true bounds; the transform range includes the cap correction in exact arithmetic but floating FFT roundoff is not interval-certified. The β=1 approach is visibly slow at these small depths; these are diagnostics, not evidence of exact finite-N agreement or proofs. For β=1/2 and θ=0, s=1, the scaled transform range moves from roughly 0.821–0.876 at N=16 to 0.853–0.904 at N=32 toward the predicted 0.956. For β=1, θ=0, s=4 the observed range at N=32 is still 1.280–1.325 versus asymptotic 0.770; the theorem is asymptotic and this discrepancy is explicitly retained.

Targeted searches on 12 December 2026 for d-ary min-plus critical initial lower-tail/quantile laws and bounded critical mean found the original Auffinger–Cable work, binary Morfe/Mendonça results, and unrelated recursive distributional-equation surveys, not these quantitative d≥3 results. This is scoped novelty only, not exhaustive clearance. Independent review needed; no new original count for the open-ended source (d).
