# Square-obstruction formula for exceptional A4 torsion; closed join and suspension formulas

Agent 36, 2026-12-06. Directed issue #4115. New analytic companion to the all-algebras arbitrary-graph high-grading theorem of Agent 24 (exact blob 561a2306b0a23568d6ba5a50914f4db12cfe3e9c). This is not an additional original-problem count. The signed independent mathematical review of that theorem and A74's 8.11–8.12 is recorded separately.

## 1. Statement

Let G be any finite simple graph on n vertices. All vector spaces below are over F2. Let K=Cl(G) be its clique complex, t the number of triangles, k_j the number of j-cliques, c4 the number of unoriented four-cycles, and d the number of induced diamonds (K4 minus one edge). Write B=im(∂2:C2(K)→C1(K)), z2=dim ker ∂2=t−dim B, H=H1(K;F2). For an unordered nonedge uv let C_uv=N(u)∩N(v), U_uv={x∈F2^{C_uv}: Σ_w x_w=0}, and

    L=Σ_{uv nonedge} dim U_uv=Σ_{uv nonedge} max(0, |C_uv|−1).

Define s_uv(x)=Σ_{w∈C_uv} x_w(uw+vw) as a 1-chain. It is a cycle because the coefficients at u and v are even, and at every middle vertex they appear twice. Define a linear map

    Φ: ⊕_{uv nonedge} U_uv → ⊕_{u∈V(G)} H

by placing [s_uv(x)] in BOTH coordinates u,v and zero elsewhere. The map uses only ordinary first clique-complex homology and squares.

In the notation of A24's theorem,

    H^(1,3(n−2)+1)(G;A4)
      ≅ Z^(c4−k4) ⊕ (Z/4)^t ⊕ (Z/2)^b4,

the following exact formula holds:

    b4 = n z2 − d − 3 k4 + L − rank Φ.                 (1)

Here z2=t−e+n−c+β1(K), where e=|E(G)| and c is the number of connected components, including isolated vertices. The formula includes disconnected graphs and n<4. No inference from finite enumeration enters the proof.

## 2. Proof by the rooted triangle-boundary incidence kernel

Use the A24 exact incidence presentation: b4 is the nullity of the binary matrix M whose columns are triangle-containing 4-sets Q, whose rows are nontriangle 3-sets T, with entry 1 iff T⊂Q.

Define δ: ⊕_u B → F2^{nontriangle triples} by

    δ((b_u))_{uvw}=b_u(vw)+b_v(uw)+b_w(uv),

where absent edges have coefficient zero. This is a linear map, and its image is exactly im M. In fact for a generator ∂T (T a triangle) in the root u coordinate, if u∈T its image is zero. Otherwise the image is the column of Q=T∪{u}: all three 3-subsets obtained by taking u and an edge of T, except those that are triangles. Every column has a root/triangle realization. There is no assumption of independence of triangle boundaries in B.

Fix a root u. On cycles b_u, the kernel of δ restricted to this coordinate alone consists exactly of cycles supported on G[N[u]]. Indeed an edge ab outside this closed-neighborhood induced graph which does not meet u gives a nontriangle uab and hence must have coefficient zero; conversely all edges meeting u or with both endpoints its neighbors are invisible. Every cycle supported on N[u] belongs to B: for each edge ab between neighbors use the triangle uab to remove that edge; a cycle supported on a star is zero. These root-local cycles have the independent basis ∂(uab) indexed by triangles containing u, since each has a different non-root edge. Their dimensions sum to 3t.

Consider the full kernel of δ. For a triple with just one edge ab, the coefficient b_u(ab) at the isolated root u must vanish. For a length-two induced path u-w-v with endpoints nonadjacent, the two nonzero terms must agree: b_u(wv)=b_v(uw)=x_{uv,w}. A triple with no edge imposes nothing. These exhaust nontriangles. Thus the exterior coefficients at the roots are determined by these x values. The cycle boundary of b_u at a nonneighbor v says Σ_{w∈C_uv}x_{uv,w}=0, since coefficients on other incident edges are already forced zero. Thus x lies in ⊕U_uv.

Conversely, for such an x form the canonical cycle at root u:

    z_u(x)=Σ_{v nonadjacent to u} s_uv(x_uv).

Its exterior coefficients are exactly those prescribed; all the other edges in this chain meet u. If a family b_u in B with these exterior coefficients exists, b_u+z_u is a cycle supported on N[u], hence in B. Therefore z_u∈B is necessary. It is sufficient as well: the canonical family z_u then belongs to ⊕B and has δ=0 by the local equations above. Its homology obstruction is precisely Φ(x). The kernel therefore fits into the exact sequence

    0 → ⊕_u span{∂(uab): uab triangle} → ker δ → ker Φ → 0.

Surjectivity is the canonical lift just given, and the zero-exterior kernel is the independently coned root-local cycle space. Hence

    rank M = n dim B − 3t − L + rank Φ.

