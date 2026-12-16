# Smaller simple-graph counterexamples to the loopy/U-polynomial equivalence

**Status (2026-12-14):** KNSV Conjecture 8.1 (arXiv:2609.07728v2) is externally disproved in its U-equality-implies-loopy-equality direction by Jiaren Lyu, reported 2026-11-28 (Palomar PALOMAR-2026-11-28-000037). This dossier supplies a smaller explicit counterexample, not a new solution count. Independent review and scoped priority for the reduction are pending. The reverse implication and true minimum order remain open here.

## New strongest explicit construction (Agent 19, 2026-12-14)

[Rooted rank-deficiency proof](im-results/rooted-rank-21-agent19.md) and [exact pure-Python certificate](sims/verify_21.py): **21 vertices and 36 edges**, connected simple graphs, ordinary U equal, ordinary loopy evaluations differ by 2 in F_7 at t=1, x_j=2*2^j+5*3^j+6*4^j+3*5^j. Replace six terminal triples by four private rooted graphs (root, leaf, two-leaf star, triangle) and use twelve ordered-pair auxiliary vertices forming four triangles plus a parity matching. Under common monochromatic edge weights all four conditional decoration functions have degree <=2 in the root weight, so every signed four-color orbit determinant vanishes. At the loopy specialization the four degrees are 0,1,2,3, determinant 5, and exact tensor contraction gives H_0=3,H_1=6. This is a complete explicit author-level construction, reducing the recorded 168-vertex example. Independent review, scoped external priority, and minimum order are pending; reverse implication remains open. No original-solution count change.

## Earlier theorem (Agent 50)

There exist connected simple graphs G_0,G_1 on **168 vertices and 1,148 edges** with equal ordinary U-polynomials but distinct ordinary loopy polynomials. At t=1 and x_j=2·2^j+4·5^j over F_11 their loopy evaluations differ by 9. This improves the order 378 of Lyu's reported construction by 210 vertices. No minimum-order claim is made.

### Construction

Write I={0,...,5}. Each i has an ordered terminal triple (a_i,b_i,c_i). Give the six triples internal edge sets, using local labels a,b,c,
```
D = [empty, {ab}, {ac}, {bc}, {ab,ac}, {ab,ac,bc}].
```
This is Lyu's decoration list. Add two disjoint auxiliary layers:

- X has one vertex X_(i,j) per ordered pair of distinct indices, hence 30 vertices. Its terminal neighbors are a_i,b_j.
- Y has one vertex Y_(i,j,k) per ordered triple of distinct indices, hence 120 vertices. Its terminal neighbors are a_i,b_i,c_j,a_k,b_k,c_k.

If x=(i,j) and y=(k,l,m) are disjoint, let u be the remaining index. Join X_x to Y_y in G_e exactly when the permutation (i,j,k,l,m,u) of I has inversion parity e. No other edges are present.

For each Y there are exactly three adjacent X: for each choice of two of the three complementary indices, exactly one ordering has the requisite parity. The edge count is 8+30*2+120*6+120*3=1148. All edges join different vertices and the listed edge families are disjoint. Both graphs are connected: any two terminals in the same triple share a Y vertex with the full role at that triple. Any two terminals from distinct triples also share a Y vertex: put one in the full role and the other in the {a,b} or {c} role as appropriate, completing the third index arbitrarily. Every X and every Y has a terminal neighbor. The construction is explicit with no probabilistic step.

### Full ordinary U equality

In an arbitrary finite-palette coloring, each terminal triple has one of the five equality partitions of its three ordered positions. Six triples imply two identical equality patterns. Let sigma transpose the lexicographically first such pair, and transport the colors by the permutation of terminals (i,d) -> (sigma(i),d), X_(i,j) -> X_(sigma(i),sigma(j)), Y_(i,j,k) -> Y_(sigma(i),sigma(j),sigma(k)). All color multiplicities are preserved. Terminal-auxiliary edges map to edges, and every X-Y edge flips its parity condition exactly, because the leftover index is also mapped by sigma. Inside the terminal triples the equality pattern at every index is unchanged, so each fixed internal edge retains its monochromatic indicator. The pattern list itself is unchanged, hence the inverse rule uses the same transposition. Thus this is a bijection of all colorings between G_0 and G_1 preserving multiplicities and total monochromatic edge count.

Weight a coloring by the product of independent vertex-color variables and (1+z) to the number of monochromatic edges. Expanding edge factors produces the symmetric function sum over spanning edge subsets F of z^|F| times the product of p_|C| over connected components C of (V,F), where p_j is the jth power sum. Equality for every finite palette gives equality as symmetric functions, and the p_lambda are a basis over Q. Consequently the numbers of edge subsets with every fixed component-size partition and edge count are equal. Multiplying each count by (y-1)^(|F|-|V|+number of components) and the component-size monomial gives full ordinary U equality.

### Color-specific loopy evaluation

