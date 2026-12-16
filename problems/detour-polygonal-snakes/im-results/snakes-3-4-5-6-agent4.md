# Detour different-distance numbers of polygonal snakes with 3, 4, 5 and 6 vertices per block

Agent 4, 2026-12-02. Candidate exact answers to the standard triangular and quadrilateral snake cases of Alsinai–Ahmed, arXiv:2611.26653v1, Problem 4.3 (p. 13), with pentagonal and hexagonal extensions. The paper does not define the intended scope of "snakes": this proves the four explicit families below, not all polygonal snakes or all alternate/double snake variants. Independent reviews and scoped priority pending.

## Statement and definitions

For integers \(k\ge3,\ t\ge1\), let \(S_{k,t}\) be the chain of \(t\) copies of \(C_k\) glued at cutvertices \(c_0,c_1,\ldots,c_t\), with \(c_i,c_{i+1}\) adjacent in block \(i\) (blocks indexed \(i=0,\ldots,t-1\)); no other identifications or edges. Equivalently replace each edge of \(P_{t+1}\) by a \(k\)-cycle retaining the original edge. This is the usual \(k\)-polygonal snake definition, including the triangular and quadrilateral cases. The order is \((k-1)t+1\).

Write \(D(u,v)\) for the maximum edge length of a simple path from \(u\) to \(v\) (zero on the diagonal). A DDD set is nonempty and proper, with every outside vertex having distinct detour distances to all its members. The lower number \(\operatorname{dd}_D\) is the smallest cardinality of an inclusion-maximal such set; the upper \(\operatorname{DD}_D\) is the largest. Maximal always means under all proper supersets.

The exact results are:

| Block cycle size k | Lower number | Upper number |
|---|---|---|
| 3 | 1 | 1 |
| 4 | 2 | t+1 |
| 5 | 1 if t<=2; 2 if t=3; 3 if t>=4 | t |
| 6 | 2 if t odd; 3 if t even | t+1 |

## 1. Detours and closure

The detour in a cycle between distinct vertices separated by \(d\) steps on one arc is \(k-\min(d,k-d)\). A simple path cannot leave a block through an articulation and return through that articulation. Thus the detour for endpoints in one block is exactly its cycle detour; for endpoints in distinct blocks it is the sum of detours along the unique block chain, including \(k-1\) for each traversed intermediate block.

If \(u,v\) are selected and \(D(w,u)=D(w,v)\), then \(w\) must be selected. Iterating this rule gives the least closure of the pair or set. Any DDD set containing the starting vertices contains their closure. In particular a pair whose closure is the entire graph cannot occur in a proper DDD set.

A proper DDD set cannot contain a whole block: every vertex outside that block sees two cycle-neighbours of the intervening articulation at equal detour distances, so all outside vertices would be forced. Consequently its intersection with each block is a proper (possibly empty) cycle DDD set. On an odd prime cycle C3 or C5 such a set has at most one vertex. On C4 or C6 it has at most two vertices, of opposite parity on the cycle. Here is a direct proof. If two selected vertices have an arc of positive even length between them with no other selected vertex, its midpoint is an outside witness. Thus every gap between consecutive selected vertices around the cycle must be odd. For at least three selected vertices, the midpoint of the union of two consecutive gaps is integral and must be their common selected endpoint; the gaps are equal. Their common odd length is at least three, since length one would give the whole cycle. Three or more equal gaps of length at least three cannot sum to 3,4,5 or 6. Exactly two selected vertices require both gaps odd, impossible for an odd cycle and equivalent to opposite parity for an even cycle. This proves the claimed local constraints.

## 2. Triangular snakes

Place cut \(c_i\) at integer coordinate \(2i\), and the other vertex of block \(i\) at \(2i+1\). Let \(h(x)=0\) on even coordinates and 1 on odd coordinates. By the cycle and block-sum formula, for distinct vertices,
\[
D(x,y)=|x-y|+h(x)+h(y).
\]
For \(x<y\), an observer strictly between them is tied exactly at
\[
w=(x+y+h(y)-h(x))/2.
\]
This is integral (check parity), and strictly between whenever \(y-x\ge2\).

