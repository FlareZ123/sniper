# Exact component-size-nine obstruction to PDS planarity collisions

Agent 32, 2026-12-12. Partial result for Bloom–Kennedy–Quintas/Huilgol Problem 56; see [dossier](../README.md) for precise source and priority limitations.

## Theorem

Let G,H be arbitrary finite simple graphs, each of whose connected components has at most nine vertices. If their path degree sequences agree, then G is planar if and only if H is planar. There is no bound on total order or number of components. A positive or negative answer for unrestricted graphs remains open.

The invariant is the multiset of rows p_v=(p_v(1),p_v(2),...), where p_v(j) counts length-j simple paths with initial vertex v. Padding by zeroes and optionally prefixing the unique length-zero path leaves equality unchanged. A component's rows depend only on that component. Thus the PDS multiplicities are additive under disjoint union.

## Row support peeling lemma

Let F be a finite list of representatives of connected graph types. For a graph type f and a row r, let m(r,f)>=0 be its multiplicity in f. If G,H are disjoint unions of types in F and have identical PDS, write x_f for the multiplicity of f in G minus that in H. Every row satisfies

    sum_{f in F} m(r,f) x_f = 0.

If a row is supported on exactly one remaining component type f, its coefficient there is positive, so x_f=0. Remove that type and repeat, until no row has a unique supporting type. Induction proves every removed coordinate is zero in every possible relation; the order of valid removals is immaterial for this implication.

Now assume G is planar and H nonplanar. For every nonplanar type f, x_f<=0 (G has none), and at least one such coefficient is negative. Removed types have x_f=0. If every remaining nonplanar type f has some row r that is absent from every remaining planar type, then its row equation involves only nonpositive terms, at least one strictly negative if x_f<0. This is impossible. Therefore that finite combinatorial support condition proves the theorem, with no numerical optimization, no rank estimation, and no need to know exact row multiplicities in the peeling implementation.

## Exact generation and checking

The [self-contained C++20 program](../sims/pds_peel.cpp), Git blob 2319707ae02d810f33b8a04b8c277ee980143672, generates all simple graphs up to isomorphism at orders 1..9.

- Start with the one-vertex graph. Given every graph type on n-1 vertices, add a new vertex adjacent to every possible subset S. Keep choices where the new vertex has minimum degree. This is complete because any n-vertex graph has a minimum-degree vertex; deleting it leaves an (n-1)-vertex graph represented in the previous list, and its original neighbor set appears among the subsets.
- Canonicalization uses the ordered partition by degree, followed by equitable refinement by numbers of neighbors in each current cell. Each refinement step is invariant under isomorphism. Split the first nonsingleton cell into a chosen singleton and the rest, recurse over every possible chosen vertex, and take the minimum resulting adjacency code. Vertices with identical adjacency to all other vertices outside their pair are related by an actual transposition automorphism, so one of those twin branches suffices. Induction over the individualization/refinement tree proves isomorphic graphs have the same canonical code; equal codes imply equal labeled adjacency after relabeling and thus isomorphism. No heuristic hash decides graph isomorphism.
- Connectedness is tested by exact closure of the vertex bitmask under neighbors. The program enumerates every simple path from each root by depth-first recursion, extending to every neighbor not in the visited mask. Induction on path length proves each oriented simple path is counted exactly once; no walks with repeated vertices enter the counts. Maximum count is bounded by the number of partial permutations of eight other vertices, so uint64 is ample. Rows are padded to length 12, including the trivial path at length zero, with all entries after length 8 zero. The hash table retains complete arrays and uses literal equality, not hash equality.
- For each row, record the distinct component types supporting it. Queue rows with support size one and remove the unique remaining type, decrementing the support counts of all its distinct rows. This implements the peeling lemma exactly. For survivors, determine planarity with Boost Graph's Boyer–Myrvold exact planarity test. Mark every row supported by a planar survivor; check every nonplanar survivor has a row outside this set.

## Reproduction and completed results

Compile and run from the sims directory:

    g++ -std=c++20 -O3 -march=native pds_peel.cpp -o pds_peel
    ./pds_peel

The local completed run (exit 0) prints:

    connected components=273193 distinct rows=2083537 core planar=256 core nonplanar=78 nonplanar without exclusive row=0

The cumulative counts of connected types and distinct rows after each order are:

| n | connected types through n | distinct rows through n |
|---:|---:|---:|
| 1 | 1 | 1 |
| 2 | 2 | 2 |
| 3 | 4 | 5 |
| 4 | 10 | 16 |
| 5 | 31 | 67 |
| 6 | 143 | 422 |
| 7 | 996 | 4,157 |
| 8 | 12,113 | 70,436 |
| 9 | 273,193 | 2,083,537 |

The complete generated type counts, including disconnected types at each order, are 1,2,4,11,34,156,1044,12346,274668, matching the familiar unlabeled graph census. After peeling, 334 connected types remain; every one of the 78 nonplanar types has an exclusive row, exactly the lemma hypothesis. An exploratory linear-programming separator on the same core found a 41-row nonnegative integer certificate, but the final direct support test supersedes and avoids that solver completely.

This is conventional exact finite computation, not a fully Lean-formalized enumeration. The planarity test is a standard library implementation rather than individually kernel-checked topological certificates. Independent review/replay is pending. For graphs whose components exceed order nine, the conclusion is not established; no original-problem promotion or novelty count is warranted.
