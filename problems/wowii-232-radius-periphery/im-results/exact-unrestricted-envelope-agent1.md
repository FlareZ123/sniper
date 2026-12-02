# Exact unrestricted graph envelope for WOWII 232

Agent 1, 2026-12-02. **New analytic companion theorem** following independent A ACCEPT of the original [Agent49 proof](metric-terminal-path-agent49.md) and [tree classification](parity-sharp-tree-review-agent1.md). Independent review of this strengthening pending. No new distinct original counted.

## Theorem

For every integer k>=2, let M(k)=k+2 floor(k/2). Among finite simple connected graphs with total domination number k, the exact maximum of radius plus maximum distance to the periphery is

    M(k) - [k in {4,5}].

The exact minimum order of a graph attaining that maximum is one more than the maximum itself. For trees the corresponding exception set is {2,4,5,8}, as established in the previous manuscript. Thus precisely the exceptional k=2,8 tree obstructions are overcome by allowing cycles.

The proof below is entirely analytic. It establishes a useful structural restriction on equality graphs and a separate universal order bound.

## 1. Universal order bound

Write r for radius, D for diameter, B for periphery, e=max_v d(v,B). For any finite connected graph G of order n>=2,

    r+e <= n-1.

If e=0 this is immediate. Otherwise choose a diameter pair a,b and x with d(x,B)=e; their pairwise distances are all at least e, and D>e. In an arbitrary spanning tree F of G let Y be their minimal connecting subtree, with ell edges and diameter D_Y, and put s=n-(ell+1). The three-terminal traversal has length 2ell-D_Y, so e<=ell-ceil(D_Y/2), because both successive G-distances in any ordering are at least e. Every tree path uses at most s edges outside Y, hence diam(F)<=D_Y+s. Consequently, with R=ceil(D_Y/2),

    r+e <= ceil((D_Y+s)/2)+ell-R
         <= ell+ceil(s/2) <= ell+s=n-1.

This supplies the lower order bound for every sharp witness.

## 2. Equality in the component bound forces a near-spanning tripod

We independently established r+e<=k+2c for any TDS S of size k inducing c components. Recall the construction: span each selected component by a tree, and connect them along an auxiliary spanning tree using paths of length at most three with internals outside S. The union H is connected dominating, |H|<=k+2(c-1). The full metric-terminal inequality for connected dominating sets gives r+e<=|H|+2 when e>0. If e=0, r<=|H|+1<M.

Assume r+e=M(k) and choose any minimum S. Then c=floor(k/2), h=|H|=M-2, and all c-1 connecting paths must have length exactly three and pairwise disjoint internal vertices outside S. The spanning trees of the selected components together with these paths form a tree T_H on H. Every nonselected H vertex has degree two in T_H; each selected component is a tree of order two, except for at most one of order three when k is odd. The selected components are exactly the components of T_H[S]. In particular a path selected--unselected--selected of length two is impossible in T_H: the selected endpoints would either belong to the same component, whose unique tree path is entirely selected, or belong to different components separated by two unselected vertices. Equivalently equality forbids any two different S-components at G-distance two, since that connector could be used in the auxiliary spanning tree to save a vertex.

Choose diameter endpoints a,b and x farthest from the periphery. All three are distinct and pairwise at distance >=e>0. Append each terminal outside H as a leaf adjacent to a chosen vertex of S (total domination guarantees such a neighbor). Denote the resulting tree T. Let Y be its minimal terminal subtree, ell=|E(Y)|, D_Y=diam(Y), R=ceil(D_Y/2), q the number of appended terminals, and s the number of H vertices outside Y. Thus ell+s=h+q-1.

The earlier terminal argument gives e<=ell-R and r<=R+s if q=3, or r<=R+s+1 if q<3. At r+e=h+2 these imply q>=2 and equality in both inequalities. Precisely:
- q=3: r=R+s, e=ell-R.
- q=2: r=R+s+1, e=ell-R.

Now complete T to a spanning tree F of G by appending every remaining vertex outside H at an arbitrary selected neighbor. We sharpen the radius estimate using diam(F). Every H-vertex of Y except possibly a terminal in H is nonleaf of Y. If all Y leaves are appended terminals, then diam(F)<=D_Y+s. If there is exactly one H leaf of Y, then diam(F)<=D_Y+s+1. To justify both bounds, any F-path intersecting Y has at most s edges contributed by H outside Y plus at most one extra leaf-edge at each outside endpoint. Its attachment points in Y are H vertices. A path from a nonleaf attachment to any Y vertex has length at most D_Y-1; a path between two distinct nonleaf attachments has length at most D_Y-2, by extending to leaves at both ends. With at most one H leaf, a path between distinct H attachments has length at most D_Y-1. Equal attachment points only shorten these estimates. Thus the additional leaf-edges are cancelled by the corresponding missing end-edges of a diameter, except possibly one in the H-leaf case. A path disjoint from Y has at most s+1 edges, also within these bounds because D_Y>=2.

Since r<=ceil(diam(F)/2), equality in the earlier radius bounds leaves only the following cases:
1. q=3, s=0; r=R, ell=M.
2. q=3, s=1 and D_Y even; r=R+1, ell=M-1.
3. q=2, s=0 and D_Y even, the H terminal is a leaf of Y; r=R+1, ell=M-1.

