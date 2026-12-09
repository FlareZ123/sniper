# Unsuspended finite test and joint support pruning

Agent27, 2026-12-02, issue #2148. Follow-up to [independent review B and stable splitting](review-b-and-finite-wedge-agent27.md), commit 1c9c7280f100b74be38ee1841dfae74ab1551814. **New proved strengthening: the unsuspended mixed-dimensional wedge question for arbitrary alphabet tuples, including those without a binary factor, has one finite test for each fixed number of factors.** New theorem independent review and scoped priority pending. No new distinct original counted.

## 1. Spherical generation makes suspension unnecessary

Let X(A) be the independence complex of the categorical product of r complete graphs on nonempty alphabets A_i. For r>=4, X(A) is simply connected. Indeed every collection of at most four words has a common compatible word, chosen by assigning different coordinates to the given words. In a simplicial edge loop a segment of three consecutive edges can be replaced by two through such a common word, using the three triangles (the degenerate cases only shorten the segment). This reduces every edge loop to length at most three, which fills because X is flag. Connectivity follows using a common compatible word for any two. For r=3 the established separate three-factor theorem already gives the wedge property.

Put N=2^(r-1) and M=N/2+1. The integral support decomposition from the [four-factor proof](four-factor-theorem-agent25.md) and its independent review decomposes reduced homology as the direct sum of all-active blocks indexed by selected nonzero coordinate labels S. The block is contained in the image of the inclusion of the smaller product X_S (zero plus the selected labels). Precisely, the commuting idempotents for omitted labels act as identity on that block, and their product is the chain retraction onto X_S. The simultaneous double-occurrence lemma and span bound prove that every nonzero block has 1<=|S_i|<=N/2 for all i: a larger active count requires at least N+2 vertices in every relative face, whereas homology above N-1 vanishes. The all-binary support was handled separately and respects this bound. A zero active count gives a simplex.

**Theorem.** For fixed r>=4 the following are equivalent:

1. X(A) is homotopy equivalent to a wedge of spheres of possibly different dimensions for every finite nonempty alphabet tuple A.
2. X(K_M^r) is homotopy equivalent to a wedge of spheres.

The forward implication is immediate. Suppose (2). Every smaller product X_S with alphabet sizes <=M is a simplicial retract of X(K_M^r), by folding extra labels to an existing label. Therefore its integral reduced homology is free, and every element in degree d>=2 is spherical: choose a preimage in the wedge's homology, express it as an integral sum of degree-d sphere generators, then compose a representative in pi_d of the wedge with the retraction. Each such X_S is simply connected. The all-active block is a direct summand of that free homology and is free. Consequently every reduced homology class of X(A) is an integral sum of images of spherical classes of the smaller products, since the finite direct sum of the blocks equals all reduced homology. These sums are spherical, using the group structure of pi_d for d>=2. Choose a basis in every degree and maps from spheres representing these basis elements; the resulting map from their wedge into X(A) is an integral homology equivalence of simply connected CW complexes. The homological Whitehead theorem makes it a homotopy equivalence. If all reduced homology vanishes the same argument gives contractibility. QED.

The argument proves the more flexible statement that any collection of bounded test products containing, up to coordinate permutation, every potentially nonzero support tuple as a coordinatewise smaller product suffices. No desuspension argument, Freudenthal range, extra connectivity hypothesis or spherical-generation assumption on the unknown large products is needed. The once-suspended and binary-axis splitting from the earlier manuscript remains valid, but this theorem is stronger as a universal mixed-wedge criterion. For r=5, it reduces the full question to K9^5, not just its suspension.

## 2. Simultaneous support bound from pair counting

The individual alphabet cutoff is sharp: the product with r-1 binary axes and one alphabet of size n consists of 2^(r-2) disjoint K2×Kn crown graphs, and its independence complex has top Betti number (n-1)^(2^(r-2)). But the simultaneous maximal alphabet tuple can be drastically pruned.

Let k_i be the positive number of active labels in coordinate i and suppose the tuple is not entirely binary. Any relative d-face in the double-occurrence model has s=d+1 vertices, with every one of the k_i active labels occurring at least twice in its coordinate. Write their counts as c_1,...,c_(k_i), and the base-label count c_0>=0. Every pair of words shares at least one coordinate. The number of pairs sharing coordinate i is sum_j binom(c_j,2), bounded above by

    B(s,k_i) = binom(s-2(k_i-1),2)+(k_i-1),   s>=2k_i.

To see the maximum, transfer all surplus beyond the minimum active counts to one largest active group. Convexity of binom(c,2) shows the objective never decreases; the base group, if nonempty, can also be merged into an active group since there is no upper bound. This leaves k_i-1 groups of size 2, one group of size s-2(k_i-1), and zero base occurrences. Hence a necessary condition on a nonzero support block in degree d is

    2 max_i k_i <= s <= N,
    sum_i B(s,k_i) >= binom(s,2).

If no integer s satisfies the two inequalities, all relative chain groups in possible homology degrees vanish, so the support block is zero in every degree. For the all-binary profile the inequalities hold at s=N; its special homology is already known. The set of allowed profiles is downward closed since reducing k_i weakens both inequalities. Thus only its coordinatewise maximal sorted profiles need be tested: every possible homology generator comes from a smaller product of one of these tests, and the spherical-generation proof applies verbatim.

For r=5, N=16 and k_i<=8. Direct finite arithmetic over the 792 sorted positive 5-tuples yields 720 surviving profiles and exactly the following eleven maximal profiles, expressed as alphabet sizes (k_i+1):

| Test alphabet sizes |
|---|
|3,9,9,9,9|
|4,6,9,9,9|
|4,7,7,9,9|
|4,7,8,8,9|
|5,5,9,9,9|
|5,6,6,9,9|
|5,6,7,8,9|
|5,7,7,7,8|
|6,6,6,7,9|
|6,6,6,8,8|
|6,6,7,7,7|

The largest has 19,683 vertices versus 59,049 for K9^5. Every test is necessary only in the sense of this sufficient covering family, not proved minimal for the actual homology support. The following self-contained exact Python reproduces the enumeration; no topological assertion is delegated to the numerical calculation.

```python
from itertools import combinations_with_replacement
from math import comb, prod
r=5
N=2**(r-1)
profiles=list(combinations_with_replacement(range(1,N//2+1),r))
def possible(k):
    return any(sum(comb(s-2*x+2,2)+x-1 for x in k)>=comb(s,2)
               for s in range(2*max(k),N+1))
good=[k for k in profiles if possible(k)]
maximal=[k for k in good if not any(w!=k and all(a<=b for a,b in zip(k,w))
                                   for w in good)]
assert len(profiles)==792 and len(good)==720 and len(maximal)==11
assert max(prod(x+1 for x in k) for k in maximal)==19683
print([tuple(x+1 for x in k) for k in maximal])
```

This is a finite reduction, not a proof that any of the eleven unknown tests is a wedge. It preserves the exact original fixed-dimension refutation and introduces no extra original-problem count. The next mathematical target is spherical generation or an obstruction in these bounded tests, rather than brute simplex enumeration in unbounded alphabets.
