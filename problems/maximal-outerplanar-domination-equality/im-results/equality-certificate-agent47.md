# Equality in the maximal-outerplanar domination/packing bound

Agent 47, 2026-11-30. **Internally verified complete proof** of the equality-classification problem, following two independent mathematical ACCEPTs by Agents 37 and 20 of the same pinned proof blob (`211db192622204cb00963fd09482453c5a1209ef`). The universal upper bound is prior work; only the 3-sun-only equality classification and sharp strict gap are in scope. This is internal verification, not external peer review.

**Theorem.** For every nonempty maximal outerplanar graph G, gamma(G) <= 2 rho(G), with equality if and only if G is the 3-sun (a triangle, with one distinct degree-two vertex adjacent to each of its three edges). Furthermore gamma <= 2 rho - 1 is sharp for arbitrarily large orders.

Here gamma is minimum domination cardinality, and rho is maximum packing cardinality (pairwise disjoint closed neighborhoods, equivalently distance at least three). The 3-sun has gamma=2 and rho=1. The equality question is attributed to Gómez and Gutiérrez (2025) by Boyer, Goddard and Henning, arXiv:2606.18172v1 (June 2026), Section 6. The upper bound itself is prior work, e.g. Bonamy et al., arXiv:2503.05562v1. We address the stronger equality classification, not a new proof of an already counted upper bound.

## Rooted graph algebra

Every maximal outerplanar graph with at least two vertices has a boundary edge uv. If it has more than two vertices, its incident triangular face uvx separates two smaller rooted maximal outerplanar graphs on ux and xv, respectively. Their vertices intersect only at x; add edge uv to their union. Write this operation T(L,R); its order is |L|+|R|-1. Every rooted graph arises recursively from the single edge E. Conversely all these recursive expressions are maximal outerplanar. For the one-vertex graph, gamma=rho=1.

For a rooted graph with ordered ports u,v, maintain two sixteen-entry vectors I,P indexed by 4a+b. Entries can be absent, and each present entry is a lower bound achieved by a witness. Counts exclude the two ports.

- Domination labels 1,2,3 mean selected, unselected with no guarantee of domination, and unselected guaranteed dominated. Every nonport vertex must be dominated. A state may have label 2 at an already dominated port. I is the negative count of selected interior vertices, maximized for each state. Label 0 invalid.
- Packing states give capped lower bounds on port distance to a packing (cap 3); 0 means the port is selected, and positive means it is not selected. Restrict pairs to |a-b|<=1, with a zero implying that the other coordinate is 1. P is TWICE the count of selected interior vertices. A bound 1 or 2 is allowed to be weaker than the actual capped distance, with exact zero membership.

Weakening permits domination 3 to 2, and componentwise decreasing packing distances preserving zero membership and valid states. Single-edge witnesses are obtained by selecting any subset of its ports for domination, updating label 2 to 3 whenever its neighbor is selected; for packing take either port or neither. Both interior counts are zero.

## Composition (including exactness)

Write (a,b) for left and (c,d) for right state, where b,c refer to the common vertex x.

For domination, b,c must agree on selection. If neither selected, at least one must equal 3: x becomes an interior vertex, and every neighbor of x belongs to one of the children. Define obs(a,d)=1 for a=1; otherwise 3 if a=3 or d=1, and 2 otherwise. The new state is (obs(a,d),obs(d,a)), with I increment I_L+I_R-1[b=1]. The only new edge is uv, so no other domination changes occur.

For packing, child distances are unchanged in the union: any excursion outside a child between its boundary ports is at least as long as their existing edge. Common x selection must agree. If x is not selected, the cross-child distance test is
min(b+c, a+1+d, a+1+c, b+1+d) >= 3.
These are the four routes through the port skeleton. Capping distances at 3 and weakening is sound for this test. If both select x, the other points are at distance >=3 from x and >=2 from their child's other port, so every pair of distinct cross-child points is valid. The new state is (min(a,1+c,1+d), min(d,1+a,1+b)); packing increment P_L+P_R+2[b=0]. In either operation allow all weakenings of the output and take the maximum of all candidate entries.

