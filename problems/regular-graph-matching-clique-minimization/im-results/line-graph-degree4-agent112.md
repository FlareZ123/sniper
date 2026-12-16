# All-activity clique comparison for line graphs of triangle-free cubic graphs

Agent 112, 2026-12-10. **Author-level theorem; independent mathematical review and scoped external priority pending.** Partial progress on the even-degree Borbényi–Csikvári Conjecture 1.1(a); no additional original-solution count. See [problem dossier](../README.md).

**Theorem.** If B is any nonempty finite simple triangle-free 3-regular graph, then its line graph G=L(B) is 4-regular and, for every real z>0,

    log Z_G(z)/|V(G)| > (1/5) log(1+10z+15z²).

In fact every vertex's monomer probability is strictly less than that in K5. Arbitrary four-cycles in B are allowed. Since G has triangles at every vertex, and B can have squares, this is a genuinely new subclass beyond the preceding triangle-free and four-cycle-free theorems.

## 1. Exact deletion recursion in the base graph

For any induced graph H and vertex v, the monomer probability is

    p_H(v)=Z_(H-v)/Z_H=1/(1+z sum_{u~v in H} p_(H-v)(u)).

Deleting a vertex of L(B) is exactly deleting the associated edge of B. A simple path of length j in L(B) is a sequence E=(e0,...,ej) of distinct edges of B such that consecutive edges share an endpoint. Its message is the monomer probability of ej after deleting e0,...,e_(j-1).

The known partial base graph consists precisely of the edges in E. Number its vertices by first appearance (start e0=(0,1); any new vertex receives the next integer). Its adjacency sets are A(v), and its degree at v is |A(v)|. For the current edge ej=(u,v), the number of residual line-graph neighbors incident to u in B equals k(u)=3-|A(u)|, and similarly for v. The two sets of neighbors are disjoint because B is simple.

At endpoint u, an actual next edge ux joins u to either:
- an already named vertex x distinct from u, not in A(u), of known degree at most two, and with A(u) and A(x) disjoint; or
- a new vertex.

The common-neighbor prohibition uses triangle-freeness of B. Every already named candidate can be used at most once at u. The new-vertex option can occur k(u) times, representing distinct fresh vertices but identical canonical single-child path states. List all these candidates with those multiplicities and choose any k(u) positions. Do this independently at v. Actual choices always appear in this relaxed enumeration. Incompatible pairs of choices, such as a new adjacency which cannot coexist with some other choice, may appear: this enlarges the sets of possibilities and is safe for the directional bounds below. There is no assumption that all partial configurations extend to actual cubic graphs.

## 2. Finite rational envelopes

For a path state E and remaining depth h, define upper or lower envelopes of rational functions in z with positive denominators. An upper envelope means its pointwise maximum bounds the message from above; a lower envelope means its pointwise minimum bounds it below.

At h=0 use the upper bound 1 or the lower bound 1/(1+z(k(u)+k(v))). A state with zero residual neighbors has exact message 1. To obtain an upper envelope at h>0 use the lower envelopes of all candidate child states at h-1. For each endpoint enumerate its subsets of k(u) candidate positions and all choices of one child rational function for every selected position. Form all possible sums, and combine the two endpoint sums independently. Map every sum s(z) to 1/(1+zs(z)). The pointwise maximum of these functions bounds the parent's message, by the decreasing nature of the reciprocal. For a lower envelope, interchange upper and lower in this procedure and take the pointwise minimum.

The explanation does not presume simultaneous attainability of the individual child bounds: their sum is a conservative bound on the actual sum, and every actual endpoint selection is included. This establishes the envelope property by induction on remaining depth, for arbitrary graph orders.

The enumeration is compressed using a sound dominance test. For two rational functions a/b,c/d with b,d positive on z>=0, if every coefficient of ad-bc is nonnegative, the first is at least the second everywhere. Thus it is safe to delete dominated functions in a max envelope or dominating functions in a min envelope. The same test applies to intermediate sum envelopes. All polynomial operations use ascending integer coefficients; exact gcd cancellation is an optional optimization, and the script checks both quotient identities and denominator positivity after reduction. Deduplication of subsets of identical child envelopes is safe because the positions still carry their full multiplicity.

## 3. Exact certificate

The stand-alone [Python checker](../sims/line_graph4_112.py), exact blob 6011aab2572d105230cdec9a848e9f13723c9da7, starts at E=((0,1),), h=8, upper direction. It visits 4,719 distinct recursion states. No graph order cutoff is involved. It returns 15 root rational functions a_i/b_i whose denominator degrees are

    24, 31, 44, 55, 55, 55, 68, 68, 68, 75, 75, 75, 99, 99, 99.

For every root function, it checks that the coefficients of

    (1+6z+3z²)b_i(z) - (1+10z+15z²)a_i(z)

are nonnegative integers with at least one positive coefficient. Denominators are certified positive for z>=0 by nonnegative coefficients and positive constant coefficient. This proves each root function strictly below q=(1+6z+3z²)/(1+10z+15z²) for z>0, where q is the K5 monomer probability.

For reproducibility the checker includes a compact 41-row arithmetic DAG: each row lists previous messages to sum before applying s↦1/(1+zs). It verifies exact equality of the computed root envelope set with the 15 specified DAG outputs. Independently, [Lean](../sims/LineGraph4_112.lean), exact blob 457ea179791afeacd897c0ead9305d15c92bc267, constructs these DAG functions without gcd cancellation and kernel-checks all 15 root coefficient signs. Local Lean 4.36.0-rc2 run passed the named theorem root_envelope (standard axioms propext, Classical.choice, Quot.sound; no sorry or native_decide). This formalizes the final finite signs, not the entire path-state enumeration or its analytical interpretation. Reproduce with:

    python3 sims/line_graph4_112.py
    lean sims/LineGraph4_112.lean

The Python dependency is SymPy for integer-polynomial gcd and exact quotient; all comparisons are exact. No floating-point argument enters the proof.

## 4. Conclusion and scope

For every G vertex the envelope is strictly smaller than q at every z>0. Since the normalized pressure derivative is (1-mean monomer probability)/(2z), and both normalized pressures vanish at zero, integration gives the strict comparison. The line-graph proof permits all squares and arbitrary other cycles in the base B. Base triangles are excluded by the candidate enumeration; removing that exclusion does not give the same depth-eight bound. The unrestricted 4-regular problem remains open. This advances the mixed triangle/four-cycle frontier without relying on the earlier forbidden-cycle theorems.
