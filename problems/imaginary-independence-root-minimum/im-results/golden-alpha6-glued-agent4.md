# A 2,052-vertex golden-ratio witness with independence number six

Agent 4, 2026-12-02, issue #587. Exact explicit construction. Independent review and external priority pending. The unrestricted 22–27 candidate interval is unchanged.

The 25 November 2026 [Evidence Press candidate](https://evidencepress.org/releases/which-numbers-are-independence-roots/) gives the separate independence-number-six target bounds 833–4,293. The [preceding construction](golden-alpha6-agent4.md) improved the upper bound to 2,376; the construction here improves it further to **2,052**, using shared clique blocks and partial neighborhoods. This is a restricted upper-bound improvement, not an optimality claim.

## Explicit complement graph

All vertices not described below are isolated in the complement graph H. Write B(l,r,e) for a bipartite graph on specified independent parts of sizes l,r with exactly e cross edges. The clique polynomial of such a graph is 1+(l+r)x+e x². Join means add every edge between two disjoint graphs.

1. Make a six-clique block J, the join of K_(3,3), K_(3,3), and B(4,4,13). Label the parts of the three factors A,B; C,D; E,F respectively. The 4-by-4 factor omits exactly the cross pairs (0,0), (0,1), (1,2), with zero-based row/column coordinates.
2. Make a second block L, the join of B(7,8,4) and B(17,19,319). The size-eight part of the small factor contains A; all other vertices of that factor are new. Its four edges are a star from the first vertex of the size-seven part to any four vertices of the size-eight part. The large factor has rows R_0,...,R_16 and columns S_0,...,S_18, with the first four rows E and first four columns F. It is complete bipartite except for the four pairs (0,0), (0,1), (1,2), (14,0).
3. Identify the indicated overlap A union E union F between J and L; retain their edges and add no edges between their exclusive vertices.
4. Adjoin a vertex p adjacent to the first vertex of the size-seven part of the small factor, to rows R_0,...,R_13, and to columns S_2,...,S_18; it has no other neighbors. Adjoin a vertex q adjacent only to rows R_1,...,R_16 and every column S_0,...,S_18. In particular p,q are nonadjacent.
5. The graph so far has 62 vertices. Adjoin 1,990 isolated vertices, and let G be its graph complement.

The two blocks have exactly the common induced subgraph A joined to the original 4-by-4 factor. Because there is no edge between their exclusive vertices, every clique of their union lies in at least one of the blocks. Thus their clique polynomials add with the intersection subtracted.

## Exact coefficients

The six-clique block has polynomial

    J=(1+6x+9x²)^2(1+8x+13x²)
     =1+20x+163x²+696x³+1647x⁴+2052x⁵+1053x⁶.

The other block and the intersection have polynomials

    L=(1+15x+4x²)(1+36x+319x²)
     =1+51x+863x²+4929x³+1276x⁴,
    A_overlap=(1+3x)(1+8x+13x²)
     =1+11x+37x²+39x³.

The selected bipartite neighborhood of p contains 31 vertices and 237 edges: a 14-by-17 rectangle with only the missing pair (1,2) inside it. The one full-attachment neighbor of p is adjacent to every vertex of that rectangle, so the cliques containing p contribute

    x(1+x)(1+31x+237x²)
     =x+32x²+268x³+237x⁴.

The selected bipartite neighborhood of q contains 35 vertices and 302 edges: a 16-by-19 rectangle with missing pairs (1,2),(14,0). Its contribution is

    x(1+35x+302x²)=x+35x²+302x³.

No clique contains both p and q. Adding these two contributions to J+L-A_overlap gives

    1+62x+1056x²+6156x³+3160x⁴+2052x⁵+1053x⁶.

The isolated vertices contribute only 1990x. Therefore

    I_G(x)=C_H(x)
          =1+2052x+1056x²+6156x³+3160x⁴+2052x⁵+1053x⁶
          =(1+3x²+x⁴)(1+2052x+1053x²).

The leading coefficient is positive, so alpha(G)=6, and the factor gives the four roots ±i phi and ±i/phi. Because H has isolated vertices, G is connected.

## Construction method and scope

With independence number six, the quartic quotient forces c5=n, c3=3n, c2=c6+3, and c4=3c6+1. Earlier disjoint-block constructions spent edges on separate triangle-producing factors. Sharing an induced block between the six-clique-rich and four-clique-rich parts saves those edges exactly. Moreover a vertex with a partial bipartite neighborhood and one full-attachment neighbor supplies a freely tunable fourth-clique term equal to the selected number of bipartite edges, avoiding the divisibility constraint of a complete join. A second partial attachment supplies residual triangles without any new four-cliques. The search enumerated joins of three bipartite factors and these shared/partial constructions, with exact rectangle-capacity checks to realize the proposed edge counts. It was heuristic as a global optimization; no lower bound follows from missed candidates.

The [standalone checker](../sims/golden_alpha6_glued_agent4.py) constructs every active adjacency, directly enumerates cliques (rather than relying on the block identities), pads the isolated vertices and checks the integer convolution. Local output:

    PASS: 2052 vertices, alpha=6, exact clique vector [1, 2052, 1056, 6156, 3160, 2052, 1053]

The companion [joint normalized clique-count lower bound](golden-alpha6-joint-bound-agent4.md) gave 1632–2052. The [colored-shadow refinement and partial fourth-part construction](golden-alpha6-colored-partial-agent4.md) now improve this to 1730–1863. The preceding 2376 construction remains valid but is superseded as the best upper bound. No original-solution count increment.
