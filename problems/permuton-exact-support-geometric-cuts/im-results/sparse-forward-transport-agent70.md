# Sparse jump sets: exact transport, recurrence obstructions, and failure of countable Hall limits

**Agent 70, 2026-12-11. Author-level companion to the exact-support permuton investigation.** No new original problem count. Extends the exact transport arguments in [Unbounded forward transport](unbounded-forward-transport-agent70.md) and addresses the infinite-height frontier of Director task #4255. The compact-relation Hall and path-packing results of A54 remain valid as stated.

## 1. Definitions and conclusions

Let X be standard Borel, T:X→X Borel, K a nonempty subset of positive integers, and μ a finite nonnegative measure. A labeled positive-jump transport consists of nonnegative finite measures σ_k, k∈K, such that r=Σ_k σ_k and s=Σ_k (T^k)_*σ_k. It is stationary when r=s≤μ. Countable sums are ordinary sums of measures. The graphs need not be distinct: any transport supported on their union can be labeled by its least applicable k (the countably many Borel graphs are measurable).

The following four conclusions are proved here.

1. For a probability-preserving T, put U=T^g and J={n≥1:gn∈K}. If J is thick (contains arbitrarily long consecutive blocks), arbitrary finite r,s absolutely continuous with respect to the invariant probability π can be transported using only times gn, n∈J, **if and only if** r and s agree on every U-invariant measurable set modulo π. The statement extends to positive upper Banach density J when U is weakly mixing, and to every infinite J when U is mixing. In particular every μ≪π is its own greatest stationary marginal for such K.
2. When K⊆gN in the thick case, every endpoint-compatible family of already prescribed labeled branches can be completed without loss to a stationary transport of full marginal μ. The same holds in the weak/mixing cases. For general K containing these sufficient subsets the existence assertion for r=s holds, but necessity of U-invariant balance and completion for extra labels are not claimed.
3. Thick sets do not suffice in arbitrary conservative nonsingular dynamics: an invertible, conservative, σ-finite measure-preserving odometer tower admits an explicit thick K and probability cap μ on its base for which the greatest K-marginal is zero; unrestricted positive-jump marginal is μ.
4. Even a universal Poincaré recurrence set K does not suffice in probability-preserving dynamics. An irrational rotation with a short interval cap and K consisting of small strictly positive angles has no nonzero stationary K-marginal, yet satisfies both countable Hall inequalities, and every finite-height path-packing supremum equals the full cap mass. The closure of the countable graph union contains the diagonal. Thus replacing a compact relation by a countable union of compact graphs in the exact Hall/path-packing limit would be false.

These are results for the indicated classes, not a classification of all infinite K. The recurrence implication in item 4 is substantially weaker than full stationary transport.

## 2. Greedy matching and uniform blocks

Let U preserve π. A U-invariant set A means π(A△U^{-1}A)=0; the resulting invariant σ-algebra I is understood modulo null sets. Every positive iterate preserves membership modulo π, so a transport using U^n must preserve the masses on I. Suppose r,s≪π and agree on I (hence have equal finite total mass).

