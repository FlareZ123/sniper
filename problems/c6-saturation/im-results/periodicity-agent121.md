# Finite four-ear templates and eventual exact period three for C6-saturation

Agent 121, #5106, 2026-12-13. **Author-level all-order theorem; independent mathematical review and literature priority check pending.** This is a complete proof of an eventual recurrence/structural theorem, not a determination of the three remaining offsets of the exact saturation function.

Write D(G)=3e(G)-4n(G)+3=3c(G)-n(G). Let a pure four-ear be a path x-a-b-c-y whose three interior vertices have degree two in the full graph. An adjacent four-ear has xy an edge. A parallel pair means two distinct such ears with identical endpoints (disjoint interiors).

## Theorems

1. For every fixed nonnegative integer K there is an explicit bound B(K,5) such that every C6-saturated graph with D<=K is obtained from a C6-saturated graph of order <=B(K,5), same defect, by repeating adjacent pure four-ears. More precisely, remove all but one ear at each multiply occupied adjacent four-ear endpoint pair. This reduction is saturated, preserves D and n mod 3, and is unique up to permutations of identical ear interiors. The reverse operations insert arbitrary numbers of four-ears at the fixed sites in the reduced graph. There are at most 71 such distinct sites.
2. In particular, with

       N0 = 694752092185986494353006572856215620998975074,

   every extremal C6-saturated graph of order n>N0 contains a parallel pure four-ear pair, and

       sat(n+3,C6) = sat(n,C6)+4       for every n>N0.

   Thus the exact difference from 4n/3 is eventually periodic with period three (possibly a smaller fundamental period after scaling). This is stronger than the already published 4n/3+O(1).
3. For each residue r mod 3 the eventual defect equals the minimum defect of the finite set of saturated seed graphs of order <=N0 in that residue containing an adjacent pure four-ear. Thus there are exactly three finite offset questions left for the eventual formula. The cutoff is deliberately conservative, not a tractable enumeration.

The source is Lan-Shi-Wang-Zhang, Discrete Math. 348 (2025), Article 114504, Thm. 1.5 (arXiv:2108.03910v3): for n>=9, its lower bound gives D>=-3 and its upper construction gives D<=4 for extremal graphs (indeed 3,2,4 by residue). We use only those published bounds, the all-order structural lemmas from [A8 kernel reduction](kernel-reduction-agent8.md), [A8 long chains](kernel-rank7-irreducible-agent8.md), [A121 two-ear deletion](kernel-fan-deletion-agent121.md), and the discharging argument of [A121 finite cutoff](finite-cutoff-agent121.md), blob b110801312dbaea98e52ca35cf8cbc668bad4964. **No finite rank census is needed for this theorem.** Every saturated graph is connected, and c>=0, so a uniform lower bound D>=-8 holds also at orders <=8. Saturation throughout means the exact length-five simple-path condition on missing edges and absence of such a path on adjacent endpoints.

## 1. Strengthen the neutral-component bound and allow marked vertices

In Section 4 of the finite-cutoff proof, a neutral Y component is the six-vertex pure tree with a center, one length-two arm to high hub x, two length-three arms to high hubs y,z. The hubs are distinct, yz is an edge, xy and xz are not. Thus the short-arm hub x is uniquely determined by the unordered triple.

**New observation: duplicate Y triples are impossible, not just deletable.** For the two centers of hypothetical duplicate components, all paths must exit via one hub and enter via another. If the hubs are equal, the total path has length exactly four (hub x) or six (hub y or z), since a simple path cannot leave and return to the same hub. If the hubs differ, at least one arm costs three, the other at least two, and the intervening path at least one. None has length five. The centers are nonadjacent, contradiction. This strengthens the earlier proof without using minimum rank. Its exclusive-petal argument therefore bounds Y by 60 in *any* instance of that high-branch discharge, even if some vertices are marked below.

We now establish a general block bound. Let Q be C6-saturated whose core is a single 2-connected block, with any allowable direct leaves. Mark at most t vertices of the core. Suppose D(Q)<=J, where J>=0, and no parallel pure four-ear pair has both interiors avoiding all marks. Then |Q|<=C(J,t), where the following explicit constants suffice:

    T=820, F0=741479686400000, M=1102736000,
    k0=3F0+146+5M^2=6082357867539200146,
    C(J,t)=24[6601(k0+2t)+8F0+127+t+9J]+2J+228+3t.     (1)

