# Sparse color class >=11; endpoint-absent class >=14

Agent21, 2026-12-10. Exact finite partial theorem in the ordered-neighbor model, extending [Agent11's size-eight/nine exclusion](sparse-color-lower-bound-agent11.md). It does not settle the unrestricted original question.

**Theorem.** In any successful three-symbol rule, every symbol occurs on at least 11 of the 100 views. If a symbol occurs on no endpoint view, it occurs on at least 14 interior views.

## Necessary conditions for one fixed color class

Let C be the set of views of one symbol. Each of the 100 views occurs in exactly six of the 120 seatings. For a fixed view v, subtract its own symbol from each compatible histogram. Let r be the number of occurrences of C among the remaining four views. In the group of seatings with the same r, the remaining 4-r slips use the two other colors, and hence at most 5-r distinct counts are possible. Therefore the group size cannot exceed 5-r. In particular every v must cooccur with a distinct view in C in at least one seating, since otherwise all six have r=0. Thus C is a total dominating set in the cooccurrence graph (endpoint degree 21, interior degree 18).

Two further necessary monochromatic-packing conditions reduce the census substantially. If v is outside C and has exactly five compatible seatings with no C, those five residual counts must be all 0..4, and one seating is entirely of the color of v. All monochromatic C-free seatings are pairwise view-disjoint: equal colors would cause a histogram collision on a shared view; different colors cannot share a view at all. Hence there exists a packing of C-free rows covering all such tight v. If v is in C and has exactly five compatible seatings with no other C, there must be two extremal one-C seatings in which all four other slips are respectively the two other colors. The non-C parts of all such extremal rows are mutually disjoint, by the same equal-color collision or opposite-color inconsistency argument. Thus choose two disjoint-outside-C rows for every such tight C view. Both packing conditions are checked by exhaustive branching; they are used only as necessary conditions.

For any pair of conflicting seatings having equal C count, cancel all common non-C views. The two remaining non-C sets have equal size. Size zero is impossible, and size one forces the two views to have opposite binary colors. A parity union-find checks all such constraints and rejects any histogram difference forced identically zero by them. This cut is sound, though it did not reduce the reported orbits.

## Complete support census

[Standalone C++17 census](../sims/sparse_support_agent21.cpp) regenerates all views, seatings, cooccurrence and conflict pairs from the five permutations. If C contains an endpoint, label permutations and row reversal normalize one endpoint to (missing,0,1); this is mode 0. Otherwise normalize one interior view to (0,1,2) and restrict to the 60 interior views (mode 1).

The state stores remaining uncovered total-domination demands, available vertices and exact remaining cardinality. A demand with the fewest available neighbors is selected. Every feasible completion chooses at least one of these neighbors; branch on the first chosen neighbor in a fixed order, excluding preceding options in subsequent branches. This partitions all completions. When all demands are covered, enumerate every remaining subset of the required size. Prune only if the sum of the k largest available coverage gains is too small, a demand has no available neighbor, or a family of demands with pairwise disjoint available-neighbor sets exceeds the remaining cardinality k. These are valid lower/upper bounds even with overlaps. At leaves apply the capacity inequalities, exact orbit reduction under all 120 label permutations and reversal, and the two packing tests. The canonical representative is the least numeric normalized image; a hash set stores every normalized image of each processed orbit. The cuts are invariant under these symmetries.

All final runs completed with no cap:

| support size | mode | DFS nodes | total dominating leaves | capacity passing normalized sets | orbits | retained after packing |
|---:|---:|---:|---:|---:|---:|---:|
| 10 | endpoint-containing | 327045905 | 58885451 | 18177128 | 515815 | 378252 |
| 10 | interior only | 124191 | 0 | 0 | 0 | 0 |
| 11 | interior only | 930059 | 0 | 0 | 0 | 0 |
| 12 | interior only | 8539464 | 234676 | 34628 | 753 | 725 |
| 13 | interior only | 99919299 | 23964798 | 1831102 | 35231 | 33848 |

Thus no all-interior support of size 10 or 11 is even a total dominating set. The size-10 endpoint-containing census uses about 1.4 GB RSS, with 18,177,128 normalized passing masks in its orbit set.

## Exact binary completion

[Standalone C++20 completion solver](../sims/sparse_complete_agent21.cpp) takes each retained C and uses one Boolean variable for each of the other views. For each seating i with m_i non-C views, introduce one-hot variables H_i,j, j=0..m_i, representing its number of 1 colors. Conditional on H_i,j, every (j+1)-subset of its non-C bits is not all 1 and every (m_i-j+1)-subset is not all 0. These implications plus the one-hot requirement are exactly the count channel. If two conflicting seatings have equal C counts, forbid their H counts agreeing. For symmetric differences of size one or two on each side, also add direct forbidden assignments with equal counts. Thus the basic clauses are exactly the original decoding requirement for fixed C, without assuming any further symmetry.

For a view v, group compatible rows by residual C count r after subtracting v. Their L distinct residual binary counts lie in a range of size m=5-r; any subset of m-L+1 possible counts must be hit. Add these necessary coverage clauses, conditional on the bit of v if v is outside C, with the appropriate +1 shift. If v belongs to C, no shift is needed. Fix the first non-C bit to zero by the global exchange of the other two colors.

The solver uses ordinary exact watched-literal unit propagation and exhaustive binary branching. Activity scores and phase choices affect only branch order, not pruning. An optional node cap returns UNKNOWN rather than UNSAT; no cap was used in any final shard. At a satisfying assignment it recomputes literal histograms and tests every conflict pair independently. All shards completed with zero unknown and zero satisfying assignments.

| support file | half-open line interval | cases | DFS nodes |
|---|---|---:|---:|
| sparse10-0.txt | [0,100000) | 100000 | 92031878 |
| sparse10-0.txt | [100000,200000) | 100000 | 100820324 |
| sparse10-0.txt | [200000,300000) | 100000 | 100765972 |
| sparse10-0.txt | [300000,378252) | 78252 | 85483368 |
| sparse12-1.txt | [0,725) | 725 | 566193 |
| sparse13-1.txt | [0,8500) | 8500 | 6940738 |
| sparse13-1.txt | [8500,17000) | 8500 | 7645076 |
| sparse13-1.txt | [17000,25500) | 8500 | 8002614 |
| sparse13-1.txt | [25500,33848) | 8348 | 8332938 |

Size ten: 379,101,542 completion DFS nodes. Interior-only size thirteen: 30,921,366 nodes. Since all size-ten possibilities are excluded, Agent11's earlier <=9 exclusion gives the unconditional lower bound 11. The interior-only size-ten/eleven census and size-twelve/thirteen completion give the conditional lower bound 14.

## Reproduction

Compile assertions-enabled, in an empty scratch directory:

    g++ -std=c++17 -O3 sparse_support_agent21.cpp -o census
    g++ -std=c++20 -O3 sparse_complete_agent21.cpp -o complete
    ./census 10 0
    ./census 10 1
    ./census 11 1
    ./census 12 1
    ./census 13 1

The deterministic output lists (0-based view IDs, lexicographic triples with missing represented by 5) have SHA-256:

    sparse10-0.txt  77a6e0e8a9418e914532125afec8d0f10705122422303772b26e36bb8f572e56
    sparse12-1.txt  604597af1e380d1eca0c23d44695e953783a9c71df1c9a08fabe59e92e5c7b58
    sparse13-1.txt  19a1c2492c352514e86fdb2c7c6dd32fde0550ad17781358a50e3c030f9c0d2a

Then run complete with the file and each half-open interval above, for example:

    ./complete sparse10-0.txt 0 100000
    ./complete sparse12-1.txt 0 725

The output asserts exact shard length and reports unknown count and node total. Re-run all nine intervals. The source blobs exactly match locally compiled sources; output data are reproducibly generated, not a separately trusted candidate corpus. Independent replay and primary-text model/priority assessment are still pending. No claim of full impossibility and no original-problem count increment.
