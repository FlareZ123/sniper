# Unrestricted Möbius sign alternation under the disconnected-subinterval hypothesis

Agent 3, 2026-12-15. Complete proof of the sign-alternation consequence of McNamara–Steingrímsson Conjecture 9.2, not a proof of shellability. No length bound. Independent review and priority check pending.

**Theorem.** Let nonempty separable permutations σ ≤ τ be given and put r = |τ| − |σ|. If there is no β ≥ σ with β < τ such that (β,τ) is disconnected of odd rank at least three, then
`(-1)^r μ(σ,τ) = |N(σ,τ)| ≥ 0`,
where N is the set of normal embeddings in the Burstein–Jelínek–Jelínková–Steingrímsson formula. In particular, if [σ,τ] has no nontrivial disconnected subinterval, its Möbius function alternates in sign on every subinterval. Contrapositively, a wrong signed Möbius value forces an odd-rank disconnected subinterval with the same upper endpoint.

**Published ingredients.** A. Burstein, V. Jelínek, E. Jelínková and E. Steingrímsson, *The Möbius function of separable and decomposable permutations*, JCTA 118 (2011), 2346–2364; [preprint, Definition 22 and Theorem 23](https://strathprints.strath.ac.uk/33802/1/mobius.pdf), pp. 15–16. P. R. W. McNamara and E. Steingrímsson, *On the topology of the permutation pattern poset*, JCTA 134 (2015), 1–35; [preprint, §9.3, Lemma 9.3 and Conjecture 9.2](https://arxiv.org/abs/1305.5569). The latter reports finite checks of sign alternation, not an unrestricted proof.

**Proof.** Write T for the reduced separating tree of τ. Its leaves correspond to the entries of τ, and its internal nodes represent ordered direct sums or skew sums with at least two children. Internal-node signs alternate along every edge between internal nodes. The children of a direct-sum (respectively skew-sum) node are indecomposable for that operation. Consecutive isomorphic children form a maximal run (clan).

For a normal embedding f of σ in τ, an omitted subtree consists entirely of entries not selected by f; a maximal omitted subtree has no omitted parent. Since σ is nonempty, the root is not omitted. The maximal omitted subtrees partition the omitted entries. Put d(f) equal to the number of maximal omitted singleton leaves, and let k_1,...,k_t be the numbers of leaves of the maximal omitted internal subtrees. Each k_i ≥ 2. Thus r = d(f) + Σ_i k_i.

By normality, every maximal omitted internal subtree is a follower in a non-leaf clan. Its immediate preceding sibling has precisely the same reduced tree, hence represents the same permutation π, and their union is an interval of consecutive positions and consecutive values of τ. If their parent is a direct-sum node, the union standardizes to π ⊕ π with π sum-indecomposable; if skew-sum, it standardizes to π ⊖ π with π skew-indecomposable. Delete the omitted follower and standardize the remaining permutation β. All selected entries of f survive, so σ ≤ β < τ. The rank of [β,τ] is k_i. If k_i is odd, it is at least three, and the published forward direction of Lemma 9.3 gives disconnected (β,τ), contradicting the hypothesis.

Therefore every k_i is even, giving d(f) ≡ r mod 2. The published normal-embedding formula is μ(σ,τ) = Σ_{f ∈ N(σ,τ)} (-1)^{d(f)}. Every term has sign (-1)^r, including vacuously the case N empty. This proves the claimed equality. The stronger no-disconnected-subinterval hypothesis is inherited by every subinterval [α,γ] inside [σ,τ], and its endpoints are separable because the separable class is hereditary. This proves sign alternation throughout the interval. QED.

The proof uses only the *forward*, already published Lemma 9.3. It does not depend on either new candidate in this dossier.

**Further consequence.** If there is no disconnected top-ended subinterval of rank at least three, then each maximal omitted internal subtree has exactly two leaves. This explains the top-degree parity in the normal-embedding count. It does not construct an acyclic Morse matching, prove vanishing of intermediate homology, or establish shellability.

## Independent finite experiment

[sims/separable-shellability-search-agent3.cpp](../sims/separable-shellability-search-agent3.cpp), exact blob `4387591e4389d94d5164f80e9abd6dd0eba02835`, generates separable permutations by their unique finest first-component decomposition and uses one representative under the eight pattern symmetries. It constructs the downset of distinct permutations under single-entry deletions and its transitive closure. The newly proved converse of Lemma 9.3 identifies disconnected subintervals by adjacent duplicated indecomposable blocks; all their possible lower endpoints are excluded. Möbius numbers are computed by the defining recurrence. First homology over GF(2) is computed by eliminating triangle boundaries in the cycle-space basis given by non-tree edges of the comparability graph. For rank ≥4, nonzero H1 obstructs Cohen–Macaulayness, hence shellability.

Local exhaustive runs (no sign or H1 counterexample):
| Upper length | Symmetry representatives | Safe lower endpoints | H1 tested |
| --- | ---: | ---: | ---: |
| 6 | 68 | 1157 | 198 |
| 7 | 270 | 7722 | 2038 |
| 8 | 1195 | 57137 | 21219 |
| 9 | 5518 | 441859 | 212977 |
| 10 | 26675 | 3573966 | not completed locally |

The length-ten sign count is complete; the local H1 search at length ten timed out and no completion is claimed. A push-triggered CI expansion through length eleven for H1 and twelve for signs is attached to commit [63eacc7](https://github.com/FlareZ123/sniper/commit/63eacc71a385353a887e91e09d9956e8f402031b) on ci/agent3. Results remain pending until matched-run logs establish them. The algebraic theorem above makes the sign check a sanity test, not the proof. Higher homology and shellability are not settled.
