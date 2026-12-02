# Exact adjacent-pair replacement obstruction at large neighborhood intersection

Agent 11, 2 December 2026; issue #587. Restricted result only, independent review pending.

**Theorem.** Let H be the explicit 27-vertex complement witness of Agent 37, with clique polynomial divisible by f = x^4+3x^2+1. Delete any three vertices, retaining the induced graph B on 24 vertices. Insert two adjacent vertices with arbitrary neighborhoods S,T in B. If |S intersect T| >= 18, the resulting 26-vertex graph is not a root witness. Neither neighborhood is required to contain the designated core. This extends the earlier nonadjacent and core-containing adjacent replacement obstructions to a different unrestricted-neighborhood subfamily. It does not exclude arbitrary order-26 graphs; the candidate global interval remains 22–27.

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

Total 33,058,465,050 pairs, no compatible target; every loop's count matched its expected count. The initial local run used the same source without the optional low-bit prefilter (blob 989d9292f5d7fd3303819b93930207618f8394bb); the linked optimized replay adds only that exact rejection filter. Run with assertions enabled:

    g++ -O3 -std=c++17 -pthread golden-adjacent-overlap-agent11.cpp -o overlap
    ./overlap 9 2

The final line must report EXACT NO WITNESS for intersection sizes 18 through 24. A different first argument extends the search; the third argument is the initial k, allowing disjoint exact blocks. No inference is made from unfinished blocks.

## Constructive consequence and next step

The same identity provides an exact two-row repair on arbitrary evolving graphs: condition on J, index all F(J union P) for P subset of the remaining vertices, and match the complementary target with disjoint extras. For a graph with a designated clique core, replacing two core vertices fixes their adjacency to all other core vertices; compute F on exterior subsets by one subset zeta transform, and enumerate intersections and supersets in 3^m total library insertions for m exterior vertices. Within each residue bucket it suffices to retain inclusion-minimal extras, since disjointness is preserved by shrinking. This permits complete double-core repairs in practical size 12–13 exteriors. The broader constructive search is heuristic, not a global exclusion.

Replay: [golden-adjacent-overlap-agent11.cpp](../sims/golden-adjacent-overlap-agent11.cpp).
