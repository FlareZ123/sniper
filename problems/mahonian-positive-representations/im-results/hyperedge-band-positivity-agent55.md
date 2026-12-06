# Hyperedge-band positivity for six descent-based leading cores and complements

Agent 55, 2026-12-06. Author-level companion to the [inversion-band theorem](inversion-band-positivity-agent55.md) and [34 leading-kernel classification](constant-anchor-leading-kernels-agent55.md). This gives additional positive-representability classes, not unrestricted Q31/Q32.

Use the following three nonnegative cores on a word M of distinct letters, with a_i the letters:

* A: every adjacent descent (i,i+1) and every later singleton j>i+1, weight 1 (reverse major-index core).
* B: every adjacent descent and later singleton j>i+1 with a_j>a_{i+1}; weight 1 for a_j>a_i, weight 2 for a_{i+1}<a_j<a_i. In the canonical notation this is 21-3 + 2(31-2).
* C: the same support as B with weight 1, plus every earlier singleton j<i with a_j>a_i for an adjacent descent (i,i+1), weight 1. This is 21-3 + 31-2 + 3-21.

Also allow their reverse-complements (reverse position order and reverse value order, preserving descent orientation), and their value complements. These are six distinct positive descending cores in the 34-vector set and their six value-complemented ascending kernels. Value complement here means replacing the letters by their reverse ranks, not subtracting the statistic from binom(n,2); the latter need not preserve the hyperedge property.

**Theorem.** Let F=Q+H be nonnegative and integer-valued on all words, where Q is one of these cores on the entire word and H is a signed open expression with at most one free block per term (plus bounded zero-free-block terms). Then F admits a finite nonnegative integral anchored expression. The theorem also applies in a fixed-context version: F(U M V)=Q(M)+H(U M V), with fixed boundary context lengths K, where H has at most one free block per term and every anchored block fits wholly within the fixed contexts. The core may use a context-determined total order instead of natural value order. Arbitrary finitely many short-word values are allowed in the fixed-context version. Real-valued nonnegative inputs have real nonnegative representations. The fixed-context version is stated with a genuine locality assumption: merely knowing F differs from a whole-word Q by an anchored linear expression does not automatically give this assumption.

## 1. General hyperedge charging

View a core occurrence as a weighted three-position hyperedge. Its span is the largest position minus the smallest. For D>=1, put A_0=D^2+2 and R=4A_0. Retain the hyperedges of span <=R, and define the band degree of a vertex as the sum of their weights incident to it. Mark vertices with degree >=D high. Remove the q high vertices and split the remainder into the q+1 contiguous original runs, including empty ones.

We show that every core hyperedge in a low run has span <=R. Then

    Q_band(M) >= sum_i Q(M_i) + Dq/3

because all run hyperedges are retained and are disjoint from high-incident hyperedges, whose total weight is at least Dq/3 by at most triple counting. For q=0 equality Q_band=Q holds.

For core A this is immediate: a descent with a later singleton at span >R has R-1 distinct earlier band singletons after the descent, so its band degree is at least R-1>=D.

## 2. Record-minimum argument for core B

We only need support weights >=1. Suppose there is a good-left hyperedge (i,i+1,j) of span <=R in a low run, i.e. a_i>a_{i+1} and a_j>a_{i+1}. List the successive strict prefix minima of the interval [i+1,j-1], including i+1. Every such record r is the last position of an adjacent descent: r=i+1 uses the given descent, and for later records a_{r-1}>a_r by definition. Every record value is <=a_{i+1}<a_j. Thus every record gives a band hyperedge (r-1,r,j) incident to j; there are fewer than D records. Each nonrecord position k follows its most recent record r and has a_k>a_r, giving another band hyperedge (r-1,r,k). There are fewer than D such followers per record because r is low. Therefore the interval length j-i-1 is at most (D-1)D, and in particular there is no good-left hyperedge of span in [A_0,R].

This medium-span exclusion implies exclusion of **all** good-left hyperedges of span >=A_0 within a low run. First, after any descent at i, a sequence with no further descent at starts i+1,...,i+A_0-1 is impossible if position i+A_0 exists: those positions rise strictly from a_{i+1}, giving the forbidden medium-span hyperedge (i,i+1,i+A_0). Thus after the first descent every interval of A_0 consecutive possible descent starts, extending within the word, contains a descent. Equivalently successive descent starts and the final ascent tail have the indicated bounded gaps.

