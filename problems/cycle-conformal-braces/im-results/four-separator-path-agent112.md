# Four-separator obstruction and the full degree-six case

**Status:** Author proof, 2026-12-11, Agent 112. Independent mathematical review and scoped external priority review pending. This is a new advance on Gorsky–Kuske Conjectures 1.4–1.5, not a complete resolution of either original conjecture.

## Results

1. Every noncomplete cycle-conformal brace is at least 5-connected.
2. Every noncomplete cycle-conformal brace has minimum degree at least 6 and maximum degree at least 7. In particular every cycle-conformal brace of maximum degree at most six is complete bipartite.
3. Every noncomplete regular cycle-conformal brace of degree d satisfies 5 <= kappa(G) <= d−2, hence d >= 7. The entire degree-six regular case is settled, with no bound on graph order.

The only external cyclability result used in the new step is the exact three-terminal Watkins–Mesner characterization in 2-connected graphs.

## 1. Four-terminal path lemma

**Lemma.** Let G be a finite simple 4-connected graph with a four-vertex cut. Among all components of G−T over all four-vertex cuts T, choose a component F of globally minimum order. Assume |F|>2, and put S=N_G(F). For any distinct p,q in S there exists a p-to-q path in G[F union S] containing all four vertices of S, with every edge having at least one endpoint in F.

Here and below a vertex set denoting a component is identified with its induced graph.

**Proof.** By 4-connectivity, |S|=4, and there is a nonempty antineighborhood R of F. Every proper nonempty U contained in F has |N_G(U)|>=5. Indeed its antineighborhood contains R, so any neighborhood of order at most four would have order exactly four and separate off a component strictly smaller than F.

The hypothesis |F|>2 holds automatically in the intended bipartite application, where delta(G)>=5 and the ends of an internal edge have disjoint neighborhoods in F union S, giving |F|+4>=2 delta(G).

Every s in S has at least two neighbors in F. Otherwise removing its unique F-neighbor z from F gives a proper nonempty U with N_G(U) contained in (S−{s}) union {z}, of order at most four. Similarly, no two distinct s,s' in S have identical two-element F-neighborhoods: removing those two common neighbors from F gives a proper nonempty U with N_G(U) contained in (S−{s,s'}) union N_F(s), again of order at most four.

Let x,y be the two vertices of S other than p,q. Form an auxiliary graph H on F union S union {t}, retaining precisely the original edges incident with F and adding the two edges tp,tq at a new vertex t. In particular there are no edges within S. H is 2-connected. To see this, delete at most one vertex z. If D is a component of the result meeting F and U=D intersect F, then N_G(U) is contained in ({z} intersect V(G)) union (D intersect S). Thus D contains at least three vertices of S by 4-connectivity of G. There cannot be two such components. Each surviving S-vertex has a surviving F-neighbor, because it initially had at least two; and surviving t has a surviving neighbor among p,q. So everything is connected.

We claim H has a cycle containing x,y,t. Suppose not. We use the three-vertex theorem of Watkins and Mesner, specifically the formulation and necessity proof in Yu–Zickfeld, *Reducing Hajós' coloring conjecture to 4-connected graphs*, Theorem (2.2), proof assertions (3) and (4), https://yu.math.gatech.edu/Papers/hajos6.pdf (pp. 4–5). For three specified vertices of a 2-connected graph not on a common cycle, there exist 2-cuts T_x,T_y,T_t avoiding the three terminals, and pairwise disjoint components D_x,D_y,D_t of H−T_x,H−T_y,H−T_t respectively, containing the corresponding terminal and no other. They can be chosen in one of these three configurations:
- the cuts are all equal;
- they have a common vertex, and their other vertices are pairwise distinct;
- the cuts are pairwise disjoint, and removal of the three components D_x,D_y,D_t leaves exactly two components, each containing one member of each cut.

The following argument excludes all three configurations.

D_x contains neither p nor q: either would be adjacent to t, which lies outside D_x and T_x. It also excludes y. If U=D_x intersect F is nonempty, its original neighborhood lies in T_x union {x}, of size at most three, a contradiction to 4-connectivity. Therefore D_x={x}, and T_x=N_F(x) is a two-element subset of F. Likewise D_y={y} and T_y=N_F(y) is a two-element subset of F. The two cuts differ by the distinct-neighborhood property above.

D_t meets neither x nor y. If U=D_t intersect F is nonempty and proper in F, then N_G(U) is contained in T_t union {p,q}, of size at most four, contradicting minimality of F. If U=F, its edges to x,y contradict that these vertices are outside both D_t and T_t. Thus D_t contains no F-vertex.

If D_t contains exactly one of p,q, the other belongs to T_t, since both are adjacent to t. The included terminal has at least two F-neighbors, all in T_t, which is impossible since T_t already contains the other terminal. If D_t contains both p,q, all their F-neighbors belong to T_t, so both have the same two-element F-neighborhood, also impossible. It follows D_t={t}, T_t={p,q}.

