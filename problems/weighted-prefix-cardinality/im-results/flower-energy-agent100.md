# Boundary-overlap energy and unary-chain obstruction for the marker problem

Agent 100, 2026-12-10, #4203 (distinct scalar-reserve lane). Author-level analytic theorem with exact rational diagnostics and kernel-checked finite algebra. Independent review and external priority pending. The unrestricted O(n) cardinality problem remains open; this is a new UD-specific necessary condition for a superlinear **optimized marker-only** obstruction, and a sufficient linear marker theorem for a computable chain class.

## 1. Literal flower potential and energy identity

Let C be a finite nonempty UD binary code, every word containing b, with n=|C| and K=max |w|. Let 0<p<1, q=1-p, μ(w)=p^A(w)q^B(w), F=Σ_C μ(w), δ=1-F. Write U=C*. The flower automaton consists of a root and a separate directed labeled cycle for each word, with separate internal positions even for coincident proper prefixes. Reading any word u from the root, each state is reached by at most one path: two paths to an internal position could append its fixed remaining suffix, giving two distinct factorizations of a complete word. The root is reached iff u∈U. No path reads a^(2K) from any state: at most one visit to the root along a pure-a path, and the terminal suffix and following proper prefix each have length at most K-1. Thus under iid letters the active set becomes empty with exponentially decaying survival probability (disjoint aligned 2K blocks). UD gives Σ_{u∈U} μ(u)=Σ_{m≥0}F^m, and the preceding survival bound makes this finite, so δ>0.

Give the root potential 1 and an internal position w=rs (r,s nonempty) potential μ(s). Let V(u) be the sum of potentials of the states active after u and R(u)=1_{u∈U}. Then V is nonnegative, bounded by the sum of all finite state potentials, V(empty)=1, and its exact one-step drift is

    p V(ua)+q V(ub) = V(u)-δ R(u).                          (1)

At internal positions the expected next potential equals the remaining-suffix weight, including when the next state is root; at the root it equals F. The path multiplicity bound justifies summation. The normalized measure ν(u)=δ μ(u) on U is a probability law (a geometric number of iid codewords with normalized μ/F weights). Write Vbar=E_ν V(u). Expanding the conditional squares in (1), telescoping over all prefixes through depth T, and using E V(U_T)^2→0 by survival, yields the exact identity

    Σ_{u} μ(u)[p(V(ua)-V(u))²+q(V(ub)-V(u))²]
          = 2 Vbar - 1.                                     (2)

The sum is over all finite literal words, including empty. Its nonnegative terms allow monotone convergence. In particular, if d(u)=V(ua)-V(u)+δR(u), the corrected energy is

    Σ_u μ(u) (p/q) d(u)² = 2 Vbar - 1 - δ.                   (3)

Indeed the per-prefix square energy is (p/q)d(u)²+δ²R(u), and Σ μ(u)R(u)=1/δ. These are identities, not approximate martingale bounds.

## 2. The entropy-size denominator and the two-sided overlap orientation

For any word r put e_R(r)=ν{u∈U:ur∈U}, e_L(r)=ν{u∈U:ru∈U}. For every proper split w=rs of a codeword, an internal active state at a root u is equivalent to u=v r for some v∈U. Summation gives

    Vbar_f = 1 + Σ_{w=rs proper} μ(w) e_R(r),
    Vbar_rev = 1 + Σ_{w=rs proper} μ(w) e_L(s).              (4)

Here the reverse uses the reversed code, which is UD with the same weights. If e_R(r)>0 and e_L(s)>0, choose u,ur,v,sv∈U. The two factorizations of uwv, one with the whole w and the other through (ur)(sv), have different codeword boundaries at |u|+|r|. Contradiction. Thus e_R(r)e_L(s)=0 for every proper split, even if neither orientation is globally prefix-separated. In particular for M=Σ_{w∈C} μ(w)(|w|-1),

    Vbar_f≤1+M, Vbar_rev≤1+M,
    Vbar_f+Vbar_rev≤2+M.                                     (5)

With r0=max(p,q), μ(w)≤r0^|w|, so

    M ≤ Σ μ(w) log(1/μ(w))/log(1/r0)
      ≤ log(n+1)/log(1/r0).                                  (6)