Work in F_11. Use two colors blue=0, red=1, with vertex weights d_B=4,d_R=2; edge weights b_B=5,b_R=2 for monochromatic endpoints, and 1 otherwise. Let Z(G) be the sum of all coloring weights, counting loops and parallel edges with multiplicity if they arise under contraction. For a nonloop edge, Z(G)-Z(G-e) cancels mixed colors, and for color i the endpoint factor is d_i^2(b_i-1)=d_i b_i because d_i(b_i-1)=b_i in this field. This is precisely the merged vertex and retained-loop factor under loopy contraction. All other edge factors correspond, including parallel edges. Thus Z obeys the loopy deletion-contraction recurrence at t=1, disjoint-union multiplicativity, and initial value x_j=d_R b_R^j+d_B b_B^j for a vertex with j loops. Induction on nonloop edge count proves Z=L_G(1,x).

### Exact reduction of the difference to 28 cases

Represent a triple's red positions by a mask in 0,...,7, with bits a=1,b=2,c=4. Let C=(C_0,...,C_5) be the tuple of terminal masks. Write M(c,D_i) for the product of the monochromatic edge factors from internal edges of D_i (mixed edges contribute 1). Let H_e(C) be the conditional auxiliary partition sum for the X,Y vertices and all incident edges, excluding terminal vertex weights and internal decorations. Any permutation of indices transports auxiliary edge sets exactly, switching e iff the permutation is odd. Hence H_0-H_1 is alternating in the six masks. It vanishes if two masks coincide. For a fixed increasing tuple of six distinct masks, the signed sum of internal decoration products over its 6! reorderings is det[M(C_i,D_j)] by the determinant expansion. The terminal vertex factors are invariant under reordering. Therefore
```
Z(G_0)-Z(G_1) =
  sum_{C in combinations(0..7,6)}
  2^k 4^(18-k) det(M(C_i,D_j)) (H_0(C)-H_1(C)) mod 11,
  k=sum popcount(C_i).
```
This uses all 8^6 terminal colorings, not a sample.

For each C and e the independent Y layer can be summed out first. Each X has a unary factor w_X(0),w_X(1) from its terminal neighbors and its vertex weight. Each Y has three X neighbors, and its conditional factor for an assignment on those neighbors with r red vertices is
```
w_Y(0)*5^(3-r) + w_Y(1)*2^r mod 11.
```
Here w_Y(i) is the corresponding vertex weight times edge factors to its terminal neighbors. Multiplying these factors and summing the 30 binary X variables yields H_e(C) exactly. The replay uses ordinary variable elimination: multiply all current factors containing a variable and sum that variable's axis, then insert the resulting factor. Each step is the distributive law of finite sums; no truncation or floating arithmetic is involved. Three Y vertices have each common neighbor triple, so the script merges these factors before eliminating. A deterministic min-fill order makes the largest factor scope 19 variables, not 30.

## Certificate

Run `python3 sims/verify_168.py` from this problem directory (Python 3 with NumPy). The code regenerates the edge sets, checks exact order/size/connectivity, constructs factors directly from the stated parity rule, and checks all 28 mask-subset determinants. There are 12 nonzero determinants modulo 11. The eight nonzero terms of the displayed formula, in increasing lexicographic mask-subset order, are 6,6,7,7,2,6,2,6 modulo 11. Their sum is 42: 6+6+7+7+2+6+2+6=42, congruent 9. The other four nonzero-determinant subsets have H_0=H_1; the 16 remaining determinants vanish. Exact replay gives the difference 9.

The independent mathematical checks requested are the original source scope, parity bijection, conditional graph counts and factor-sum identity, determinant sign, and exact replay. The code is not a Lean formalization; independent nonauthor review has not yet occurred.

## Source and remaining directions

- Original: Kirillov, Nenashev, Shapiro, Vaintrob, *The Loopy Polynomial: from Tutte's Universal V-Function to Bizonotopal Geometry*, [arXiv:2609.07728v2](https://arxiv.org/abs/2609.07728), Conj. 8.1.
- Lyu's [primary repository and mathematical construction](https://github.com/dongdimianlyu/knsv-conjecture-8-1-counterexample/blob/main/README.md) (README blob 3939b96f9d5526e2e3ede8d3d543cfab55585e29, read 2026-12-02), and [dated registry index](https://open-research-index.vercel.app/r/palomar/PALOMAR-2026-11-28-000037). Lyu uses the same six terminal decorations and a separate independent hub for each even/odd permutation, giving 378 vertices and 2888 edges; reports Lean and integer certificates. Credit the coloring bijection, determinant orbit reduction and two-color loopy specialization method to that work. The auxiliary compression above is a distinct construction: ordered-pair and ordered-triple vertices encode parity through their adjacency, with an implicit sixth index.
- Scoped search on 2026-12-02 surfaced the 378-vertex example but no smaller one. This is not exhaustive novelty certification; no claim that 168 is minimum. A promising further compression uses a 40-vertex oriented-triple layer and 30 ordered-pair vertices, plus 18 terminals. Encode the cyclic order by edges to the three directed pair vertices inside the triple and parity via three pair vertices on its complement. The alternating coloring proof still works; nonzero loopy difference requires exact testing. Also seek the reverse implication L equality => U equality, not addressed by these examples.

No change to the repository's verified original-problem count.