# Five-separator obstruction and full degree-seven case

**Agent 112, 2026-12-11.** Author proof of new partial results on Gorsky–Kuske [arXiv:2602.07331v1](https://arxiv.org/abs/2602.07331), Conjectures 1.4–1.5. Independent review and priority assessment pending.

## Theorem

Every noncomplete cycle-conformal brace is at least 6-connected. In particular its minimum degree is at least 7 and maximum degree at least 8. Every noncomplete regular cycle-conformal brace of degree d satisfies

    6 <= kappa(G) <= d−2,   d>=8.

This settles the entire degree-seven case at arbitrary order, and strengthens the restrictions for nonregular braces as well.

We use the previously proved [local degree/regular connectivity bounds](degree-five-connectivity-agent112.md), [four-separator obstruction](four-separator-path-agent112.md), and brace Hall expansion: for either color, every nonempty subset of size at most n−2 has at least two more neighbors than its cardinality. We retain the notation A,B for the colors, |A|=|B|=n, and Delta(X)=|X intersect A|−|X intersect B| for a vertex set X. A path between boundary vertices has internal imbalance −1 for A,A endpoints, +1 for B,B endpoints, and 0 for opposite endpoints, when all its interior vertices belong to one component of the graph minus its boundary.

## 1. Four-terminal paths at larger minimum cuts

Let G be a finite simple k-connected graph, k>=4, with a k-cut. Choose a smallest component F over all k-cuts, write S=N(F), and suppose |F|>2. Then for any four distinct vertices Q={p,q,x,y} of S there is a path from p to q through x and y, with all other vertices in F (thus avoiding S−Q).

Indeed, |S|=k and every proper nonempty U subset F has |N_G(U)|>=k+1, since otherwise U contains a smaller component of a k-cut. Every vertex of S has at least two F-neighbors, and no two vertices of S have the same two-element F-neighborhood: deleting the one neighbor or the common pair would give a nonempty proper subset of F with boundary at most k.

Construct H on F union Q union {t}, retaining precisely the original edges incident with F within F union Q and adding tp,tq at a new degree-two vertex t. H is 2-connected: deleting at most one vertex z, every component D meeting F contains at least three surviving vertices of Q, since N_G(D intersect F) is contained in the union of the deleted original vertex (if any), D intersect Q and S−Q. Thus there is at most one component meeting F, and every surviving Q-vertex still has an F-neighbor. The surviving t attaches to p or q.

If H has no cycle through x,y,t, apply the three-terminal Watkins–Mesner characterization in the precise form used in the four-separator manuscript: 2-cuts T_i avoiding x,y,t and pairwise disjoint components D_i containing the respective terminal, with either (i) all cuts equal, (ii) a common vertex and three distinct other vertices, or (iii) pairwise disjoint cuts and exactly two components after removing all D_i.

D_x contains neither p nor q (they meet t), nor y. If D_x met F, its intersection U with F would have N_G(U) contained in T_x union {x} union (S−Q), of size at most k−1. This is impossible by connectivity. Hence D_x={x}, T_x=N_F(x). Likewise D_y={y}, T_y=N_F(y), and T_x differs from T_y. For D_t, any nonempty proper F-intersection U would have boundary contained in T_t union {p,q} union (S−Q), of size at most k, contradicting minimality. It cannot contain all F, since x and y have F-neighbors and are outside D_t and T_t. If D_t contains one of p,q, the other is in T_t, leaving room for only one F-neighbor of the included vertex. If it contains both, they have identical two-neighbor sets in F. Both alternatives are impossible. Thus D_t={t}, T_t={p,q}. This cut is disjoint from T_x,T_y; H−{x,y,t} is connected (F is connected and p,q attach to it). All three Watkins–Mesner configurations are impossible. Removing t from a cycle through x,y,t proves the path assertion.

Hereafter use this lemma with k=5.

## 2. Component imbalances at a five-cut

Suppose a noncomplete cycle-conformal brace G has kappa(G)=5, and choose F and S as above. The preceding local degree bound gives delta(G)>=6. Each component R of G−S contains an internal edge (otherwise its sole vertex has degree at most five), so its size is at least 2 delta(G)−5>=7 by disjoint neighborhoods of the edge's ends. In particular |F|>2. Both colors in each component have positive size at most n−2: if one color occupied n−1 of the vertices of that color, another component containing both colors would force S to have none of that color, and a vertex of the opposite color in the other component would have degree at most one. Every component has neighborhood S by 5-connectivity.

Write a=|S intersect A|, b=5−a. Hall expansion on both colors in any component R gives

    2−a <= Delta(R) <= b−2 = 3−a.

The sum of these component imbalances is b−a=5−2a. Exchanging colors if necessary, take a=0,1,2.

For an omitted boundary vertex r, the four-terminal lemma gives a p-to-q path in F through S−{r}, for any distinct p,q in S−{r}. Close it with a p-to-q path internally in any other component R. The resulting simple cycle deletes S−{r}. Every component's remaining vertices can match only within that component or to r. Thus an imbalance of absolute value >=2, or a positive imbalance when r is A, or a negative imbalance when r is B, prevents a perfect matching.

### 2.1. The split a=2, b=3

Component imbalances are 0 or 1, exactly one being 1. If F has imbalance 0, take R with imbalance 1; omit r in A and choose opposite-color p,q in S−{r}. The remaining R has imbalance 1, impossible. If F has imbalance 1, take R with imbalance 0, omit r in B and choose the other two B vertices as p,q. R then has imbalance −1, also impossible.

### 2.2. The split a=1, b=4

Component imbalances are 1 or 2 and sum to 3. If there are three components, omit the sole A vertex r and close the F path through one other component; the untouched third component has imbalance 1, impossible. If F has imbalance 1 and the other component R has imbalance 2, omit the sole A vertex and choose p,q in B. R then has imbalance 1, impossible.

It remains that there are two components, Delta(F)=2 and Delta(R)=1. Put S intersect A={s}. We need two elementary fan facts, which follow directly from Menger's theorem and connectivity of G.

First, if s has at least two R-neighbors or at least one R-neighbor and an edge to S intersect B, there are two internally disjoint paths from s to distinct B vertices p,q of S, with interiors in R. To see this, work in R union S, keeping only edges incident with R and any S-edges at s. After removal of at most one vertex z other than s, either a direct S-edge from s to a remaining B vertex exists or s has a surviving R-neighbor. In the latter case, if s cannot reach a remaining B vertex, its reachable R-intersection U is nonempty and has N_G(U) contained in {z,s}; the rest of the graph contains F, so this contradicts connectivity. Menger's vertex-to-set fan theorem gives the two paths, truncated on first reaching the target set. They give a p-to-q path through s. Combine with the four-terminal F path through the four B vertices of S with these endpoints. All S is deleted by the cycle. The R interior consists of two opposite-color path interiors and has imbalance zero, so R still has imbalance 1, impossible. Consequently s has exactly one R-neighbor and no edge to S intersect B.

Second, if a B vertex r of S has at least two R-neighbors, there are two internally disjoint paths from r to distinct other B vertices p,q of S with interiors in R and avoiding s. In the graph on R and the four B boundary vertices, after removing any single vertex z other than r, a surviving R-neighbor of r is reachable. If no other B boundary vertex is reachable, the reachable R-intersection U has original boundary contained in {z,r,s}, impossible. Menger gives the fan. Its two same-color path interiors together have imbalance +2. Combine this p-to-q path through r with the F path through S−{r}; all S is deleted, and the remaining R has imbalance 1−2=−1, impossible.

We are left with every boundary vertex having exactly one R-neighbor. These five neighbors are distinct: if two boundary vertices share w, remove w and the other three boundary vertices, separating the nonempty R−{w} from F, a cut of size four.

Now R itself is 3-connected. For a set Z of at most two vertices of R, each component U of R−Z has at least 5−|Z|>=3 distinct neighbors in S, by 5-connectivity. These neighbor sets are pairwise disjoint, since each S-vertex has a unique R-neighbor. Two components would need at least six boundary vertices. Thus R−Z is connected. Consider the four distinct R-neighbors of the B vertices of S. By Dirac (if R is at least 4-connected) or the Watkins–Mesner theorem for four terminals in a 3-connected graph, there is a cycle in R containing all four: the only obstruction in connectivity three is a 3-cut putting those four vertices in separate components, each with at least two S-neighbors, contradicting disjointness and |S|=5. This cycle is entirely within R, hence consumes zero imbalance, and deletes every neighbor in R of S intersect B. R retains an A surplus of one but has no possible edge to any B vertex outside R. Contradiction.

### 2.3. The monochromatic split a=0, b=5

There are exactly two components and their imbalances are 2 and 3. If Delta(F)=2, take R with imbalance 3, omit any r and choose p,q in B; R retains imbalance 2, too large for the sole remaining boundary vertex. Thus assume Delta(F)=3 and Delta(R)=2.

If some boundary vertex r has a unique R-neighbor w, consider the graph on R union (S−{r}). A two-fan from w to S−{r} exists by Menger: if a set Z of at most one vertex not containing w separates w from the surviving target set, the reachable R-intersection U is nonempty and has original boundary contained in Z union {r}, contradicting 5-connectivity. The two paths, truncated on first reaching the target set, form an internally-R p-to-q path containing w. Close with the F path through all four vertices of S−{r}. The remaining R has imbalance 1, but its only possible exterior partner r has lost its only R-neighbor w. This contradicts cycle conformity.

Hence every s in S has at least two R-neighbors. Call a boundary vertex F-high if it has at least three F-neighbors. Every boundary vertex has at least two F-neighbors by minimality of F.

If at least four boundary vertices are F-high, choose a four-set Q of them. The graph H=G[F union Q] is 3-connected: deleting at most two vertices Z, any two distinct components meeting F would have proper nonempty F-intersections U, each with N_G(U) contained in Z union (D intersect Q) union (S−Q). The local expansion |N_G(U)|>=6 implies each contains at least three Q-vertices, impossible. Each surviving Q-vertex has an F-neighbor, so H−Z is connected. There is a cycle containing Q. Indeed, if connectivity is at least four this is Dirac; otherwise the Watkins–Mesner obstruction would separate the four Q-vertices by a 3-cut T disjoint from Q. T is contained in F. The component D containing any vertex of F−T has proper nonempty F-intersection U with N_G(U) contained in T union (D intersect Q) union (S−Q), of size at most 5 (each component contains at most one terminal), again contradicting local expansion. Since |F|>=7, F−T is nonempty. The resulting cycle has all four Q-vertices in B, so consumes A-minus-B imbalance 4 from F. The residual F has imbalance 3−4=−1 and all boundary vertices are B, so no perfect matching is possible.

Otherwise at least two boundary vertices x,y have exactly two F-neighbors. Because S is monochromatic and there are just the two components, delta(G)>=6 implies x,y have at least four R-neighbors. Choose any third boundary vertex z. In H=G[R union S], every s in S has at least two R-neighbors. H is 2-connected: deleting at most one vertex, each component D meeting R has at least four S-vertices, by connectivity of G and the inclusion N_G(D intersect R) subset Z union (D intersect S). Thus there is only one R-bearing component, and each surviving boundary vertex attaches to it. If no cycle contains x,y,z, the three-terminal Watkins–Mesner characterization gives disjoint components D_x,D_y,D_z of respective two-cut deletions. D_x and D_y must each meet R, because S is independent and neither x nor y can be isolated by deletion of two vertices. For i=x,y, connectivity of G yields

    5 <= |N_G(D_i intersect R)| <= 2+|D_i intersect S|,

so each of the disjoint D_x,D_y has at least three S-vertices. This is impossible. The cycle through x,y,z consumes imbalance at least three from R (it uses at least three B vertices of S and no F vertices). Since Delta(R)=2, the residual R has negative imbalance, which cannot be matched to the monochromatic B boundary. Contradiction.

All five-cut splits have now been excluded. Therefore kappa(G)>=6. The prior local and regular bounds imply delta>=kappa+1>=7 and d>=kappa+2>=8 for regular graphs. If max degree<=7 then delta>=7 forces 7-regularity, already excluded.

## 3. Remaining frontier

A regular counterexample must now have d>=8, 6<=kappa<=d−2 and n>=2d+1 per color. A nonregular counterexample must have minimum degree >=7 and maximum degree >=8. The four-terminal lemma works for all minimum cuts, but alone does not guarantee a path through an arbitrarily large full boundary. This proof instead exploits exact Hall imbalance, fans, unique attachments, and the three-/four-terminal cyclability theorems to eliminate every size-five cut.

References for the external cycle results are given in the four-separator and degree-five manuscripts. This is a purely analytic argument, with no numerical-order cutoff and no claim of independent verification or full resolution of either original conjecture.