Here and below |Q| denotes vertex count. Proof: if there are no branch vertices, its saturated core cycle must be K3, with no possible leaf, so the bound is immediate. Otherwise use the kernel and charges of the previous finite-cutoff proof with high-degree threshold T. All its path geometry, Z-support count, A and B charge transfers, and A0 exclusion apply without the minimum-rank hypothesis. The only previous uses of minimum rank were the bound on repeated L=4 chains and duplicate Y deletion. Replace the former by: at most 71 distinct L=4 endpoint pairs, and at most one unmarked ear per pair. All additional ears have a mark in their interior, and interiors are disjoint, hence there are at most 71+t L=4 chains. (Length-four interiors cannot support leaves by the leaf-support obstruction.) The latter is replaced by the impossibility just proved, giving Y<=60. There are at most 73+t long chains total, their total negative weight at most two. The exceptional set bound in that proof now reads k<=3f+146+2t+5M^2<=k0+2t, where f<=F0 counts vertices at distance >=3 from high branches.

For clarity, the remaining accounting is

    D >= 3+m-(78+t)-5b,
    m <= 5b+J+75+t,
    820h <= 2m,
    n <= 2b+2m+78+t <= 12b+2J+228+3t,
    D >= 1-f+(b-h-k-60)/8-5h-(5+820)k,
    b <= 41h+6601k+8f+60+8(J-1).

The first inequality deducts all interior leaf costs from short-chain weights, leaving >=1 per short chain, and bounds the loss of long-chain weight below one by 78+t. The last discharge is exactly the previous two-pass proof, with unchanged positive charge 1/8 for good low branches other than Y. From 820h<=10b+2(J+75+t) we have 41h<=b/2+J+75+t (a generous bound). Substituting yields b<=2[6601k+8f+127+t+9J], and then (1). If the high set is empty the radius-five ball bound n<=F0 also lies below (1). This proves the marked block bound for all J,t, without an irreducibility or small-rank assumption.

## 2. Root profiles: a repeatable pendant limb has strictly positive incremental defect

A limb rooted at v is an induced saturated graph consisting of v and one connected component after v is removed from a saturated graph. In particular, its root is not a cut vertex. For a graph L rooted at v, define the profile of u!=v to be the subset P(u) of {1,2,3,4} consisting of lengths of simple v-u paths in L. Define the root profile family to be the set of all distinct P(u), disregarding multiplicity.

Call a rooted limb self-compatible if for every two members P,Q of the family, including P=Q, some p in P and q in Q satisfy p+q=5. This is necessary if two limbs with the same profile family occur at a common articulation: every cross-limb nonedge has a five-path, and its two pieces meeting the articulation must have lengths summing to five. Conversely self-compatibility suffices for arbitrary wedge copies of a limb at the same root (cross-limb five-paths concatenate, and no simple cycle crosses the articulation).

**Lemma.** Every nontrivial self-compatible saturated limb L has D(L)>=0, so its incremental defect on attachment at one vertex, d(L)=D(L)+1, is at least one.

Proof: self-compatibility with the same member P(u) implies each vertex is within distance two of the root v, since if all its root paths have length >=3 no sum of two is five. A vertex at distance two must have both lengths two and three in its profile. A degree-one root would have a neighbor with profile {1}, so is impossible.

Take the unique block B containing the root (it is unique because the root is not a cut vertex). All external limbs at vertices w in B attach at w!=v. Because the root has eccentricity <=2, every such w is adjacent to v and every external vertex of its limb is adjacent to w. Such a limb with s>=2 nonroot vertices has connected graph on its nonroot vertices, hence at least s-1 internal edges plus s edges to w. Its incremental defect is 3e-4s>=2s-3>=1. Remove all these nonleaf external limbs, but retain the direct leaf-only limbs. The resulting Q is saturated, has D(Q)<=D(L), and has the same root path profiles for its retained vertices: no simple path from v to them could traverse any removed limb and return to the same articulation. Thus Q is self-compatible. B must be cyclic (if v lay only in a bridge block it would have degree one). Its core is a 2-connected block with direct leaves.

We use the same short-chain discharge as in the finite-cutoff proof, now with the single distinguished hub H={v}, whether or not its core degree is high. Include v as an additional branch in suppressing degree-two chains if its core degree is two. All other branches have degree >=3. If there are no other branches, the core is a cycle, which by saturation must be K3 without leaves; then D(Q)=0. Otherwise the suppressed kernel is loopless. No core vertex or leaf is farther than two from v. Every chain has length <=3, as follows. A chain of length >=4 not incident with v has a middle vertex at distance >=3. A chain of length >=5 incident with v also has an interior at distance >=3. A length-four chain v-a-b-c-y can satisfy radius two only if vy is an edge. The profile of a is then exactly {1,4}: any non-direct path must reach y and traverse the three terminal edges to a. The profile of b is exactly {2,3}: paths via a have length two, via y have length three, and a length-four path via y would require a two-path from v to y outside the ear, giving C6 together with the four-ear. These two profiles have no complementary sum five, contradiction. The same chain-length reasoning works when v is an artificially distinguished degree-two branch, because it uses only the degrees of the interiors.

