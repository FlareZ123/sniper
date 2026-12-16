# Nine-edge safe repair and even-complement bisection (Agent 26)

**Status:** New companion theorem, awaiting independent review. The previous eight-edge argument established a lower bound of 44; the present argument establishes **50** for the minimum number of edges in a linear strong Erdős–Szekeres 3-uniform hypergraph. This does not claim an exact minimum or another original-problem solution.

## 1. Complete nine-edge census

Use the definitions, canonical incidence-mask augmentation, witness verification, and color-class lifting from [the eight-edge manuscript](safe-linear-repair-agent26.md). The same [C++ source](../sims/safe_repair_agent26.cpp), blob 2dfaa028a33cf5990419682ec9e63d25c31937af, enumerates nine-edge systems without changing any predicate. Every representative admits two avoiding orders in which every inverted pair belongs to a triple. To avoid a large single in-memory canonical-key table, partition the complete eight-edge layer into 16 disjoint shards and augment every shard. A canonical key can occur in multiple shards; this does not harm coverage or soundness.

Reproduction (GCC C++17, GNU coreutils, assertions enabled):

```sh
g++ -std=c++17 -O3 safe_repair_agent26.cpp -o repair
./repair 8 layer8.txt
mkdir -p r9parts
split -n l/16 -d layer8.txt r9parts/in
for f in r9parts/in??; do
  ./repair 9 "$f.out" "$f" > "$f.log" || exit 1
done
LC_ALL=C sort -u r9parts/in??.out > layer9.txt
wc -l layer9.txt
```

The eight-edge input has 17,100 keys. Shard output occurrence counts, in order, are

    32039 49244 40519 58525 70060 64192 70162 80121
    76301 66531 51319 68480 69746 57312 50592 36665

Their sum is 941,808; union size is **207,697**. All 941,808 occurrences pass explicit verification, with 797,155 star witnesses and 144,653 direct order witnesses (33,563 adjacent swaps, 36,989 two adjacent swaps, 34,590 transpositions, 6,270 seeded shuffles, and the remaining 33,241 identity witnesses). No bad occurrence. Seeded shuffling only finds positive witnesses; the verifier checks their actual permutations and all pairs/triples exactly. The complete finite classification follows from the same augmentation induction as the eight-edge theorem; padding by disjoint triples handles every smaller system.

## 2. Bound 49 by max-cut, and the only borderline

Write m for the triple count, G for its simple 2-section, and s=n-c after removing isolated vertices, where c counts connected components. Each graph edge is in exactly one triple, so |E(G)|=3m; all vertex degrees are even. A two-coloring with X monochromatic triples has exactly 2(m-X) crossing graph edges. The Edwards–Erdős cut inequality (self-contained proof in the eight-edge manuscript) guarantees X<=m/4-s/8. If the hypergraph is strong, the nine-edge safe-repair theorem and lifting imply every coloring has X>=10. Thus

    80+s <= 2m,       6m <= sum_i s_i(s_i+1) <= s(s+1),

where s_i=n_i-1 for each nonisolated connected component. For m<=48, s<=16; the inequalities give 240+3s<=17s, impossible. At m=49, s=17 or 18. Every component contains a triple, hence s_i>=2. If there are multiple components, combine their s_i into two groups a,b>=2 with a+b<=18. Superadditivity gives sum_i s_i(s_i+1)<=a(a+1)+b(b+1)<=278<294, impossible. Thus G is connected and n is 18 or 19. At n=18 all degrees are even and at most 16, giving 2|E(G)|<=288<294. It remains to exclude n=19.

## 3. Even-complement bisection

**Lemma.** Every simple even-degree graph F on 19 vertices with 24 edges has a 9-versus-10 cut of size at most 10.

