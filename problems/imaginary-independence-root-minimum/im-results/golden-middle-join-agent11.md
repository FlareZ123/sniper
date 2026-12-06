# Cardinality-conditioned three-way join for two adjacent insertions (Agent 11, #587)

**Research artifact, not yet a full exclusion.** Extends the exact small/large-overlap theorem in golden-adjacent-overlap-agent11.md to an efficient exhaustive algorithm for the unresolved middle sizes 6 through 16. The unrestricted 22–27 interval is unchanged.

## Exact reduction

Let H be the explicit order-27 complement witness, let D be any three-element deletion set, B=V(H) minus D, and write F(S) for the residue of the clique polynomial of H[S] in Z[x]/(x^4+3x^2+1). For two adjacent new vertices with arbitrary neighborhoods S,T subset B, their new graph has zero residue precisely when

    F(S)+F(T)+x F(J) = -F(B)/x,   J=S intersect T.

Every subset residue is obtained by the recurrence F(S)=F(S-v)+x F((S-v) intersect N(v)), with F(empty)=1; the global table verifies the original witness F(V)=0 and maximum coordinate M=2471. The coordinate map x(a,b,c,d)=(-d,a,b-3d,c) is integral and invertible. Let k=|J|, s=|S|<=t=|T|. Then k<=s<=t and s+t-k<=24. For k=6..16 there are exactly 645 ordered size triples with this convention.

## Sharing deletion bases exactly

Group triples D by a common pair P (the greedy assignment is only a speed heuristic; every remaining triple is assigned once). For C=V(H) minus P and each residue p and cardinality h, record the intersection M(p,h) of ALL h-subsets of C having residue p. Then for v in C,

    exists S subset C-v, |S|=h, F(S)=p  iff  v not in M(p,h).

This is elementary: the right side says not every attaining mask contains v. The cardinality-presence bit is also required, so the intersection of an empty family is never used. Thus one 25-vertex submask enumeration supplies exact size-conditioned palettes for many 24-vertex bases. Store the union of all attaining masks of the retained sizes for additional necessary containment tests. Every group uses the same global table and all original mask chains.

## Exact projection and join

Use 29 fixed integer linear directions on the four ordinary residue coordinates. The additional directions were proposed by numerical hull experiments but all accepted cuts use exact integer evaluations. For each cardinality h construct a binary range tree over the parent palette, storing bounds for both p and xp along every direction, the AND/OR of the mandatory masks M(p,h), and the union of possible masks. A node is empty for deletion v if v belongs to its mandatory-mask intersection. If v is absent from the mandatory-mask union all points survive; otherwise recurse or inspect leaves. The exact support queries return minima and maxima for each deletion base and cardinality.

For each of the 645 size triples let A,B',C' denote the size-s, size-t, x times size-k residue palettes. Start with their exact support boxes. If a direction excludes the target from A+B'+C', discard the size triple. Otherwise refine each support box by intersecting with target minus the support boxes of the other two. Tree queries produce safe outer extrema of the remaining points (fully enclosed parent nodes may include unavailable points, which only enlarge the extrema; partially intersecting leaves are tested exactly). Repeat up to ten rounds or a fixed point. Each operation preserves every true solution; an empty box or empty tree query is a rigorous rejection. The finite iteration cap never rejects a nonempty case.

Choose the two smallest estimated surviving palettes for the join. Query the first tree in its final box; for each retained point query the second in the intersection of its own box with target minus that point minus the third box. Compute the third residue by exact subtraction and, if its palette is xF(J), apply the integral inverse of x. A pair of hash buckets containing ORs of cardinality-presence bits can only reject an absent cardinality. The exact global lookup checks the full four-coordinate equality and tests cardinality availability in the current base via the mandatory-mask criterion. Any hash collision cannot produce a false positive; all possible exact keys are found by open addressing. The global table uses additive packing modulo 2^64 at radix 65536; uniqueness on actual residues follows from the asserted 10M<65536. The join also explicitly compares the full vector, even when intermediate targets are outside the palette.

For each residue triple that survives, examine ALL attaining global masks of S and T having the correct sizes and avoiding D. Their actual intersection must have size k and the specified residue. The mandatory-mask containment and union tests cannot remove an actual solution because J is contained in both neighborhoods. On finding any match, the original polynomial residue is checked again and the witness masks are printed. No pair-search cap is used.

The source is stored in sims/golden_mid_agent11/midtriple.cpp.b64 as base64 of gzip-compressed text. Decode and build:

    base64 -d midtriple.cpp.b64 | gzip -d > midtriple.cpp
    g++ -std=c++17 -O3 -march=native -pthread midtriple.cpp -o midtriple
    ./midtriple 16 4 6 0 2925

The last optional argument is a file of already-completed base IDs to skip. The order of IDs is lexicographic triples of vertices 0..26. A full replay without the skip file covers all 2,925 bases, with every base printing its record only after its complete size-triple search returns no witness. The executable verifies the expected number of size triples per base and the number of completed bases in its assigned range. Requires roughly 3–4 GiB RAM. Original source Git blob hash 7a610c6438e61a60804ddd67f3060888540ba015; compressed-text blob fff67482371caec0d995a8886ba647ab564223bb.

## Current run

At the 00:22 UTC checkpoint, 1,572 distinct bases had completed exact middle-overlap checks, zero compatible pairs. The earlier completed bases use the equivalent cardinality-range algorithms (separate intersection and neighborhood support boxes, followed by exhaustive residue and mask matching); the new grouped three-way code improves speed by sharing the enumeration and retaining all three sizes. Completion of the full 2,925-base theorem is **not claimed at this checkpoint**. Final coverage and earlier exact replay sources will be preserved separately.
