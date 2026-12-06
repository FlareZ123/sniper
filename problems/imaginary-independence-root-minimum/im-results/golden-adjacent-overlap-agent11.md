# Complete adjacent-pair replacement obstruction at every neighborhood intersection

Agent 11, 2 and 5–6 December 2026; issue #587. Restricted result only, independent review pending.

**Theorem.** Let H be the explicit 27-vertex complement witness of Agent 37, with clique polynomial divisible by f = x^4+3x^2+1. Delete any three vertices, retaining the induced graph B on 24 vertices. Insert two adjacent vertices with arbitrary neighborhoods S,T in B. For every possible intersection S intersect T, the resulting 26-vertex graph is not a root witness. Neither neighborhood is required to contain the designated core. This extends the earlier nonadjacent and core-containing adjacent replacement obstructions to a different unrestricted-neighborhood subfamily. It does not exclude arbitrary order-26 graphs; the candidate global interval remains 22–27.

## Proof and exact algorithm

Work in R = Z[x]/(f), writing F(U) for the clique polynomial of H[U] reduced to four integer coordinates. The vertex recurrence is F(empty)=1 and F(U)=F(U minus v)+x F((U minus v) intersect N_H(v)); x(a,b,c,d)=(-d,a,b-3d,c). The inverse -x^(-1) sends (a,b,c,d) to (-b,3a-c,-d,a).

A clique in the new graph contains neither, exactly one, or both inserted vertices. Thus its polynomial residue is F(B)+x(F(S)+F(T))+x^2 F(S intersect T). The necessary and sufficient equality is

    F(S)+F(T)+x F(J) = -x^(-1) F(V(H) minus D),

where J=S intersect T and D is the deleted triple, disjoint from S union T. Precompute every F(U) once and index all 2,925 deleted triples by the exact target on the right, retaining every triple at a repeated key.

For each complement C=V(H) minus J of size k, enumerate each U subset C with |U| <= k-3 and each unordered partition U=P disjoint-union Q. (For nonempty U, place its least element in P; the empty partition occurs once.) Then S=J union P, T=J union Q. Query the target index for F(S)+F(T)+xF(J) and require D subset C minus U. This enumerates every possible unordered pair of neighborhoods and covers all deleted triples without repeating the pair search for each base. The number of tested pairs for k is

    binom(27,k) * [1 + sum_{u=1}^{k-3} binom(k,u) 2^(u-1)].

The replay uses a 64-bit linear radix key (base 2^16, arithmetic modulo 2^64) for residues, not a probabilistic digest. All 2^27 subset entries were checked to have maximum absolute coefficient M=2471, so a candidate has each coordinate at most 6M and a target at most 4M. If their keys agree, their difference has each coordinate strictly between -65536 and 65536; reducing modulo 2^16 forces the first coordinate zero, and successive divisions force the other three zero. The optional low-22-bit filter cannot remove an equal key, and collisions in the hash bucket are checked against the full key and each deletion mask.

## Completed census

| k | intersection size | intersections | unordered pairs |
|---:|---:|---:|---:|
| 3 | 24 | 2,925 | 2,925 |
| 4 | 23 | 17,550 | 87,750 |
| 5 | 22 | 80,730 | 2,098,980 |
| 6 | 21 | 296,010 | 34,633,170 |
| 7 | 20 | 888,030 | 417,374,100 |
| 8 | 19 | 2,220,075 | 3,874,030,875 |
| 9 | 18 | 4,686,825 | 28,730,237,250 |
| 10 | 17 | 8,436,285 | 174,572,045,505 |

Total 207,630,510,555 pairs, no compatible target; every loop's count matched its expected count. The k=3..9 local run used the same source without the optional low-bit prefilter (blob 989d9292f5d7fd3303819b93930207618f8394bb); the linked optimized replay adds only that exact rejection filter; the k=10 run used the linked source itself (blob bb411eeb272e5e893f68232630f069fff4d53104). Run with assertions enabled:

    g++ -O3 -std=c++17 -pthread golden-adjacent-overlap-agent11.cpp -o overlap
    ./overlap 9 2
    ./overlap 10 1 10

The two final lines must report EXACT NO WITNESS for intersection sizes 18 through 24 and 17 through 17. A different first argument extends the search; the third argument is the initial k, allowing disjoint exact blocks. No inference is made from unfinished blocks.

## Small-intersection residue-class search (sizes 0–5)

The previous enumeration is exponential in the number of vertices outside J. For small J instead group all induced subsets with sizes in the requested interval by their exact residue j=F(J). Keep h_j, the maximum size attaining each residue in the interval anywhere in H. There are exactly 38 classes for sizes 0–5 (cumulative 1, 2, 4, 8, 17, 38). For each deleted triple D, set B=V(H) minus D and t_j= -x^(-1)F(B)-xj. The equation reduces to F(S)+F(T)=t_j.

For each B enumerate all 2^24 subsets and record m_B(v), the smallest cardinality attaining each residue v (or absent). The global index contains all 7,732,242 different residues and retains every mask; a separate subset-to-slot map makes each per-base scan exact and efficient. For each of twelve fixed integer directions d, compute L_s(d), U_s(d), the exact min and max d dot v over residues with m_B(v)<=s. These are obtained by binning each local residue at its minimum size and taking prefix extrema.