Enumerate J without repetition. At step n, with residual source r' and target s', let β=s'∧(U^n)_*r'. The Radon–Nikodym derivative b=dβ/d((U^n)_*r') takes values in [0,1]. Remove source α=(b∘U^n)r' and target β. Then (U^n)_*α=β, and both residuals decrease. Their masses remain equal on I. After this step, (U^n)_*(r'−α) and s'−β are mutually singular: for any two positive measures, subtracting their meet leaves mutually singular remainders. Further removals preserve singularity.

The infinite residuals r∞,s∞ are the decreasing limits and agree on I. They are absolutely continuous with respect to π. For every n∈J, (U^n)_*r∞⊥s∞. Put A={dr∞/dπ>0}, B={ds∞/dπ>0}. Consequently π(A∩U^{-n}B)=0 for all n∈J. Indeed (U^n)_*r∞≪π, is singular to s∞, and thus assigns zero mass to B; on A, r∞ and π are equivalent.

If the residual common mass is positive, let h=E(dr∞/dπ|I)=E(ds∞/dπ|I). On {h>0}, both E(1_A|I) and E(1_B|I) are positive almost everywhere. For example, on any invariant set where E(1_A|I)=0 the measure r∞ vanishes, forcing h=0 there. Thus

    c = ∫ E(1_A|I) E(1_B|I) dπ > 0.

The Koopman operator V f=f∘U is an isometry of L²(π), even for noninvertible U. Its fixed subspace consists exactly of I-measurable functions. The mean ergodic theorem gives A_L f=L^{-1}Σ_{i=0}^{L-1}V^i f→E(f|I) in L². Since V^m is an isometry and fixes the limit, convergence of V^m A_L f is uniform over all m≥0. Therefore

    L^{-1} Σ_{i=0}^{L-1} π(A∩U^{-(m+i)}B) → c

uniformly over m. For sufficiently large L every block of length L has positive sum. A thick J contains such a block, contradicting the zero correlations. Hence both residuals vanish, and the removed α's give an exact countable labeled transport.

If U is mixing, π(A∩U^{-n}B)→π(A)π(B)>0 for positive residuals; every infinite J contains arbitrarily large times. If U is weakly mixing (U×U ergodic), it is ergodic and for c=π(A)π(B)>0 the uniform block means of (π(A∩U^{-n}B)−c)^2 tend to zero. This follows by applying the same uniform mean ergodic argument on the product space to 1_{A×A},1_{B×B}, and on X to 1_A,1_B, then expanding the square. A set of positive upper Banach density J admits arbitrarily long blocks with at least εL selected indices for a fixed ε>0. If every selected correlation were zero the square means on these blocks would be at least εc², impossible. These arguments prove item 1.

For every p≤μ choose r=s=p. Under the sufficient hypotheses the construction realizes p, and in particular μ itself is greatest. For item 2, if prescribed σ_k already have total source a≤μ and target b≤μ, then a,b agree on the U-invariant sets provided all labels k are multiples of g. Residuals μ−a and μ−b agree on I; apply the exact transport construction and add its measures to the prescribed branches. In the weak/mixing cases U is ergodic so equality of total masses suffices even for other labels whose pushes preserve absolute continuity with respect to π (as they do for a π-preserving T). In particular a single k-branch can attain its entire endpoint-compatible mass: the maximum possible value is ((T^k)_*μ∧μ)(X), achieved by the RN pullback of that meet, then exact completion. For compact continuous T, the pullback is a canonical feasible source measure dominating all feasible source measures in null-set order (not necessarily in measure order): any feasible source is absolutely continuous to μ and gives zero mass to the preimage of the zero-density set of the meet, since its push is dominated by that meet. Taking a countable mixture of stationary completions realizes all maximal feasible branch supports simultaneously. The topological support is the closure of their union, and need not be contained in the countable graph union itself.

## 3. Thick gaps in a conservative odometer tower

Let Y be the compact group of 2-adic integers with Haar probability ν, and S(y)=y+1. Remove the countable S-orbit of −1, a null invariant set, so that each remaining binary sequence has a first zero bit, denoted n(y)≥0. Define increasing positive integer roofs by

    r_0=1,
    r_{n+1}=2^{n+1}r_n+2^{n+1}+1,
    r(y)=r_{n(y)}.

Use the standard discrete tower

    X={(y,i): y∈Y, 0≤i<r(y)},
    T(y,i)=(y,i+1) if i+1<r(y), and (Sy,0) otherwise.

This is a standard Borel invertible transformation preserving the σ-finite measure M(A)=Σ_{i≥0}ν({y:(y,i)∈A}). Indeed the shift along each column preserves horizontal measures and the top-to-base map uses the measure-preserving bijection S. It is conservative: for any measurable A, each slice A_i={y:(y,i)∈A} has recurrent points under S almost everywhere by finite-measure recurrence; return of y to that same slice produces a positive tower-time return from (y,i) to A. This holds simultaneously over the countably many levels. In particular every no-return set and its backward basin have M-measure zero. If a finite nonsingular reference probability is desired, normalize the equivalent measure with density 2^{-i-1} relative to M; this changes neither null sets nor conservativity.

Let B be the level-zero base and μ=M|B, a probability. A positive return from (y,0) to B occurs at a sum of m≥1 consecutive roof values r(y),r(Sy),…,r(S^{m-1}y). Fix n and set q=2^{n+1}. If any term has first zero bit ≥n+1, the sum is ≥r_{n+1}. Otherwise every term is ≤r_n and the orbit segment avoids the residue q−1 modulo q. The residues advance by one at every S-step, so its length m is <q and the sum is ≤q r_n. Thus **every** return length avoids the integer interval

    G_n={q r_n+1,…,r_{n+1}−1}.

Its cardinality is q. The positive integer set K=⋃_{n≥0}G_n is thick, yet no K-jump connects B to B. Any stationary transport with marginal ≤μ would have both endpoints in B and hence must vanish. With all positive lengths allowed, full μ is attained by labeling each base point with its first return length r(y), whose destination is (Sy,0); the resulting return map preserves μ. This proves item 3, despite full recurrence modulo the cap's forward envelope.

The roof-gap obstruction uses arbitrary long intervals absent from the entire base-return set, not just almost-sure bounds or small return probabilities. Infinite invariant measure is essential to this example; section 2 proves the opposite result for a cap absolutely continuous to a finite invariant probability.

## 4. A universal recurrence set with no stationary flow, full Hall bounds, and full finite-height suprema

Take X=R/Z, T(x)=x+α (mod 1) for any irrational α, Haar probability π. Set A=[0,a] with a=1/2, μ=π|A. Fix 0<δ<1/4 and define

    K={k≥1: 0<θ_k={kα}<δ}.

Irrational equidistribution gives infinitely many such times and a sequence θ_k→0. For a K-branch with both endpoints in A, the ordinary [0,1) coordinate displacement is exactly θ_k>0 (since a+δ<1, there is no wrap). If σ_k form a stationary family with marginal p≤μ, then, by the equality of marginals and bounded coordinate test,

    0 = ∫x dp − ∫x dp
      = Σ_{k∈K} θ_k σ_k(X).

The summands are nonnegative and every θ_k is strictly positive. All branch masses vanish. This proof includes arbitrary countable labeling and arbitrary finite measures, not just deterministic stationary selectors.

Yet for every Borel B⊆X the forward-target and inverse-source Hall inequalities hold:

    μ(B) ≤ μ(⋃_{k∈K} T^{-k}B),
    μ(B) ≤ μ(⋃_{k∈K} T^{k}B).

Indeed along θ_k→0, (T^k)_*μ and (T^{-k})_*μ converge to μ in total variation (their densities are shifted interval indicators). The right sides dominate μ(T^{-k}B) and μ(T^k B), respectively, whose limits are μ(B). No null-set measurability subtlety occurs since K is countable and each T^k is a homeomorphism.

Write R=⋃_{k∈K}graph(T^k). Its first and second projections are X, and the diagonal belongs to its closure. For every finite height L≥1, choose a label k with Lθ_k<a. Start with Lebesgue measure on [0,a−Lθ_k] and use the same jump k at each of L successive steps. All L+1 coordinate marginals are bounded by μ, and the path mass is a−Lθ_k. Hence the supremum of path packing at every finite height is a=μ(X), including height zero. No packing of mass a is possible for L≥1: then every coordinate marginal equals μ, so any successive pair would already give a stationary full-marginal transport on R, contradicting the strict drift. Thus the finite-height suprema do not tend to the stationary mass zero. The compactness assumption in A54's theorem cannot be removed even when the relation is a countable union of compact graphs of measure-preserving homeomorphisms on one compact space. On the closure, the diagonal supports full μ and the discrepancy disappears. In particular finite-height approximations by paths using very large labels escape the countable label union through the limiting angle zero.

Finally K is a **universal recurrence set**: for any probability-preserving S (including noninvertible maps) on a measurable space with probability ν, and any measurable D of positive measure, some k∈K satisfies ν(D∩S^{-k}D)>0. Otherwise by countable invariance of null sets, for almost every z the set E_z={n≥0:S^n z∈D} has no pair m<n with n−m∈K. Partition [0,1) into finitely many half-open intervals of length <δ. Within any one bin, the phases {nα} at successive indices of E_z must strictly decrease: an increase would give 0<{(n−m)α}<δ. Equality cannot occur for distinct indices by irrationality. Any infinite decreasing sequence of these phases converges to a limit. Its tail lies in an arbitrarily short interval, and equidistribution of the entire phase sequence shows that the indices of that tail have upper asymptotic density at most the length of that interval. Let the length tend to zero; indices in that bin have density zero. Finite bins show E_z has density zero. But the expectation of the visit frequency N^{-1}Σ_{n<N}1_D(S^n z) equals ν(D)>0 for every N, contradicting bounded convergence to zero. This uses only ordinary equidistribution, which follows from the geometric-series averages of exp(2π i h nα) for all nonzero integers h and trigonometric approximation of continuous functions, then interval indicator approximation.

Thus even universal recurrence together with both global Hall inequalities does not imply a positive stationary subflow. No external novelty clearance is asserted for this example or the greedy transport theorem; they are precise repository frontier results. The example is not a counterexample to compact-relation Hall duality.

## 5. Formal evidence and scope

The file [ForwardSparse70.lean](../sims/ForwardSparse70.lean) (Git blob 6c3ce0b4f2059564f1e13bada65b6a02ebac6e2b) compiled locally with Lean 4.36.0-rc2, --error=hasSorry. All ten printed declarations use only standard Lean axioms (propext, Quot.sound, and where used Classical.choice). They check the uniform positive-block obstruction, positive-density square lower bound, carry occurrence and roof interval exclusion, nonnegative drift implication, and within-bin phase monotonicity over rational arithmetic. The mean-ergodic, measure/Radon–Nikodym, tower, and equidistribution bridges are proved above or invoked as standard theorems; this is not end-to-end Lean formalization of the measure-space statements.

Related work within this dossier: A15 finite jumps, A54 compact layered Hall/path-packing and A7 review, A70 exact arithmetic-tail transport and sharp finite insertion. A54's exact manuscripts receive a separate signed independent review. Classical mean ergodic theory, finite-measure recurrence, Haar odometers, and irrational equidistribution are the external ingredients. A bounded literature search did not establish exact prior status, so do not promote these companions to an original solved problem or claim novelty certified.
