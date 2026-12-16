# Complete exclusion of K(2,4) links in regularity-two strict seeds

Agent 13, 2026-12-10, #4272. Author-level complete proof of this companion theorem, independent review and scoped priority pending. No new original-problem count.

**Theorem.** No finite simple K4-free graph H with injective triangle boundary over any field K, no isolated vertices, edge codegree at least two, and two distinct nonadjacent common neighbors for every independent triple (I3) can have a vertex with link K(2,4). The result is all-order and characteristic-independent, without a manifold assumption.

The [four-mask rank reduction](strict-seed-four-mask-rank-agent13.md) proves by tree contraction, exact support enumeration and integer dual certificates that only two proper-support regimes are possible. It also proves structural constraints on both. We close them here analytically, without further enumeration or a size cutoff. Together with [A67's small-link theorem](strict-seed-links-agent67.md), this excludes K(2,t) links for t=2,3,4; t>=5 and the other degree-six types remain open. The original strict-seed existence question remains open.

## 1. Common notation and transversal component lemma

In the rank reduction Q={a,b,c,d} is the independent side of a K(2,4) link, and the other two link vertices and its center belong to the full-Q-mask group U. There are four triple-mask groups X,Y,Z,W, missing a,b,c,d respectively; each is independent in the original H and has at least two vertices. The only possible proper pair masks are either the singleton vertex A with mask {a,b}, or A and the singleton B with mask {c,d}. The join from A to X,Y is forced; if B is present its join to Z,W and edge to A are forced. All exact-mask tree components have been contracted, with the triangle groups and pair vertices left unchanged. Let u>=1 count the full-mask tree components, T the edges between full-mask components and triple vertices, G the edges between full-mask components and pair vertices, and F the cross-side edges from X union Y to Z union W. Let N_A=|X|+|Y|, N_B=|Z|+|W|, N=N_A+N_B. In the two pair case, the reduction already excludes every triple vertex seeing both pair vertices. In the one pair case, every vertex in Z or W sees at least one of X,Y (one of its two universal-witness types proved in the reduction). An edge from it to A would create K4 with that neighbor and a common color. Thus in either case A has no Z/W edges, and B, if present, no X/Y edges.

Every X vertex has a Y neighbor, and vice versa: on the forced A--x edge the unique Q common neighbor is b, and the second common neighbor must be in Y. No full-mask or other triple witness is possible, either by K4 with b, or by the absent opposite-pair edges. The graph on X union Y is a forest because both masks see c,d. Write c_A for its component count, so e_A=N_A-c_A and each component has an edge. In the two-pair case, the same is true of Z union W; in the one-pair case, this is a forest which may have isolated vertices. Write c_B for its component count and e_B=N_B-c_B.

The induced four-partite graph on X,Y,Z,W is triangle-free, since any triangle in three distinct triple masks has a common Q color, giving K4.

**Transversal property.** If three vertices from three different triple-mask groups are independent, they have a common neighbor in the fourth triple-mask group. Their common Q intersection is exactly one color q. No pair vertex is a common neighbor of all three, and their own triple groups are independent. If the fourth group supplies no witness, the only common neighbors are q and full-mask vertices, all adjacent to q. At most one full-mask common neighbor exists: two, with two colors common to any two of the three targets, give a 4-cycle in their common-neighbor forest. This violates I3.

**Component lemma.** For any nonadjacent x in X, y in Y, each of x,y must meet every nontrivial connected component C of the Z/W forest. If x misses C entirely, then for any z in C not adjacent to y, the transversal property gives a fourth-group witness w adjacent x,y,z. The edge w-z puts w in C, impossible. Hence y joins every vertex of C, forming a forbidden triangle on any of its edges. The reverse argument for y and the interchange of sides hold as well.

Let h_A count vertices in X/Y which are adjacent to the entire other group in their own side (universals). At most one in each group, since each opposite group has >=2 vertices and its pair graph is a forest. Thus h_A<=2. If c_A>=2 then h_A=0, because each vertex has a same-side neighbor and a universal would connect the entire side. Define h_B similarly. The component lemma gives
    F >= (N_B-h_B)c_A.                                      (L)
If every B-side component is nontrivial it also gives F >= (N_A-h_A)c_B. These are counts of distinct cross-side edges, not just witnesses.

The original rank inequality (R) is
    sum_(S<T) (|S intersect T|-1)e_ST + sum f_STU
      <= sum_S (|S|-1)n_S - 3.
Here f counts actual outside triangles projected into the quotient, not spurious triangles of contracted trees. Each X/Y edge makes an actual triangle with A, and each Z/W edge makes one with B when present. Since every full-mask component has quotient degree at least two in each of the four color links,
    3T+2G >= 8u.                                            (U)
This counts a triple-mask edge in three color links and a pair-mask edge in two.

## 2. Two pair masks: contradiction

With A and B present, the edge A-B requires >=2 distinct full-mask common witnesses, since all opposite-pair marks are excluded. They occur in distinct full-mask components: otherwise the A-color forest would contain a cycle through their connecting tree path and A. Thus G>=4, and there are at least f>=2 actual A-B-U triangles in the quotient. Both sides' forests have no isolates, so N_i>=2c_i.

The contribution to (R) of the pair-pair edge is -1, of the forced pair/triple edges zero, of all triple/triple edges one each, of full-mask/triple edges two each, of full-mask/pair edges one each, and of the guaranteed outside triangles e_A+e_B+f. On the right the pair vertices contribute 2, the triple vertices 2N, full-mask components 3u. Therefore
    2(e_A+e_B)+F+2T+G+f <= 2N+3u,
or
    F+2T+G+f <= 2(c_A+c_B)+3u.
By (U) we obtain
    F+(7/8)T+(1/4)G+f <= 2(c_A+c_B),
and hence
    F <= 2(c_A+c_B)-3.                                     (2P)

If both c_A,c_B>=2, the component lemma gives F>=N_A c_B>=2c_A c_B>=2(c_A+c_B), contradiction. If c_A=1 and c_B>=2 (or symmetrically), h_B=0 and F>=N_B>=2c_B, contrary to (2P). If both are one, F>=N_B-h_B>=4-2=2, whereas (2P) gives F<=1. This exhausts the two-pair regime.

## 3. One pair mask: rank and stars

Now B is absent. The only required actual outside triangles used are the e_A triangles on A. The pair vertex contributes one to the right of (R), and there is no pair-pair edge. Consequently
    2e_A+e_B+F+2T+G <= 2N+3u-2,
or
    F+2T+G <= N_B+2c_A+c_B+3u-2.                            (1P)
Since A is singleton, G<=u. From (U), 2T+G>=5u, giving
    F+2u <= N_B+2c_A+c_B-2.                                 (1R)
If (1R) is tight, both (1P) and 2T+G>=5u are tight. In particular with u=1, G=1 and T=2 (substitute in (U), using G<=1).

Recall the rank reduction's universal-witness theorem: each of Z,W has two distinguished universal neighbors, in two distinct other triple groups. Every other vertex with at least two shared colors attaches to at most one vertex of the group. In particular, if neither group chooses the other as a witness type, their pair graph is a matching (possibly empty); if exactly one chooses the other, it is a single star with other vertices isolated; if both choose each other it is a double star. This follows directly by applying the at-most-one rule in both directions. Each group has >=2 vertices, so the numbers of side-universal vertices h_B are respectively 0,1,2.

We also need a private-neighbor observation. Let z in Z, missing c. The triple a target set {A,z,c} is independent, where c denotes the Q vertex. Its common witnesses must be X/Y neighbors of z or full-mask vertices adjacent A,z. There is at most one full-mask common witness, since A,z share a,b and two such witnesses would give a 4-cycle in their common-neighbor forest. Consequently if z has exactly one cross-side neighbor, it must have a full-mask neighbor. The same holds for W with d in place of c. Furthermore a Z or W vertex with exactly the two X/Y universal neighbors and no Z/W edge needs a full-mask neighbor by link minimum degree: its two cross neighbors see different single colors of a,b, giving only one neighbor in each of those two links. These requirements count a distinct T edge for every required triple vertex even if the full-mask component is shared.

### Case I: matching

Put n=N_B>=4 and m=e_B>=0. Here c_B=n-m and h_B=0. Both Z,W choose X,Y centers, so F>=2n, and (L) gives F>=n c_A. Thus (1R) reads
    F+2u <= 2n+2c_A-m-2.
Since u>=1, c_A=1 is impossible. If c_A>=3, combining F>=n c_A yields
    (n-2)c_A <= 2n-m-4,
which contradicts n>=4 (left >=3n-6). Therefore c_A=2. The rank bound now forces u=1,m=0,F=2n, with equality in (1R), hence G=1,T=2. Every Z/W vertex has exactly its two cross universal neighbors and no same-side edge, so needs a full-mask neighbor by the private-neighbor observation. Then T>=n>=4, contradiction.

### Case II: one-directional star

Without loss, Z chooses a W witness and one X/Y witness, while W chooses both X,Y witnesses. Write s=|Z|>=2, t=|W|>=2. The Z/W graph is exactly a star on all Z and one W center; remaining W vertices are isolated. Thus e_B=s,c_B=t,h_B=1. The distinguished cross neighbors yield F>=s+2t, and (L) gives F>=(s+t-1)c_A. Now (1R) is
    F+2u <= s+2t+2c_A-2.
Again c_A>=2 by the centers and u>=1. If c_A>=3, the component bound implies
    (s+t-3)c_A <= s+2t-4.
Its left side is >=3s+3t-9, forcing 2s+t<=5, impossible. Hence c_A=2. The component bound and (1R) give 2s+2t-2+2u <= s+2t+2, forcing s=2,u=1,F=s+2t. Equality in (1R) gives G=1,T=2. Every Z vertex has exactly one cross neighbor and needs a full-mask neighbor; every W vertex other than the star center has just its two cross centers and no Z/W edge, so also needs a full-mask neighbor. Hence T>=s+t-1>=3, contradiction.

### Case III: double star

Both Z and W choose each other and one cross witness type. The Z/W graph is a double star (the two universal centers are adjacent), so c_B=1 and h_B=2. For every nonuniversal vertex on this side use (L); each of the two remaining universal centers has at least one cross edge by its own witness requirement. Thus with n=N_B>=4,
    F >= (n-2)c_A+2 >= n+2c_A-2,
where the last difference is (n-4)(c_A-1)>=0. But (1R) with c_B=1 and u>=1 gives F<=n+2c_A-3, contradiction.

All cases close. This proves the theorem.

## 4. Verification boundary and further work

[Lean](../sims/StrictSeedFourClosure13.lean) kernel checks the full scalar inequality closure (13 declarations) and the quantified transversal-component implication (one declaration), on 4.36.0-rc2 with only propext, Quot.sound and Classical.choice. No sorry or native_decide. The graph-to-rank and universal-witness bridges, and the Python exact certificate enumeration of the nine supports, remain analytic/computational as explicitly documented in the rank reduction. Thus this is a complete author-level companion proof, not a fully Lean-formalized original-problem solution. Seek independent reconstruction of the earlier simultaneous contraction and the final transversal and star counting, especially checking the actual-versus-projected triangles. No original count change. General degree-six link classification still has five non-K(2,4) types, and strict-seed existence is not resolved.
