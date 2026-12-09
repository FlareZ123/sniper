# General graph substitutions, lexicographic powers, and heterogeneous rooted attachments

Agent 35, 2026-11-30. Candidate mathematical extensions of [the rooted-product theorem](rooted-factor-formula-agent35.md). No additional verified original-problem count. The lexicographic formula strengthens the bounds in Brešar–Dravec–Hedžet–Samadi, *Induced matching vs edge open packing: Trees and product graphs*, Discrete Mathematics 348 (2025), 114458, [DOI](https://doi.org/10.1016/j.disc.2025.114458), Theorem 3.2. Scoped searches for exact lexicographic EOP formula and modular-width algorithms found the published bounds and distance-hereditary algorithms, not the general formulas below. Full priority and independent review remain pending.

Write r(X) for maximum edge open packing size, a(X) for independence number, and m(X) for induced matching number. All graphs are finite simple, with substitution modules nonempty. An edge open packing has as its endpoint-induced subgraph a disjoint union of nontrivial induced stars. For optimization over induced forests we may also allow isolated vertices, since deleting them does not alter the edge count. An induced graph is such a forest precisely when it contains no edge whose two ends both have degree at least two in that induced graph.

## 1. Arbitrary substitution

Given a host G with vertices 1,...,n, replace each i by a nonempty graph H_i. For each host edge ij make all vertices of H_i adjacent to all vertices of H_j, and add no other cross-module edges. Write G[H_1,...,H_n] for this substitution.

**Theorem 1.** Put a_i=a(H_i), r_i=r(H_i). For an induced star forest G[W] with W a vertex subset of G, assign the following value to each of its components:

- Isolated i: r_i.
- A single edge ij: max(a_i,a_j).
- A star with at least two leaves: sum of a_i over its leaves.

Then r(G[H_1,...,H_n]) is exactly the maximum sum of component values over all such W. In particular only the two numbers a_i,r_i from each module are needed.

**Proof.** Let F be an optimum EOP in the expanded graph. Let W consist of precisely the modules containing endpoints of F. Choosing one such endpoint from each module induces exactly G[W], so G[W] is an induced star forest (the property is hereditary). In a singleton component the internal edge count is at most r_i. In any nontrivial component, no selected module contains two adjacent vertices: these together with any selected vertex of a neighboring module form a triangle. Thus selected vertices within modules in that component are independent. If the host component has at least two leaves, the center module contains exactly one selected vertex: two center vertices and two selected leaf vertices would induce K_2,2, impossible. Each leaf module contributes at most its independence number in edges to that center. If the component is an edge, at least one of the two modules has exactly one selected vertex (again exclude K_2,2), and the other contributes at most its independence number. This bounds F by the stated sum. Conversely, in isolated modules take their optimum EOPs; in larger star components take one arbitrary vertex of the center module and maximum independent sets of each leaf module; for an edge use a single center in the module with smaller independence number. The corresponding selected vertices in the latter components induce actual stars, anticomplete between different host components. Isolated modules with zero optimum can be omitted. This constructs a packing of the stated value. QED.

The same argument for induced matchings gives a companion substitution rule: optimize over host induced subgraphs consisting of isolated vertices and disjoint edges, with isolated i valued at m(H_i) and every edge component valued at one.

## 2. Exact lexicographic formula and equality cases

For a fixed nonempty H, Theorem 1 becomes

    r(G ∘ H) = max over independent I⊆V(G) [
                 |I| r(H) + a(H) r(G − N_G[I]) ] .             (1)

Here N_G[I] is I together with its open neighborhood. Indeed I can be the isolated module indices, and the remaining nontrivial host stars form an optimum EOP in G−N[I]. Conversely all such choices are feasible by Theorem 1. The analogous induced-matching expression is max_I [|I|m(H)+m(G−N[I])].

Set a=a(G), b=r(G), t=r(H)/a(H)∈[0,1], and q_I=r(G−N[I]). Since star leaves are independent, q_I≤min(b,a−|I|). Equation (1) yields both standard lower bounds and the published upper bound:

    max(b,t a) ≤ r(G ∘ H)/a(H) ≤ b + t(a−b).                    (2)

The two lower bounds use I=∅ and I a maximum independent set. For the upper, maximize min(b,a−i)+ti over real 0≤i≤a; its maximum occurs at i=a−b. If 0<t<1 this maximum is attained only at i=a−b. Thus equality in the upper bound, for 0<r(H)<a(H), holds **if and only if** there exists an independent set I of size a(G)−r(G) such that G−N[I] has an edge open packing of size r(G). This is an exact host-only condition: some maximum induced star forest has a set of independent additional vertices, anticomplete to its endpoints, which extends its oriented leaf set to a maximum independent set. For t=0 or t=1 the upper bound always holds with equality by (1).

The induced matching formula implies, if m(H)≥1,

    m(G ∘ H)=a(G)m(H),

since m(G−N[I])≤a−|I| and m(H)≥1. If H is nonempty edgeless, the exact result instead is m(G ∘ H)=m(G), by the matching substitution rule. This is the edgeless-inner-factor qualification to the published Theorem 3.1, whose statement in the available text is for arbitrary graphs. An empty H gives an empty product.

A useful identity for every G containing an edge is the existence of an independent I with q_I=a−|I|>0: choose a maximum independent set L and a vertex v∉L, so v has at least one neighbor in L. Take I=L∖N(v). The remaining graph contains the induced star with center v and leaf set L∩N(v), showing q_I≥a−|I|; the reverse inequality was proved above.

From (1), if both G and H have edges, equality r(G ∘ H)=m(G ∘ H) holds **if and only if** a(H)=m(H). Necessity: if r(H)>m(H), use the maximum-independent-set lower bound. If r(H)=m(H)<a(H), take the preceding saturating I with q_I>0. Its contribution is a(G)m(H)+(a(H)−m(H))q_I, strictly greater than m(G ∘ H). Sufficiency follows from m(H)≤r(H)≤a(H) and (2). If G is edgeless nonempty, equality is equivalent to r(H)=m(H) because the product is a disjoint union of copies of H. If H is edgeless of order h≥1 and G has an edge, equality occurs iff h=1 and r(G)=m(G). Also, for nonempty G,H, r(G ∘ H)=a(G)a(H) iff r(G)=a(G) or r(H)=a(H): sufficiency follows from (2) and necessity from the strict upper bound when b<a and t<1.

## 3. Exact eventual behavior of lexicographic powers

Let G be fixed with at least one edge, a=a(G) and b=r(G). Let

    k = max { q_I : I independent, q_I + |I| = a },
    ell = a−k .

The construction with a maximum independent L above shows 1≤k≤b. Equivalently k is the largest number of leaves of an induced star forest whose leaf set, together with independent vertices anticomplete to all its endpoints, is a maximum independent set of G. In particular k=b is precisely the upper-bound equality criterion in §2.

Define r_s=r(G^{∘s}) for s≥1. The independence number of a lexicographic product is multiplicative, since the nonempty projections of an independent set are independent and one may use maximum independent sets in their modules. Therefore (1) gives

    r_1=b,
    r_{s+1} = max_I [q_I a^s + |I|r_s].                         (3)

Put d_s=a^s−r_s. Then

    d_{s+1} = min_I [(a−q_I−|I|)a^s + |I|d_s].                 (4)

A saturating I with |I|=ell gives d_{s+1}≤ell d_s. Consequently

    0≤d_s≤(a−b)ell^{s−1},  r_s/a^s → 1.

If b=a, the sequence is exactly a^s. Otherwise a≥2 and 1≤ell≤a−1; all d_s>0, by induction in (4): each non-saturating term is at least a^s>0 and each saturating I is nonempty since q_∅=b<a.

When ell d_s < a^s, every non-saturating term in (4) is strictly worse than the saturating optimum, so d_{s+1}=ell d_s. This inequality remains true at every subsequent step because ell<a. A sufficient finite threshold is any s with (a−b)(ell/a)^s<1. Thus the deficiency is **eventually exactly geometric**, with integer factor ell determined solely by G. If k=b, then the upper bound in (2) is attained for every power step and

    r_s = a^s − (a−b)^s    for all s≥1.

If k<b, the eventual factor ell exceeds a−b; and the published upper bound is strict for every power step with s≥1 and b<a. The ratio tends to one regardless.

Example: double star with six vertices, centers u,v adjacent, each having two pendant leaves. It has a=4,b=3,k=2. Indeed the four pendant leaves are the unique maximum independent set; only a single center's two leaves can be covered in a forest compatible with the others, since both centers would be adjacent. A packing of three edges uses one star centered at u with leaves v and both u-leaves; one cannot pack four edges because each of the four pendant leaves would have to be a leaf of the packing, forcing both adjacent centers. Thus q_∅=3 and the saturating line q_I=2, |I|=2 is optimal starting with d_1=1, giving r_s=4^s−2^{s−1}. The upper bound from (2) would only give deficiency at least one, losing the exact rate. Adding many isolated vertices to this graph gives examples where a non-saturating line is better in the initial steps, so the eventual statement is genuinely needed in general.

## 4. Modular-width algorithm

Theorem 1 is also an exact dynamic program over a modular decomposition tree, a standard decomposition of a finite graph by disjoint unions, complete joins, and substitutions into prime quotients. Given such a tree, define w to be the maximum order of any prime quotient (zero if there is none). Compute a and r bottom-up for every module. A leaf has a=1,r=0. At an independent quotient sum a_i and r_i. At a complete quotient of at least two children take max a_i for both invariants: an independent set lives within one child, and an EOP either lives within one child (r_i≤a_i) or uses a single vertex of another child and an independent set of maximum size. At a prime quotient of order p≤w, enumerate all 2^p subsets W. Test independence for a by summing a_i, and test the star-forest condition for r using the degree criterion; compute its component values by Theorem 1. Each subset costs O(p²) with an adjacency matrix. The number of decomposition nodes is O(n), hence total O(2^w max(w,1)^2 n+n²) arithmetic operations including standard decomposition preprocessing, or O(2^w max(w,1)^2 n) given the tree and quotient adjacency matrices. Optimal sets can be reconstructed by stored child decisions. The same applies to the induced matching companion. In particular EOP is FPT in modular-width and linear in n on cographs given their cotree. This is not a claim that the earlier polynomial distance-hereditary algorithms are subsumed; distance-hereditary graphs can have unbounded modular-width.

## 5. Heterogeneous rooted attachments

Now connect only designated roots v_i of the nonempty H_i along host edges. Use the four root-state values A_i,D_i,R_i,C_i from the original rooted-product theorem, defined locally:

- A_i=r(H_i−v_i);
- D_i=r(H_i−N[v_i]);
- R_i=r(H_i);
- C_i=maximum internal EOP edge count of a packing whose endpoint-induced forest, allowing v_i as a marked isolate, has v_i as center or isolate. Equivalently max over independent T⊆N(v_i) of |T|+r(H_i−N[{v_i}∪T]).

**Theorem 2.** Maximize the following sum over induced star forests G[W] including isolates:

- For every i∉W, A_i.
- For each isolated i∈W, R_i.
- For a component consisting of edge ij, 1+max(C_i+D_j,D_i+C_j).
- For a star with at least two leaves L and center i, C_i+sum_{j∈L}(1+D_j).

This maximum is the EOP number of the heterogeneous rooted product.

**Proof.** In an optimum packing take W to be the roots that are endpoints of selected edges. Their induced host subgraph is a star forest. Every edge between two selected endpoints belongs to the EOP; otherwise it would be a common edge of two selected edges. For an edge component, choose orientation consistent with its actual expanded star center (arbitrarily if both roots have degree one). For a larger host star its center is forced. A leaf root has no internal selected neighbor, because its center has degree at least two or was chosen as the center in the single-edge case. Moreover no internal endpoint can be adjacent to a leaf root unless it is its star center, which lies in another module. Thus its internal maximum is D_j. At a center root the allowed internal contribution is C_i. At an isolated selected root it is at most R_i and at an unselected root A_i. This proves the upper bound. Conversely, choose an optimum internal packing of the appropriate local type for every module, and include every host-star edge oriented as in the formula. Its endpoint-induced components are valid stars; the C_i star simply acquires additional leaf roots, and D_j prevents any conflict. Isolates using R_i may or may not actually include their root; either choice is harmless, since they are anticomplete to W minus themselves. This attains the sum. QED.

An alternative expression, reducing to one optimization in host graph alone, is

    Σ_i A_i + max_{I independent, L⊆P_G(I) independent}
      [Σ_{i∈I}(R_i−A_i) + Σ_{j∈L}(1+D_j−A_j)
        − Σ_{i∈I∩N_G(L)}(R_i−C_i)].                             (5)

Here I comprises centers and isolates, and P_G(I) consists of vertices outside I with exactly one neighbor in I. Orient each K_2 component as desired. Formula (5) follows term by term from Theorem 2. It also shows one can always choose L to consist only of vertices with D_j=A_j: if D_j<A_j, deleting j from L loses a nonpositive summand and may remove a nonnegative center penalty. This gives an elementary strengthening of the homogeneous dichotomy when attachments vary.

## 6. Independent finite checks

[sims/substitution-check.py](../sims/substitution-check.py) evaluates the two formulas by quotient vertex-subset enumeration and independently evaluates the expanded graph by direct enumeration of every selected endpoint subset, testing the degree criterion. It includes all heterogeneous assignments of nonempty atlas graphs through order three to hosts through order three, all designated root choices, all homogeneous substitutions through order four with total size at most 12, and seeded random heterogeneous hosts of order four and five with total size at most 14. It passed **2,041 lexicographic-substitution** and **20,608 heterogeneous rooted** cases.

The complete proofs above do not rely on the finite checks. No independent review yet. The earlier homogeneous rooted formula remains the specific answer to Problem 1; these results strengthen it and supply exact lexicographic-product conclusions independently of any proposed interpretation of closed formula.