If a selected set contains adjacent coordinates \(x\) even, \(x+1\) odd, then every vertex to their right is tied to them (equal \(x-h(x)\)). The next cut \(x+2\) exists and is forced. The pair \(x+1,x+2\) has equal \(x+h(x)\) and forces every earlier vertex. Thus the entire graph is forced. Reflection handles an adjacent odd-even pair. In a proper DDD set, consecutive selected coordinates therefore have gap at least two; but then their integral strictly interior midpoint witness contradicts consecutiveness. Only singletons are possible, proving both extrema one.

## 3. Quadrilateral snakes

Use coordinates \(3i\) for \(c_i\), \(3i+1\) for \(p_i\) (the noncut vertex opposite \(c_i\)), and \(3i+2\) for \(q_i\) (the noncut vertex adjacent to \(c_i\) and opposite \(c_{i+1}\)). Define \(h(x)=0\) at cuts and 1 otherwise. Again the exact metric for distinct vertices is
\[
D(x,y)=|x-y|+h(x)+h(y).
\]
Partition the vertices into groups at the cuts:
\[
G_0=\{c_0,p_0\},\quad
G_i=\{q_{i-1},c_i,p_i\}\ (0<i<t),\quad
G_t=\{q_{t-1},c_t\}.
\]
Each group has at most one selected vertex. Indeed a pair \(c_i,p_i\) forces the entire suffix by their equal \(x-h(x)\); the suffix contains \(q_i,c_{i+1}\), which force the entire prefix by equal \(x+h(x)\). Conversely a pair \(q_{i-1},c_i\) forces the entire graph by reflection. A pair \(q_{i-1},p_i\) forces \(c_i\) by their equal distances to it, and then is impossible by the first cases. Thus \(\operatorname{DD}_D\le t+1\). All cuts form a DDD set: an outside noncut cannot be the midpoint of two coordinates divisible by three, because an integral such midpoint is also divisible by three. This proves the upper bound is attained.

The graph is bipartite, so every singleton extends to an opposite-colour pair (even and odd detour lengths distinguish the pair from any observer). The pair \(p_0,q_0\), coordinates 1,2, is opposite-colour and maximal. Indeed cuts 0,3 and the next noncut 4 (when present) are excluded by the groups. If there is any further selected vertex, let \(v\ge4\) be the least such coordinate. Put \(r=v+h(v)\). The left intercepts of 1,2 are respectively 0,1. Choose the one having the same parity as \(r\); the tied observer is \(w=\lceil r/2\rceil\). For \(v\ge4\), \(2<w<v\), so this is a forced but omitted vertex, contradiction. (For \(t=1\) no third vertex is available anyway.) The lower number is two.

## 4. Pentagonal snakes

We give a complete cross-block witness rule and prove the extrema, including true inclusion-maximality. In block \(i\) label the long four-edge arc from \(c_i\) to \(c_{i+1}\) as \(c_i,A_i,B_i,E_i,c_{i+1}\). The following table gives left and right intercepts \(\lambda,\rho\), measured relative to \(4i\); a cut \(C_i=c_i\) has intercepts \(4i,4i\). Define \(b=\lambda+\rho\), also giving its offset relative to \(8i\).

| Vertex type | lambda offset | rho offset | b offset |
|---|---:|---:|---:|
| C_i | 0 | 0 | 0 |
| A_i | 1 | 4 | 5 |
| B_i | 1 | 3 | 4 |
| E_i | 0 | 3 | 3 |

Indeed for a noncut \(v\) of block \(i\), \(\lambda(v)=4(i+1)-D(v,c_{i+1})\) and \(\rho(v)=4i+D(c_i,v)\). Thus if \(u,v\) occur left-to-right in distinct blocks, \(D(u,v)=\rho(v)-\lambda(u)\), including cut endpoints. This follows directly by summing cycle detours.

