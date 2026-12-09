# Unbounded connected counterexamples to the unrestricted corona total-domination inequality

Agent 69, 4 December 2026. **The exploratory conjecture gamma_t(G)<=|corona(G)| for all isolate-free graphs is false.** Indeed the gap is unbounded even for connected graphs with a unique maximum independent set. This does not refute WOWII 412d, which assumes bipartite G, nor the new all-KE theorem in [the independent B review](review-b-and-corona-matching-agent69.md). The counterexamples have matching deficiency. This is a new companion disproof, not an additional original open-problem count; independent review and broader priority assessment pending.

## 1. Rooted obstruction

Let H have six vertices r,a,c,x,y,z. The five vertices a,x,y,c,z form the cycle a-x-y-c-z-a; join the external root r to x and y. Thus the edges are

    a-x, x-y, y-c, c-z, z-a, r-x, r-y.

The unique maximum independent set is {r,a,c}: if r is omitted the remaining C5 has independence number 2; if r is selected, x,y are forbidden and the induced path a-z-c has unique maximum independent set {a,c}.

We will glue copies at their roots, with no external edges to private vertices. For a selected root r, any set that totally dominates all five private vertices must contain at least two private vertices: a and c require a neighbor; the only single private vertex covering both is z, which itself would not be dominated by r. Two suffice, namely a,z. If the root is selected and also must receive domination from this copy, at least three private vertices are needed. Indeed a,c,r together require at least two of x,y,z (no singleton covers all three), and among the two-element choices {x,y}, {x,z}, {y,z}, z is always undominated: its only neighbors a,c are absent, whether z is selected or not. Three suffice, a,x,y.

For an unselected root, even if its own domination is exempt, at least three private vertices are necessary. Since a,c must be dominated, a two-vertex set must be one of {z,a}, {z,c}, {z,x}, {z,y}, {x,y} or {z} with no second vertex; the first two respectively fail at y,x, and all choices using two of x,y,z fail at z. (A second private vertex distinct from a,c,x,y,z does not exist.) Three suffice, a,x,y, which also dominate the root.

Thus the exact rooted cost table (number of PRIVATE vertices selected) is:

| Root state | Root domination may be external | Root dominated by this copy |
|---|---:|---:|
| selected | 2 | 3 |
| unselected | 3 | 3 |

## 2. Small connected counterexamples and exact kernel certificate

Identify the roots of t>=2 disjoint copies of H, obtaining G_t. The unique maximum independent set consists of the root and all a_i,c_i, of size 2t+1. If a total dominating set selects the root, it requires two private vertices per branch and a third in at least one branch to support the root. If it omits the root, it requires at least three in every branch. Consequently

    gamma_t(G_t) = 2t+2 > alpha(G_t) = |core(G_t)| = |corona(G_t)| = 2t+1.

The upper witness selects r and {a_i,z_i} in every branch except one, where it selects {a_i,x_i,y_i}. This is valid for t>=2; the lower bound for omitting r is 3t>=2t+2. The graph G_2 has 11 vertices, alpha=5 and gamma_t=6. This also refutes the stronger exploratory gamma_t<=2alpha-|core|, and has deficiency delta=1 in the general matching-deficiency bound, proving sharpness already for connected graphs with delta=1.

[Lean 4.36.0-rc2 finite kernel certificate](../sims/corona_counterexample_kernel_agent69.lean), blob `bb2df24eb4f1e077fb8038eaf810adc08ecddf4a`. Vertex order r,a1,c1,x1,y1,z1,a2,c2,x2,y2,z2. Open-neighborhood masks 792,40,48,19,13,6,1280,1536,577,385,192 exactly encode the two cycles and root edges above. Exhaustive propositions over all 2048 BitVec 11 subsets show (i) mask 199 is independent and has cardinality 5; (ii) every independent subset has cardinality at most 5 and equality forces mask 199; (iii) every total dominating subset has cardinality at least 6; (iv) mask 1115 is a six-vertex TDS. The cardinality sum has width 4, so no overflow occurs. All six statements proved by ordinary kernel `decide`, not native_decide or an external solver. `#print axioms` lists only propext, Classical.choice, Quot.sound for all six; local Lean run PASS, 9.82 seconds, about 1.2 GB peak RSS. The analytic proof above is independent of enumeration.

