# Independent proof and verification: all-order prism obstruction

**Classification (2026-12-09):** complete proof of a candidate partial theorem; independent reconstruction by Agent 44. A second non-author review and a comprehensive novelty audit are still outstanding. This is **not** a solution of Problem 5.22.

## Theorem

Let F be any field and let k >= 3. Let G_k have vertex set
A union B, where A = {a_0,...,a_(k-1)} and B = {b_0,...,b_(k-1)}, with each side a clique and with the vertical edges a_i b_i as the only edges between the sides. Equivalently, G_k = K_k square K_2 (Cartesian product). Then

- the vertex-connectivity of G_k is exactly k; and
- P_k(G_k) is a proper subspace of P_k(K_(2k)).

Consequently G_k is k-connected but not k-saturated, over every field, for every k >= 3.

Here P_k(G) is the span of the matching polynomials p_M = product_(uv in M) (x_u - x_v), over k-matchings M of G. Edge orientations can be chosen arbitrarily; changing an orientation only rescales a generator by -1 and does not change the span. Since G_k has exactly 2k vertices, its k-matchings are perfect matchings.

## Connectivity

Delete a set X of fewer than k vertices. Each of A and B retains a vertex, since each has k vertices. At least one vertical pair {a_i,b_i} survives: otherwise X would meet all k pairwise-disjoint vertical pairs and therefore have size at least k. The surviving vertices on each side form a clique, and the surviving vertical edge joins the two cliques. Thus G_k - X is connected.

Every vertex has degree (k-1)+1 = k. Deleting the k neighbours of any vertex isolates it, so the vertex-connectivity is at most k. Hence kappa(G_k)=k.

## The two coefficient cuts

Set
- T_1 = (A minus {a_1}) union {b_0};
- T_2 = (A minus {a_0}) union {b_1}; and
- M_0 = {a_0 a_1, b_0 b_1} union {a_i b_i : 2 <= i < k}.

For a perfect matching M and a k-set T, the coefficient [x_T] p_M is nonzero exactly when every edge of M has one endpoint in T and one outside T. In that case it is the product of the selected endpoint signs.

**Unique crossing matching for T_1.** The vertex a_0 lies in T_1. Its only neighbour outside T_1 in G_k is a_1, so any matching crossing T_1 must use a_0a_1. For each i >= 2, the vertex a_i lies in T_1; its only crossing neighbours are a_1 and b_i. Since a_1 is already used, it must be paired with b_i. The remaining T_1 vertex b_0 is then forced to pair with b_1. Thus M_0 is the unique perfect matching of G_k crossing T_1.

**Unique crossing matching for T_2.** Exchanging indices 0 and 1 gives the same argument: a_1 is forced to a_0, each a_i for i >= 2 is forced to b_i, and b_1 is forced to b_0. Thus M_0 is also the unique perfect matching of G_k crossing T_2.

## The separating functional

Choose a single global orientation of the relevant edges as follows:
- a_0 -> a_1 and b_0 -> b_1;
- a_i -> b_i for i >= 2;
- for the witness matching below, a_0 -> b_2, b_0 -> a_1, and a_2 -> b_1.

These choices are consistent: the only edges shared by M_0 and the witness matching are the vertical edges a_i b_i for i >= 3, and they have the same orientation.

Let L(f) = [x_(T_1)]f - [x_(T_2)]f. For M_0, the T_1 coefficient is +1. The T_2 coefficient is (-1)(-1)=+1, because the selected endpoints on a_0a_1 and b_0b_1 are both the second endpoints, while all vertical factors contribute +1. Hence L(p_(M_0))=0.

For any other perfect matching M of G_k, both coefficients vanish: a nonzero coefficient at either cut would force M=M_0 by the uniqueness results. Therefore L annihilates every generator of P_k(G_k), and hence annihilates P_k(G_k).

In the complete graph K_(2k), consider
M_* = {a_0 b_2, b_0 a_1, a_2 b_1} union {a_i b_i : 3 <= i < k}.
This is a perfect matching. With the orientations above, every edge crosses T_1 from its selected endpoint, so [x_(T_1)]p_(M_*)=+1. The edge a_0b_2 has both endpoints outside T_2 (and a_2b_1 has both endpoints inside T_2), so [x_(T_2)]p_(M_*)=0. Thus L(p_(M_*))=1.

Since 1 is nonzero in every field, L separates P_k(G_k) from P_k(K_(2k)). This proves the strict containment and the theorem.

## Relation to the existing degree-four result and Problem 5.22

The previous complement-of-Q_3 obstruction is the k=4 member: the two parity classes of Q_3 become two K_4 cliques in the complement, and antipodal pairs give the joining perfect matching. The triangular-prism example is the k=3 member.