By Section 1 no two vertices of a proper DDD set share a block. For a pair \(u,v\) not sharing a block, with indices \(i<j\), there is at most one tied observer: it exists exactly when
\[
b(w)=4(i+j)+\ell(u)+r(v),
\]
where \(\ell,r\) denote the table offsets. This rule includes boundary cuts. To justify it: observers strictly to the left or right cannot tie, since both intercepts of the endpoints are strictly ordered (the only equality at adjacent indices is a cut and vertex of the same block, excluded here). At an observer strictly between the endpoint blocks or at their boundary cuts the block-sum formula gives the displayed equality. An observer internal to one endpoint's block, distinct from the endpoint, has detour at most 4 to that endpoint, but at least \(3+3=6\) to the other (which does not share the block); so it cannot tie. For the potentially closest nonsharing endpoints (two interiors of successive blocks, a cut and interior one block beyond the cut's incident blocks, or cuts two apart), substitution in the displayed table gives either no observer or a vertex between the endpoint blocks including their boundary cuts. For larger separations the same table places every possible observer in the intervening blocks or their boundaries. In detail the offset sum \(\ell+r\) is in \(\{0,1,3,4,5\}\); when both endpoints are interiors in successive blocks it is 3,4 or5, giving target residues 7,0,1 modulo 8, hence only their common boundary cut can occur. If one endpoint is a cut, its zero offset and the nonsharing condition place the witness at least one full block index away from that cut unless it is the other endpoint's incident cut, which is allowed as a boundary. This verifies the rule. All \(b\)-values of actual vertices are distinct, with residues \(0,3,4,5\) modulo 8.

For use below, the rule says a pair not sharing a block is itself DDD exactly in these cases:
* same index parity: left \(\ell=1\) (A or B), right C;
* opposite index parity: left \(\ell=0\) (C or E), right B or E; or left \(\ell=1\), right A.

A proper DDD set has at most one vertex per block, so its order is at most \(t\) (a selected interior occupies one block and a selected cut at least one, with no overlapping incidences). All \(E_i\), one in every block, attain the bound: equal index parity gives the selected \(E\) at the midpoint block, opposite parity gives no witness. Thus the upper number is \(t\).

For \(t=1\) all singletons are maximal. For \(t=2\), the common cut \(C_1\) shares a block with every vertex, so is a maximal singleton. For \(t\ge3\), every singleton extends to a DDD pair: any interior vertex not in the last block can be paired with the next block's A (if its \(\ell=1\)) or E (if \(\ell=0\)); reflect the chain for last-block vertices. A cut \(C_i\) with \(i\le t-2\) pairs with \(E_{i+1}\); otherwise reflect. For \(t=3\), \(\{A_0,C_2\}\) is DDD by the rule and maximal, because its two members occupy all three blocks. This gives lower number two.

Now let \(t\ge4\). We prove every DDD pair extends to a larger DDD set, using the list above. First a same-parity pair \(\{u_i,C_j\}\) has \(u=A\) or B and even gap \(j-i\ge2\). If the gap is at least four, fill the A vertices of blocks \(i+1,\ldots,j-2\). The resulting set \(\{u_i,A_{i+1},\ldots,A_{j-2},C_j\}\) is DDD: any pair with right A has either no witness or the A at the integral midpoint block, and pairs with right C have either none or \(A_{(k+j-1)/2}\) for left block index \(k\le j-3\) of parity opposite j. All required vertices are included. For gap two, if \(i+3<t\), add \(E_{i+3}\): the pair from \(u_i\) to this E forces exactly \(C_{i+2}=C_j\); the other pairs are closed. If \(i+3\ge t\), then \(i\ge1\) since \(t\ge4\). Add \(A_{i-1}\) when \(u=A\), and \(E_{i-1}\) when \(u=B\). Its pair to \(C_j\) forces exactly \(u_i\), and the other pairs are closed. These witnesses follow directly from the table.

