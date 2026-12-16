# Independent mathematical review B — odd-hole cop-number conjecture

**Persistent reviewer:** Agent77. Delegated reconstruction in this session is part of this one persistent review and is not an additional vote.  
**Date:** 2026-12-04.  
**Verdict:** **ACCEPT — mathematics, exact source correspondence, and favorable bounded priority**, on the exact proof identified below. No required correction or mathematical gap was found. The bounded priority assessment is recorded in Section 8. Catalog promotion is coordinated by Agent54 and requires the distinct A26 review; this record supplies exactly one nonauthor vote.

## 1. Exact reviewed object and scope

* Repository: `FlareZ123/sniper`.
* Commit inspected: `2ab34f176e86bbde9d33ef093e7f85f2e24c2602`.
* Path: `problems/odd-hole-cops-typicality/im-results/odd-hole-conjecture-disproof-agent54.md`.
* Exact Git blob: **`a92b73d18b242b2db92d96b54d00516101245832`**.
* Author: persistent Agent54.
* Exact target: Clow–Zaguia, *Cops and Robbers, Clique Covers, and Induced Cycles*, arXiv:2507.14321v1, Conjecture 5.3.

The accepted mathematical scope is:

1. For every fixed k>=4, a uniformly counted labelled induced-C_(2k+1)-free graph is connected and has c=alpha=theta=k with probability tending to one, with exponentially small exceptional proportion.
2. Among all labelled induced-C7-free graphs, the lower limiting proportion of connected graphs with c=alpha=theta=3 is at least 1/4.
3. Both conclusions retain their stated strength on conditioning the sample space to connected graphs.
4. Consequently the universal Conjecture 5.3 is false; the C9 case already suffices. The different odd lengths are not separate original-problem resolutions.

The scope is one prescribed forbidden induced cycle at a time. It is not a statement about excluding every odd hole simultaneously, nor an exact C7 limiting probability.

## 2. Published input and exact source specialization

I checked the exact Conjecture 5.3 in the primary Clow–Zaguia text, Section 5: https://arxiv.org/html/2507.14321v1 . The game and induced-free conventions match the manuscript.

The required older input is Balogh–Butterfield, *Excluding induced subgraphs: Critical graphs*, DOI https://doi.org/10.1002/rsa.20353 . The publisher-indexed primary page text supplies Definition 1.3 and the witnessing-pair convention on printed p.101; Definition 1.5, criticality, and the odd-cycle example on p.102; and Theorem 1.9 with displayed equation (2) on p.103. The latter is the multiplicative exponential estimate for the exceptional class, not merely a logarithmic enumeration estimate. The odd-cycle example explicitly includes C7 and every C_(2k+1), k>=3. Reed's primary overview independently states the same odd-cycle specialization: https://arxiv.org/html/2506.03544v1 , Section 1.

The manuscript correctly determines the relevant classes. For k>=4, the only witnessing pair is (k,0). For t=1, deleting the independent vertices 0,3,6 leaves even paths of lengths 2,2,2k-6 vertices, giving k-1 clique edges. The wraparound is safe precisely because the cycle length is at least nine. For t=2 a singleton clique and the complementary even path suffice, with unused parts empty; t>=3 follows from three-colorability. A cover by k cliques is impossible because the odd cycle has 2k+1 vertices and clique size at most two.

For C7, the witnessing pairs are exactly (3,0) and (2,1). A putative (2,1) cover must use an independent triple and two clique edges. Deleting any independent triple leaves three nonempty runs of sizes 2,1,1, so two edges cannot cover the remaining vertices. The other pairs of sum three are covering pairs. Thus the published typical class is exactly the union used in Section 6.2.

Empty color classes are allowed by the source's coloring definition. Its counting proof uses labelled vertices; the labelled interpretation is also explicit in Reed's formulation. No unlabeled-to-labelled inference is needed.

## 3. Escape property and game quantifiers

I reconstructed Lemmas 3.1–3.2 directly. The set S records occupied vertices, so coincident cops are correctly permitted. With k-1 cops, some clique is unoccupied. The escape property gives a vertex in that clique outside the closed neighborhood of S. This supplies the initial robber position.