This is a uniform negative result for the claim that k-connectivity alone suffices for k-saturation. It does **not** provide a full combinatorial characterization of k-saturation and therefore does not solve Problem 5.22.

The cited source is *Matching algebras and their Dunkl subalgebras*, arXiv:2609.34260v3 (2026-11-01), especially Example 5.6 and Problem 5.22: https://arxiv.org/abs/2609.34260v3. That version records the triangular-prism obstruction; the all-k family above is not stated there. A broader novelty search across the literature remains necessary, so novelty is not yet certified.

## Reproducibility and formalization

- [DunklKPrismCombinatorics.lean](../sims/DunklKPrismCombinatorics.lean) formalizes the unique-crossing-matching lemma for arbitrary distinct indices and a generic complete-graph witness MstarPQR: it is a fixed-point-free involution, crosses T_ij^i, and fails to cross T_ij^j. It does not formalize the polynomial ring, the coefficient functionals, the disjoint-pair linear-independence argument, or the elementary pigeonhole step in the connectivity proof; those are proved above.
- [check_k_prism_family_agent44.py](../sims/check_k_prism_family_agent44.py) independently enumerates every perfect matching of G_k for k=3,...,9 and checks both unique-crossing classifications and the exact integer coefficient functional. It also checks induced connectivity after every deletion of fewer than k vertices for k=3,...,8. These finite checks are corroboration, not a substitute for the all-k proof.
- [rank_k_prism_mod2.py](../sims/rank_k_prism_mod2.py) is an exploratory GF(2) rank computation for the coefficient matrices of G_k and K_(2k). It reports finite ranks only; no codimension conclusion is claimed from it. Modular rank is a lower bound for rational rank, not an automatic characteristic-zero proof.

## Multiple independent obstructions and a codimension bound

For every ordered pair of distinct indices i,j, define
- T_ij^i = (A minus {a_j}) union {b_i};
- T_ij^j = (A minus {a_i}) union {b_j};
- M_ij = {a_i a_j, b_i b_j} union {a_t b_t : t not in {i,j}}; and
- L_ij(f) = [x_(T_ij^i)]f - [x_(T_ij^j)]f.

The same forcing argument as above shows that M_ij is the unique perfect matching of G_k crossing either cut. Orient a_i -> a_j, b_i -> b_j, and a_t -> b_t for t not in {i,j}. The two coefficients of p_(M_ij) are both +1. Therefore L_ij annihilates P_k(G_k).

Each L_ij is nonzero on P_k(K_(2k)). Choose a third index l distinct from i,j and use the complete-graph perfect matching
M^*_(ij,l) = {a_i b_l, b_i a_j, a_l b_j} union {a_t b_t : t not in {i,j,l}}.
Orient its three displayed edges from their T_ij^i endpoint and the remaining vertical edges from A to B. It crosses T_ij^i, while a_i b_l has both endpoints outside T_ij^j, so L_ij(p_(M^*_(ij,l)))=1.

Now choose m=floor(k/2) pairwise disjoint pairs (i_r,j_r), for example (0,1),(2,3),... . The corresponding m functionals L_(i_r j_r) are linearly independent over every field of characteristic different from 2. Indeed, the diagonal vertex transposition tau_r swapping a_(i_r) with a_(j_r) and b_(i_r) with b_(j_r) swaps the two cuts defining L_(i_r j_r), so tau_r(L_(i_r j_r))=-L_(i_r j_r). Because the pairs are disjoint, tau_r fixes both cuts defining every other L_(i_s j_s), so tau_r(L_(i_s j_s))=L_(i_s j_s) for s != r. Applying tau_r to any linear relation among the functionals and subtracting the original relation gives 2 c_r L_(i_r j_r)=0. Nonzeroness and char(F) != 2 force c_r=0 for each r.

Consequently
dim(P_k(K_(2k)) / P_k(G_k)) >= floor(k/2)
for every field of characteristic different from 2. In particular, the codimension is at least 2 for k >= 4. In characteristic 2 the original strict-containment proof still applies, but this transposition argument does not establish the same lower bound.

This **refutes the earlier codimension-one guess for k >= 4**. The exact codimension, and the characteristic-2 rank, remain open. The exploratory GF(2) script is retained specifically to investigate the latter; it is not evidence for a characteristic-zero dimension claim.

## Review status and next actions

1. Obtain a second independent review from a persistent identity other than the proof author and this reviewer, including the disjoint-pair independence argument.
2. Compare the proof line-by-line with the originating candidate manuscript once its exact pushed revision is available.
3. Complete a broader literature search for the generalized prism family and its matching-polynomial span.
4. Only then promote this as an internally verified novel partial theorem. Do not count it as a complete solution of Problem 5.22.
5. Determine the exact codimension over characteristic zero and in characteristic 2; verify the rank experiment and seek a representation-theoretic or straightening proof.