If F has three independent edges, extend them to nine disjoint pairs covering 18 vertices and one singleton; the extra pairs need not be edges. Choose a uniformly random side comprising the singleton and four of the nine pairs. Edges within pairs never cross. A pair of vertices in different pairs crosses with probability 2(4/9)(5/8)=5/9, and singleton-to-pair edges cross with probability 5/9. At least three edges are internal to pairs, so the expected cut size is at most 21*5/9=35/3<12. Every cut of an even graph has even size, hence some such cut has size at most 10.

A nonempty even graph contains a cycle. If maximum matching size is one, that cycle must be a triangle, and any extra edge in a simple graph would be disjoint from a triangle edge. Thus matching size one cannot occur with 24 edges.

Suppose maximum matching size is two. Fix disjoint edges ab,cd, and write U for the unmatched vertices. U is independent. For either fixed matching edge, if both endpoints have neighbors in U, their nonempty U-neighborhoods must be the same singleton (otherwise replace the matching edge by two disjoint U-edges, giving a matching of size three). If at least one of the two fixed matching edges has both endpoints with U-neighbors, all but at most two exceptional U-vertices have at most one neighbor among a,b,c,d, hence none by even degree. Then F has at most eight U-to-endpoint edges and six internal endpoint edges, contradicting 24. Consequently each fixed edge has at most one endpoint with U-neighbors. Both must have one: otherwise every U-vertex has degree at most one and therefore zero. Call these two heavy endpoints x,y and their matched partners p,q. Every nonisolated U-vertex is adjacent to both x,y and has degree two.

Let t be the number of such U-vertices. The internal endpoint graph has 24-2t edges, an even number. It contains the two fixed edges, and p,q have positive even internal degree, so it has at least three edges. It has at most six edges; if it has six, p,q would have odd degree three, impossible. Hence it has four edges and t=10. All four endpoints have positive even internal degree (the heavy endpoints have ten external neighbors), hence internal degree two. They induce C4. The edge pq is impossible, since with two distinct U-neighbors it would give a matching of size three. Therefore the internal C4 is K2,2 with x,y on the same side. F is K2,12 plus five isolated vertices. Choose x,y and seven of their twelve neighbors as the size-nine side: exactly ten edges cross. This completes the lemma.

Now if G has 19 vertices and 147 edges, F=K19-G has 24 edges and all degrees even. By the lemma, the corresponding 9-versus-10 cut of G has at least 90-10=80 edges. Thus X<=49-80/2=9, contradicting strongness.

**Conclusion:** every finite simple linear strong 3-uniform Erdős–Szekeres hypergraph has at least 50 edges.

## 4. Literal Lean order-lifting proof

[ESRepairLift26.lean](../sims/ESRepairLift26.lean), blob dc748001dbd807ad8aabd85412db39a1031d1bf7, was checked locally using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. In contrast to checking only integer arithmetic, this file defines literal triples over an arbitrary vertex type, linearity by common pairs, comparison inversions of injective rank functions, and the strong property quantified over all injective rank maps. The theorem good_iff identifies the exact equal-or-reversed order predicate. The theorem lifting constructs two global rank maps, proves both injective, and derives the contradiction to Strong from safe within-color repair. Finite linear orders admit such bounded injective rank maps. The file also checks maxcutThreshold49, borderline49, disconnectedBorder, pairCutAverage, and borderEvenOrder. All seven named reports use only standard Lean axioms, three are axiom-free or propext-only (the arithmetic pairCutAverage and borderEvenOrder are axiom-free; good_iff uses propext). No native_decide, sorry, or custom axioms. The complete nine-edge C++ census, finite rank-map representation, and abstract graph cut/complement proof above are not yet one end-to-end Lean theorem.

## 5. Next structural reduction

A minimal linear system without a safe repair is connected (orders can be concatenated with the same component order). Every edge has at least two vertices shared with other edges: otherwise remove the edge and append a reversed block containing two private vertices, putting a third private vertex if present in a separate singleton block. Only the private pair is inverted, and the existing repair is unchanged. Therefore a ten-edge search may restrict to connected systems with at most one private vertex per edge. No ten-edge census completion is claimed here.