The last step is the entropy bound for the n+1 probabilities μ(w) and δ. This is the important logarithmic rather than nK denominator. It is not a bound on the worst active-set potential, which can be much larger than its root average.

## 3. Exact terminal and unary-chain inequalities

A root word v∈U is terminal to the right if v a^t∉U for all integers t>0. Let L(v) be the least t>0 with V(v a^t)=0. It is at most K: after a terminal root no active path can finish at another root, so no path can survive K further letters. For its pure-a ray the sum of corrected increments is -V(v)+δ, since R=1 only at the initial position. Weighted Cauchy-Schwarz, with weights p^(i+1)/q, gives

    Σ_{i=0}^{L-1} p^(i+1)/q · d(v a^i)²
           ≥ p^L (V(v)-δ)²/(1-p^L).                         (7)

The reciprocal weights sum to p^(-L)(1-p^L). Distinct terminal-root rays share no prefix, since a root strictly later on such a ray contradicts terminality. Therefore (3) and (7) prove the exact, computable bound

    H_f := Σ_{v terminal} ν(v) p^L(v)(V(v)-δ)²/(1-p^L(v))
    ≤ δ(2 Vbar_f-1-δ).                                      (8)

Reversing gives H_rev, and by (5)

    H_f+H_rev ≤ δ(2+2M-2δ).                                 (9)

All quantities except the optional entropy bound can be evaluated rationally for rational p.

To avoid a crude terminal probability loss, partition U into unary chains: words are in the same chain iff removing all trailing a's leaves the same literal core. Each chain has a unique earliest root u and a finite offset set X={t≥0:u a^t∈U}, containing 0. Put r=max X; terminal v=u a^r. Since every last codeword contains b and has length ≤K, r≤K-1. Let L_Γ=r+L(v) be the extinction horizon measured from the earliest root (not from the terminal). Then ν(Γ)=ν(u) Σ_{t∈X}p^t ≤ν(u)/q. Since V(v)≥1, the term of (8) from v is at least F²ν(u)p^L_Γ. Consequently

    δ(2 Vbar_f-1-δ) ≥ q F² Σ_Γ ν(Γ) p^L_Γ.                 (10)

The same holds for reverse chains, with the two-sided improvement (9). Define

    η_f=E_{u~ν} p^max(0,L_Γ(u)-K), and η_rev analogously.

Then (5), (6), and (10) imply for either orientation

    δ ≥ q F² p^K η / (1+2 log(n+1)/log(1/r0)).              (11)

This includes long a-chain offsets without multiplying their maximum length by another worst-case K. The exact geometric relation is

    L_Γ=max(L_old, r+I+1),                                   (12)

where I=max initial a-run length in C and L_old≤K is the extinction horizon of paths from states active at u that never return to root at positive offsets (zero if there are no such paths). To verify (12), split paths at their last root visit along the ray. Those starting earlier than u without a new root cannot survive K letters; the paths from the last root at r can read a^I but not a^(I+1). All paths with intervening roots terminate no later. In particular η can be estimated from the **distribution** of actual comparable-root spans r, not merely the maximum possible endpoint sum.

## 4. Marker consequences and structural necessary condition

Specialize p=2/3 and assume no pure-b word either. For any finite truncation C_j=C∩{length≤j}, use its own n_j,K_j,F_j,δ_j,η_j=max(η_forward,η_reverse). Empty truncations and F_j<1/2 give p^j/δ_j≤2. Otherwise (11) gives

    p^j/δ_j ≤ 4(1+2 log(n+1)/log(3/2))/(q η_j).

The [canonical reserve](canonical-reserve-agent100.md) and [long-marker formula](rotation-and-greedy-obstruction-agent16.md) give optimized marker-only cost <8 max_j p^j/δ_j for a marker of length N with N-K≥2^(K+1). Thus a family has O(n) optimized marker cost whenever every relevant truncation satisfies η_j≥c log(n+1)/n for fixed c>0. If for one orientation of each truncation a fixed positive fraction of chain mass has L_Γ≤K_j+O(1), the bound improves to O(log(n+1)). Jensen also gives η_j≥p^E[(L_Γ-K_j)_+], so the mean-excess criterion E[(L_Γ-K_j)_+]≤log_(1/p)(n/log(n+1))+O(1) suffices for O(n).

