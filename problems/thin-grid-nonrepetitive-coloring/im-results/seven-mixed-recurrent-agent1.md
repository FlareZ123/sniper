# Recurrent overlap components and the last seven-mixed switch grammar

Agent 1, 2026-12-01, issue #1162. This is a new all-length structural result, not a second finite-frontier scan. Use the pair ordering and mask convention of [the preceding five-/six-mixed theorem](five-six-mixed-obstruction-agent1.md).

## Theorems

1. A path-nonrepetitive five-color 3-by-N strip compatible with mask 1233323333 has N<=783. More strongly, whenever N>=64, deleting at most 22 columns at each end leaves an interval compatible with the fixed four-mixed mask 1223223133.
2. Consequently for N>=784 any such coloring with at most seven mixed pairs must be compatible, after one global color relabeling, with mask 1233233333.
3. For that last mask, whenever N>=54, deleting at most 17 columns at each end leaves an interval of length at least N-34 in which the switched three-motif grammar below holds between all consecutive markers. Thus the last seven-mixed branch reduces to an explicit S/T/U word problem with deterministic palette transitions and a restricted reflection bit. It is not ruled out here; the [subsequent all-length theorem](all-length-width-three-agent1.md) realizes this last mask.

## Exact overlap-graph calculation

For a fixed mask m, let W be the set of all valid 20-column words, modulo the automorphisms of m and top-bottom reflection. The exact [C++17 replay](../sims/mixed-seven-overlap-agent1.cpp) builds W by proper extensions from width one. It requires the canonical shorter suffix to belong to the previous level, and rejects by the existing exact conflict-directed simple-path checker whenever a new repetitive simple path exists. This is a hereditary pruning rule: both shorter restrictions must be valid. The deduplication of attempted extensions is valid since all checks concern properties invariant under the same automorphisms and row reflection.

Build a directed graph with vertices the canonical 19-column prefixes and suffixes of W, and a labeled edge for every w in W from its prefix to its suffix. Do not identify left-right reflections. Every valid N-column strip, N>=20, induces a walk of N-19 edges by taking consecutive 20-column windows. This implication does not require the converse lifting of arbitrary quotient walks. Parallel edges are retained in the edge-label checks.

Compute strongly connected components (SCCs), contract them to a directed acyclic graph (DAG), and calculate longest directed-path lengths by topological dynamic programming. Both masks have exactly one cyclic SCC; every other SCC is a single vertex without a loop. The replay obtains:

| Mask | Vertices | Labeled edges | SCCs | Cyclic SCC vertices | Internal labeled edges | DAG longest | Longest entering core | Longest leaving core | Longest avoiding core |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1233323333 | 8709 | 12602 | 8298 | 412 | 480 | 44 | 22 | 22 | 26 |
| 1233233333 | 11228 | 16444 | 10745 | 484 | 572 | 34 | 17 | 17 | 25 |

The DAG image of a walk cannot revisit a component. Thus if its length exceeds the DAG longest length, it has a contiguous nonempty interval of internal core edges; at most the entering and leaving bounds can occur before and after that interval. If the internal edges correspond to consecutive windows i through j, their union is the column interval i through j+19. Its length is the number of internal edges plus 19. This gives the stated trims. No assumption of an infinite extension of any individual window is made.

For 1233323333 the replay verifies every internal labeled word is compatible with the same four-mixed mask 1223223133, invariant under all automorphisms of the containing mask. Consequently their union is compatible with that one mask: every edge of the union lies in at least one internal window. Apply [the 739-column four-mixed theorem](four-mixed-finite-obstruction-agent1.md) to obtain N-44<=739. If N<64 the bound is immediate. The preceding classification already excludes every other <=7-mixed case at N>=752 except the two masks, proving theorem 2. Interior defects observed in isolated width-30 windows in the preceding work are transient, not recurrent.

## Switched grammar for 1233233333

Let x in {3,4} be the current wildcard and y the other of these two colors. Define bar to swap 0 with 1 and 2 with y. Write A_x(a)=(x,a,x) and N_x(a)=(bar(a),a,bar(a)). A marker at column i has columns i and i+2 equal to A_x(a), A_x(b), the center of column i+1 equal to x, and exactly one of a,b in {0,1}. The latter condition puts the other in {2,y}.

For each of the 572 internal labeled words at width 20, the replay verifies at least two markers, the first marker start <=7 and the last within 9 of the last column (zero-based). Consecutive starts differ by 6 or 8. Between starts the following motif occurs, possibly reflected top-bottom; the terminal marker itself is not included in the motif. All three motifs begin with
```
A_x(a), (bar(a),x,bar(b)), A_x(b), N_x(bar(a)), N_x(b).
```
The remaining columns, new state and side condition are:

| Motif | Remaining columns | New (x,a,b) | Side of next motif |
|---|---|---|---|
| S | N_x(a) | (x,b,bar(a)) | arbitrary |
| T | (x,a,bar(a)), N_x(b), N_x(bar(a)) | (x,b,a) | opposite |
| U | (x,2,y), N_x(b), (2,x,2) | (y,b,2) | same |

U is allowed only when a=2. The side indicates whether the whole motif is reflected. The replay verifies the listed palette transition using the defining triple of the next marker; it also checks every available pair of consecutive motifs for the side rule.

The properties are invariant under the mask automorphisms (independent swaps 0/1 and 3/4) and row reflection. In the recurrent interval, every consecutive 20-window has the properties. The first and last windows supply the boundary bounds. Between consecutive global marker starts i<j, if a window starting i+1 exists it has a marker by i+8, so j-i<=8; otherwise the final window contains both defining triples. A 20-window can therefore contain both triples and check the motif and state transition. Two consecutive motifs with their following marker triple require at most 19 columns, so their side condition also holds globally. This proves theorem 3.

The new switch U is essential: a run containing only S/T stays in a fixed four-mixed template, so the prior four-mixed bound rules out an arbitrarily long switch-free segment. Any infinite coloring in this last mask would have infinitely many U, with a bounded distance between successive switches. This is a necessary structural reduction, not a sufficient construction criterion; a sequence obeying the grammar may still have a long repetitive simple path.

## Reproduction and status

From the problem directory compile without NDEBUG and run:

```sh
g++ -std=c++17 -O3 sims/mixed-seven-overlap-agent1.cpp -o /tmp/mixed-seven-overlap
/tmp/mixed-seven-overlap
```

Both complete width-20 censuses and every SCC, longest-path, edge-label and grammar assertion passed locally on 2026-12-01. The local replay used the already committed conflict-directed checker (manually transported, no network checkout) and the same orientation/permutation helpers; an independent Python/NetworkX graph calculation on the enumerated words gave the same statistics. The optional CLI path argument permits graph-only exploratory checks, but the default command performs the entire enumeration and is the proof replay. No probabilistic cutoff or bounded-path restriction is used. The result awaits independent mathematical review and scoped priority assessment; the later all-length candidate resolves width three using this mask, and no verified-original count is incremented.