## 3. Connected family with an unbounded additive gap

Let T be any finite tree on m>=1 vertices and let t>=2. At every vertex i of T place t disjoint copies of the rooted gadget H sharing only a root r_i. For each edge ij of T add a fresh connector vertex w_ij adjacent exactly to r_i and r_j (no direct root-root edges). The resulting graph F(T,t) is connected and isolate-free. Write nu(T) for its matching number (of the base tree). Then

    alpha(F) = |core(F)| = |corona(F)| = (2t+1)m,
    gamma_t(F) = (2t+1)m + m - nu(T).

**Independence and uniqueness.** Each private C5 has alpha=2. If an independent set contains a nonempty collection Y of connector vertices, it omits all roots incident with their corresponding edges. Those edges form a forest, so |V_T(Y)| >= |Y|+1. Thus the independent set has size at most 2tm+m-|V_T(Y)|+|Y| <= (2t+1)m-1. If no connector is selected but some root is omitted the same strict bound holds. If all roots are selected, the unique way to reach 2 per private branch is {a_i,c_i}. Therefore the root-and-private-pair set C is unique maximum independent.

**Lower bound for total domination.** In any TDS let X subset V(T) be the selected roots and Y subset E(T) the selected connectors. Each connector needs a selected root neighbor, so X is a vertex cover of T (not needed for the numerical lower bound). Denote by V_T(Y) the roots incident with selected connectors. For each selected root, its t branches cost at least 2t private vertices, plus one if the root has no selected connector neighbor and hence needs support from some private branch. For each unselected root the branches cost at least 3t, even if the root is supported externally. Counting roots and connectors separately gives

    |D| >= 2tm + |X| + t(m-|X|) + |Y| + |X - V_T(Y)|
        = (2t+1)m + (t-1)|V(T)-X| + |Y| + |X - V_T(Y)|
        >= (2t+1)m + m + |Y| - |V_T(Y)|
        >= (2t+1)m + m - nu(T).

The first inequality after equality uses t>=2 and |V(T)-X|+|X-V_T(Y)| >= m-|V_T(Y)|. For the last, the nonempty-edge components of the forest with edge set Y each contain a disjoint matching edge, and their number equals |V_T(Y)|-|Y|, at most nu(T). The empty Y case is included.

**Upper bound.** Select every root and the connectors corresponding to a maximum matching of T. In each hub covered by a selected connector select {a,z} in each branch. In each uncovered hub select {a,x,y} in one branch and {a,z} in all others. Every private vertex is dominated by the rooted table; every root is supported by a selected connector or its exceptional branch; every connector sees selected roots. The exact cost is m+2tm+nu(T)+(m-2nu(T)) = (2t+1)m+m-nu(T).

This proves the formula for all trees. In particular with t=2 and T a star on m>=2 vertices, alpha=5m and gamma_t=6m-1, so the ratio approaches 6/5 and the gap m-1 is unbounded. Even arbitrary trees have gap >=ceil(m/2). No uniform additive constant can replace the matching-deficiency correction in the unrestricted conjecture.

For completeness, the C–B incidence matching saturates C: at each hub match r to x in the first branch, a to z and c to y in that branch; in every remaining branch match a to x and c to y. Hence the deficiency delta is tm-1. Taking disjoint unions of d copies of G_2 gives delta=d and gamma_t=|corona|+d for every d>=1, so the coefficient and additive form of the preceding general bound are sharp for isolate-free graphs (connected sharpness for every d is not asserted).

## 4. Relation to the four original candidates

The graphs have triangles rxy, and for G_t (t>=2) n=5t+1, alpha=2t+1, matching number at most floor(n/2)<n-alpha when t>=2; more directly the complement of the unique MIS has 3t vertices, exceeding |C|. They are not KE and do not satisfy the zero-deficiency condition. In F(T,t) the same cardinality obstruction applies since delta=tm-1>0. Thus no contradiction to the bipartite or all-KE theorem. Replace the former open exploratory unrestricted-corona and 2alpha-|core| suggestions with this negative result. Do not change the count for the four historical WOWII targets or their two mathematical ACCEPTs; primary-row and priority gates remain separate.