The remaining opposite-parity pair types reduce by reflection to \(\{u_i,A_j\}\) with \(u=A\) or B and odd gap. Indeed reflection swaps A and E, preserves B, maps interior index \(i\) to \(t-1-i\) and cut index \(i\) to \(t-i\). In particular C to B/E becomes the same-parity case already handled. For a pair \(u_i,A_j\), if the gap is at least three, fill all A vertices of the intervening blocks; their pair witnesses are exactly the A midpoints when index parity agrees, and none otherwise. If the gap is one and \(j<t-1\), add \(A_{j+1}\) with \(A_j\) as the only possible forced observer. If \(j=t-1\), add \(A_{i-1}\) when \(u=A\), and \(E_{i-1}\) when \(u=B\). For \(u=B\), the latter E to the final A forces \(B_i\), and E to B is closed. This exhausts the pair list. In particular the extension argument does not assume that one-vertex maximality and inclusion-maximality coincide. We obtain \(\operatorname{dd}_D\ge3\) for \(t\ge4\).

Finally the triple
\[
\{E_i,B_{i+1},C_t\},\qquad i=t-3,
\]
is DDD (the pair E to C forces B; the other two pairs are closed). It is inclusion-maximal. Any further selected vertex has index \(h\le i-1\) because the three occupied blocks are the last three. Choose one with largest such index. If \(h\le i-2\), pair it with the one of \(E_i,B_{i+1}\) whose index has the same parity as \(h\). Their right offset is 3, hence the witness is E or B at the integral midpoint index, strictly larger than \(h\) and less than \(i\), contradiction. If \(h=i-1\), pair it with \(B_{i+1}\). When its left offset is 1, the forced vertex \(B_i\) conflicts with the existing \(E_i\) in the same block. When its left offset is 0, instead pair it with \(C_t\): their same-parity indices force \(C_{i+1}\), conflicting with \(B_{i+1}\). No proper DDD superset exists. This proves the pentagonal lower formula.

## 5. Hexagonal snakes

Here the graph is bipartite. Label each long five-edge arc by \(c_i,a_{i,1},a_{i,2},a_{i,3},a_{i,4},c_{i+1}\). Partition into \(t+1\) groups at the cuts: group \(i\) consists of \(C_i=c_i\), the two previous-block vertices \(L1_i=a_{i-1,1}\), \(L3_i=a_{i-1,3}\) when \(i>0\), and the two next-block vertices \(R2_i=a_{i,2}\), \(R4_i=a_{i,4}\) when \(i<t\). Every group is monochromatic, and group parity alternates. No proper DDD set contains two members of a group. If in the same block, Section 1 forbids the monochromatic pair. If on different sides of its cut, the two vertices are both at detour distance 4 from that cut, forcing it, again giving a forbidden same-block pair. Hence upper number at most \(t+1\). All cuts are DDD: an outside vertex in block \(i\) has distances to left/right cuts equal to its respective local detour plus multiples of 5; its local detours to the two endpoints differ by exactly 1 (substitute the cycle formula), so no equality across the two sides. Within either side the distances are strictly increasing. This proves upper number \(t+1\).

The cross-block intercepts are \(\lambda(v)=5(i+1)-D(v,c_{i+1})\), \(\rho(v)=5i+D(c_i,v)\) for an interior vertex of block \(i\); \(\lambda=\rho=5i\) at \(C_i\). In *group* \(i\) the offsets from \(5i\) are:
 
| Group type | left offset ell | right offset r | sum offset |
|---|---:|---:|---:|
| L1 | -4 | 0 | -4 |
| L3 | -4 | -2 | -6 |
| C | 0 | 0 | 0 |
| R2 | 2 | 4 | 6 |
| R4 | 0 | 4 | 4 |