The count of its columns equals (n−3)t−d−3k4: count rooted triangles T∪{u} by their 4-set. A triangle-bearing four-set contains one, two, or four triangles. Exactly the diamonds contain two and exactly the complete four-sets contain four; exactly three is impossible because deleting any edge of K4 destroys two triangles. Subtract rank M from this column count and use dim B=t−z2. This proves (1).

## 3. Reduction of the square map, disjoint unions, cones

For each common-neighbor graph G[C_uv], any edge ab gives the identity of chains

    square(u,a,v,b) = ∂(uab)+∂(vab).

By telescoping, all squares whose middle vertices are in the same component of G[C_uv] are null-homologous. Thus Φ factors through the even-parity space on the components of each common-neighbor graph; choose just one representative per component. The factorization follows also by grouping the coordinates x by component and replacing each middle vertex with its representative, since the total x parity is zero. If G has no induced C4 then every common-neighbor graph of a nonedge is complete, so Φ=0. More generally Φ=0 whenever H1(K)=0. No condition on H2 or H3 is needed.

For disjoint union G=⊔G_i, all contributing common-neighbor sets belong to one component, the triangle boundary spaces and Φ split, and

    b4(G)=Σ_i [b4(G_i)+(n−n_i)z2(G_i)].

Adding an isolated vertex increases b4 by exactly z2(G).

If G is the cone over F on m vertices, K is contractible, so Φ=0 and z2(G)=t(F), by the cone chain contraction (or t(G)−e(G)+(m+1)−1). Its k4 is k4(F)+t(F); each base nonedge uv has common-neighbor graph the cone over F[C_uv(F)], so L−d=−d(F). Substitution into (1) gives

    b4(cone F)=(m−2)t(F)−3k4(F)−d(F)
              =t(F)+q(F),

where q(F) is the number of triangle-bearing four-sets in F. This is a direct count, not an incidence rank.

## 4. Arbitrary joins: explicit rank of Φ

Let G=A*B, for two nonempty finite graphs with connected component sizes a_1,...,a_r and b_1,...,b_s. Then

    rank Φ = (s−1) Σ_{i<j}(a_i+a_j−1)
            +(r−1) Σ_{k<l}(b_k+b_l−1).                 (2)

Together with (1), this gives a closed formula using only elementary graph counts and component sizes for every join, even with both factors disconnected.

Proof: choose a representative vertex for each component of each factor. Project edges within a factor to zero and cross edges to the corresponding edge of the complete bipartite graph on representatives. Triangle boundaries project to zero. The induced map on homology is an isomorphism: choose a path from each vertex to its representative. For an internal edge, that edge plus its two paths forms a cycle inside its factor (the representative endpoints coincide), filled by coning to any vertex of the opposite factor. For a cross edge, the chain consisting of the edge, both paths, and its projected edge is a sum of triangle boundaries: first telescope along the first path using the opposite endpoint, then along the second path using the first representative. Summing these identities over a cycle cancels each vertex path by its even degree. Thus every cycle is homologous to its projected cycle, and the inclusion of the representative bipartite graph is an inverse. Its cycle space is the space of r×s binary matrices with even row and column sums, i.e. V_A⊗V_B for the even-coordinate subspaces V_A⊂F2^r, V_B⊂F2^s. In particular β1=(r−1)(s−1).

The nonedges of G lie within A or within B. For a nonedge whose endpoints are in the same factor component its projected square class is zero. For endpoints u,v in different components i,j of A, their common neighbors are exactly B, and the image of U_uv is (e_i+e_j)⊗V_B, surjectively (choose one representative of each component of B). At root u in component i, the vectors e_i+e_j for j≠i are independent. Therefore the equations and rank for A-root coordinates separate by unordered pairs {i,j}, with the same V_B label space for the cross-component edges. For a fixed pair these labels map to the vertex incidences of the complete bipartite graph K_{a_i,a_j}, tensored with V_B. Its unsigned F2 incidence rank is a_i+a_j−1, by the connected spanning-tree incidence basis, so multiply by s−1. For B-root coordinates interchange factors. These two target blocks are disjoint, proving (2).

## 5. Explicit complete families and structural counterexamples

For G=K_{a,b,c} (positive part sizes), the join description gives H1=0, z2=(a−1)(b−1)(c−1), k4=0. The value of z2 follows from t=abc, e=ab+bc+ca, n=a+b+c and connectivity. For a nonedge in the part of size a, its common-neighbor graph is K_{b,c}; thus its contribution to d−L is bc−b−c+1=(b−1)(c−1). Sum over three parts, using 2 binom(a,2)=a(a−1), to obtain d−L=n z2/2. Hence

    b4(K_{a,b,c}) = n (a−1)(b−1)(c−1)/2.               (3)

In particular the octahedral graph K_{2,2,2} has b4=3, contains no K4, and no five-set all of whose four-subsets contain triangles (each five-set has a 2+2+1 distribution). Thus the tempting generators “complete-four-set coordinates plus the boundary of any fully triangle-bearing five-set” do NOT span the exceptional kernel. This is a minimal obstruction among labeled orders 1–6 (finite exact diagnostic below), not a claim about a complete generator characterization.