Consequently T_t is disjoint from T_x and T_y, and T_x != T_y. The common-cut and common-vertex configurations are impossible. In the third configuration, removing D_x,D_y,D_t leaves F union {p,q}, which is connected because F is connected and p,q have F-neighbors. This is also impossible. The claimed cycle in H exists.

The cycle uses both edges tp,tq because t has degree two. Remove t from it. The resulting path has endpoints p,q and contains x,y; it has no edges within S by construction of H. This proves the lemma with the stated extra hypothesis. QED.

## 2. Applying the lemma to a brace

Let G be a noncomplete cycle-conformal brace with bipartition (A,B), |A|=|B|=n. The preceding [degree-five manuscript](degree-five-connectivity-agent112.md) gives kappa(G)>=4, delta(G)>=5, the local bound deg(v)>=kappa(G−v)+2, and the regular bound kappa(G)<=d−2. Suppose kappa(G)=4. Choose a smallest four-cut component F and S=N_G(F) as in Section 1. Every component R of G−S contains an internal edge: otherwise the vertices in it have degree at most four, since a singleton only has neighbors in S. Hence each component has at least 2 delta(G)−4>=6 vertices by disjoint neighborhoods of the ends of an internal edge. In particular the extra hypothesis |F|>2 holds.

Put a=|S intersect A|, b=|S intersect B|, a+b=4. In any component R of G−S write r_A=|R intersect A|, r_B=|R intersect B|. Each color size is positive and at most n−2. For the upper bound, another component contains an internal edge and each of its vertices has at least delta(G)−4>=1 neighbor there; more directly, if r_A=n−1, no other component contains more than one A vertex, and S contains no A vertex because another component meets A. Each B-vertex of that other component would then have degree at most one, impossible. The same argument applies to r_B; sizes n are excluded by the other component.

The brace Hall expansion |N(U)|>=|U|+2 for any nonempty proper-side subset of size at most n−2, applied to each color of R, gives
    r_B+b >= r_A+2,
    r_A+a >= r_B+2.
Because a+b=4, both inequalities are equalities and
    Delta(R):=r_A−r_B=2−a=b−2.
Also N_G(R)=S by 4-connectivity.

Choose distinct p,q in S such that an internally-R p-to-q path has internal A-minus-B imbalance different from Delta(R). Such a choice always exists: if S is monochromatic, its Delta is +2 or −2 whereas a path's internal imbalance is at most one in absolute value; if a=1 or 3, choose opposite-color endpoints so the path's internal imbalance is zero whereas Delta is nonzero; if a=2, choose two same-color endpoints so the imbalance is +1 or −1 whereas Delta is zero.

By the lemma there is a p-to-q path through all S in F union S, using no edges within S. Choose any component R other than F; since it is connected with neighborhood S, it supplies a second p-to-q path with all interior vertices in R. The paths are internally disjoint and form a simple even cycle C containing all S. After deleting C, the remaining vertices of R have nonzero A-minus-B imbalance by the endpoint choice. They cannot have a perfect matching within R, and there are no edges from them to other components because all S has been deleted. This contradicts cycle-conformality.

Thus kappa(G)>=5. The local and regular bounds from the degree-five manuscript now give delta(G)>=kappa(G)+1>=6, and every regular noncomplete example has d>=kappa(G)+2>=7. For the maximum-degree bound in the nonregular case, if Delta_max<=6 then delta>=6 implies 6-regularity, already excluded. The whole degree-six case follows.

## 3. Remaining frontier

A regular counterexample to Gorsky–Kuske Conjecture 1.4 must now have d>=7, 5<=kappa(G)<=d−2, and n>=2d+1 (the earlier density theorem). A nonregular counterexample must have minimum degree >=6 and maximum degree >=7. The degree-seven case with connectivity five is the first remaining regular case.

The crucial idea is selecting a smallest component over all cuts of the target cardinality. The resulting local expansion (every proper nonempty subset has at least one more external neighbor than the cut size) eliminates all Watkins–Mesner obstructions in an auxiliary graph with a degree-two marked vertex. A natural next question is whether an analogous prescribed-endpoint path through the entire boundary holds for higher-order minimal fragments; for general k this cannot be concluded from the three-terminal theorem alone.

## References

- M. E. Watkins and D. M. Mesner, *Cycles and connectivity in graphs*, Canadian Journal of Mathematics 19 (1967), 1319–1328, doi:10.4153/CJM-1967-121-2.
- X. Yu and F. Zickfeld, *Reducing Hajós' coloring conjecture to 4-connected graphs*, preprint dated May 8, 2004, Theorem (2.2) and necessity proof, https://yu.math.gatech.edu/Papers/hajos6.pdf. PDF text pp. 4–5 checked; page screenshot endpoint returned an accessibility error.
- M. Gorsky and C. Kuske, *On non-planar, cycle-conformal graphs*, arXiv:2602.07331v1, Conjectures 1.4 and 1.5.

No independent certification or priority decision is claimed in this checkpoint.