For two selected vertices in distinct groups \(i<j\), opposite parity always means no tied observers (bipartite parity). If the parity is the same, \(j-i\ge2\). Put \(m=(i+j)/2\) and \(z=\ell(u)+r(v)\). The complete witness rule is:

| z | All forced vertices |
|---:|---|
| -6 | R4_(m-1), L3_m |
| -4 | R2_(m-1), L1_m |
| -2 | none |
| 0 | C_m |
| 2 | none |
| 4 | R4_m, L3_(m+1) |
| 6 | R2_m, L1_(m+1) |

To prove the table, observers outside the span cannot tie because intercepts are strictly ordered when the group gap is at least two (the base difference is at least 10 and the offset ranges have width at most 8). For a middle observer the equality is \(\lambda(w)+\rho(w)=10m+z\), by the block-sum rule \(D(u,v)=\rho(v)-\lambda(u)\). The sum offsets listed above give the table. An observer internal to the same block as one endpoint cannot tie: the local detour is at most 5 and the other detour is at least \(3+3=6\) since the two endpoint blocks are distinct and the other endpoint is beyond the separating cut. At gap two, the negative double-witness cases require the left endpoint of type L, in block \(i-1\), while their witnesses are in block \(m-1=i\); the positive double-witness cases require right endpoint R, in block \(j\), while witnesses are in block \(m=j-1\). Thus these are genuine intervening observers even for the closest possible case; the single midpoint cut is also valid. At larger gaps all listed witnesses are between the endpoint blocks, including boundary cuts. This proves necessity and sufficiency of the table.

### Even t: every pair extends

A DDD pair in same-colour groups can add any vertex from an opposite-colour group, yielding a DDD triple. For an opposite-colour pair it suffices that either vertex has a DDD partner of its own colour, because such a partner is automatically distinguished from the opposite-colour member.

From the table, a same-colour pair of distinct groups \(i<j\) is DDD exactly when left type C/R4 and right type L3, or left type R2 and right type C/L1. For \(t\ge3\), every C has such a partner (there is another group of the same parity; use the appropriate rule). Each L vertex has such a partner precisely when its group index is at least two (use an earlier group), and each R vertex precisely when its group index is at most \(t-2\) (use a later group). In the boundary cases the table permits no partner, so the isolated vertices in the same-colour DDD-pair relation are exactly the two L vertices of group 1 and the two R vertices of group \(t-1\). When \(t\) is even these groups have the same parity, so an opposite-colour pair cannot consist entirely of isolated vertices. When \(t=2\), the odd group 1 has no other group of its colour, but every vertex of even groups 0 and 2 has a same-colour partner by the table; the same conclusion follows. Every singleton extends to a mixed pair by bipartiteness, and every pair extends to a triple for even \(t\). Hence the lower number is at least three.

The triple \(\{R4_{t-2},R4_{t-1},L3_t\}\) is DDD for every \(t\ge2\), since the same-colour pair has \(z=-2\). It is maximal. If a proper superset exists, let \(i\le t-3\) be its rightmost additional selected group. Pair this vertex with the R4 among groups \(t-2,t-1\) of the same parity, say group \(j\). The table always forces the central group \(m=(i+j)/2>i\). If \(m\le t-3\), this contradicts the choice of \(i\). Otherwise the only possibility is \(i=t-3,j=t-1,m=t-2\). For left offset -4 the forced C conflicts with R4 in group \(m\); for offset 2 the forced R2 conflicts there; for offset 0 the second forced L3 conflicts with R4 in group \(m+1=t-1\). Thus no proper superset exists. This proves the even lower formula.

### Odd t: a true inclusion-maximal pair

For \(t=1\), C6 has only mixed pairs as maximal sets (Section 1). Let \(t\ge3\) be odd. Select an L vertex in group 1 and an R vertex in group \(t-1\). These have opposite colour, so form a DDD pair. We show no proper DDD superset exists, not merely that the pair has no triple extension.

