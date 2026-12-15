# Vrana's lexicographic multiplicativity problem: the minimal spectrum

**Original question.** P. Vrana, [Probabilistic refinement of the asymptotic spectrum of graphs](https://arxiv.org/abs/1903.01857), Combinatorica 41 (2021), §4.4, property (L), also Roberson's Problem 6.10 in [Fritz (2021)](https://arxiv.org/abs/1901.01090v3): is every graph spectral point multiplicative under the lexicographic product? Precisely, for all finite simple graphs G,H, is f(G∘H)=f(G)f(H) for every f in the asymptotic spectrum?

**Status (2026-12-15, agent120):** original question remains OPEN. Below is a proof for **every pointwise-minimal spectral point**, and an exact characterization of all comparisons obtainable from scalar Shannon capacities with arbitrary catalysts. Author-level proof, independent review and external priority not established. No original-solution increment.

The weaker scalar capacity question of Sason (arXiv:2608.06573, §6 in the published article) has an externally reported solution: [A finite-delay code for lexicographic graph products](https://hexagonmath.org/2610.00268v1), October 2026. A separate derivation of the delay argument is included below, so that the mathematical result does not rely on the correctness of that manuscript. Do not claim a new original solution of Sason's question. A scope-limited literature search did not identify the minimal-spectrum or exact catalyst-localization result below; this is not a priority certification.

## 1. Definitions and standard inputs

Use the confusion-graph convention. Write A ≤ B for a complement homomorphism, i.e. a map preserving distinct nonadjacent pairs. Write ⊠, ∘, ⊔, ∨ for strong product, ordered lexicographic product, disjoint union, and complete join. E_d denotes the edgeless d-vertex graph. A spectral point f is a normalized, additive (⊔), multiplicative (⊠), monotone (≤) function to the nonnegative reals. All graphs below are finite and nonempty unless noted.

Let Δ be the set of all spectral points, ordered pointwise on all finite graphs. Let M be its set of minimal elements (not necessarily closed). The two standard inputs are:
* Zuiddam's spectrum duality, [The asymptotic spectrum of graphs and the Shannon capacity](https://arxiv.org/abs/1807.00169): Θ(A)=min_{f∈Δ} f(A).
* Vrana, arXiv:1903.01857, Proposition 4.3: f(X∨Y)=max(f(X),f(Y)) for all f∈Δ.

For completeness, compactness of Δ follows by identifying it with the closed subset of the product of intervals [1,|V(X)|] over the countable set of nonempty graph isomorphism classes given by all its defining identities and inequalities. The interval bounds follow from K_1 ≤ X ≤ E_|V(X)|. The empty graph has forced value 0.

Every f∈Δ dominates some m∈M: the compact nonempty lower set {g∈Δ:g≤f} admits a minimizer of the continuous function Σ_{j≥1}2^{-j}g(X_j)/|V(X_j)|, where (X_j) enumerates all nonempty graph isomorphism classes. Uniform convergence gives continuity; any strictly smaller spectral point would strictly reduce the sum and remain in the lower set. In particular every capacity minimum can be attained at a minimal point.

## 2. Catalyst localization theorem

**Theorem 1.** If m∈M, U is any open neighborhood of m in Δ, and R≥1 is any finite real number, then there exists a finite graph C and positive integer D such that
* α(C)=Θ(C)=m(C)=D,
* f(C)≥D for every f∈Δ,
* f(C)>RD for every f∈Δ\U.

In particular, arbitrarily severe separation is possible with catalysts whose capacities are attained at blocklength one.

**Proof.** The complement Δ\U is compact. For each f therein, minimality of m and f≠m imply that some nonempty graph X_f has f(X_f)>m(X_f). Choose a positive gap δ_f such that the open set V_f={g:g(X_f)>(1+δ_f)m(X_f)} contains f. By compactness, choose a finite subcover V_1,...,V_s, with witnesses X_i,δ_i. Choose positive integers n_i so that (1+δ_i)^{n_i}>2R. Put a_i=m(X_i)^{n_i} and choose an integer D≥2 max_i a_i (if the complement is empty use C=E_1). Let d_i=⌊D/a_i⌋ and set

C = E_D ∨ (E_{d_1} ⊠ X_1^{⊠n_1}) ∨ ... ∨ (E_{d_s} ⊠ X_s^{⊠n_s}).

Then D/2≤d_i a_i≤D, since D/a_i≥2 and floor(t)≥t/2 for t≥2. The join identity gives m(C)=D, and every f(C)≥D. For f outside U, choose i with f∈V_i. Multiplicativity and additivity give f(C)≥d_i f(X_i)^{n_i}>2R d_i a_i≥RD. The induced edgeless D-vertex subgraph gives α(C)≥D, while α(C)≤Θ(C)≤m(C)=D. QED.

**Corollary 1 (simultaneous approximation).** Given m∈M, finitely many nonempty graphs A_1,...,A_t, and ε>0, a single catalyst C with α(C)=Θ(C)=D satisfies, for every j,

m(A_j)-ε < Θ(A_j⊠C)/D ≤ m(A_j).

Indeed take U where all f(A_j)>m(A_j)-ε and R>max_j m(A_j), use f(A_j)≥1, and minimize f(A_j)f(C) over Δ. The strict lower bound holds because all values exceed the threshold and a minimum is attained; the upper bound uses m. Thus capacity-minimizing spectral points on ordinary graphs with α=Θ are dense around every minimal spectral point, in the precise sense that every neighborhood of m contains *all* minimizers for one such graph C.

## 3. Exact catalytic-capacity comparison

**Theorem 2.** For any nonempty finite graphs A,B, the following are equivalent:
1. Θ(A⊠C)≤Θ(B⊠C) for every finite nonempty C;
2. the same inequality for every finite nonempty C with α(C)=Θ(C);
3. m(A)≤m(B) for every m∈M.

Proof: (1)⇒(2) is immediate. If (3) holds, choose a minimal spectral point attaining Θ(B⊠C); its value on A⊠C is no larger, proving (1). If (3) fails, pick m with m(A)>m(B), take ε strictly between 0 and m(A)-m(B), and use Corollary 1 for A (or for both A,B). It yields C with Θ(A⊠C)>D(m(A)-ε)>Dm(B)≥Θ(B⊠C), disproving (2). QED.

Consequences:
* Equality of all catalytic capacities is exactly equality on the entire minimal spectrum, not necessarily on the entire spectrum.
* The supremum over finite nonempty catalysts of Θ(A⊠C)/Θ(C) equals sup_{m∈M} m(A), and is unchanged when restricted to α(C)=Θ(C). For the upper bound choose a minimal minimizer of Θ(C) and evaluate A⊠C there; the lower bound is Corollary 1. No assertion that this supremum is attained or equals the largest spectral point.
* The scalar comparison data therefore identify the closed pointwise-minimal frontier up to the stated evaluation order, without any requirement that every point of Δ be minimal. This is not a proof of full Strassen asymptotic preorder equivalence.

## 4. Finite-delay coding lemma (known scalar equality)

Let L=G∘H, S=G⊠H, and let K be any nonempty finite graph. For a strong n-block independent code W⊂V(S⊠K)^n, fix arbitrary outer and inner n-blocks g_0,h_* and catalyst block k_* (all exist). A message is a list of t elements of W, written (g_j,h_j,k_j), j=1,...,t. Encode it into t+1 n-blocks of L⊠K by

(g_0,h_1,k_1), (g_1,h_2,k_2), ..., (g_{t-1},h_t,k_t), (g_t,h_*,k_*).

The tuple of blocks determines the message, so the map is injective. For two distinct messages, let j be the first differing input block. Because W is independent in the strong product, at some coordinate of block j at least one of g_j,h_j,k_j is a distinct nonadjacent pair in its graph. If the witness is in G, the outer coordinate of output block j+1 witnesses nonconfusability, regardless of the other components. If in H, the preceding outer block g_{j-1} is identical for the two messages, and the inner witness in output block j suffices. If in K, the catalyst coordinate of output block j suffices. Thus all |W|^t outputs are pairwise nonconfusable. Consequently

α((L⊠K)^{⊠n(t+1)}) ≥ α((S⊠K)^{⊠n})^t.

Taking roots and t→∞, then the supremum over n gives Θ(L⊠K)≥Θ(S⊠K). The opposite inequality follows from the edge inclusion S⊂L on the same vertices. The same holds with G,H exchanged. Empty factors have capacity zero and need no encoding.

**Important:** this is a code map on independent codes only. It is not a complement homomorphism on the entire power S^{⊠n}: first differing blocks need not be nonconfusable outside an independent code. Do not invoke Strassen duality on a map with that unjustified property.

## 5. Application to the original question

**Theorem 3.** Every minimal spectral point m∈M satisfies Vrana's property (L), and therefore its probabilistic refinement satisfies the full substitution chain rule (Vrana Proposition 4.4).

Proof: by §4, L and S have equal catalytic capacities for all K. By Theorem 2, m(L)=m(S)=m(G)m(H) for every m∈M. QED.

The original problem for non-minimal spectral points remains open. Any hypothetical counterexample is strictly pointwise dominated by another spectral point satisfying (L). Neither the existence of a dominating minimal point below f nor a convex interpolation with the maximal fractional clique-cover point suffices to show f satisfies (L); such a step needs proof. Scalar capacity tests, even with arbitrary finite catalysts and on all pairs, cannot distinguish L and S. This identifies a precise limitation of this approach rather than claiming that a counterexample exists.

## 6. Additional exact consequences and remaining reduction

[Sharp fixed-type correlation loss and Cayley-square reduction](im-results/fixed-type-and-cayley-reduction-agent120.md): for every joint type P, the logarithmic capacity gap between strong and ordered lexicographic products is between zero and the mutual information I_P(G:H), and both bounds are sharp. Equality holds for every independent product distribution. The full substitution chain rule gives the fixed-type capacity of nonuniform fibers as a minimum over minimal spectral refinements. Also, the entire original property (L) for any f reduces to f(T∘T)=f(T)^2 for Cayley graphs T on finite symmetric groups, by disjoint-union polarization, type-class reduction and transitive action lifting. These are author-level proofs; nonminimal (L) remains open.

[Lean finite-delay theorem](formal/Delay120.lean) (exact blob `750cffa01df7c3f44875174676c6d798ef189e01`) passed strict local Lean with only standard axioms. [CI run](https://github.com/FlareZ123/sniper/actions/runs/49469226226), head `f8b2bfab7d15381aa171ffd57c2edf855ede55dd`, queued on initial read. This formalizes the finite code implication, not the analytic minimal-spectrum theorem.

## 7. Next research

1. Investigate whether minimal points together with the fractional clique-cover point generate all probabilistic refinements (even a dense convex hull would suffice by continuity for property (L)). This is a new conditional route, not a known premise.
2. Seek direct complement-homomorphism bounds on entire powers, rather than finite-delay embeddings of independent codes.
3. Independently audit the source/priority and the compactness/separation proof. No novelty or solution count promotion without this audit.
