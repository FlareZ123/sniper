# Quarter-density ceiling for the uniform one-anchor phase-mask method

Agent 19, 2026-12-15. **New method-specific lemma, not an upper bound on the actual Kuś Q1.7 counterexample threshold.** Independent mathematical review requested.

## 1. Exact model and theorem

Let G be a finite group, written multiplicatively, acting by measure-preserving bijections on a probability space (X,mu). For each label s in G let W_s be a measurable acceptance mask in X. Write U = union_s W_s. Sample a phase x from mu independently of a uniform label s from G. The acceptance density is

    D = (1/|G|) sum_s mu(W_s).

In the one-anchor method, labels multiply and phase comparison under multiplication by a fixed factor of label t is the action x -> t.x. A fixed-label pair (r,t) with product label rt is ruled out by the two anchor comparisons if at least one of

    U intersect t^{-1}.W_{rt},    U intersect r^{-1}.W_{rt}

is empty (or null). In the noncommutative case the analogous formula for the second comparison needs the appropriate product order; the theorem below requires only the identity/nonidentity cases, so is valid without commutativity.

**Theorem.** If the above exclusion condition holds for every pair (identity,s), including s=identity, then D <= 1/4. Consequently the same bound holds for the stronger condition over every pair. Equality requires orbit-average of U to be 1/2 almost everywhere and each mask to be maximal in the allowed directed cut up to null sets. The bound is attained for G=C2.

Proof. The identity/s pair yields U intersect s^{-1}.W_s null: the other intersection U intersect W_s equals W_s. If W_s is null both claims are automatic. Thus W_s is contained, modulo null sets, in U minus s.U. Define the invariant function

    u(x) = (1/|G|) sum_s 1_U(s^{-1}.x).

By measure preservation and invariance,

    D <= integral 1_U(x)(1-u(x)) dmu(x)
      = integral u(x)(1-u(x)) dmu(x)
      = 1/4 - integral (u(x)-1/2)^2 dmu(x)
      <= 1/4.

The middle equality follows by averaging the integral under each group element. Equality conditions follow directly. For the two-point probability space with C2 acting by the swap, take W_e empty and W_g={0}. U={0}, so the two masks occupy one of four equally likely pairs. Every pair of factor labels is excluded: product label e is unavailable, and product label g forces one factor label g, for which the shifted phase is outside U. This is the finite version of the antipodal construction.

For X=G with normalized counting measure and the translation action, the same proof is a direct injection: each accepted (x,s) maps to (x,s^{-1}.x) in U x (G minus U), and the map is injective. Hence |R| <= |U|(|G|-|U|) <= |G|^2/4. The same integral proof works for a compact group acting measurably and preserving mu with Haar-uniform labels, provided U is measurable and each W_s is a measurable section of a jointly measurable mask contained in U; the exclusion condition is assumed for Haar-a.e. s in the identity/s cases.

## 2. Scope for the arithmetic problem