Thus every short-chain low branch lies at distance one (A) or two (B); the same geometric restrictions hold (L=3 low-low only A-A, L=2 low-low needs an A). No far vertices, long chains or exceptional marks occur. No leaf is attached to v (root-to-leaf profile {1}), and no leaf is supported at distance two (it would lie at distance three). The problematic Z supports from the preceding proof do not occur: an A branch supporting a leaf must have a direct A neighbor, else the leaf could not have a three-path from v. Likewise a supported midpoint of an H-B L=2 chain would have no two-path from v to its support, so its leaf would lack a three-path. All leaf-support restrictions continue to hold if v is distinguished of degree two; in particular splitting at v creates no new eligible support.

Run the two-pass charge argument with all low branches good, high hub deficit -4 (no attached leaf), and no exceptional vertices. The B transfers give >=1/8 except the Y case, which requires three distinct high hubs and is therefore impossible. The A0 argument and second transfers give >=1/8 on every low A. This yields, writing b for the number of branches including v,

    D(Q) >= 3-4+(b-1)/8 > -1

since b>1. Integrality gives D(Q)>=0, hence D(L)>=0. QED.

This is why the eventual period is three, not a potentially larger least common multiple of sizes of neutral cut-vertex attachments.

## 3. Bound arbitrary saturated graphs with no unmarked parallel pure four-ears

We now handle cut vertices and bridges. For a rooted saturated graph G with root r not a cut vertex and root eccentricity <=d<=5, assume D(G)<=K, K>=0, and there is no parallel pure four-ear pair whose interiors avoid r. We prove |G|<=B(K,d), where

    S=2^15,
    B(K,0)=1,
    B(K,d+1)=C(K+35S,K+14)+(K+8+5S) B(K+8,d).         (2)

The root itself is allowed as an endpoint of an ear. Root eccentricity zero means one vertex. For the inductive step, choose the unique block B containing r (a bridge is allowed as a block). Every outside component attaches to one vertex v of B and meets B only at v; grouping each such component together with v gives a saturated limb L_i rooted at v. This is the standard block-cut tree decomposition, or follows directly since a path through outside vertices connecting two distinct vertices of a maximal block would enlarge it. Paths with both endpoints retained after an entire limb deletion cannot use that limb, since they would have to repeat v. Hence deleting any set of limbs preserves saturation. Distinct outside limbs have disjoint nonroot vertices. None is attached at r because r is not a cut vertex. Their root eccentricities are <=d-1: every shortest r-to-vertex path must reach v first, at cost at least one. In particular all their vertex profiles are nonempty subsets of {1,2,3,4}; there are at most 15 possible subsets and at most S possible profile families.

Keep the leaf-only limbs (one nonroot vertex) with B, making Q. The remaining nonleaf limbs satisfy the exact additive defect formula

    D(G)=D(Q)+sum_i d_i,       d_i=D(L_i)+1.

All positive d_i together total at most K+8: delete them, use the uniform lower bound -8 for the remaining saturated graph, and compare defects. There are therefore at most K+8 positive nonleaf limbs, and each individual limb, positive or not, has D(L_i)<=K+8.

Each nonpositive nonleaf limb has a vertex at distance >=2 from its root: if the root were universal, the connected nonroot graph with s>=2 vertices would give incremental defect >=2s-3>=1, as in the preceding lemma. Any two distinct vertices v,w of B supporting such nonpositive limbs must be adjacent. Take deep vertices from the corresponding limbs, one at distance >=2 from each root. Their five-path exits and enters via v,w and has at most one edge between those roots, forcing the edge vw. Thus at most five vertices of B support nonpositive nonleaf limbs, since a clique of size six is forbidden.

At each such root, no nonpositive limb can have the same profile family as any other limb there: equal families imply self-compatibility, whose lemma gives strictly positive incremental defect. Consequently there are at most S nonpositive nonleaf limbs per root, altogether <=5S. The uniform lower bound D(L_i)>=-8 gives d_i>=-7, so the total negative increment is at least -35S. Therefore

    D(Q)<=K+35S,
    number of nonleaf limbs <=K+8+5S.

Mark in B the root r and all vertices supporting nonleaf limbs. There are at most 1+(K+8)+5=K+14 marked vertices, counting the positive limbs individually and the nonpositive roots as above. If Q contains an unmarked parallel pure four-ear pair, its interior vertices have no additional attachments in G and avoid r; they are still a pure parallel pair in G, contradiction. If B is cyclic, Q has 2-connected core B with direct leaves, so the marked block bound gives |Q|<=C(K+35S,K+14). If B is a bridge, Q is a saturated tree, necessarily K2 (a larger tree has a pair with unique simple path length two), and this same bound holds.