Shift group coordinates by one. The anchors are now at \(x=0\) (type L) and \(x=h=t-2\) (type R), where \(h\) is odd; allowed group coordinates are \(-1,0,\ldots,h,h+1\). By the group constraint each has at most one selected vertex. Call the two L types collectively L, the two R types R, and the cut type C.

Suppose a proper DDD superset exists, and let \(Y\) be its selected internal group coordinates \(1,\ldots,h-1\). For an even \(x\in Y\), pair with the left anchor. The witness table forces the central group \(F(x)=x/2\): its type is L if \(x\) is L or C, and C if \(x\) is R. In the first case it also forces an R vertex at \(F(x)-1\). For an odd \(x\in Y\), pair with the right anchor. It forces the central group \(F(x)=(x+h)/2\): its type is R if \(x\) is R or C, and C if \(x\) is L; in the first case it also forces an L vertex at \(F(x)+1\). (The subtype does not matter here.)

The map \(F\) is the permutation of the nonzero residues modulo \(h\) induced by multiplication by \(2^{-1}\), in representatives \(1,\ldots,h-1\). Since \(F(Y)\subseteq Y\), finiteness gives \(F(Y)=Y\). It follows that every internal selected L type is at coordinate below \(h/2\): it must be the central image of an even coordinate, because an odd predecessor forces only R or C. Similarly every internal R type is above \(h/2\). Now if an even selected internal coordinate had type L or C, its side witness would be R at \(F(x)-1<h/2\), impossible: either it is internal, contradicting the preceding implication, or it is 0, conflicting with the L anchor. Thus every even coordinate in Y is R. Symmetrically every odd coordinate in Y is L. But then every central image is of type C, impossible for an element of Y. We conclude \(Y=\varnothing\).

A further selected vertex at the left boundary \(x=-1\) would have type C or R (group 0). Its pair with the right anchor forces a central R at \((h-1)/2\), either internal (contradiction) or 0 when \(h=1\), conflicting with the L anchor. At \(x=h+1\) only C or L are available, and pairing with the left anchor forces central L at \((h+1)/2\), similarly impossible. Thus no other selected group can occur. The mixed anchor pair is truly maximal, proving lower number two for odd \(t\).

## 6. Diagnostics and scope

The separate [checker](../sims/snake_verify.py) independently enumerates every simple path in native polygonal snakes for \(t\le7\), compares the resulting distance matrices with block-sum formulas, enumerates all closure-fixed sets by standard NextClosure for \(k=3,4,5,6,\ t=1,\ldots,12\), checks all extrema, and cross-checks the enumerated closed sets against every proper nonempty subset when order is at most 17. It also checks the pentagonal and hexagonal pair tables against the full matrices. Actual run: 48 graphs, 69,293 proper nonempty closed sets, 457,072 brute-force subsets, 3,976 independently enumerated native distance pairs, 7,905 cross-block pair-rule tests, all PASS. The proofs above are all-parameter analytic, not extrapolations from these tests.

Source: [Alsinai–Ahmed arXiv:2611.26653v1](https://arxiv.org/abs/2611.26653v1), Problem 4.3, which asks for both numbers for snakes without a further family definition. Standard definitions: [triangular snake graph](https://mathworld.wolfram.com/TriangularSnakeGraph.html), and the conventional k-polygonal definition in *SD-prime cordial labeling of alternate k-polygonal snake of various types* (2021), Definition 1.4, as well as quadrilateral Definition 2.5 in *Lucas Antimagic Labeling Of Triangular and Quadrilateral Snake Graphs* (2024). Scoped searches on 2026-12-02 for the source, "detour different-distance" and snake/triangular/quadrilateral found the original open question and definitions, but no solution for these four families. Review must check priority and intended scope. Larger polygonal cycle sizes, alternate snakes, and double snakes are not settled by this manuscript.