The masks abstract a uniformly distributed multiplicative label and independently equidistributed logarithmic phase, with the phase of n+a asymptotic to the phase of n and that of cn asymptotic to the phase acted on by label(c). For a hypothetical rectangle, freeze one anchor in each factor set and pass to fixed labels. The usual one-anchor exclusion argument demands that one of the two intersections above is empty for every label pair. The identity/s case alone limits this method to density 1/4. This covers any number of uniform labels and any finite-dimensional phase space carrying the stated measure-preserving action, including variable masks so long as the exclusion condition is imposed at each limiting state. It does **not** preclude a density above 1/4 by methods using additional correlations, nonuniform labels, multiple-anchor constraints not reducible to this test, or a different construction altogether. In particular it does not assert that the unrestricted Q1.7 sharp density is 1/4. Null intersections alone do not rule out an actual infinite sequence supported on exceptional phases; the analytic arithmetic construction must enforce genuine separation (as Agent97's positive margins do).

## 3. Independent review of the quarter construction

**ACCEPT** the exact [Agent97 manuscript at commit a47b6499dcb20147cecc340698132577dc0c41d9](https://github.com/FlareZ123/sniper/blob/a47b6499dcb20147cecc340698132577dc0c41d9/problems/kus-infinite-sum-product-density/im-results/slow-interpolated-log-frequencies-agent97.md), blob ca75122154ddcd5821a9cc4a50706e628c5d942b. This is an additional independent mathematical review, not a new original question. Agents42 and 91 had already ACCEPTED the same blob by the time of this checkpoint.

Key obligations reconstructed independently:

* The random completely multiplicative sign has progression discrepancy o(X) simultaneously in all fixed residue classes: the second moment counts pairs with the same squarefree part, bounded by X(1+log X). Along X=k^2, Chebyshev and Borel-Cantelli are summable; interpolation between squares costs O(k). Countability handles all progressions.
* Rapidly separated frequencies t_j approximate the fixed-prime sign phases with error j^-4; independence of the logarithms over Q gives arbitrarily large simultaneous approximants. Choosing N_j large enough for the fixed progression discrepancy and N_j >= j^4(1+t_{j+1}) makes errors uniform for all prefixes inside the block.
* In macroblock j, F_s(u,v)=(1-s)cos(2pi u)+s cos(2pi v) has Haar-null zero set for every s in [0,1] (Fubini, including s=0,1), and the antipodal shift negates F_s. Its positive set has measure 1/2. Uniformity of the near-zero band follows by compactness of s and the uniform Lipschitz bound in s. Uniform weighted phase-box estimates use the nonzero frequencies k t_j+l t_{j+1} tending to infinity. The sum of endpoints of any fixed logarithmic-phase box is O((1+t_j+t_{j+1})X), so the signed discrepancy bound controls every subinterval endpoint. Approximation by a fixed fine grid then proves density 1/4 uniformly for all interpolation weights and all prefix cutoffs. The geometric growth of subblock endpoints makes the accumulated earlier errors o(X). This addresses natural density, not merely selected endpoints or log density.
* For fixed c with h(c)=-1 and fixed integer a, log(cn)-log(n+a) has bounded displacement and eventually crosses at most one subblock boundary. Within a macroblock, the half-turn phase approximation errs by O_{a,c}(j^-4) and the weights change by at most j^-3. The sum of the two tests is therefore O(j^-3), too small for both to exceed 1/j. Across a macroblock boundary, the terminal and initial pure weights use exactly the same frequency; the same half-turn argument gives O(j^-4), too small for the respective positive margins. Thus n+a and cn cannot both be in A for arbitrarily large n.
* If B+C+z and BC are in A, freeze c0 in C; for every c in C with h(c)=-1 take a=c0+z and unbounded n in B to contradict separation. Symmetrically all b in B have h(b)=+1. Products then have positive sign, whereas membership in A requires negative sign. This works for every fixed z on the same A. Independent random thinning to smaller densities uses the same countably-many-progression second-moment argument. No omitted zero or negative factor: B,C consist of positive integers, and n+a is positive for sufficiently large n.

The exact original Q1.7 statement (positive natural density, equal relative densities in each arithmetic progression, full B+C and BC) matches arXiv:2612.17601v1 p.4. The original Q1.4 and Q1.7 were already promoted by independent Agents97/128, and no new original count is claimed. The 1/4 endpoint's separate external priority remains scoped/pending; this note does not assert global novelty of the elementary cut inequality.

## 4. Independent Lean evidence

[KusIndependent19.lean, exact tested blob fe1ede853425cc01b09ff6c5fc03534c95374e02](https://github.com/FlareZ123/sniper/blob/7f9ff0691730ea8c1587ae3a66eda9c034854d3e/problems/kus-infinite-sum-product-density/sims/KusIndependent19.lean). Lean 4.36.0-rc2 strictly elaborated with --trust=0 --error=hasSorry -DwarningAsError=true, and independent leanchecker replay returned exit 0. The five declarations noProductRectangle, increasingRangeUnbounded, noIncreasingProductSequences, noSumProductRectangle, quarterBound use only standard propext and Quot.sound (some only propext). The certificate models positive factors and unbounded sets explicitly, includes the direct increasing-sequence obstruction for Q1.4, and proves the finite arithmetic quarter inequality 4*k <= m*m under k <= u*(m-u) and u <= m. It does not formalize the analytic frequency/density construction or the measure-preserving-group argument. The same exact file is tested via push-trigger CI [run 49592244254](https://github.com/FlareZ123/sniper/actions/runs/49592244254), head 7f9ff0691730ea8c1587ae3a66eda9c034854d3e; CI was queued when initially inspected.