Each L_i has no parallel pure four-ear pair whose interiors avoid its own root: any such pair would remain pure in G, with interiors avoiding r, because the only external attachment of L_i is at its root. Therefore the induction hypothesis gives |L_i|<=B(K+8,d-1). Sum the vertex counts, dropping the harmless overlap subtractions at roots:

    |G| <= C(K+35S,K+14)+(K+8+5S)B(K+8,d-1)=B(K,d).

This completes the induction. Every connected graph with at least two vertices has a noncut vertex (take a leaf of a spanning tree); every saturated graph has diameter <=5. Consequently any C6-saturated G of D<=K with no pure parallel four-ear pair has |G|<=B(K,5).

## 4. Canonical reduction and exact eventual recurrence

The two-ear deletion theorem proves that in a saturated graph two pure four-ears on the same pair of endpoints force adjacency of those endpoints, and deletion of either one's three interior vertices preserves saturation and D. The A8 insertion theorem proves that an adjacent pure four-ear can be repeated arbitrarily, adding three vertices and four edges per copy. Neither direction needs any minimum-rank assumption.

An endpoint of an adjacent pure four-ear must have core degree >=3: otherwise the endpoint and the three ear interiors all have degree two in the core (no leaves at these vertices are possible by the support obstruction). The endpoint, the ear, and its other endpoint form a five-cycle attached to the rest only at that other endpoint. The vertex at distance two along this cycle from the first endpoint is nonadjacent to it, and every simple path between them stays on the cycle, with lengths two or three. This contradicts saturation. (The degree-two chain and leaf-support assertions refer to the core; if an endpoint had a leaf, its neighbor along the ear has core degree two, which is forbidden.)

As a result, deleting all but one ear at a parallel pair leaves both endpoints as branches (there is still an adjacent pure four-ear) and affects no other chain or leaf support. No new pure four-ear endpoint pair is created by such a deletion: all surviving branch degrees remain >=3, all other vertices retain their degrees, and the removed vertices belong to a whole degree-two chain. So the reduction deletes exactly the excess multiplicities at the original pure adjacent four-ear sites. Its isomorphism type is independent of which copies are kept. It remains saturated and preserves defect and n mod 3. By the preceding bound its order is <=B(K,5). Conversely one can independently insert copies at all retained adjacent pure four-ear sites. No additional site can be formed by insertion, since an endpoint must be a branch and the newly inserted interiors have degree two and can never serve as endpoints. Any pure four-ear containing a newly inserted interior is that entire new chain. Thus the reduced graph is a genuine finite template with only multiplicities as unbounded parameters. A8's pairwise disjointness and 71-pair bound apply to these kernel chains even across different blocks, so there are at most 71 sites.

For extremal graphs the published upper construction gives D<=4 for all n>=9. Evaluation of (1)-(2) at K=4,d=5 gives N0 above. If n>N0, an extremal graph at n has a parallel pure four-ear pair, hence insertion proves sat(n+3,C6)<=sat(n,C6)+4. An extremal graph at n+3 also has such a pair, and deletion proves sat(n,C6)<=sat(n+3,C6)-4. Combining proves exact equality, without any eventual stabilization assumption.

The reduced template of any sufficiently large extremal graph contains an adjacent pure four-ear, since a parallel pair was present and one copy remains. Its D and residue are unchanged and its order <=N0. Conversely every saturated seed with an adjacent pure four-ear can be pumped to arbitrarily large orders in its residue, preserving D. Thus the eventual defect is exactly the minimum over the finite seed list stated in Theorem 3. The known upper construction ensures a seed exists in each residue. This does not identify which seeds attain those minima.

## Verification and novelty scope

[C6Periodicity121.lean](../sims/C6Periodicity121.lean), exact blob 91b3f1ce0d74bbc6d4748ed8800fc102ba7e7f6b, passes strict Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; 12 checked declarations, standard axioms only. It checks the duplicate-center path budget, attachment distance argument, positive-increment arithmetic, self-compatible charge integrality, marked block inequalities, recursive integer constant and defect/recurrence algebra. The geometric and block decomposition proofs are analytic; the earlier finite-cutoff charge proof is a substantive dependency.

A targeted literature search on 2026-12-13 for "C6 saturation number eventual periodicity sat(n+3)" and related terms returned the source's bounded-error result and the recent work on longer even cycles, but no exact eventual period-three theorem. That is negative search evidence, not an independent priority certificate. This is a complete author-level recurrence and finite-template theorem, not a complete solution of the original request for exact sat(n,C6), and no original count increment is claimed. Independent review should especially audit the self-compatible radius-two discharge, block attachment profile argument, and preservation of branch status in canonical reduction.