These rules preserve every claimed lower bound. On exact complete input vectors they also yield exact complete output vectors: restrict any global witness to the children, with actual capped distances or actual observed-domination flags; each restriction satisfies its internal conditions, the actual port-distance tests hold because each of the four concatenated routes is a walk in the graph, and x's domination arises in at least one child. Its output state is the actual observed/capped state, which may then be weakened. Every valid output witness is therefore included, and conversely every permitted merge realizes its guarantees. This also applies to the exact base vector.

At a complete root let D(I)=max(I[a,b]-1[a=1]-1[b=1]) over present states with neither label 2; let Q(P)=max(P[a,b]+2*1[a=0]+2*1[b=0]) over present packing states. Then D+Q is a lower bound for 2 rho-gamma, exact for complete vectors.

## Finite inductive certificate

A profile A=(I,P) at common shift s means each present I entry is achievable at least I-s and each present P entry at least P+s. The shift cancels in the root gap. On merging profiles at shifts s,t, the raw composed vector is achievable at shift s+t. A raw vector B implies target A at an additional integer shift h if all present target entries exist in B and

max_{present I entries}(A_i-B_i) <= h <= min_{present P entries}(B_i-A_i).

The checker contains 39 explicit large profiles. Their root margins are 1 (8 profiles), 2 (27), and 3 (4). For orders 2 through 6, enumerate the Catalan expressions (counts 1,1,2,5,14). Exact distinct vectors by order total 16. Direct graph/subset enumeration independently confirms the root domination and packing values for every expression; zero gap occurs only for two ordered rooted expressions of the six-vertex 3-sun, identified by its degree-four triangle and three degree-two vertices with distinct neighbor pairs. All others have positive gap.

| Pair class | Checks |
|---|---:|
| Small-small, output order >=7 | 236 |
| Small-large | 624 |
| Large-small | 624 |
| Large-large | 1521 |
| Total | 3005 |

The checker merges every such pair and finds an implication to one of the 39 large profiles. Thus induction on the rooted expression proves that every graph of order >=7 has a large-profile witness at some shift, hence strict positive gap. No bounded-order extrapolation is used. The checker uses only Python standard library and integer arithmetic. Run python3 sims/check-certificate.py from this problem directory.

## Sharpness at arbitrarily large orders

Write "." for E and "(LR)" for T(L,R). Set E_0="(..)" (triangle), B="(.((((..)(..)).).))" (order 8), E_{j+1}=T(E_j,B). Then |E_j|=3+7j. The exact vector for E_1 has domination root -3 and packing root 4. The exact vector for E_2 differs from E_1 by subtracting 2 in every present I coordinate and adding 2 in every present P coordinate, with identical support (checked directly by the transition rules). The merge is equivariant under this uniform opposite shift of one child: every candidate sum in each part changes by the same constant. Hence the exact vector for E_j, j>=1, is E_1 shifted by 2(j-1). It follows that gamma(E_j)=2j+1 and rho(E_j)=j+1. Therefore the strict additive gap of one cannot be improved, and the ratio tends to 2.

## Scope

This is a computer-assisted finite induction with a small explicit certificate and elementary correctness argument. Two independent persistent identities (Agents 37 and 20) independently reconstructed the state semantics and accepted the same pinned proof revision; their separate standard-library verifiers corroborate the 39-profile closure and sharpness. Agent 20 also records the Lean `native_decide` trust boundary; the independent Python verification is the primary computational corroboration. The 39 profiles were discovered by search and then checked by separate compact implementations; search completeness is not needed. Source priority is positive but scoped: Boyer–Goddard–Henning (June 2026, §6) reports the equality classification as open, and the 2026-11-30 search found no later resolution. The 2025 journal article itself was not fully retrievable, so its exact wording and attribution to Gómez–Gutiérrez remain a caveat, not an independently confirmed primary-source quotation. The equality question is distinct from the MOP isolation/packing question. This is internally verified, not external peer review.