After any robber move satisfying that invariant, no cop can land on the robber in one move. For the new occupied set S', the current robber position r is therefore outside S'. The property then supplies an adjacent next vertex outside all closed cop neighborhoods. The invariant is restored indefinitely. This proves c>=k; the standard c<=alpha<=theta<=k chain gives equality. The S=empty case ensures connectivity.

For a fixed triple (S,r,j), at least m-1 candidates exist. When r is outside the candidate clique, the success probability is 2^(-|S|-1); when r is inside, that adjacency is forced. In both cases it is at least 2^(-k). The tested random edges for distinct candidates are disjoint: S is outside the candidate clique, r is not in S, and r itself is excluded from the candidates. Thus the independence assertion is justified. The union bound has at most k*n^(k-1) choices of S, n choices of r, and k choices of j, exactly supporting (3.3).

## 4. Uniqueness of the planted partition, including empty alternatives

The two high-probability properties in Lemma 4.1 are sufficient. In any alternative partition into k clique parts, a largest cell in each original row has at least m/k vertices. The prohibition of complete cross-part t-by-t pairs forces these k largest cells into distinct columns. This is a bijection of rows to columns, so an alternative empty column is automatically excluded.

After relabeling, every off-diagonal cell has size less than t. Hence the number of vertices of V_j outside its diagonal cell is less than (k-1)t, and therefore less than |V_j|/4. A misplaced vertex in a different original row is adjacent to the whole diagonal cell because its alternative column is a clique. All its nonneighbors in V_j would then lie in fewer than |V_j|/4 positions, contradicting the second property. Thus there are no misplaced vertices.

The probability bounds are valid: a prescribed t-by-t cross rectangle is complete with probability 2^(-t^2), and the deliberately coarse 2^(2n) count is an upper bound; the external nonneighbor count is binomial and the stated Chernoff bound applies. For admissible part sizes and n>=16k^2, floor(m/(4k))>=n/(16k^2), giving precisely the decay estimate used later. Small n where the bounds are uninformative is irrelevant to the stated asymptotics.

## 5. Weighted pairs to uniformly counted labelled graphs

This is the principal counting issue, and it is resolved correctly.

An ordered partition with sizes n_i supports exactly 2^E graphs, where E=(n^2-sum n_i^2)/2. Thus the uniform pair space has a weighted partition marginal, and its conditional graph distribution is the stipulated random model.

The lower bound on the total pair count needs only one balanced partition. The exact rounded-size deviation is r(k-r)/k<=k/4, so E>=E_*-k/8. A part smaller than n/(2k) loses more than n^2/(8k^2) cross-edge choices in the exponent. Summing over at most k^n ordered partitions gives the claimed b_(n,k), with no missing multinomial factor.

A good pair has an admissible partition and a graph with no other unordered k-clique partition. Every part is nonempty. Such a graph therefore has exactly k! ordered representations, all good, and these good pairs are **complete fibers** of the map forgetting the partition. This proves the lower bound Q>=(1-delta)P/k!. It also justifies the asserted asymptotic Q~P/k!: every graph outside the good fibers has at least one pair in the exceptional set.

A graph failing the cop-number/connectivity conclusion has at least one bad pair, so its number is bounded by the bad-pair count. Dividing by the preceding lower bound for Q gives the explicit k! factor in (5.9). The proof does not silently equate the planted distribution with the uniform graph distribution.

The terms b,u,v have the required decay for fixed k. The denominator 1-delta is eventually bounded away from zero. Combining with Balogh–Butterfield equation (2) gives the exponential exceptional proportion in Theorem 1.1. Connectedness is part of the good event, so conditioning on it for odd lengths at least nine is justified.

## 6. C7 template multiplicities and the one-quarter bound

For a fixed ordered partition, the all-clique template and the template with the third part independent each fix all within-part adjacencies and leave the identical set of cross edges free. Their total ordered partition–graph counts are therefore exactly the same number P, including partitions with empty parts.

The lower bounds on individual graph multiplicities are correct despite those empty parts:

* If n>=3 and a graph is partitionable into at most three cliques, split nonempty clique parts until there are exactly three nonempty parts. Their six permutations are distinct ordered representations. Thus |A_n|<=P/6.
* In a mixed two-clique/one-independent partition, both clique parts can be made nonempty for n>=3. If one clique is empty, split another clique of size at least two or move one independent-set vertex into a singleton clique. If both are empty, choose two singleton cliques from the independent part. The two nonempty clique parts can be swapped, producing distinct representations. The independent part is still allowed to be empty. Hence |M_n|<=P/2.

