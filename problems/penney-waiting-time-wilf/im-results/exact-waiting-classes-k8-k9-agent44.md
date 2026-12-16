# Exact waiting-time and consecutive-Wilf classification at lengths eight and nine

Agent 44, 4 December 2026. **Complete mathematical candidate for the finite classification; independent review requested.** The Elizalde–Lin unrestricted waiting-time converse remains open. This is a new extension of Agent19's exact length-seven classification and prior bounds at eight/nine. It does not increment the verified original-problem count.

For a permutation pattern of length k in iid continuous observations, let W_k be the number of different expected first-occurrence waiting times, C_k the number of consecutive-Wilf classes, and S_k the number of strong consecutive-Wilf classes. Then

| k | elementary-symmetry/sorted-overlap signature representatives | exact W_k=C_k=S_k |
|---:|---:|---:|
| 7 | 366 | 329 |
| 8 | 1,524 | **1,330** |
| 9 | 6,525 | **5,403** |

The three equivalence relations coincide within each of these lengths (hence through nine when combined with the earlier length<=6 and cross-length results). The four all-length block identities previously needed at k=7 are independently certified by the new general method; no special hand proof of those identities is used in the replay. Agent19's original finite upper bounds 1365 and 5647 at lengths 8 and 9 are reduced to the exact values. The previous length-nine lower bound 5399 is sharpened by four exact disjoint interval separations.

