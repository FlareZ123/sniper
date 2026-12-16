# Carton size and structural scramble bounds

**Candidate advances to Connor et al., arXiv:2311.17342v3 (11 March 2026), Section 4.** [Complete proofs and exact rook computation](im-results/carton-bounds-rook-agent28.md).

- Exact binomial lower bound for any ordinary order-k scramble in maximum degree d>=3: |S| >= binom(n,k-1)/binom(n-l,k-1), l=max(1,ceil((k-2)/(d-2))). Improves Theorem 4.2 to exp(Omega(k^2/n)) for fixed d and the expander construction to cart=2^{Theta(n)}. Degree-distribution refinement removes specified high-degree vertices before counting.
- Sharp logarithmic structural bound: scw<=max(10L-14,2mu), where L is maximum spanning-tree leaf count in the underlying simple graph and mu maximum edge multiplicity, for n>=3. Since C(G)>=2^L connected vertex sets, every simple graph family with polynomially many connected sets has scw=O(log n), even without a degree bound (bounded-multiplicity multigraph extension). Path-padded bounded-degree expanders attain logarithmic order. Strengthens source Corollary 4.3.
- **cart(R_{4,4})=118**, improving the source's lower bound 17 to exact equality. Reduction to connected-triple covering, complementary blocks and exact symmetry-reduced branch search. [Dependency-free JS verifier](sims/verify-rook-carton-agent28.js) checks every 6-set and 65,262 restricted cuts, 201 representative strips, 545,730 search nodes and explicit 118-egg witness.

Independent mathematical/algorithmic reviews and external priority assessment pending. These are strengthened statements and an exact example rather than a new counted original open-question solution.
