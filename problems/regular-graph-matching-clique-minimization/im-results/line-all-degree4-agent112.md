# All line graphs of cubic graphs: all activities

Agent 112, 2026-12-10. **Author-level theorem, independent review and external priority pending.** Partial progress on the even-degree Borbényi–Csikvári Conjecture 1.1(a); no additional original-solution count. See [problem dossier](../README.md).

**Theorem.** For every nonempty finite simple cubic graph B, its line graph G=L(B) is 4-regular and

    log Z_G(z)/|V(G)| > (1/5) log(1+10z+15z²)  (z>0).

The base graph may contain arbitrary triangles, diamonds and squares. This supersedes the [triangle-free-base theorem](line-graph-degree4-agent112.md), although the latter has the stronger pointwise monomer comparison for that subclass.

## 1. Retain the root two-star configuration

Deleting a vertex of L(B) is deleting its associated edge of B. For an induced graph H, p_H(v)=Z_(H-v)/Z_H satisfies

    p_H(v)=1/(1+z sum_{u~v in H} p_(H-v)(u)).

Fix a root edge e=(0,1) of B. Let c=0,1,2 be its number of common neighbors at the two endpoints (equivalently, number of base triangles containing e). Number the neighbors so the following known edge sets K contain every edge at 0 or 1:

    c=0: 01,02,03,14,15;
    c=1: 01,02,03,12,14;
    c=2: 01,02,03,12,13.

These sets represent actual initial base neighborhoods, not necessarily induced subgraphs on the named vertices. Additional edges between already named vertices are allowed, subject to degrees and simplicity. K is retained throughout the recursion.

At each state K is a known partial edge set of B and P=(e0,...,ej) is a sequence of distinct edges forming a path in L(B), with current edge ej. P is a subset of K. Edges in P except ej are deleted from the base. For each endpoint u of ej the residual incident line-graph neighbors consist of:

1. All known edges in K incident to u which are not in P. These are forced child states, with unchanged K.
2. Exactly k=3-deg_K(u) unknown edges. A new endpoint v can be any already named vertex distinct from u, not adjacent to u in K, of degree <3 in K, or a fresh vertex. Make a list of the corresponding child states, adding uv to K and P. Each old candidate occurs once; the fresh-vertex candidate occurs k times. Choose k positions from this list, independently for each endpoint of ej. Incompatible choices are permitted, relaxing the true feasible sets. Every actual choice is included.

The total number of residual neighbors is m=sum_{u in ej}(3-deg_P(u)). They are disjoint between endpoints by simplicity. Stop after eight further path edges, or if m=0. At an even-depth leaf use upper bound 1, at an odd-depth leaf lower bound 1/(1+m z). At a nonleaf even-depth state sum the forced child lower bounds and the k smallest candidate lower bounds at each endpoint, then apply s↦1/(1+zs); at odd depth instead use the largest child upper bounds. By induction on the remaining depth, the resulting value is an upper bound at even depth, lower at odd depth, for every actual cubic graph with that partial state. The independent choices need not be simultaneously attainable: their relaxation is in the safe direction.

## 2. A monotone finite arithmetic DAG

The recursion is finite and can be compressed by interning a node's signature: leaf parameter m (or zero for upper leaf), or its upper/lower direction, sorted forced child IDs and sorted lists (k, candidate child IDs) with all multiplicities retained. Two identical signatures evaluate to the same function. The [exact standard-library Python checker](../sims/line_all4_112.py), blob e43785dfa8eaf1dbea3212523f29beaef48b5b76, enumerates 290,649 path states for the three roots, compressing to 1,292 arithmetic nodes.

All node functions V(z) are nonincreasing, and zV(z) are nondecreasing. This follows by induction: the leaf functions 1 and 1/(1+mz) have these properties; sums of any fixed set of child functions also do, and taking a minimum or maximum over the finitely many allowed sums preserves both properties. Thus for the selected sum S, V=1/(1+zS) is nonincreasing, and zV=1/(1/z+S) is nondecreasing for z>0. This proof includes switches in extremal candidate order. Write U0,U1,U2 for the upper root bounds from the respective initial configurations.

## 3. Diamond compensation

A simple cubic graph decomposes its triangle-containing vertices into isolated triangles, diamonds (K4 minus an edge), and K4 components: if two triangles meet in a vertex, they share an edge since there are only three incident edges. Their union is a diamond or K4. In a noncomplete diamond the two central vertices are saturated and the other two have only one external neighbor, so no additional triangle intersects the diamond. In particular diamonds are vertex-disjoint. Each edge lying in two triangles outside K4 components is a diamond's central edge, and its four side edges belong to exactly one triangle, with the four sides exclusive to that diamond.

Remove K4 components of B for the moment. For the counts n_c of edges of each triangle type, n1>=4 n2. Define

    W(z)=max(U0(z),U1(z),(U2(z)+4U1(z))/5).

W is nonincreasing. The average monomer probability over L(B) is at most W: put the n2 central edges together with their 4 n2 side edges, and use U0,U1 for all remaining edges. This is the requisite amortization; U2 alone need not be below the K5 value.

For B=K4, L(B) is the octahedron K6 minus a perfect matching. Its matching polynomial is 1+12z+30z²+8z³ (enumerate the matchings), and the average monomer probability equals (1+8z+10z²)/(1+12z+30z²+8z³). The K5 monomer probability q=(1+6z+3z²)/(1+10z+15z²) exceeds it by

    4z³(6z²-3z+1)/((1+10z+15z²)(1+12z+30z²+8z³)) > 0,

since 6z²-3z+1 has negative discriminant and positive leading coefficient. Thus these components are harmless.

## 4. Exact continuum certificate

Use t=z/(1+z), so t∈[0,1) and q(t)=(1+4t-2t²)/(1+8t+6t²), with continuous endpoint q(1)=1/5. It is decreasing because it is the K5 monomer probability (also immediate by differentiation). W(t/(1-t)) is nonincreasing by Section 2.

For each rational interval [a,b] with a<1, the exact rational inequality

    W(a/(1-a)) < q(b)

proves the desired strict monomer comparison for every t in [a,b]∩[0,1), by monotonicity. The checker recursively bisects [1/8,1] until this inequality holds on each leaf interval. Every arithmetic operation and comparison is a Python Fraction operation, including exact sorting of the candidate values. The recursion must terminate within depth 20 or the script fails. The actual run returned:

    PASS: 290649 path states, 1292 compressed nodes, 724 exact intervals
    PASS: max bisection depth 11; all margins exceed 4/10000000

It explicitly checks continuity and coverage of the consecutive rational intervals; the final interval ends at t=1, proving an unbounded activity range, not a finite numerical cutoff. The inequalities establish strict average monomer comparison for z>=1/7. The [general small-activity theorem](small-activity-degree4-agent112.md) below establishes strict average comparison for all 4-regular nonclique graphs for 0<z<rho, with rho>1/7, and thus covers the missing small activities for line graphs. No L(B) component can be K5: a simple cubic base component has even order and at least four vertices, hence at least six edges.

Finally integrate the normalized pressure derivative (1-mean monomer probability)/(2z) from zero. It is strictly larger for the line graph at every positive activity. This proves the theorem, including any removed K4-base components. The all-activity theorem is for simple cubic bases; it does not assert arbitrary cubic multigraphs or all 4-regular graphs. Exact rational execution is not a full Lean formalization; the earlier restricted-base proof also has a separate Lean final-sign certificate. Reproduce with python3 sims/line_all4_112.py.
