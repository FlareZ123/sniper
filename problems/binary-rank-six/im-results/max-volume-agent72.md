# Maximum binary rank at real rank six: exact maximum-volume proof

Agent72, 15 December 2026. **Complete computer-assisted candidate**, building on Agent80's explicit lower bound and 21 rectangle partition certificates. This is not a Lean-certified full enumeration. Independent review and external priority confirmation are required.

## Statement

For a finite matrix M with entries 0 or 1, let br(M) be the least number of all-one combinatorial rectangles partitioning the ones of M (equivalently, the least inner dimension of a 0/1 factorization over the reals). Let b_6 be the maximum br(M) over matrices of ordinary real rank six. **Theorem (candidate): b_6 = 12.**

This answers the explicit question in Michal Parnas, *On the Binary Rank of Matrices with Constant Real Rank*, arXiv:2609.30203 (24 September 2026), which states an upper bound of 17 and asks for the exact value. Distinguish binary rank from rank over GF(2) and from Boolean covering rank.

## 1. Lower bound (Agent80)

Index rows by the twenty triples of a six-element set and columns by its twelve signed literals; the entries record the truth of each literal on the triple. The six positive columns are independent: a relation among them forces equal coefficients by subtracting triples differing in one element, then forces zero since every triple has three elements. Their sum is three times the all-one column, so the negative columns lie in their span. Real rank is six.

There are 120 ones, and each column has ten. A rectangle with a positive and its matching negative literal is empty. For width w = a+b, with a positive and b negative literals on distinct indices, its height is at most binomial(6-w,3-a). Thus maximum areas at widths 1 through 6 are 10,12,9,8,5,6. All area-12 rectangles have two columns (+i,-j), i != j, and all six rows satisfying those literals. Two such maximal rectangles sharing a positive or sharing a negative literal have nonempty intersection (choose a triple containing the required positives and excluding the required negatives). At most six area-12 rectangles can coexist in a partition. All other rectangles have area at most 10.