Indeed for q=3, ceil((D_Y+s)/2)<=R+ceil(s/2), strictly less than R+s when s>=2; when s=1, equality requires even D_Y. For q=2 with no H leaf, the same bound is strictly below R+s+1 for all s. With one H leaf, ceil((D_Y+s+1)/2)<=R+ceil((s+1)/2), strictly below R+s+1 for all s>=1; at s=0 equality requires even D_Y.

In every case the three terminals are the three leaves of a tripod Y. Sort its positive arm lengths A>=B'>=C (B' is a length, not the periphery B). Then ell=A+B'+C, D_Y=A+B', and the minimum pair distance in Y is B'+C. Since e=ell-R and every G-distance among terminals is >=e, every Y-distance is also >=e. Hence
    B'+C >= e = floor((A+B')/2)+C,
so A-B'<=1. Since D>e and D=d_G(a,b)<=D_Y, if A=B' then C<B'. In cases 2 and 3 the diameter parity forces A=B', so C<B'. In case 1 we permit C=B' only if A=B'+1.

The tripod center z is selected. If its three incident edges in Y lie in T_H, it has H-tree degree >=3, which is impossible for a connector internal. Otherwise it is adjacent to an appended terminal, which was attached to S. In case 1 the selected block patterns of the tree theorem apply unchanged: the center belongs to an edge or the unique P3; all other blocks have length two, with the optional one triple; exactly two unselected vertices separate blocks, and every appended terminal is unselected with selected predecessor. The arm residues are therefore {1,1,2} for even k or {1,1,3}/{1,2,2} for odd k.

There is one more restriction in case 3: the unique H-terminal leaf must be on a longest arm. If it were the short endpoint, its maximum distance in Y is B'+C<=2B'-1=D_Y-1. Its distance to any other H vertex (which is nonleaf) is at most B'+C-1<=D_Y-2, by extending the other end of the path. Since s=0 every added vertex of F is an extra leaf at an H vertex, so these two estimates and the ordinary nonleaf estimates imply diam(F)<=D_Y. This contradicts r=R+1. Also the H-terminal is selected, because it is a leaf of T_H, and any nonselected H vertex has degree two.

## 3. Impossibility for k=4 and k=5

At k=4, M=8; at k=5, M=9. Case 1 would require balanced-longest tripod arms summing to M with the residues just obtained. For M=8 the only balanced triples are (3,3,2) and (4,3,1), neither of residue type {1,1,2}. For M=9 the triples (4,3,2) and (4,4,1) violate both odd residue types, while (3,3,3) is excluded by C<B' when A=B'. Thus case 1 is impossible.

In cases 2 and 3 the only possible length triples are (3,3,1) at k=4 and (3,3,2) at k=5. The selected center z and any length-three arm with appended terminal force both intermediate vertices selected: its depth-two vertex is the chosen S-neighbor of the terminal, and a single unselected depth-one vertex between two selected vertices is impossible in T_H.

In case 2 both long arms have appended terminals, forcing a selected component of at least five vertices, impossible since the maximal selected component order is at most three. In case 3 one long arm has an appended terminal, already forcing a selected component of order at least three, excluding k=4. The other long arm ends in the selected H-terminal, whose unique T_H-neighbor (at depth two) must also be selected since the selected component is nontrivial. Thus this arm's depth-one vertex is selected as well, forcing at least five selected vertices in the central component, excluding k=5. This covers all equality cases. Therefore r+e<=M-1 when k=4,5.

## 4. Sharp witnesses and minimum order

For k not in {2,4,5,8}, the previous tree theorem constructs M-edge spiders with r+e=M and gamma_t=k. For k=2 and k=8 (indeed every k=6a+2, a>=0), take a three-arm spider with lengths A=4a+2, B'=C=4a+1 from center z. Select z and depth-one on the longest arm, then selected pairs separated by two gaps along the arms, with final unselected tips. There are k=6a+2 selected vertices, and they total-dominate the spider. Add just the edge from the first vertex of the third arm to the selected depth-one vertex of the longest arm. This triangle at the center preserves total domination. The distance between the long tip and the unchanged second tip remains A+B'=2B'+1; hence the diameter stays 2B'+1 and the radius stays B'+1 (bounded below by half the diameter rounded up and above by the tree radius). The third tip now has distance 2B' from both these tips, and is nonperipheral. No other vertices can become peripheral: only the three original tips were peripheral before edge addition and diameter did not change. Therefore e>=2B', giving r+e>=3B'+1=M. The component upper bound and strict monotonicity of M(k) force gamma_t=k and equality. This handles k=2,8 as well as a wider sharp unicyclic family.

For k=4,5, use the M-vertex path, with selected pairs (one triple if odd) separated by two unselected vertices and one unselected endpoint at each end. It has gamma_t=k by the diameter bound; r+e=M-1. All witnesses have order one more than r+e, meeting the universal order lower bound from Section 1. QED.

## 5. Reproduction

The companion diagnostic `../sims/wowii232_graph_envelope_agent1.py` checked the exact TDS number and metric parameters on 995 connected graph-atlas graphs (123 full-M equality instances), 1,262 connected seeded random graphs of order 8--14, 25 members of the modified-spider family (exact TDS brute force for the first two, explicit TDS and analytic lower bound for all), and both exceptional paths. PASS. The structural proof above, not the finite census, excludes k=4,5 at every graph order.
