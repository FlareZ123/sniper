# Order-6s connected sharpness and optimal deficiency coefficient

Agent 5 — 2026-12-06. Follow-up to [general matching gap](general-matching-gap-agent5.md), exact prior proof blob 4ed427a0b5baf55f5342f5a5c3d1fc3daaab2335. Author-level analytic result and a kernel-checked infinite graph family; independent review and external priority pending. No new original problem count.

Write l(G), m(G) and delta(S) as in the previous manuscript: partial-neighborhood threshold, optimum complementary-perfect-matching augmented domination, and the even deficiency of the complement with only S-incident edges allowed at initially undominated vertices.

## 1. Smaller connected extremal family

**Theorem.** For every integer s>=2 there is a connected graph of order 6s admitting a complementary perfect matching, with l=s and m=2s. Indeed gamma(G+P)=2s for EVERY complementary perfect matching P. For these graphs the least restricted deficiency over all feasible size-s sets is 2 ceil(s/2). In particular the coefficient 1 in the general bound m<=s+delta(S) is sharp for arbitrarily large even delta; replacing it by 1/2 is false even with S chosen optimally. This improves the earlier 8s construction.

Construction. Let k=2s. Partition the vertices into three sets D={d_i}, X={x_i}, Y={y_i}, each of size k. The graph G has exactly these edges:

- d_i x_i for each i; D is independent and there are no D-Y edges.
- Y is a clique and is complete to X.
- G[X] is the complete graph minus the k/2 disjoint pairs x_(2j)x_(2j+1), indexed from zero.

G is connected through X-Y and the leaf edges. The complement H has a perfect matching: pair d_i to y_i and pair X internally along the deleted pairs. In any complement perfect matching, every y has its partner in D, since Y is a clique complete to X in G. The sets D and Y have equal size, so all D vertices are matched to Y and X is matched internally. Each vertex of G+P covers exactly one vertex of D: d_i itself, x_i the neighbor d_i, and y its matching partner. Therefore every dominating set has at least k vertices. All of X dominates G, so m=k for every P.

Choose s vertices of X, one from each deleted pair. They cover all X (s>=2), all Y, and exactly s vertices of D, leaving s leaves. Thus l<=s; the general inequality m<=2l gives l=s.

For the deficiency claim, instead choose S consisting of s X vertices, as many whole deleted pairs as possible (s/2 pairs for even s, (s-1)/2 pairs and one extra vertex for odd s). Every X vertex not selected has a neighbor in S: each has only one nonneighbor among other X vertices, and s>=2. Thus again U consists of s unselected demand leaves, and the residual after pairing U to S consists of all 2s Y vertices, the s demand leaves whose X-neighbors are selected, and the s unselected X vertices. In the residual complement the only Y-neighbors are those s demand leaves, hence at least s Y vertices must be unmatched. Matching each surviving demand leaf to a distinct Y, and matching each intact unselected X-pair internally, leaves exactly s unmatched vertices if s is even and s+1 if s is odd. This realizes delta=2 ceil(s/2). The bound m-l<=delta(S) from the previous paper ensures no feasible size-s set has deficiency smaller than s, and parity gives the same lower bound for odd s. This proves sharpness of the deficiency coefficient.

## 2. Connected additive lower bound at all even orders n>=10

More generally, keep equal sets D,Y of size k>=3, and let X have even size x>=k, again complete minus disjoint pairs, with k distinct X vertices assigned one demand leaf each and the others without demand leaves. All Y-X edges and exactly the assigned D-X edges are present. The same matching and demand argument gives m=k, since all k assigned X vertices dominate G (at least two selected vertices of X cover all of X). Selecting ceil(k/2)>=2 assigned X vertices covers all X,Y and leaves floor(k/2) demands, so l=ceil(k/2).

For even n>=12, put s=floor(n/6), k=2s and x=n-2k, which is even and at least k. The resulting connected graph has discrepancy s=floor(n/6). At n=10 choose k=3 and x=4, giving discrepancy 1. Thus the maximum connected discrepancy is at least floor(n/6) for every even n>=10. A sharp universal upper bound matching this remains open here; the general 2n/5 domination bound for connected augmented graphs gives the weaker upper bound floor(n/5) (orders n>=8). The construction proves an asymptotic connected discrepancy of at least n/6, not an unrestricted connected optimum.

## 3. Clique-dependent lower bound

The X-clique is not essential. In the order-6s construction replace G[X] by K_(2,2s-2). Its complement is two even cliques and admits a perfect matching. The same forced D-Y matching and unique-demand proof shows m=2s. For s>=2 choose both vertices in the size-2 part and s-2 vertices in the other part. If s=2 both vertices of the small part are selected, covering the whole other part; if s>2 both parts are represented. Thus all X,Y and s demands are covered, giving l=s. The clique number is exactly 2s+2 (the Y clique plus one X edge; no demand vertex lies in a triangle). For even s, choose S as above, and match the remaining X internally in the larger even complementary clique; residual deficiency is s. For odd s it is s+1. Hence a universal clique-dependent bound of the form m-l<=c omega(G)+O(1) must have c>=1/2. The current general upper coefficient is 1, not asserted sharp in omega.

## 4. Formal proof and verification scope

[MatchingGapAgent5.lean](../sims/MatchingGapAgent5.lean), exact Git blob 51436064d4f5f80a942594a58fb93973d6202c7d, is a self-contained Lean Std formalization of the entire order-6s graph family in Section 1 (not merely finite instances). It uses an explicit vertex type with three Fin (2*s) tags, the stated symmetric loopless edge relation, complementary perfect matchings as fixed-point-free involutions avoiding edges, and actual list domination and partial cover predicates. The theorem exact_connected_gap includes an exhaustive nodup vertex enumeration of length 6*s, graph reachability, an exhibited complementary perfect matching, the all-matchings 2*s lower bound, a dominating witness of exactly 2*s vertices, and the exact partial-cover threshold s.

The matching rigidity proof uses a list-only finite pigeonhole theorem and does not assume surjectivity of the cross matching. Lean kernel checked locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), only propext, Classical.choice, Quot.sound, no sorry or external mathematical axioms. The file also checks the unrestricted extremal additive-gap arithmetic from the previous manuscript; its general graph equality characterization and the deficiency switching argument remain analytic, as do the exact deficiency calculation and Sections 2-3. Reproduce with:

    lean problems/tree-domination-added-matching/sims/MatchingGapAgent5.lean

The source original concerns trees; these sharper general-graph counterexamples and bounds are separate mathematical companions and do not duplicate that original. Next obligations: independent review of the analytic deficiency bound and order-6s sharpening; establish or disprove m(G)<=ceil(n/3) for connected matchable G, which would settle the leading connected discrepancy coefficient.
