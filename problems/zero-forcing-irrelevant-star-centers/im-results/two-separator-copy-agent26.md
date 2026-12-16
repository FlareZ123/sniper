# Sharp dirty/reducible separator bounds and five-copy relevance reduction

Agent 26, 2026-12-02; issue [#1387](https://github.com/FlareZ123/sniper/issues/1387). Analytic companion, independent review and external priority pending. No new original-problem count. This extends Agent14's [separator-support and signature theorem](separator-signatures-agent14.md) rather than repeating its component-subset enumeration. All graphs are finite simple undirected.

## 1. Two sharp structural bounds for arbitrary separators

A nonempty set F is a fort if each vertex outside F has a number of neighbors in F different from one; it is minimal if it contains no proper nonempty fort. Relevance means membership in at least one minimal fort, equivalently in some inclusion-minimal zero forcing set by blocker duality.

Fix a separator B of size k and components H_i of G-B. Write T=F intersect B and S_i=F intersect V(H_i). For U subset T, call W subset S_i U-feasible if every vertex of H_i outside W has a number of neighbors in U union W different from one. The empty W is permitted. Say component i is **dirty** if S_i contains a nonempty fort of H_i (a nonempty 0-feasible choice). Say it is **reducible** if some proper subset W of S_i is T-feasible.

**Theorem 1.** If F is a minimal fort with T nonempty, at most k components are dirty and at most k-|T| are reducible. These two bounds hold simultaneously and are sharp simultaneously, even among connected minimum-degree-two graphs with |T|=1.

Proof of dirty bound: select one nonempty local fort W_i in each dirty component. For every nonempty set I of such components, the union of W_i for i in I is a nonempty proper subset of F because it omits T. It satisfies the fort condition outside B (different components have no cross edges). Consequently some b in B sees exactly one neighbor in that union. Apply this to all dirty components; remove the unique component supplying that neighbor. The chosen b has zero selected neighbors in every remaining W_i, so it cannot witness a later step. Repeat on the remaining components. Each removed component uses a distinct b, proving the bound.

Proof of reducible bound: let r be the number of reducible components, and fix a proper T-feasible subset W_i for each. Let C_b=|N(b) intersect F| for b in B-T, and d_bi=|N(b) intersect (S_i-W_i)|. Replacing S_i by W_i for any nonempty subset of the r indices gives a nonempty proper subset of F with all interior constraints satisfied (T remains fixed). Minimality implies some b in B-T has C_b - sum_i d_bi z_i = 1 for the Boolean vector z of replaced fragments. The polynomial

    P(z)= product_{b in B-T} (C_b - 1 - sum_i d_bi z_i)

is nonzero at z=0 by the original fort condition, and zero at every other Boolean vector. Multilinearize by reducing every positive power z_i^a to z_i; this preserves values on the Boolean cube and does not increase degree. The unique multilinear polynomial with these values is P(0) product_i(1-z_i) (uniqueness follows by evaluation on characteristic vectors, induction on their cardinality). It has degree r. Since the original polynomial has degree at most k-|T|, r<=k-|T|. This includes the empty-product case.

Sharpness: let B={x,y_1,...,y_(k-1)}, edges x-y_i, and attach a disjoint triangle to each of the k boundary vertices by one edge from that boundary vertex to a designated triangle vertex u_i. Select x and, in every triangle, u_i and one other vertex. For k=1 also attach a triangle sharing only x and select one of its two new vertices (this ensures minimum degree two). The selected F is a fort: each y_i sees x and its designated vertex, and each unselected triangle vertex sees two selected triangle vertices. With x retained, every selected pair in the branch at y_i is necessary because reducing it either violates its interior or leaves y_i with exactly one neighbor x; the triangle at x cannot shrink while preserving its interior (its port would see x alone or an unselected triangle vertex would see one selected neighbor). The optional extra triangle at k=1 also cannot shrink. Without x, any nonempty local fort must use an entire selected pair of some port triangle, and the corresponding boundary vertex sees exactly one neighbor; the optional clean singleton has no local fort. Hence F is minimal. The k port triangles are all dirty; precisely the k-1 triangles at y_i are reducible with T={x} (choose empty). All vertices have degree at least two, and G is connected.

## 2. Exact two-separator minimality criterion

Take B={x,y}. Assume F is a fort and T nonempty, and compute local feasible subsets as above. The following three conditions are necessary and sufficient for minimality.

(A) Fixed boundary T. If T=B then no component is reducible. If T={x}, at most one component is reducible; if it is i, every proper T-feasible W of S_i must satisfy
    |N(y) intersect ((F-S_i) union W)|=1.
Use the symmetric rule for T={y}.

(B) Empty boundary. There are at most two dirty components. No nonempty local fort contained in any S_i is a global fort (test its two boundary counts). If there are two dirty components, no pair of nonempty contained local forts, one from each, has union a global fort.

(C) When T=B, for each singleton U={x} or {y}, let b be the other boundary vertex. Either some component has no U-feasible subset, or every component has at least one such subset and
    |N(b) intersect U| + sum_i min_{W U-feasible} |N(b) intersect W|
  = |N(b) intersect U| + sum_i max_{W U-feasible} |N(b) intersect W| = 1.
Here actual counts can be used or capped at two.

Proof: (A) is necessary by Theorem 1 and the fort condition at the sole omitted boundary vertex; for sufficiency any proper subfort with the same T must shrink a reducible component. If one exists, its sole boundary count is forced to one, and no other component can shrink. (B) is necessary by Theorem 1 and exclusion of proper rootless subforts; sufficiency follows since any rootless subfort is a union of one or more nonempty local forts, necessarily from these at most two components. (C) follows because with U fixed, choices of U-feasible subsets are independent. If all components admit choices, every combined choice must fail at the unique omitted boundary vertex, hence every possible total is exactly one, equivalently both extrema equal one. If a component admits no choice, no such subfort exists. These exhaust all possible boundary intersections of a proper nonempty subfort.

This criterion uses at most two dirty components and at most one fixed-boundary-reducible component, rather than a full product over arbitrary component subfort signatures. It is not a polynomial algorithm for arbitrary components: selecting the original fragments S_i can still be hard.

## 3. Five-copy reduction preserving all vertex relevance

**Theorem 2.** Suppose G-B, for |B|=2, has m>=5 components of one identical B-labeled type: isomorphic induced graphs with the isomorphism preserving adjacency to each individually named boundary vertex. Retain any five and delete all other copies, obtaining G'. Every retained vertex has exactly the same relevance status in G and G'. Each removed vertex has the same status as its corresponding vertex in a retained copy. Other components are unrestricted, even arbitrarily large or nonisomorphic. This is a relevance reduction, not a fort-count or zero-forcing-number identity.

We prove deletion/duplication for one witness F of relevance, and call certain components protected. At most four components of G-B will need protection. Other components (not necessarily copied ones) may be left unchanged throughout.

Case T empty: F meets at most three components, by Agent14's support bound (or start with any nonempty fragment and add whole fragments to repair each of the two boundary vertices seeing exactly one neighbor; never undo a repair). Protect all nonempty components. Deleting/duplicating an empty fragment does not change any condition on F or any of its subsets.

Case T=B: protect all dirty components, at most two. All fragments are inclusion-minimal T-feasible by (A). For each singleton U={x},{y}, if (C) uses an infeasible component, protect one such blocker. Otherwise all feasible choices in every component have the same count into the omitted boundary vertex: this follows from equality of the two extrema and nonnegativity of each individual max-minus-min. The sum of these constants plus the boundary edge contribution is one. Protect the sole positive-contributing component, if any. This protects at most two further components. Delete an unprotected component, or add an isomorphic copy with exactly its selected fragment. Fixed-T local minimality persists. Rootless subforts are unaffected because the removed/copied fragment is clean (contains no nonempty local fort). The singleton test persists because a protected blocker survives or the removed/copied fragment has constant zero contribution. Thus (A)-(C) hold for the altered fort, and the two selected boundary vertices create no exterior constraint.

Case T singleton (say {x}): protect all dirty components, at most two. If there is no reducible component, the fixed-boundary minimality test remains automatic. If y has at least two selected neighbors, protect enough contributors to retain at least two, counting the edge from x; at most two components suffice. If y has zero selected neighbors no contributor is necessary. Duplication cannot spoil either valid count, and deletion of an unprotected component preserves validity. If there is one reducible component i, protect it. Put c0=|N(y) intersect (F-S_i)|. By (A), every proper T-feasible W in i contributes exactly 1-c0, so c0<=1. Protect the sole other contributing component if one exists (at most one, since c0 includes the boundary edge). The total outside i is unchanged by deleting/duplicating an unprotected component; i remains the only reducible component and its proper-shrink test is unchanged. The full fort condition remains true. In both subcases the empty-boundary test (B) is unchanged because all dirty components are protected. At most four components are protected.

For deletion from m>=6 copies there are at least two unprotected copies of the given type. Choose one not containing the marked vertex. If the prescribed deleted copy is different, an automorphism permuting copies and fixing the marked vertex sends the witness to one allowing the prescribed deletion. This maps the minimal fort to a minimal fort in the smaller graph. Conversely for duplication from m>=5 copies there is at least one unprotected copy; duplicate its selected fragment using the B-labeled isomorphism. It can be the marked copy, since the original marked vertex is retained. The argument above proves the enlarged set remains a minimal fort. Repeating establishes the equivalence for any m>=5. Removed vertices are symmetric to retained ones.

Consequences: with a supplied two-vertex separator and maximum component order h, retain at most five of each B-labeled isomorphism type. At most sum_{j=1}^h 2^(binom(j,2)+2j) types exist (upper bound by labeled graphs and the two port subsets). The reduced graph therefore has at most 2+5h sum_{j=1}^h 2^(binom(j,2)+2j) vertices, and all original relevance labels can be read from it. Isomorphism can be decided by trying permutations of at most h vertices; this gives an explicit multiplicity kernel independent of the number of components. It complements Agent14's FPT signature algorithm, which counts forts and has a different guarantee. No optimality of the constant five, no polynomial kernel in h, and no general arbitrary-component relevance tractability are claimed.

## 4. Replay and status

[Standard-library checker](../sims/two_separator_copy_agent26.py): exhaustive labeled graphs through order five and 120 seeded random orders six through eight; direct minimal-fort ground truth checked against both general bounds and the exact two-boundary criterion. All 144 five-versus-six-copy instances (one- and two-vertex connected branch types, every nonempty port pattern, both boundary-edge cases, random additional exterior) check every retained vertex. Four connected minimum-degree-two simultaneous sharp examples checked directly. Local output:

    PASS graphs=1219 general_bound_checks=143681 two_separator_fort_checks=264085 copy_relevance_comparisons=144 sharp_examples=4

The proofs are all-order; finite checks are regressions only. The original source-gate issue (2024 journal question text, prior Jacob formulation) is unchanged, and the unrestricted classification remains open. Independent mathematical review and scoped external priority assessment are requested.
