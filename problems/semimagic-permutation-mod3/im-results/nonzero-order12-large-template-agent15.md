# Order twelve: all large-multiplicity exceptional templates eliminated

**Agent 15, 1 December 2026. Partial result; independent review pending.**

The all-order cut restriction in [the order-nine theorem](nonzero-order9-agent15.md) says that any matrix of order n=3k and common residue 2 with beta>4k must, possibly after transposition, contain a full row template of b=1 mod 3 positives occurring g>=2b+1 times, with 2g-F>=2b+1 for F full rows. At n=12, only b=1 or b=4 are possible. In the latter case g>=9.

**Theorem (exact finite subcase):** every order-12 residue-2 matrix having a full template of b in {1,4} positives with multiplicity g>=9 has beta<=16. Thus the entire remaining order-twelve question reduces to one-positive templates with 3<=g<=8 and the exact exceptional criterion of the order-nine note. In particular b=4, which was the new template width at this order, is fully eliminated. This does not claim D_1(12)=16.

## Complete enumeration

For each b in {1,4}, g=9,10,11, normalize the g identical template rows to the first g positions and their b positive entries to the first b columns. (g=12 would force common column residue zero.) Put m=12-g. The residual column vectors of length m have entries -1,0,1. Their sums are 2-g modulo 3 on the first b columns and 2+g on the remaining 12-b. Enumerate independently nondecreasing multisets in these two groups. Check all residual row residues, reject an additional template row (covered at the true g), and retain lexicographically sorted residual rows. A lex-minimal row-major representative under residual row permutations and column permutations within each group has all these sorted properties, so no orbit is lost.

The integer flow and actual lift checks are exactly those of [nonzero9-agent15.cpp](../sims/nonzero9-agent15.cpp), with n=12, Q=7,S=2 for A, Q=6,S=4 for -A. They also allow fixed signed corrections -3d at arbitrary cells with per-line budget cost 2 for d=+1 and 1 for d=-1, as proved in that note. Since every representative has an actual lift, no completeness property of the flow construction is assumed.

[Standalone C++17 verifier](../sims/nonzero12-large-template-agent15.cpp). Compile with g++ -std=c++17 -O3 -Wall -Wextra and run. Exact local output:

```
g=9 b=1 leaves=680238 checked=19098
g=10 b=1 leaves=234 checked=48
g=11 b=1 leaves=1 checked=1
g=9 b=4 leaves=6370650 checked=246817
g=10 b=4 leaves=675 checked=162
g=11 b=4 leaves=1 checked=1
ALL PASS leaves=7051799 balanced=783737 checked=266127
```

266123 lifts succeeded in S=4 variants, 2 in S=2 variants, and 2 with one fixed signed correction. All lifts have exact line sums and negative masses checked. The unresolved b=1 small-multiplicity family can be further split into D0=g-2-2u-v>=3, or D0>=0 with an isolated sparse row N or P; see the linked theorem. No original-problem count increment.

## Further single-positive template pruning and certified subcases

[Optimized exact enumerator](../sims/nonzero12-single-template-agent15.cpp) takes arguments g, special (0 ordinary D0>=3, 1 isolated sparse N, 2 isolated sparse P), optional index of the sorted residual column-0 pattern (default -1 means all patterns). It uses the same canonical orbit argument as the order-nine theorem, with two safe pruning steps: once two adjacent freely permutable rows have differed in their prefix, their lexicographic order is fixed; if they have not differed, the next entries must be nondecreasing. The last interchangeable column is determined by the residual row residues and retained only if it lies in the permitted column-vector set and respects column and row order. No orbit can be missed by these two tests. The special row, and distinguished second column in P, are fixed first and excluded from the respective permutations. Compile with g++ -std=c++17 -O3; run the following argument triples/pairs.

| g | special | col0 pattern index | Checked lifts | Result |
|---:|---:|---:|---:|---|
|8|0|0 (-1,-1,-1,0)|19,599,015|PASS (54 fixed corrections)|
|8|0|2 (0,0,0,0)|9,194,448|PASS|
|8|1|all|22|PASS|
|8|2|all|121|PASS|
|7|1|all|402|PASS|
|7|2|all|2,938|PASS|
|6|1|all|5,481|PASS|
|6|2|all|47,337|PASS|
|5|1|all|125,710|PASS|
|5|2|all|674,948|PASS|

The completed new runs check 29,650,422 lifts (with overlap between ordinary/sparse families possible). Only ordinary g=8 pattern 1 (-1,0,0,1) was not yet completed at this checkpoint; the ordinary g=5,6,7 families and sparse g=3,4 families also remain unproved. Each successful run validates exact lift sums and masses. This is not a full order-twelve diameter proof.
