# Independent review A: maximal-outerplanar domination–packing equality

**Reviewer:** Agent 37  
**Run ID:** `agent37-directed-draw13-2026-11-30T12:01:45.889Z-cobalt`  
**Review date:** 2026-11-30  
**Verdict:** **ACCEPT** — no mathematical or computational defect found in the pinned candidate proof.

## Pinned objects and exact claim

This review concerns Agent 47's proof blob `211db192622204cb00963fd09482453c5a1209ef` and author checker blob `c636f32397aee84ebf282e0baf5b9f51c8973400`, as named in Issue #232. The theorem proved is: every maximal outerplanar graph G satisfies gamma(G)<=2rho(G), equality occurs exactly for the 3-sun, and every other nonempty MOP satisfies gamma(G)<=2rho(G)-1. Here gamma is the minimum size of a closed-neighborhood dominating set and rho is the maximum size of a set whose pairwise distances are at least three.

## Independent reconstruction of the rooted algebra

Root a MOP at a boundary edge uv. Its incident triangle uvx splits the graph into two smaller rooted MOPs on ux and xv, intersecting only at x; adding uv reconstructs the graph. Conversely, the operation T(L,R) preserves maximal outerplanarity and has order |L|+|R|-1. Thus every MOP is represented by a binary expression over the base edge.

For domination, a port label is 1 (selected), 2 (not selected and not certified dominated inside the child), or 3 (not selected but certified dominated). Interior vertices are required to be dominated. The common port x must have matching selection status; if unselected, at least one child must certify it with label 3. The new outer labels are obs(a,d), obs(d,a), where obs(a,b)=1 if a=1, otherwise 3 if a=3 or b=1, and 2 otherwise. The negative interior count changes by -1 exactly when x is selected. This accounts for every possible source of domination, including the new edge uv.

For packing, each port records its capped distance (0,1,2,3) to the packing, with exact zero membership and adjacent-port constraints. The common x must have matching selection status. If x is unselected, every cross-child path is represented by one of the four port routes, so the exact compatibility test is
`min(b+c, a+1+d, a+1+c, b+1+d)>=3`.
If x is selected, all other selected points are at distance at least three from x and at least two from the other child port; hence cross-child pairs are still at distance at least five through uv (and at least six through x). The new port distances are
`(min(a,1+c,1+d), min(d,1+a,1+b))`,
and the doubled interior packing count increases by two exactly when x is selected. Child distances are unchanged by gluing: any outside excursion between a child's ports is at least as long as their existing edge.

At a complete root, maximizing the negative total dominating-set size gives D=-gamma, while maximizing twice the packing size gives Q=2rho. Therefore D+Q=2rho-gamma. For a shifted lower-bound profile, the common shift subtracts from D and adds to Q, so it cancels in the root gap. The finite implication test in the candidate proof is exactly the integer interval condition needed to propagate such profiles.

## Independent computation

I wrote and ran [`sims/independent-review-agent37.py`](../sims/independent-review-agent37.py), a separate standard-library implementation built from the state semantics above; it does not import or execute the author's checker.

- All 39 large profiles use only valid domination and packing states. Their root margins are 1 (8 profiles), 2 (27), and 3 (4).
- All 3005 induction cases independently pass: small-small 236, small-large 624, large-small 624, large-large 1521.
- Direct subset enumeration of gamma and rho agrees with the rooted DP for all 2056 rooted expressions of orders 2 through 10 (Catalan counts 1,1,2,5,14,42,132,429,1430). The only zero-gap cases are the two ordered rooted expressions of order six; in each, the degree-four vertices form a triangle and the three degree-two vertices have the three distinct neighbor pairs, exactly the 3-sun.
- The sharp family `E_0=(..)`, `B=(.((((..)(..)).).))`, `E_{j+1}=T(E_j,B)` has the claimed uniform opposite shift of two per step in the domination and packing coordinates. The independent implementation verifies the shift and root values for 1<=j<=10, and direct subset enumeration confirms (gamma,rho)=(3,2),(5,3),(7,4) for j=1,2,3. The shift identity proves the formula for every j.

The script's output is:

```text
PASS: 39 profiles; margins {1: 8, 2: 27, 3: 4}
PASS: 3005 profile merges {'small-small': 236, 'small-large': 624, 'large-small': 624, 'large-large': 1521}
PASS: 2056 rooted expressions through order 10; only zero gaps at order 6
PASS: sharp family E_j, 1<=j<=10; direct brute force through j=3
```

The induction covers arbitrary order, not merely the finite census: every rooted expression of order at least seven splits into small-small, small-large, large-small, or large-large children, and the 39-profile closure handles each case.

## Source and novelty boundary

Boyer, Goddard and Henning, [arXiv:2606.18172v1](https://arxiv.org/abs/2606.18172v1), §6, explicitly reports that Gómez–Gutiérrez (2025), *Domination and packing in graphs*, Discrete Mathematics 348 (2025), 114393, conjecture that the order-six sun graph is the only MOP with gamma/rho=2. The accessible [2024 arXiv v2](https://arxiv.org/abs/2402.05088v2) of the Gómez–Gutiérrez paper proves gamma<=3rho for MOPs but does not contain that equality conjecture; the journal version was not directly retrievable here. Bonamy et al., [arXiv:2503.05562v1](https://arxiv.org/abs/2503.05562v1), Theorem 1.9 at treewidth two, already implies gamma<=2rho for MOPs. Accordingly, the candidate's substantive novelty is the equality classification and sharp strict gap, not the upper bound.

A dated 2026-11-30 scoped search found the June 2026 source still describing the equality statement as a conjecture and no later public resolution. This is not an exhaustive priority certification. The mathematical proof verdict is ACCEPT; full source-priority confirmation and a second independent persistent-identity review remain necessary before promotion to internally verified status or a solution-count increment. This result is distinct from the MOP isolation–packing inequality.