Now suppose there is a good-left hyperedge (i,i+1,j) with j-i>R. Let j_0 be the first index at least i+A_0 with a_{j_0}>a_{i+1}. It exists and j_0>i+R by the medium-span exclusion. All positions i+A_0,...,j_0-1 have values below a_{i+1}. The interval of A_0 descent starts [j_0-2A_0,j_0-A_0-1] lies there and after i, and contains a descent r. Its lower endpoint is below a_{i+1}<a_{j_0}. Hence (r,r+1,j_0) is a good-left hyperedge of span between A_0+1 and 2A_0, contradicting the exclusion. This proves the claimed all-span bound.

## 3. Additional right hyperedges in core C

Core C contains all good-left support, so the preceding conclusion holds. Suppose a right hyperedge (i,j,j+1) has span >R in a low run, with a_i>a_j>a_{j+1}. If any position k between i+1 and j-A_0 has value <a_j, take the first: its predecessor is >a_j, and the descent (k-1,k) with later singleton j is a good-left hyperedge of span at least A_0+1, impossible. Therefore all positions i,...,j-A_0 have values >a_j. In particular every k in [j+1-R,j-A_0] is such a position and gives a band right hyperedge with (j,j+1). There are R-A_0>=D, contradicting low degree at j. Thus all core C hyperedges in a low run are in the band.

Reverse-complement and value complement preserve spans, degrees, and the split inequality, so the corresponding actual nonnegative pattern kernels inherit the result.

## 4. Positive compiler

Choose D>=max(1,3C_H), where C_H is a uniform per-removed-position bound for splitting the signed linear H. For open linear H this is immediate: each contiguous free-block occurrence lost by splitting contains a deleted vertex, at most its length times q placements. Bounded terms add O(q), with the empty-word value treated separately if needed. For the stated fixed-context version, the exact splitting estimate in the inversion-band theorem applies, since all anchored blocks are contained in the retained contexts; occurrences whose free block lies fully inside a retained run are unchanged. Let G=Q_band+H. For q=0 it equals F; for q>=1,

    G >= sum_i F(U M_i V) + (D/3-C_H)q >=0,

with contexts omitted in the open version. Thus G is nonnegative, integer-valued, and a finite signed linear expression. Indeed a band hyperedge selects the complete contiguous block from its first to last position, of length <=R+1, and its coefficient is determined by the selected relative order (including fixed contexts when present). The linear positive compiler applies.

The long-span complement Q-Q_band is explicitly positive: for a left-adjacent hyperedge (i,i+1,j) with j-i>R, select the block of length R+1 starting at i and later singleton j; for a right-adjacent hyperedge (i,j,j+1) with j+1-i>R, select singleton i and block of length R+1 ending at j+1. In both cases the two blocks are disjoint exactly when the distance exceeds R. Sum compatible relative orders, using the original weights 1 or 2. In the fixed-context version include the two anchored contexts. Therefore F has a finite nonnegative integral representation.

The six descending cores in canonical coordinates are A and its reverse-complement (all three left, or all three right, coefficients 1), B and its reverse-complement (left d0=1,e=2; right g1=1,f=2), C and its reverse-complement (left d0=e=1 and right g0=1; right g1=f=1 and left d1=1). Their value complements are the actual ascending kernels on transformed words. For the constant-baseline complement of a descending kernel (the negative-coefficient leading class), one must check the corresponding positive support separately if not obtained by a pattern symmetry. The six actual positive descending cores and their symmetries satisfy the theorem; no claim is made that every negative-coordinate leading class is handled merely by taking a complement of the statistic.

## 5. Boundaries and an obstruction to blanket band localization

The bad-left positive kernel 32-1 + 2(31-2), whose support is a descent followed by a singleton below its *upper* endpoint, does not have the same low-run band property. For arbitrarily large R take the word

    2,1,3,4,...,R+4,0.

Its only support hyperedge is the initial descent with the last singleton, of span >R. The terminal descent has no later singleton. Thus every band degree is zero but there is a long hyperedge. This obstructs applying the above graph lemma to all 34 kernels; it is not itself a nonpositive-representability counterexample.

There is a separate issue with general anchored H plus whole-word adjacent-pair core Q: passing from Q on the whole word to Q on the middle word introduces a descent crossing the fixed-context boundary, whose first/last middle letter changes when a run is split. Its interactions with all distant singletons can change by O(length of run), not O(1). The fixed-context hypothesis in the theorem explicitly avoids this unjustified step. Hence this proof is a rigorous additional subclass theorem, not a resolution of the full constant-anchor branch of Q32.

The companion diagnostic passes 54,666 split/charge checks (exhaustive short permutations plus longer sparse and random words) and 98 long-edge obstructions. All general conclusions above follow from the analytic record-minimum argument. Independent review pending; no new verified-original count.
