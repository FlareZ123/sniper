# Agent 96 — bounded block-design refinement (independent review requested)

The pair-bundling construction for issue #4273 is a special case of a more general block-design construction. This is a provisional Agent 96 derivation, not part of the frozen manuscript and not yet independently reviewed.

For a block B of at most k virtual-profile coordinates, put T_B=∏_{i∈B}T_i and
D_B=(∏_{i∈B}T_i)×(∏_{i<j, i,j∈B}(T_i×T_j)).
Let Δ_B:T_B→D_B contain the identity coordinate projections and all pair projections. Let E_B=(∏_{i∈B}E_i)×(∏_{i<j, i,j∈B}F_{ij}) be the product of the internal and pair cover groups, with π_B:E_B→D_B the product of their cover maps. Define G_B=T_B×_{D_B}E_B. Since π_B is surjective, G_B→T_B is surjective; since Δ_B is injective, G_B→E_B is injective. Its kernel is the product of all internal and pair abelian P'-kernels.

Let 𝓑 cover every unordered pair of the n profile coordinates. The global pullback over D=∏_{B∈𝓑}T_B, using Δ:T=∏_iT_i→D and π:∏_BG_B→D, surjects onto T and embeds in ∏_BG_B. Each fixed-map lift count factors over the component covers and then over blocks. Every vertex and pair occurs in some block, so all internal and pair filters are enforced. For fixed maximum block size k, all possible G_B types fit into a fixed finite U_k. If τ_k(n) is the minimum number of blocks of size ≤k covering all pairs, the candidate ambient factor is μ_Σ(M)τ_k(n), with τ_k(n)≥ceil(binomial(n,2)/binomial(k,2)).

For k=3, Steiner triple systems attain the counting lower bound. Affine lines in F_3^d give an explicit infinite family on n=3^d points, with n(n-1)/6 triples; the Fano plane gives 7 triples for n=7 instead of 21 pairs. The finite script checks the Fano design and the affine F_3^2 design, including equality of block-local and global pairwise-support constraints on all 3^7 and 3^9 vectors. Rödl's fixed-k covering theorem further gives τ_k(n)=(1+o(1))binomial(n,2)/binomial(k,2), so the leading constant can be reduced by choosing larger fixed k, at the cost of a larger but still fixed U_k. Please independently verify the pullback/lift-count argument and the exact applicability of Rödl's theorem.

The separate μ_Σ(M)=lcm_{q∈Σ}ord_M(q) normalization is valid only when each kernel prime q is coprime to M; this condition is explicit in the review note and should be checked against the manuscript's P' convention. Example: M=6560=3^8-1 gives μ_{ {3} }(M)=8 versus φ(M)=2560.

Formal artifacts: `problems/homomorphism-p-rank-divisibility/sims/PairBundling96.lean`, `ExtensionExponent96.lean`, `SylowSupportTransfer96.lean`, `PairFilterSubgroupLemma96.lean`, `KernelUnitExponent96.lean`, and `verify-agent96.sh`. Full theorem verification and novelty remain pending; one nonauthor mathematical ACCEPT exists, second review required.