Conversely, an unbounded normalized optimized marker-only cost forces some truncations with n δ_j/p^j→0 (n the whole source cardinality). By (11), BOTH orientations have η_j=o(log(n+1)/n). For each fixed c, under their ν laws almost every root word must belong to a chain with extinction horizon

    L_Γ > K_j + log_(1/p)(n/log(n+1)) + c.

Indeed the complementary probability times p^(log_(1/p)(n/log(n+1))+c) is at most η_j. Formula (12) translates this to a necessary long-span condition in both directions. This is independent of the earlier gap-cylinder statistical rigidity: it constrains the actual ambiguous-prefix boundary chains of the code monoid. It does NOT prove that such a family is impossible. The joint short+marker cost remains a separate unresolved obligation even if the optimized marker-only cost is linear.

A simpler sufficient local criterion follows directly from (8). Suppose some source word s ends in b and no source word w=x a^t with t>0, x ending b, has x suffix-comparable with s. Then every u s, u∈U, is terminal: a later root u s a^h would have last codeword with stripped terminal-a core x suffix-comparable with s. The ν-mass of these u s is μ(s). Thus δ≥F² μ(s)p^K/(1+2M). A uniformly bounded-length such terminal suffix, in either orientation, retained in all sufficiently large truncations, yields O(log(n+1)) optimized marker cost even when absolute slack vanishes and literal runs are unbounded. The criterion is sufficient, not necessary.

## 5. Exact computation and checks

The [Python diagnostic](../sims/flower_energy100.py) builds the literal flower automaton and the reachable active-set graph, asserting no path multiplicities. Add a bit recording whether a root was previously visited in the current trailing-a run (reset on b), so earliest roots are exactly root states with bit false. For nonempty reachable states s, normalized occupation weights d_s=δ Σ_{u:state(u)=s} μ(u) solve

    d_s=δ 1_{s=start}+Σ_{x --a→s}p d_x+Σ_{x --b→s}q d_x.

Exponential absorption proves invertibility; dense rational elimination is used only for diagnostics, not claimed polynomial in |C|. The finite active-set graph computes Vbar, both exact energies, terminal ray charges H, the chain distribution, and all inequalities (3),(5),(8)-(12). Root occupation sums exactly to one. All 1699 mixed-letter UD codes of size ≤3 and length ≤4, plus 180 fixed-seed larger UD samples, PASS in both orientations. Cartesian one-b codes with endpoint sets {0,...,m-1}, {0,m,...,(t-1)m} (includes b, so not an instance of all-even marker theorem) have F=1-p^(mt); the cases (m,t)=(3,4),(5,5),(8,4) also PASS. They illustrate why terminal probability alone is too crude: for (8,4) the forward terminal probability is about 0.0000594, while the mean chain extinction horizon is about 31.99994 at K=32, and the exact bound H/(2 Vbar-1-δ) is >0.96 δ. The full chain bound retains the offset geometry. No finite empirical test is used in the proof.

[Lean](../sims/FlowerEnergy100.lean) checks seven named universal rational algebra/finite-sum declarations (one-step square drift, corrected energy, completed squares, weighted Cauchy-Schwarz, telescoping, overlap orientation arithmetic, and chain mass bound), locally Lean 4.36.0-rc2 with warningAsError, standard axioms only. Infinite sums, entropy, UD literal automaton correspondence and analytic reserve bridge are proved in this manuscript, not end-to-end kernel checked.

Related: A59 [gap entropy](gap-entropy-agent59.md), [regular supercode bound](regular-supercode-marker-agent59.md), A85 [marker residual graph and quadratic delay](marker-residual-agent85.md), A4 [gap spectral Kraft](gap-spectral-kraft-agent4.md). The root-conditioned corrected energy identity, logarithmic overlap denominator and chain-distribution criterion are the new contributions. Scoped literature search did not establish external novelty; standard martingale/telescoping/entropy tools are not claimed novel. The preliminary small-depth numerical MILP explored in this run is not an exact proof and is not relied on. No original count change.