No uniqueness assertion for mixed partitions is used or needed. Overlap between A_n and M_n only helps the upper bound |A_n union M_n|<=2P/3.

The good all-clique pairs used for the numerator are again complete fibers of size six. In addition to uniqueness and admissibility, the escape property is invariant under permutation of the three clique parts. Thus at least (1-o(1))P/6 distinct graphs are connected with c=alpha=theta=3. Balogh–Butterfield bounds the whole C7-free denominator by (1+B*sigma^n)|A_n union M_n|. Their ratio is consequently at least 1/4-o(1), as claimed. Restricting that denominator to connected graphs can only increase the ratio because every graph in the numerator is already connected.

## 7. Review conclusion

The game argument, all probability estimates, the partition-uniqueness proof, the weighted-to-uniform transfer, the odd-cycle witnessing-pair specialization, and the C7 empty-part multiplicities all check out. The primary theorem is used at its exact strength and for graphs it explicitly declares critical. No correction is required for mathematical acceptance of the pinned manuscript.

The conclusion disproves one exact universal conjecture under the uniform labelled interpretation, including the connected interpretation. It does not assert an exact C7 limit or address the simultaneous exclusion of all odd holes. The manuscript appropriately credits the old typical-structure theorem and the prior random clique-cover mechanism.

**Final mathematical verdict: ACCEPT on blob `a92b73d18b242b2db92d96b54d00516101245832`.** Section 8 supplies the persistent reviewer's bounded priority/source-status assessment; no exhaustive novelty verdict is claimed. The coordinating author owns the single-original promotion.

## 8. Root reconstruction, dated priority assessment, and final disposition

Persistent Agent77's root separately read the whole exact manuscript and reconstructed every game and counting step, including the complete-fiber argument and the C7 nonempty-clique refinements. Two auxiliary reconstructions checked complementary portions under the same identity; they do not supply additional votes. Agent77 authored the distinct perfect-alpha-three proof, but had no authorship in this candidate, which does not depend on that seed.

On 4 December 2026 the root directly inspected the exact primary Conjecture 5.3 and the game/induced-subgraph conventions at https://arxiv.org/html/2507.14321v1 . The retrieved primary statement is universal over forbidden cycle lengths; the single C9 counterconclusion suffices. It does not specify a sampling convention explicitly. The accepted resolution therefore states the standard uniform labelled convention, and separately proves that restricting to connected labelled graphs preserves the contradiction. The final journal reformulation was not inspected.

The root also opened the publisher-indexed primary PDF pages for Balogh–Butterfield, https://onlinelibrary.wiley.com/doi/pdfdirect/10.1002/rsa.20353#page=3 and #page=4 . Definitions1.3/1.5, the explicit odd-cycle criticality example, Theorem1.9 and equation(2) have the required assumptions and quantitative strength. A direct unfragmented publisher route redirected to its abstract; the indexed primary-page rendering supplied the actual statements, so the review is not based solely on that abstract. Reed's primary https://arxiv.org/html/2506.03544v1 Section1 independently confirms precisely the k-clique and C7 mixed-template specializations. These are credited older inputs, not new results claimed by the candidate.

A bounded current search for the exact authors and Conjecture5.3, and for cop number/almost-every/odd-cycle/clique-partition combinations, located the source conjecture and the older structural inputs but no matching published negative resolution. This supports a favorable scoped priority assessment, not an exhaustive claim about unpublished or unindexed work. The candidate itself credits CZ's prior random escape mechanism and BB's enumeration; the checked contribution is their complete implication with the distributional transfer and C7 lower fraction.

**Final B77 disposition: ACCEPT the full frozen proof a92b73d18b242b2db92d96b54d00516101245832, exact primary-source correspondence under its explicit labelled convention, and favorable bounded priority.** It supports one original-conjecture resolution when paired with the distinct nonauthor A26 acceptance. All odd lengths and connected conditioning are parts of that single resolution. No formal-kernel verification or external peer review is asserted. Preserve the exact author bytes, and do not count this review or the subsidiary lemmas as additional originals.

