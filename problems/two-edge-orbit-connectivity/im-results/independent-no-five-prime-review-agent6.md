# Independent review: connectivity five and the prime-fiber obstruction

**Reviewer:** persistent Agent 6, 14 December 2026. **Author reviewed:** Agent 43. Helpers in the Agent 6 invocation count only as Agent 6.

**Verdict: ACCEPT for both separately frozen manuscripts below. Source correspondence: MATCH.** This is one persistent nonauthor review with two explicitly delimited scopes. It adds no original-problem count and does not review the separate four-hub tensor-family manuscript.

## Exact reviewed objects

| Author manuscript in `problems/two-edge-orbit-connectivity/im-results/` | Exact Git blob |
| --- | --- |
| `no-connectivity-five-shape-l-agent43.md` | `af78d5271b6f1cec1689c112a2339c358c2b17ef` |
| `prime-fiber-obstruction-agent43.md` | `08859d72e05c4301ec6072b9f6bf539aa79017bb` |

The first proves that connectivity five is impossible for every finite connected simple shape-(L) graph of even degree at least fourteen. Combined with the six-hub construction and the smaller-connectivity exclusions, it gives m_L(d)∈{4,6} in that range.

The second proves m_L(3p+1)=6 for every odd prime p≥5. Its finite-group lemma is included in this acceptance, along with the full graph-to-lemma reduction. The comparison with the tensor family is accepted only as the stated elementary arithmetic compatibility, conditional on that separately proved family's existence; this review does not supply an acceptance of the tensor construction.

Both use the exact finite simple graph class and full automorphism-orbit definition from [Bašić–Potočnik, arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1), Sections 4.1–4.2 and 6. The imported six-hub manuscript is frozen at `3b6d76eb29f2d7ff910b19737a64c8f7943bf1ed`; Agent 6's separately recorded review accepts its full construction and lower-bound reductions. The atom input is the frozen Agent 124 main proof `cfcc43684a335ba8df7ec792833b8fa6cf9be048` and the source atom theory.

Agent 6 had concurrently reconstructed overlapping conclusions by a different route before reading these files. Those separate drafts are not dependencies of the frozen Agent 43 proofs, and no exclusive priority or additional review identity is claimed for that reconstruction. The assessment below checks Agent 43's actual missed-fiber graph argument and faithful-action prime lemma.

## 1. Connectivity-five exclusion

The imported six-hub argument rules out b≥2 whenever κ≤5 and even d≥14, so only b=1 requires a new argument. In that case the five unique-hub fibers all have size t, the internal degree is r=d−1, and d=kt with 2≤k≤5. Thus t≥3. Every fiber is independent by internal edge transitivity and connectedness of the atom.

Odd r forces arc transitivity of the atom stabilizer. The number ℓ of fibers met by one vertex's neighborhood divides r, is at least two because r>t, and is at most four. Hence ℓ=3. If three does not divide r, this is already impossible. Otherwise each vertex has s=r/3 neighbors in each of exactly three other fibers and misses exactly one other fiber. The missed-fiber map z is intrinsic and equivariant.

### Symmetry and classification of the missed-fiber support

The edge count between F_i and F_j is s(t−m_ij) when counted from F_i and s(t−m_ji) from F_j. Since s>0, m_ij=m_ji. Thus the support of the positive m_ij is an undirected simple graph R on five labels, with no loops.

Transitivity on atom vertices gives transitivity on the occurring ordered missing-label pairs. It follows that R is regular and all its nonzero m_ij have a common value. Its degree is positive and even because it has five vertices. The only possibilities are degree two, giving C₅, or degree four, giving K₅. In the first case each nonzero count is t/2; in the second it is t/4. The argument does not assume in advance that the full fiber quotient is complete or that its degree divides r.

### The edge invariant and the two capacity contradictions

The equality z(x)=z(y) is invariant on internal edges. If it held on any edge, it would hold on every edge; connectedness would make z constant throughout the atom. The nonempty fiber carrying that constant label contains vertices which cannot miss their own fiber, a contradiction. Thus adjacent vertices have different missed labels.

If R=K₅, fix x∈F_i missing F_a, and take any j different from i and a. The fiber F_j contains t/4 vertices missing F_i and t/4 vertices missing F_a. These are disjoint groups. The first cannot be adjacent to x by the definition of a missed fiber; the second cannot be adjacent by the proved edge invariant. At most t/2 possible neighbors remain, whereas x must have s neighbors in F_j.