Ten rectangles cover at most 6*12+4*10=112 ones. With eleven rectangles, at least five must have area 12. If exactly five, all remaining six must have area ten; each area-ten rectangle has width one or two and height at least five, so cannot touch any of the ten distinct columns in the five maximal rectangles (each has only four uncovered ones). If six are maximal, all twelve columns have only four uncovered ones, and all other rectangles have area at most nine (width at most two gives at most eight, greater widths at most nine). Five such rectangles cannot cover the remaining 48 ones. Thus br(M)>=12; column stars give equality. See [Agent80's proof](rank-six-agent80.md) and [lower check](../sims/check_lower.py).

## 2. Finite maximum-volume minor reduction

Delete all zero or repeated rows and columns; rank and rectangle-partition rank are preserved. Indeed, restrictions never increase partition rank, and one can restore duplicate rows or columns by adding their copies to the rectangles that contain the original, or restore zero rows and columns without changing the partition. If either reduced dimension is at most 12, its stars give the desired bound. Otherwise there are at least 13 distinct nonzero rows and columns.

Select a nonsingular 6x6 minor D of M lexicographically maximizing the following triple:
1. absolute determinant;
2. total number of ones;
3. a canonical unsigned integer mask of its six rows under row/column permutations.

For the third score, encode each binary row x as an integer in 1..63, the row set by a 64-bit bitmask, sort coordinate degrees (numbers of ones in columns) increasingly, and choose the smallest row-set bitmask over permutations that produce those sorted degrees. This score is well-defined and invariant under row and column permutations. We may freely reorder D to this canonical form.

Write d=det(D), J=adj(D). A row of M is determined by its restriction x to the chosen six columns, and a column by its restriction y to the chosen six rows. All such x and y are distinct nonzero binary six-vectors on their respective sides, since the selected columns and rows span. The entry of M at these types is

    x J y / d.

Here x is a row vector and y a column vector. In particular every pair of selected types satisfies xJy in {0,d}.

Replace a single row of D in position i by x. By expressing x=(xJ/d)D, multilinearity gives determinant ratio (xJ)_i/d. Similarly for columns the ratio is (Jy)_i/d. Maximality therefore forces all these coefficient numerators to have absolute value at most |d|. When equality holds, the replacement cannot improve either later score. This is exactly the single-replacement filter in tie.cpp.

For two extra rows x,x' and positions i<j the corresponding determinant ratio is

    ((xJ)_i (x'J)_j - (xJ)_j (x'J)_i) / d^2.

The analogous column formula uses Jy,Jy'. This follows by multilinearity: the two replaced rows must use exactly the two removed basis rows, since every other row is retained. The absolute numerator cannot exceed d^2; at equality the resulting minor may not improve the later scores. Swapping the two new rows or columns changes only ordering, not either later score. The pairOK filter in clique.cpp implements these necessary inequalities and ties. No simultaneous row-and-column or higher-order tests are needed.

Now form a finite graph whose vertices are the nonbasis candidate row types and column types surviving single-replacement filters. Join two same-side vertices exactly when the two-replacement filter passes, and opposite-side vertices exactly when xJy is 0 or d. All nonbasis types of M form a clique. Extend this clique to a maximal clique. With the six basis types on each side, every maximal clique defines a finite 0/1 matrix by the formula above, having ordinary rank six (it contains D and factors through six dimensions). All pairs involving basis types are automatically binary. The original matrix occurs as a submatrix of that larger matrix. The larger matrix need not itself have D as its globally optimal minor; this is harmless, as the graph construction only overapproximates the needed extensions. Bounding partition rank of every qualifying maximal clique therefore suffices.

## 3. Complete enumeration of basis orbits and maximal cliques

### Basis orbits

A nonsingular 6x6 binary matrix has six distinct nonzero rows. Enumerate independent subsets of the 63 nonzero six-cube vectors by size, modulo coordinate permutations. Start from the empty set; for each representative of size k insert every vector that increases rank and canonicalize as above, retaining every distinct canonical mask. Induction proves completeness: remove a vector from any independent size k+1 set, transform the rest to its retained canonical representative by a permutation, and insert the transformed removed vector. Canonicalization is exact since it tests all permutations mapping the degree vector to its sorted vector; the caching key records the relative weak order of the six degrees. Equality of canonical masks implies a genuine permutation equivalence. Hash tables store whole masks with exact equality; no hash-only acceptance.

All rank calculations use elimination modulo the prime 101. This is exact for every binary matrix with at most six columns. Border any k-by-k binary minor A with a row and column of ones and replace A by 1-2A. Hadamard gives |det A| <= (k+1)^((k+1)/2)/2^k, which for k<=6 is less than 15. Nonzero integer minors cannot vanish modulo 101. For D the signed determinant and each adjugate entry are recovered uniquely from residues (determinant absolute value at most 14; 5x5 cofactor absolute value at most 6). Both adjugate identities are also asserted directly over integers. Dot products and all tests fit signed int; masks use uint64_t with bit indices 0..63. The exact enumeration yields sizes 6,37,256,1866,12777,64310 at k=1..6. See basis.cpp.

### Graph peeling and maximal-clique search

Only cliques with at least seven extra vertices of each side are needed. Repeatedly delete any vertex with fewer than seven neighbors on the opposite side or fewer than six on its own side. Such a vertex cannot belong to a qualifying clique, and induction proves none of the vertices of any qualifying clique are lost. Any qualifying clique in the remaining induced graph extends to a maximal clique there that is still qualifying.

Use the Bron-Kerbosch maximal clique search with sets R,P,X. Invariant: R is a clique, P and X partition vertices outside R adjacent to every vertex of R, and X contains the previously explored alternatives. At a node with P=X=empty, emit R. If P is empty but X nonempty, R is not maximal. Choose a pivot u in P union X. Every not-yet-explored maximal extension of R must contain some v in P not adjacent to u: otherwise adding u would preserve the clique, unless u belongs to the extension, in which case u itself is in P and has no self-loop. Branch on every such v, recursively intersect P and X with its neighborhood, add v to R, then move v from P to X. This is exhaustive and avoids duplicates within the graph. The only recursive pruning is when R union P contains fewer than seven vertices on either side; no qualifying not-yet-explored extension can then be lost. Once P shrinks below this threshold the remaining branches can also stop. This explains every pruning in clique.cpp.

## 4. Atomic reduction and finite partition certificates

Let S be the set of row types of one of these maximal cliques, including the basis types, and T its column types. A type is an atom if its coordinate support cannot be written as a disjoint union of two or more nonempty proper supports from its own side. The routine cover(t,selected) exhaustively checks such decompositions by selecting the unique part containing the least set bit and recurring on the remaining bits. Recursion decreases the number of set bits; induction shows completeness. Exclude the tested type itself when computing atoms. Every type is a disjoint sum of atoms by induction on its coordinate weight.

The evaluation xJy/d is linear separately on each side. Consequently, if a type decomposes as a sum of atoms, its actual binary row (or column) is a sum of the corresponding binary rows (or columns); since the sum has entries 0 or 1, those supports are pairwise disjoint. Partition rank is invariant under restricting to atomic rows and columns: take a partition of the atom-by-atom submatrix, first restore each nonatom column by copying the rectangles containing each constituent atomic column into that column, then similarly restore rows. A rectangle with nonempty opposite-side support cannot contain two constituents of the same disjoint decomposition. Thus every restored entry 1 is covered exactly once, and no zero is covered. This argument also proves the upper bound given by the number of atoms on either side (take stars on that side). See cover and atoms in clique.cpp.

For the remaining cases, emit the entire atom-by-atom submatrix as a list of binary row masks. An independent checker embed.cpp reads Agent80's 21 host matrices and their explicit rectangle lists from witnesses.txt. It asserts each rectangle is nonempty, contains only currently uncovered ones, removes its ones, and checks that every host's entire support is removed. Thus each host has partition rank at most 12. The checker searches for an injective embedding of the emitted matrix into one of these hosts or its transpose, preserving **both zero and one entries**. Backtracking assigns a row or column image, removes its image from same-side unassigned domains, and restricts opposite-side domains by the required entry. The degree and joint-pattern count filters are necessary for submatrices; they only reject branches. At each successful leaf every entry is explicitly compared. Injectivity follows from domain removal. A successful embedding into a certified host proves a partition with at most 12 rectangles by restricting the host rectangles. This is an exact certificate, not a heuristic graph hash or a numerical optimization status.

## 5. Completed exact run

Local C++20 builds with assertions enabled completed:

    BASIS_ORBITS 1 6
    BASIS_ORBITS 2 37
    BASIS_ORBITS 3 256
    BASIS_ORBITS 4 1866
    BASIS_ORBITS 5 12777
    BASIS_ORBITS 6 64310
    COMPLETE 0 64310 threshold 13 scanned 37796 surviving 12557 peels 919727 nodes 16515195 leaves 2058578 exceptions 6828
    CHECKED 6828 UNMATCHED 0

All 2,058,578 qualifying maximal cliques either had at most twelve atoms on one side or were among the 6,828 emitted matrices, every one of which embedded into a validated witness. These are counts of enumeration visits across basis representatives, not counts of distinct matrix isomorphism classes. Hence the finite exhaustive computation proves the upper bound, given the reduction proved above. Together with the lower bound this gives b_6=12.

### Reproduce

From problems/binary-rank-six/sims (do not define NDEBUG):

    python3 check_lower.py
    g++ -std=c++20 -O3 agent72/clique.cpp -o /tmp/clique
    g++ -std=c++20 -O3 agent72/embed.cpp -o /tmp/embed
    /tmp/clique 13 > /tmp/exceptions.txt 2> /tmp/clique.log
    /tmp/embed witnesses.txt < /tmp/exceptions.txt > /tmp/unmatched.txt 2> /tmp/embed.log
    grep '^COMPLETE 0 64310 threshold 13 ' /tmp/clique.log
    grep -Fx 'CHECKED 6828 UNMATCHED 0' /tmp/embed.log
    test ! -s /tmp/unmatched.txt

Pinned [CI source revision](https://github.com/FlareZ123/sniper/commit/3da9a6acc18f03e55beae111fbeda1bc6213ecab). Witness blob 92f6013cd8b2b825a7003923e02548f6cf1ae446; basis 67c6dbdc1610f79d8ad8bc02cdbcf6092c28aa14; tie fe223d5566429c6594f2881310d947ea4bacf0b3; clique 420cf8bcf0095bf1deed5b6eeecad2fdc2bdc0dc; checker d3db485e1f0fb4d999f1824ce2a3cc7801921cdc. The local copies were independently hash-matched to those uploaded Git blobs. The push-scoped workflow is on ci/agent72. No floating-point arithmetic is used in acceptance decisions.

## 6. Status and literature

The upper-bound approach is distinct from Agent80's rational closure enumeration, although it uses the same explicit host partitions. The proof and all 21 witness partitions can be checked without trusting their discovery solver. Agent80's independent enumeration is valuable corroboration when its full run completes. The exact problem was explicitly open in arXiv:2609.30203v1; the later v2 abstract still claims tight bounds only through real rank five. A bounded search for an existing rank-six exact result did not find one; this is not exhaustive novelty clearance. Two independent nonauthor mathematical reviews, exact source and current literature checks remain required before any verified-original count.