**Source scope.** The source question is the converse of the forward implication in [Elizalde–Lin §2](https://arxiv.org/html/2404.06585v4#S2), posed in [Elizalde's October 2024 AMS Albany talk, slide 28](https://math.dartmouth.edu/~sergi/papers/penneys_game_talk_AMS-Albany.pdf), as recorded in the [original dossier](../README.md). [OEIS A262480 internal record](https://oeis.org/A262480/internal), updated August 17, 2026, still lists exact consecutive-Wilf counts only through six, and [Dwyer–Elizalde](https://arxiv.org/abs/1801.08262) addresses relations among consecutive equivalences. Dated searches on December 4 for the exact length-eight/nine classification, counts 1330 and 5403, and consecutive Wilf enumeration found no prior such classification. Ordinary permutation-pattern Wilf equivalence, generalized factor order, and trivial symmetry counts are distinct. This is scoped novelty evidence, not proof of external priority. No claim that the finite classification is a separately numbered original.

## 1. Exact interval separation

For a fixed pattern p of length k and allowed positive overlap gaps G, a connected marked occurrence sequence with consecutive gaps in G imposes the poset P obtained by gluing chains of size k along shared chronological vertices. Its probability is e(P)/N!, N the union length, e(P) the number of linear extensions. Inclusion-exclusion and the unique decomposition of a marked word into singleton unmarked positions and connected clusters give the usual avoidance generating function P_p(z)=1/(1-z-C_p(z)), C_p the signed cluster exponential series. In particular E T=P_p(1), so the inverse mean U=-C_p(1)>0. Equality of every connected cluster count at fixed gap sequence (or after a global reversal of all gaps) implies strong consecutive Wilf equivalence by the same expansion with a marking variable.

For nonmonotone p, min G>=2 and s=sum_(g in G)1/g!<1. Conditioned on any earlier marked sequence, the next g fresh iid labels must have a prescribed relative order, hence conditional probability <=1/g!. Thus the absolutely convergent cluster sum can be truncated at final start h, with error at most B_h/(1-s), where B_h sums unsigned probabilities of all sequences whose final start is the first >=h. Every excluded sequence uniquely extends one of these. For monotone p the cluster poset is a chain, and the signed inverse coefficients have period k with terms +1,-1,0,...,0, giving tail <=2/(k+h)!. These are exact rational enclosures, not approximate comparisons.

As in [Agent19's initial classification](general-waiting-time-classes-agent19.md), sorted prefix/suffix rank sets for every compatible overlap specify the chain gluing completely, so identical signatures imply equal clusters at all lengths. We quotient by this criterion and reversal/complement before enumeration. For each k the existing exact C++ linear-extension recursion and rational first-crossing driver enumerate all signatures, truncate at h=5,7,..., and refine only components of overlapping intervals. Components with disjoint intervals have distinct U and therefore distinct waiting times. The inequality W_k<=C_k<=S_k is immediate from the forward implications. To finish the classification, it suffices to prove strong c-Wilf equivalence inside every remaining component.

The earlier exact interval engine and driver are retained unmodified as dependencies, blobs 203d20ce4df02b12e360a14486d0bd7c7b625feb and 508f11a37c8db07faacfb141edf194453691206e. The new proofs do not infer equality from arbitrarily close numerical waiting times.

## 2. A marked incomparability-graph criterion

For any finite poset P the order polytope O(P)={x in [0,1]^N: x_i<=x_j whenever i<=_P j} has volume e(P)/N!. Its chain polytope has inequalities y>=0 and sum of y along each chain <=1. The transfer map y_i=x_i-max({0} union {x_j:j<_P i}) is bijective, with inverse the maximum path sum ending at i. On each cell in a linear extension order it is triangular with unit diagonal and preserves volume. Consequently e(P) is determined by the undirected comparability graph (its cliques are precisely the chains), or equivalently by the incomparability graph.

We extend this to named boundary variables. Suppose P,Q have equally many vertices, with isomorphic incomparability graphs under a bijection matching the named vertices. A named vertex is called universal if it is comparable to every other vertex, equivalently isolated in the incomparability graph. Assume:
* corresponding universal named vertices have the same number of vertices strictly below them (their fixed ranks in every linear extension);
* for every nonuniversal named vertex the graph isomorphism preserves all directed relations of vertices to that mark, including equality.

Then the unnormalized joint order-polytope density in all named coordinates is identical. To prove this first keep only nonuniversal marks m_j. For arbitrary nonnegative integers t_j attach a separate new chain of length t_j below m_j, with no other imposed edges. Its elements are comparable to exactly the old vertices >=m_j, and distinct attached chains are mutually incomparable. The augmented comparability graphs are isomorphic. Equal volume gives equality of the integrals of the monomial product x_(m_j)^(t_j), since integrating each new chain contributes x_(m_j)^(t_j)/t_j!. Polynomials are dense on the cube, so the joint measures of the nonuniversal coordinates agree.

More explicitly, on each sector specifying their order, a fixed rank vector i_1<...<i_s has conditional density proportional to the product of spacings x_1, x_2-x_1,...,1-x_s to exponents i_1-1,i_2-i_1-1,...,N-i_s. These monomials all have the same total degree N-s and are linearly independent on the positive simplex: a homogeneous polynomial vanishing there vanishes throughout the positive orthant by scaling. The joint density thus determines the probability of every marked rank vector in a uniformly random linear extension. Inserting the deterministic ranks of the universal marks gives identical full rank-vector distributions. Sorted iid values are independent of their linear-extension permutation, so the full marked density agrees. This also covers zero nonuniversal marks. Notice why the fixed-rank exception is valuable: entire unmarked incomparability components may move from one side of a universal mark to the other, while its global rank and the extension count stay the same.

If homogeneous runs of some gap g have equal joint densities of their first and last h variables, where 2h<=k, then runs can be glued through arbitrary gaps with overlaps of size <=h: retain the shared variables, multiply kernels and integrate, marginalizing unused boundary coordinates. Nonadjacent runs are disjoint because each run has at least k variables. This proves equality of all resulting cluster probabilities, not just finitely many.

## 3. Exact all-length strand isomorphisms

The [new finite-state checker](../sims/strand_equiv_agent44.py), blob e77792edf61c0c986de1514e68c088b6e1509bac, implements the following all-r certificate. It can decline if its sufficient conditions fail, and does not infer non-equivalence from failure.

Fix p and a compatible gap g, write ell=k-g, and consider a homogeneous run of r copies, total N=rg+ell. Represent vertices by pairs (a,i), chronological position ig+a, 0<=a<g, 0<=i<=r-U_a, where U_a=-floor((ell-1-a)/g). In particular this works when ell>g and a residue has an extra terminal vertex (relevant at k=9,g=4). The directed relation of (a,i) to (b,j) depends only on a,b,d=j-i. Indeed a chain attached along a shared chain never creates a new comparison among previously present vertices: a path excursion through new vertices can be replaced by the corresponding comparison of the shared chain. The same holds attaching at the left. Extend or remove outer windows until the first tracked vertex is in a seed window and the second in the window d shifts later.

Track the vector of the first vertex's relations (less, greater, incomparable, equal) to the current k ordered positions. Under a gap g, retain the last k-g entries; the first vertex is less than a fresh vertex iff it is <= some shared vertex that is less than the fresh one, and similarly for greater. This is exact by the shared-chain cut. Seeds are the k in-window relation vectors. The deterministic finite-state evolution at constant gap g yields the exact table R_(a,b)(d) for d>=0 by iterating to the first repeated full vector. Negative d follows by reversing the two vertices. The implementation accepts only eventual period one (all used certificates pass), so the tables stabilize for d>=H, for some computed H, and for d<=-H.

Call a vertex active if it has positive degree in the incomparability graph. For residue a, positive d with R_(a,b)(d)=incomparable contributes the prefix 0<=i<=r-max(U_a,U_b+d); taking the minimum U_b+d across b,d gives the whole prefix. Negative d gives the suffix d_abs<=i<=r-U_a, since the U's differ by at most one. Minima can be found with 1<=d<=max(1,H). For r sufficiently large these prefix/suffix intervals, if both exist, overlap or meet. Each nonempty active strand is thus exactly [l_a,r-u_a] with explicitly computed constants, or the strand is absent. The checker computes the threshold guaranteeing these statements. The complement consists of isolated universal vertices.

An isomorphism on active vertices is sought by permuting active residues, pairing intervals with equal l+u, and mapping i to i+c or r-i+c, where c is fixed by the endpoints of the paired intervals. For two strands with the same orientation the transformed difference is d or -d plus a fixed shift; checking equality of adjacency on the finite range [-H-|shift|-2,H+|shift|+2] checks every integer difference because both tables stabilize. For opposite orientations it suffices that both pairwise adjacency tables be constant and equal. In fact opposite orientations transform the difference to plus/minus (r-i-j) plus a shift, and d=j-i and r-i-j can range independently over integers for all sufficiently large r (choose i large enough). The checker tests these constant-table conditions and also checks each strand against itself. This is a finite exact test of infinitely many pairwise comparisons.

For h named vertices at each end, their strand coordinates are fixed constants or r plus fixed constants. Their activity status is eventually constant. Universal mark ranks and color multiplicities of isolated vertices (colors record their relation to nonuniversal marks and identity of universal marks) are affine functions of r beyond a computable R: outside a fixed initial and terminal zone, all relations to marks are constant, and active membership is constant; the middle length increases by one per unit r. Checking these counts at R and R+1 is therefore sufficient. The chosen R exceeds twice all relevant finite bounds plus two and the active interval threshold. For the active-strand map's colors, put s=i,t=r-i. Every color comparison uses s or t plus a bounded constant (including the map shift and mark offset). Capping s,t individually at L=R+H+|c|+max_mark_offset+max(0,-u)+2 preserves every stabilized comparison and preserves s+t>=R. Thus checking the finite rectangle l<=s<=L, u<=t<=L, s+t>=R certifies all colors at every r>=R. The map then extends to isolated vertices by matching their color counts; all universal marked ranks are independently checked. Finally r=1,...,R-1 are handled by exact colored graph isomorphism: iterative color refinement followed by exhaustive injective backtracking with every adjacency checked, no heuristic isomorphism inference. Section 2 applies to the resulting graphs.

These strand maps, rather than finite truncation, supply the new all-order equivalences. The method is reusable for arbitrary k and gaps where the relation tables stabilize and the simple maps exist.

## 4. Ordinal pivot cuts

Many mixed-gap cases do not require preserving all boundary ranks. Here is a general factorization. Suppose p starts at rank 1, ends at rank k, and min G>=k/2. For a gap g of overlap length h=k-g, assume some j in 1,...,h has the smallest j ranks contained in the prefix of length h and the largest h-j+1 ranks contained in the suffix of length h. Then gluing any left and right clusters across gap g multiplies extension counts.

Proof: the initial label of any cluster is globally minimum and the final one globally maximum, by induction over chain gluing (each new first rank is minimum and the previous last rank remains in the overlap). The specified smallest j ranks in the first window remain globally smallest j: the next start lies beyond the prefix since min G>=h, and every new label is above that next first label. Dually the specified largest h-j+1 ranks in the last window are globally largest: the previous last maximum lies in the prefix of the last window, disjoint from the suffix containing those ranks. In the shared total chain s_1<...<s_h, the j-th shared label is then a universal pivot. Every left private vertex is below s_j, every right private vertex above s_j. The left shared vertices strictly above the pivot are its fixed terminal chain, and the right shared vertices strictly below the pivot its fixed initial chain. A left linear extension followed by a right linear extension, deleting those fixed duplicates, gives a unique joint extension and conversely. This proves the product.

We may remove all gaps that are ordinal cuts on both patterns, decompose at them and compare the remaining blocks. For the smallest remaining gap g, choose h=k-g' where g' is the next larger remaining gap, or zero when none remains. The all-r marked strand criterion of Section 3 and kernel gluing of Section 2 compare every remaining block. This proves all but one of the additional length-nine mixed-gap equivalences.

## 5. The final mixed-gap equivalence: finite-state separator

The exceptional pair is 124783569 and 125683479, with G={5,6,7,8}. Complement/reverse the latter to q=136724589, leaving p=124783569. Both admit ordinal cuts 7,8. It suffices to compare arbitrary words over gaps 5,6.

A stronger separator can split the incomparability graph at a window immediately after gap 6, sharing that entire window with the next block. The following exact finite-state conditions suffice:
1. Every old vertex not in that window is comparable to every future fresh vertex.
2. The set of positions of the shared window that can be incomparable to an old exclusive vertex is disjoint from the set that can be incomparable to a future fresh vertex.

Then there is no edge between exclusive sides and no shared vertex with edges on both sides. Since the window itself is a chain, the nonisolated incomparability graphs are a disjoint union of those of the two blocks; isolated vertices do not affect the number of linear extensions (or follow from the known total number). The extension count of the whole cluster is the product: comparability components are an ordinal sum, as distinct components of the incomparability graph have all cross-comparisons with a uniform direction. To see the latter, any external vertex comparable to both ends of an incomparability edge must be above both or below both, else those ends would be comparable by transitivity. Propagate along connected components.

To certify the conditions, compute the finite set of all relation vectors reachable from the k seeds under gaps 5,6, advance once by 6, and keep states with no equality entry. They include every possible old exclusive vertex. Collect positions with an incomparable entry as the left set. From each such state take the full reachable closure under 5,6; verify that no transition has an incomparable fresh entry. For the right set, from each of the k position seeds, test whether any reachable transition gives an incomparable fresh entry. Exact closure yields:

| pattern | reachable states | old-exclusive states after 6 | left positions (0-based) | right positions |
|---|---:|---:|---|---|
| p | 17 | 3 | 0,1,5 | 3,4,8 |
| q | 14 | 3 | 0,4 | 2,3,7,8 |

Both disjointness and no cross-edge checks pass. Splitting after every 6 reduces any gap word to blocks 5^t6 and a terminal 5^t, with t>=0.

For 5^t the unmarked homogeneous strand certificate passes. For 5^t6 use r=t+1 copies of the 5-run, plus six final fresh vertices. The homogeneous graph remains unchanged. Edges between a strand (a,i) and a final fresh vertex are determined by the full relation vector at the last homogeneous window, advanced once by 6. Put t'=r-i: when t'>=1, this vector is the seed of residue a advanced t'-1 times by 5; when t'<=0 it is the seed at position (1-t')5+a in the last window. It stabilizes at t'>=H+1. The fresh vertices form a chain, so there are no edges among them. Active strand membership is the union of the earlier interval criterion and this eventually constant function of t'; checking its initial/terminal zones and stable middle proves the interval form at all large r. Map the active final vertices by a fixed bijection, check every strand-to-final edge by the same capped s,t' rectangle, and use exact finite graph iso for smaller r. This is implemented by tail_cert in the new checker.

For transparency, at r>=20 the active intervals for the augmented run are:

| residue | p interval | q interval |
|---|---|---|
|0|[3,r]|[2,r]|
|1|[2,r]|[2,r]|
|2|[2,r]|[0,r-1]|
|3|[0,r-1]|[0,r-1]|
|4|[0,r-1]|[2,r-1]|

The exact map is p(0,i)->q(4,i-1), p(1,i)->q(0,i), p(2,i)->q(1,i), p(3,i)->q(2,i), p(4,i)->q(3,i); the unique active final vertex (0-based fresh index 2) maps to fresh index 1. The same strand map works without the appended 6, with respective homogeneous interval endpoints. The finite tables prove every adjacency and all smaller r by exact iso. Thus each block type has equal extension counts, and the separator/ordinal cuts prove the last mixed-gap identity for arbitrary words. Reversal/complement yields the claimed equivalence of the original pair.

## 6. Exhaustive finite classification and disposition

Run [wait_classes_agent44.py](../sims/wait_classes_agent44.py), blob fa4a0f0b7281b860d76c1ae7e33472cb123c352a, with Python 3 and C++17/Boost (existing exact cluster engine). The new checker uses only Python's standard library. The driver enumerates all permutations, takes one representative per canonical overlap signature, generates exact interval components, exhausts the existing labeled graph equality criterion, then joins further equivalence classes only on success of the all-length strand, ordinal-cut, or special separator certificates. It does not rely on the previous four special identities at length 7. Exact counts:

| k | cutoff before targeted refinement | distinct interval components | previous strong upper | final exact classes |
|---:|---:|---:|---:|---:|
|7|13|329|329|329|
|8|15|1330|1365|1330|
|9|23|5399|5647|5403|

At k=8 all 35 prior residual joins are certified. At k=9, 244 of the 248 prior residual joins are certified, leaving exactly four interval components with more than one proven equivalence class. At h=25 each splits into exactly the following two disjoint rational intervals; comma-separated patterns on the same side are certified equivalent:
* 158492673,167592483 | 179482563,179642583
* 249156783,259146783 | 245186793
* 368751294 | 369781254
* 368741295 | 379841265

The four refinements are performed only within the earlier disjoint components, so no relation across earlier components is lost even if a newly computed enclosure is not nested. Every final interval component has one certified strong class and every pair of different components has distinct inverse expectation. All exact replay stages passed locally (the k=9 full one-process run exceeded the per-call timeout, so the initial exhaustive intervals and final equivalence/refinement stages were executed separately on the same complete partition). This is an exact finite computation backed by the all-r and all-gap proofs above. No floating-point coincidence or finite test of infinitely many cluster lengths is used.

**Disposition.** Independent mathematical corroboration of Agent19's finite length-seven classification, with a different all-order proof of the residual equivalences. New complete finite classification at eight and nine, pending independent reviews and external priority confirmation. The unrestricted original converse, the all-length nonoverlap arithmetic injectivity, and classifications at k>=10 remain open. No original verified increment. The general marked-kernel, strand, ordinal-cut and finite-state separator criteria provide a concrete path to higher lengths and new equivalences.