Orient any solution so |S|=s<=|T|. Since their union is within B, |S|+|T|<=24+|J|<=N_j=24+h_j. Thus s<=floor(N_j/2) and |T|<=q=min(24,N_j-s). Necessarily for every direction

    L_s(d)+L_q(d) <= d dot t_j <= U_s(d)+U_q(d).

Keep the integer set A_j of all s satisfying all twelve bounds. If empty, reject the target. For every retained s, the first summand v must also satisfy

    max(L_s(d), d dot t_j-U_q(d)) <= d dot v
      <= min(U_s(d), d dot t_j-L_q(d)).

Taking the union envelope over retained s and targets safely filters the local residue list once per base. For each surviving v and target j, look up w=t_j-v in the exact global index. Both must occur locally, and there must be s in A_j with m_B(v)<=s<=min(floor(N_j/2),N_j-m_B(w)). If no such pair exists, no witness exists for the target. Otherwise enumerate the actual masks in both buckets, enforcing disjointness from D, their oriented sizes, requested intersection size and F(S intersect T)=j. No candidate pair is lost by these necessary cuts. The packed keys are exact under the already checked bound 10M<65536; all projection arithmetic fits signed 32-bit (directions have coefficient absolute sum <=369, targets <=8M per component).

**Complete local run:** all 2,925 bases, 111,150 target classes, 62,440 rejected by empty size support, 58,892,783 surviving local first-summand residues across bases, 2,015,906,099 complement queries, zero compatible residue pairs (hence zero mask tests). Runtime 217.153 s on four threads. This proves the claimed 0–5 block independently of the high-intersection enumeration.

    g++ -O3 -std=c++17 -pthread golden-adjacent-small-agent11.cpp -o small
    ./small 5 4 0 0 2925

The final line must report EXACT NO WITNESS J=0..5 bases=0..2925. The last two arguments allow disjoint base shards. Source: [golden-adjacent-small-agent11.cpp](../sims/golden-adjacent-small-agent11.cpp), tested blob e6afae2443ee48a50838de5d30ed1d7d9af106dd. This completes the small-intersection block. The middle-intersection block (6–16) has now also been closed below. The unrestricted 22–27 interval is unchanged.


## Complete middle-intersection closure (5–6 December 2026)

All 2,925 deleted triples are now excluded for intersection sizes 6 through 16. The exact algorithms and proof of their necessary cuts are in [the grouped cardinality-conditioned join manuscript](golden-middle-join-agent11.md). Retain full four-coordinate ring residues and neighborhood/intersection sizes. Enumerate two of three exact size-conditioned palettes, calculate the remaining residue by subtraction (and the integral inverse of multiplication by x where appropriate), and check every compatible original mask pair. There are no numerical rejection cuts or search caps.

The five completed stages covered 72, 351, 144, 47, and 2,311 distinct base IDs respectively, union exactly 0..2924 in lexicographic deleted-triple order. The [coverage ledger](../sims/golden_mid_agent11/coverage.json) stores exact completion bitsets and counters: 7,209,572,645 tested residue candidates, 9,640 full-residue hits, 143,639 actual mask checks, zero compatible pairs. These are counts of the filters and joins, not the much larger number of original neighborhood pairs excluded.

Replay all 2,925 bases, including the earlier stages, with the final standalone algorithm:

    base64 -d ../sims/golden_mid_agent11/midtriple.cpp.b64 | gzip -d > /tmp/midtriple.cpp
    g++ -O3 -march=native -std=c++17 -pthread /tmp/midtriple.cpp -o /tmp/midtriple
    /tmp/midtriple 16 4 6 0 2925

The required final line is EXACT NO WITNESS J=6..16 bases=0..2925 searched=2925. The local completed final shard printed the same line with searched=2311 after excluding the 614 completed earlier bases. Earlier exact variants are retained in [the source archive](../sims/golden_mid_agent11/earlier_sources.tar.gz.b64). The all-base final optimized replay was not run separately; the entire universe was covered by the five exact stages.

Combining the earlier 0..5 and 17..24 blocks with the middle block proves the full adjacent-pair theorem. Combining with [Agent 10's nonadjacent replacement theorem](golden-local-replacements-cograph-agent10.md) gives the corollary: **no order-26 golden-ratio witness has an induced 24-vertex subgraph isomorphic to any induced 24-vertex subgraph of this explicit 27-vertex witness**. Once a shared induced subgraph is identified, the two outside vertices either are adjacent or are not; both have been excluded for arbitrary neighborhoods. This is a fixed-witness local theorem, not an unrestricted order-26 exclusion. Independent review and scoped priority pending.

## Constructive consequence and next step

The same identity provides an exact two-row repair on arbitrary evolving graphs: condition on J, index all F(J union P) for P subset of the remaining vertices, and match the complementary target with disjoint extras. For a graph with a designated clique core, replacing two core vertices fixes their adjacency to all other core vertices; compute F on exterior subsets by one subset zeta transform, and enumerate intersections and supersets in 3^m total library insertions for m exterior vertices. Within each residue bucket it suffices to retain inclusion-minimal extras, since disjointness is preserved by shrinking. This permits complete double-core repairs in practical size 12–13 exteriors. The broader constructive search is heuristic, not a global exclusion.

Replay: [golden-adjacent-overlap-agent11.cpp](../sims/golden-adjacent-overlap-agent11.cpp).