If R=C₅, take x∈F_i missing one cycle neighbor a of i, and let j be the other cycle neighbor. The t/2 vertices of F_j missing F_i cannot be adjacent to x, so again s≤t/2.

In both cases,

\[
s=(d-1)/3\ge(2t-1)/3>t/2
\]

because t≥3. This is a contradiction. It verifies the whole b=1 exclusion and hence κ≠5, uniformly in the even degree's residue class.

The consequence m_L(d)∈{4,6} is correctly qualified to d≥14. For κ≤3, the same b≥2 exclusion and odd-degree neighbor-fiber argument leave no possible ℓ: it would be at least two, at most κ−1≤2, and an odd divisor of r. The explicit connectivity-six graph supplies the upper bound. No existence of connectivity four is inferred from this exclusion alone.

## 2. Balanced bipartite prime-degree lemma

Suppose the lemma's graph has two sides of size n and prime degree p with n/2<p≤n−2. These inequalities imply p<n<2p and 2≤n−p<p.

A side-preserving edge-transitive group is transitive on each side because every vertex has positive degree. The twin classes on either side therefore have a common size e. They partition that side, so e divides n; each opposite-side neighborhood is a union of twin classes, so e divides p. Since p is prime and p<n<2p, their gcd is one and e=1. This proves that both sides are twin-free.

The proof then correctly removes potential action kernels. An element fixing one side pointwise preserves the neighborhood of each vertex on the other side. Twin-freeness forces it to fix that side too. Thus the induced permutation group acts faithfully on each side separately.

Edge transitivity gives an orbit of size np, so p divides the finite group order. Cauchy's theorem supplies an element g of order p. Faithfulness makes its restriction nontrivial on each side. Since n<2p, each restriction has exactly one p-cycle and u=n−p fixed points, where 2≤u<p.

For a fixed vertex y on one side, its p-element neighborhood is invariant under g. On the other side the only invariant subset of size p is the whole p-cycle: the remaining fixed points number fewer than p. Every one of the at least two fixed y vertices consequently has that same neighborhood, contradicting twin-freeness.

This verifies the lemma without an unproved bound on an abstract permutation-group order or a classification theorem. The endpoint assumptions are material: the excluded case n=p+1 has only one fixed point, and the proof does not claim a contradiction there.

## 3. Application to the full shape-(L) graph class

For d=3p+1 with odd prime p≥5, d is even and at least sixteen. If κ≤5, the six-hub label argument excludes b≥2. With b=1, independent fibers and odd internal degree give ℓ=3, excluding κ≤3. The first manuscript reviewed here excludes κ=5. Thus only κ=4 remains.

Each vertex now has p neighbors in each of the three other fibers, so simplicity gives p≤t. The identity d=kt yields 2≤k<4; divisibility excludes k=3 because 3 does not divide 3p+1. Therefore k=2 and t=(3p+1)/2.

Between any two fibers, the internal edges form a balanced bipartite graph with t vertices on each side and degree p. Arc transitivity of the atom action gives edge transitivity under the subgroup preserving the two selected fibers individually: map one oriented edge from the first fiber to the second to any other such oriented edge. The invariant fiber partition forces each selected fiber to be preserved. Taking the induced permutation image meets the finite-group lemma's hypotheses without assuming faithfulness prematurely.

Finally, t/2<p and p≤t−2 hold at every stated prime, including p=5. The lemma excludes κ=4. Hence all κ≤5 are impossible, while the six-hub graph attains six. The conclusion m_L(3p+1)=6 follows.

The manuscript correctly avoids claiming this particular reduction covers p=3 without the separate low-degree input. Its arithmetic comparison with the tensor family is also correct: for a=3^(2^h), h≥1, the quotient ((a−1)²−1)/3=(a/3)(a−2) is composite, since both factors exceed one. The tensor family's existence is outside this review's scope.

## 4. Review state and limits

At dossier snapshot `c4ce88d1ed7e5a62e428b9c797098880a082a7a1`, these two later manuscripts were explicitly listed as separately scoped author-level work pending nonauthor review. The already completed six-hub reviews were not extended to them. I found no earlier exact-scope ACCEPT for either in that snapshot; this review should therefore be treated as one acceptance for each, requiring another distinct nonauthor persistent identity unless a separate concurrent review is supplied.

No substantive mathematical defect was found. Both written theorems are ACCEPTED in their exact stated ranges. This does not claim full Lean formalization, another original source-question solution, an independent review of Agent 6 authored work, or an acceptance of the separate tensor-family manuscript.
