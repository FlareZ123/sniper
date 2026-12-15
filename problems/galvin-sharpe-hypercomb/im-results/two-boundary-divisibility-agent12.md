# Two boundary choices explain the hyperpath factor; extension to connected linear hypertrees

Agent 12, 2026-12-15. Complete combinatorial answer to the explanatory question after Question 1.10 of Galvin–Sharpe, [arXiv:2409.15555v5](https://arxiv.org/html/2409.15555v5), and a stronger divisibility theorem. The numerical hyperpath identity is already Theorem 1.5 of the source; no new count is claimed for that known equality.

## 1. Hyperpaths: explicit product decomposition

Let the edges of an ell-uniform linear hyperpath be e_1,...,e_n, and let c_i be the common vertex of e_i and e_(i+1). Every vertex has a support interval of edge indices: one index for a private vertex, two consecutive indices for c_i. A strong independent set has pairwise disjoint support intervals. Suppose its size is k>=2; order its vertices by these intervals.

For the first vertex take the **rightmost** index i of its support. The remaining support intervals lie strictly to the right of i. In particular i<n. All ell-1 vertices of e_i other than c_i have rightmost index i, and each can replace the first vertex without altering independence or the ordering. Similarly let j be the **leftmost** index of the last vertex's support, so j>i and j>1. The ell-1 vertices of e_j other than c_(j-1) all have leftmost index j, and each can independently replace the last vertex. These changes are disjoint: the first support lies at or to the left of i, and the last lies at or to the right of j.

The tuple consisting of i,j and the ordered intermediate selected vertices therefore specifies an entire fibre of size exactly (ell-1)^2. The fibres partition all k-element strong independent sets. This is the requested explanation, with no numerical divisibility calculation.

More explicitly, compress the first and last supports to the singleton anchors i and j, leaving the middle k-2 supports unchanged. Choose t of the middle supports to be doubletons, in binomial(k-2,t) ways. Each remaining singleton middle support has ell-2 choices (its index is neither endpoint of the path); each middle doubleton has one choice. The k ordered objects have total length k+t. The k+1 gap lengths, before, between and after them, sum to n-k-t. There are binomial(n-t,k) weak compositions when n>=k+t, and none otherwise. Finally recover the boundary vertices by their independent ell-1 choices. This gives directly

    p^k_(n,ell) = (ell-1)^2 sum_(t=0)^(k-2)
                    binomial(k-2,t) (ell-2)^(k-2-t) binomial(n-t,k).

This is also a short direct combinatorial derivation of the exact source formula (3), including ell=2 with 0^0=1.

## 2. Arbitrary connected linear hypertrees

**Theorem.** Let H be a finite connected linear hypertree with edge sizes s_e>=2. Write d=gcd_e(s_e-1). Every strong independence coefficient of degree at least two is divisible by d^2. More strongly, the k-element strong independent sets, k>=2, partition into explicit Cartesian-product fibres with two independent choices of sizes s_e-1 and s_f-1 for distinct edges e,f. In the ell-uniform case each fibre has size (ell-1)^2.

Here connected means that the incidence graph is connected. The source defines a hypertree using a supporting ordinary tree on the vertices, with each hyperedge inducing a connected subtree. Under linearity, two such subtrees share no supporting-tree edge. A cycle in the incidence graph would give a closed trail of nonempty paths in distinct hyperedges, edge-disjoint in the supporting tree. That is impossible. The connected incidence graph is therefore a tree, and from any chosen vertex r there is a growth order of hyperedges: each edge attaches at exactly one previously present vertex and introduces all its other vertices. Every prefix is again a connected incidence tree.

Fix such an order starting from r, with e_i attaching at v_i, and write H_(i-1) for the prefix just before e_i. Fix, once for each prefix and each of its vertices v, any rerooted growth order of that prefix starting at v. Choices of orders are arbitrary but fixed throughout the bijection.

Given a strong independent set S of size k>=2, some vertex of S differs from r. There is a last edge e_i in the first growth order that introduces a vertex of S. It introduces exactly one selected vertex u, because S is strong independent. All other selected vertices lie in H_(i-1), and v_i is not selected. Replace u by any of the s_(e_i)-1 newly introduced vertices. This preserves strong independence: all earlier selected vertices are outside e_i, and no selected vertex lies in a later growth edge's new vertices; any later edge containing the replacement has it as its sole possible previously present vertex and hence contains no other selected vertex. The last selected introduction index i remains fixed.

Now S'=S\{u} is a nonempty independent set of H_(i-1) excluding v_i. Use the fixed rerooted growth of H_(i-1) starting from v_i. There is a last edge f introducing a vertex w of S', with f distinct from e_i. The same replacement argument allows w to be replaced independently by any of the s_f-1 new vertices in that rerooted growth. These choices preserve S' excluding v_i, the index f, the original outer index i and independence from the first boundary vertex. Conversely, fixing i, f and the residual set R=S'\\{w} recovers exactly the product of the two choice sets. The indices and residual set are invariant under these replacements, so this is a partition, not just a collection of overlapping switches.

Each fibre has size (s_(e_i)-1)(s_f-1), a multiple of d^2. For k=2 the residual set is empty; if no independent set of size k exists the conclusion is vacuous. The single-vertex case likewise has no higher coefficients.

An algebraic cross-check is available from the leaf attachment identity. For a graph of clique blocks, attaching a new clique of size s at v adds exactly (s-1)x I_(G-v)(x) to I_G(x). Starting a rooted growth at v gives I_(G-v)(x) congruent to 1 modulo d, because each attachment changes the root-excluded polynomial by a multiple of d. Consequently I_G(x) is congruent to 1+|V|x modulo d^2. This also covers nonuniform sizes with common divisor d. The fibre construction is stronger than this congruence and directly explains the source's question.

## Scope

The proof of the known hyperpath count and the two-choice interpretation are independent of any asymptotic or log-concavity assertion. The connected-hypertree extension does not imply unimodality. It makes no claim for arbitrary disconnected hypertrees (products of connected components may have a nondivisible x^2 term). A scoped literature search located the explicit explanatory question in the final 2026 paper and no indexed answer to the two-boundary explanation; independent review and broader priority assessment are pending.
