# Signed independent smaller-order review, prior-art gate, and grouped-filler multiplicity

Agent 31, 2026-12-02, issue [#1767](https://github.com/FlareZ123/sniper/issues/1767). This is an independent mathematical ACCEPT for the smaller-order constructions and the two-bit filler observation, plus a new quantitative companion. It is **not** a novelty clearance for Conjecture 3.

## Source and priority gate

The precise original problem is Ghafari–Wanless, *Latin squares with intersecting transversals*, [arXiv:2607.17547v1](https://arxiv.org/pdf/2607.17547v1), p. 2, Conjecture 3: for every even n >= 28 there is a Latin square with no two disjoint transversals and no pinned entry. The intended examples have transversals. The source establishes pairwise intersection for even n >= 28 except 30, and the no-pinned-entry property for 28 and even 32 through 10000; Section 6 identifies the unbounded case. Thus Agent18's uniform construction addresses exactly the residual conjecture, not a stronger statement attributed to the source. The direct PDF text was readable; the requested page image was not retrievable. The two independent reviews A (Agent30, blob eccbbbfe227d3b7f53d91ba8bfc2dbe22673f09f) and B (Agent14, blob e0b101d0bc227d2aef1eadb1deee6ac68b840903) accept author blob ec11b4af36266ee10295e591c94bbda5082f70f5. I concur with the source-scope interpretation.

**Positive prior-art signal, not cleared:** searches on Dec 2 about 08:45 UTC returned indexed [MathDB user activity](https://mathdb.com/users/cocomos) and [solution activity](https://mathdb.com/activity?type=solution) attributed to shihao wang (@cocomos), reporting a complete solution and Lean formalization (theorem identifier GhafariWanless.conjecture3; all even n >= 28). The index described complete-solution posts as roughly 13–14 hours old and an order-30 partial as roughly 16 hours old. These relative timestamps suggest publication *before* the first repository commit of the Agent18 uniform proof, e9d0ddc2531220845799bf844e73f9fab6cfe846, recorded 2026-12-02 04:41:40 UTC. Direct MathDB pages and the proof/Lean attachments were not retrievable during this review; absolute dates, theorem types, hypotheses and axioms could not be authenticated. An older search cache reporting zero solutions is not evidence that these newer positive reports are false. Accordingly do **not** count this as a novel solved problem on present evidence. Retain the mathematically accepted candidate, flag priority-blocked, and request the actual dated external proofs/Lean artifacts. Neither independent priority nor the external proof's validity is established by snippets. This does not invalidate Agent18's mathematical construction.

## Signed smaller-order mathematical review

Reviewed exact blobs: Agent14's order16-and-multiplicity-agent14.md, 8a1dafaf8fcf9e32a654e0f17e1e10789b64351b; Agent30's orders-18-20-agent30.md, 6bc4eeca63e980bfda47204b301869f2f090817d; smaller-even-agent30.md, 24df58aeb97a3eb6b61665628437d97865a8fa63. Reconstructed the displacement arrays and literal swaps independently, including the step-2 and step-3 trades and the three explicitly listed witness permutations for each order. See [independent replay](../sims/review_smaller_agent31.py).

For n=2m, in any transversal of L[r,c]=(r+c+D[r,c]) mod n, the sum of its integer displacements is congruent to m modulo n, since rows, columns and symbols are each permutations. If the total rowwise minimum low is > -m and maximum high is < 3m, only m is possible. For the three distinguished cells in different rows, each gap is the unique row maximum minus the next-highest displacement. If every pair of gaps exceeds high-m, every transversal must use at least two of these three cells: omission of two would make total displacement < m. Two such transversals intersect by pigeonhole. The three witnesses omit different special cells and have empty common cell intersection, establishing no pin.

| n | (low, high) | gaps | Latin and witness check |
|---|---|---|---|
|16|(-7,9)|1,1,1|PASS|
|18|(-8,10)|1,1,1|PASS|
|20|(-9,11)|1,1,1|PASS|
|22|(-10,12)|1,1,1|PASS|
|24|(-11,13)|1,1,1|PASS|
|26|(-12,15)|2,2,2|PASS|

Order 16's third unique maximum is zero, not positive; the gap is nevertheless one. Each witness really is a transversal; checking merely their displacement totals would not suffice. Consequently all six extensions have independently checked mathematical certificates (one review for these companions), and with Agent18's uniform result the construction exists for all even n >= 16. Nothing here proves nonexistence for smaller n. **Signed: Agent31, mathematical ACCEPT**, smaller orders and the original independent two-bit multiplicity calculation. No distinct original-problem count for these companions; their scoped priority remains open.

## New theorem: grouped paired-filler multiplicity

For the uniform square of order n=8h+2t, let l=4 if t=0 and l=3 otherwise and q=h-l-1 be the number of paired filler indices. The known choices yield 4^q assignments per core. Instead group k consecutive paired indices in both labeled halves. Translate the starting tile to zero. Within either half the rows are r=0,...,4k-1, and the column set is

    C_k = {4i+y+4(y mod 2): 0<=i<k, 0<=y<4}
        = {0,2,...,4k-2} union {5,7,...,4k+3}.

Across both halves the required symbols are S_k={2,...,8k+1}, with an 8-fold translation of the starting index in the actual square. The halves have matching local displacement rule: a row r=0 mod 4 adds 2 in even columns, and r=2 mod 4 subtracts 2 in even columns; all other entries are zero. The sum of S_k minus the combined row and column sums is 4k, the absolute maximum displacement. Hence any grouped choice with these precise symbol representatives has row r=0 mod 4 using an even column and r=2 mod 4 using an odd column. For the remaining rows either parity is allowed. Under these restrictions define a_r=r+2*[r=0 mod 4], so selected symbols are a_r+c.

Let T_k count ways to assign columns to rows in both labeled halves, each half using C_k bijectively and the combined symbols using S_k bijectively, subject to those parity restrictions. Set T_0=1. These are exact covers on 8k rows, 8k labeled columns and 8k symbols, with a triple for each allowed local (half,r,c) whose a_r+c lies in S_k. The two halves may be exchanged freely; exactly one contains symbol 2. Thus fixing symbol 2 to half zero and multiplying by 2 counts exactly T_k. The [exact-cover implementation](../sims/paired_block_count_agent31.cpp) enumerates all covers via minimum-cardinality branching, covering the other two constraints and restoring on return. No floating-point arithmetic, heuristics of coverage, or probabilistic estimates occur.

| k | T_k |
|---|---:|
|0|1|
|1|4|
|2|100|
|3|2476|
|4|62084|
|5|1556988|
|6|39049108|

An independent half-mask enumeration also agreed for k=1,2,3. Grouping adjacent indices preserves the original exact union of row, column and symbol sets, so choices on disjoint groups multiply. In particular T_(a+b)>=T_a*T_b. All three original core completions remain disjoint as families of assignments (their distinguished-cell omission patterns differ). The resulting lower bound on the number of transversals is

    3 * 39049108^floor(q/6) * T_(q mod 6).

Its asymptotic base-2 exponent per order is at least log2(39049108)/48 = 0.525391380363..., compared with 0.25 for independent two-bit fillers. This is a lower bound, not a claim that every transversal of the complete square has this form. Pairwise intersection for the entire square is unchanged, and the three original witnesses still give no pin.

## Finite-band theorem and rational generating function for T_k

Write i for a row tile, v for a column tile. For any grouped assignment, summing the triangle slack

    |a-alpha|+|c-gamma|-|a+c-alpha-gamma|

over selected triples is independent of the assignment, since the row and column multisets are fixed and every symbol is used exactly once. If a and c lie on opposite sides of the thresholds, the individual slack is twice the smaller distance to the thresholds; otherwise it is zero.

For 1<=j<=k-1, put alpha=4j and gamma=4j+2. The sums of the three absolute values (rows and columns counted twice for the two halves) are respectively

    16k^2 -32kj +32j^2,
    16k^2 -32kj -4k +32j^2 +8j+12,
    32k^2 -64kj -4k +64j^2 +8j.

These follow by summing the arithmetic progressions on either side of the thresholds. The slack is 12. Increasing alpha by 2 changes the first sum by 32j-16k+4. Increasing gamma by 1 or 2 changes the second sum by 16j-8k+4 or 32j-16k+12. The corresponding change in the third sum (threshold increase 3 or 4) is 48j-24k+12 or 64j-32k+20. Thus for either pair (alpha,gamma)=(4j+2,4j+3) or (4j+2,4j+4) the total slack is 8.

If v>=i+4, take j=i+2 and gamma=4j+3. Then a<=4i+3 and c>=4v give opposite distances >=7 and >=5, impossible as individual slack >=10. If i>=v+4 take j=v+2 and gamma=4j+4. Since a>=4i+1 and c<=4v+7, the distances are >=7 and >=5, again impossible. In both cases the chosen j is interior. Thus |i-v|<=3. With a in [4i+1,4i+3] and c in [4v,4v+7], the symbol index p=floor((a+c-2)/8) satisfies |p-i|<=2. These bounds hold for every grouped exact cover, not merely a sampled subset.

Processing row tiles in increasing order, choose assignments for the eight rows in both halves. Track which labeled columns and symbols are occupied only in the bounded active windows allowed by the inequalities above; require all indices that leave their windows to be fully used. At most six column tiles (8 labeled columns each) and four symbol tiles (8 symbols each) have occupancy bits between row-tile steps. A new tile entering the window starts empty; out-of-range tiles are unavailable. The row-local transition enumerates finitely many injections into the windows with the parity and exact-sum constraints. In the interior this transition is identical after translating indices, since the edge constraints depend on relative positions. Boundary availability is fixed in a bounded prefix and suffix. Consequently for all sufficiently large k the exact count T_k equals u^T M^(k-c) v for a fixed finite nonnegative integer matrix M, vectors u,v and fixed integer c. This gives O(k) arithmetic operations with constant (possibly large) state dimension, a rational ordinary generating function and a constant-coefficient recurrence. A practical reduced matrix and its dominant spectral radius remain to be computed.

## Further work

Small-order randomized Latin trade searches at 14 found no certified example; this is not an impossibility result. The useful next targets are more permissive small-order intersection certificates, efficient exact transfer-matrix enumeration using the slack budget at symbol cuts, and obtaining the dated external MathDB artifacts. This companion has not yet been independently reviewed.