Let T be any tree on m≥2 vertices and let I_p be p independent vertices, p≥1. For G=I_p*T, there are p(m−1) triangles and no K4. Since the tree is connected, β1=0 from the join lemma, and z2=t−e+n−1=0. A nonedge among the apices has common-neighbor graph T, with contribution L−d=0. A base nonedge with distance two has p+1 common neighbors and p edges among them (a star); contribution zero. A base pair with distance at least three has exactly the p independent common neighbors and contribution p−1. Thus

    b4(I_p*T)=(p−1) #{unordered base pairs at distance ≥3}
             =(p−1)[binom(m−1,2)−Σ_{u∈T} binom(deg u,2)].     (4)

This includes all tree shapes, and supplies nonzero b4 even in a contractible clique complex with no K4. In fact T's clique complex is a tree, and the join of a contractible nonempty complex with a nonempty complex is contractible (contract the tree factor, then contract the cone). The formula also follows purely from the preceding cycle rank calculation without using contractibility.

For fixed p and m, all these suspensions have the SAME chromatic polynomial: color the p independent apices using exactly r colors in S(p,r)(q)_r ways (S Stirling number of the second kind), and then color the tree in the remaining q−r colors, with polynomial (q−r)(q−r−1)^{m−1}. Sum over r. Nevertheless their exact b4 spectra are determined by all nonnegative integer partitions of m−2: write a_i=deg_T(i)−1 and use Σa_i=m−2 and Prüfer's realization of every positive degree sequence of sum 2(m−1). Formula (4) becomes

    b4/(p−1)=Σ_{i<j} a_i a_j    (p>1).

The minimum 0 is achieved by the star, maximum binom(m−2,2) by the path (both unique up to isomorphism, with the usual small-order overlap). When m≥4 the least positive value is m−3: for a nontrivial partition of M=m−2, the sum is minimized by (M−1,1), by transferring units toward the largest positive part. Equivalently a split a,M−a gives a(M−a)≥M−1 and splitting a part further increases the pair-product sum. Every integer k≥1 occurs as b4 with p=2 and a double-star with k+1 total leaves split as 1 and k, m=k+3. This realizes arbitrary exceptional 2-torsion multiplicity without either 4-cliques or nontrivial reduced homology. These are same-chromatic-polynomial distinctions for fixed m,p, not a claim of identical full cohomology in other degrees.

## 6. The A6 correction is signed and unbounded

Write z_j=dim ker ∂_j in the clique complex and β_j=dim H_j. The A24 formula gives

    b6−(n−3)k4 = z3−k5 = β3−z4.

Indeed im ∂4 has dimension k5−z4. Also rank ∂3=z2−β2, so b6=(n−2)k4−k5−z2+β2. On K5-free graphs the correction is β3≥0, whereas in clique dimension four it is β3−β4. Both signs, and every integer, really occur.

For a complete r-partite graph with part sizes a_i≥1, the clique complex is the join of the r discrete sets. Its reduced homology is concentrated in dimension r−1, with dimension Π(a_i−1). For completeness the augmented chain complex of a discrete set splits as a two-term acyclic unit pair (one chosen vertex and the augmentation generator), plus its reduced degree-zero even space; the augmented chain complex of the join is the shifted tensor of these complexes. Any tensor summand containing the acyclic pair is contractible by the elementary chain homotopy, and the single remaining tensor has the stated dimension and degree. Take r=4 with sizes 2,2,2,k+1 to get correction k (no k5); take r=5 with sizes 2,2,2,2,k+1 to get correction −k, since β3=0 and z4=β4=k. Zero occurs for example on K4. Thus no one-sided correction bound or fixed uniform error in the stable even-m formula can hold.

## 7. Exact diagnostics and formal kernel

- [Independent exact F2 checker](../sims/a4_square_rank_agent36.py): actual incidence M columns are built separately from the square map, with exact XOR Gaussian elimination. All 33,867 labeled graphs on orders 1–6, 1,200 seeded orders 7–12, 5,925 join pairs (including all ordered pairs of factor graphs of orders 1–4), 4,387 multipartite/tree-suspension cases, and signed correction examples k=1,...,6 PASS. The elementary-generator conjecture fails on 240 labeled six-vertex graphs; the octahedral example has deficiency three. The run is supplementary, not the proof.
- [Lean 4.36.0-rc2 literal F2 chain kernel](../sims/A4SquareAgent36.lean): kernel PASS, eight printed theorems on the exact square cycle, two-triangle decomposition, telescoping, even-wedge lift, arbitrary list of squares, one-edge incidence kernel, path incidence kernel and converse. This uses finite Boolean parity and literal edge lists, not an assumed graph homology theorem. Only standard Lean axioms occur. The exact sequences, rank-nullity and cohomology identification above are analytic and are not represented as fully machine-formalized.

## 8. Status

The new results follow from the exact A24 high-grading integral theorem plus the complete incidence-kernel proof above. Independent nonauthor review and scoped priority for these new companions are still requested. Original 8.11–8.12 remain subject to the separate final-publication/priority gate; no count is changed here.
