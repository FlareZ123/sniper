# Arbitrary-law five-row entropy theorem

Agent 26, 2026-12-03. Continuation of [weighted rank density](weighted-entropy-rank-density-agent26.md), issue [#2092](https://github.com/FlareZ123/sniper/issues/2092).

## Statement

Let U have at most five support points with an arbitrary probability distribution, and let X_1,...,X_5 be individually injective real functions of U. Write Y_ij=X_i+X_j. Then

    sum_{1<=i<j<=5} H(Y_ij) >= 4 H(U).

Thus the arithmetic nonlinear entropy-capacity obstruction holds for **all** weights on up to five rows, rather than only uniform palette-cardinality bounds. By averaging over five-subsets it also gives average pair-sum entropy >= (2/5)H(U) for every t>=5 with at most five rows. It is not a solution of the general exponent problem.

## Proof: necessary structure of a negative minimum

Assume a counterexample exists. The four-row theorem in the linked paper reduces it to exactly five positive-probability rows; its strict rank-density theorem says that, if L_e is the space of functions of Y_e modulo constants in R^5/R, then for every nonzero subspace V,

    sum_e dim(V intersect L_e) < 4 dim V.

This statement concerns the partitions of the arithmetic model, regardless of the location of the negative minimum. For V=R^5/R we get sum_e (s_e-1)<=15, where s_e=|Y_e(U)|. No constant sum or affine difference is possible by the all-support affine-pair lemma in the previous paper. Hence s_e>=2. If m sums are binary, sum_e(s_e-1)>=m+2(10-m)=20-m, giving m>=5.

We now enumerate the finite exact equality partitions of the ten readings. No numerical entropy optimization or finite label-magnitude bound is used.

### 1. Partition encoding and complete symmetry reductions

Index the ten unordered row pairs and ten unordered column pairs in lexicographic order (0,1),(0,2),...,(3,4). Encode a partition P of the five rows by its 10-bit equality mask M(P), with a bit set iff those rows are in the same block. The all-ones mask 1023 is the constant partition; 0 is discrete. There are exactly 52 partitions (restricted-growth strings of length five starting at 0), of which 15 have two blocks. Their ranks are r(P)=number of blocks minus one.

The graph of binary reading edges is specified exactly, not as a subgraph. We take one graph from each orbit under permutations of the five columns, with at least five edges, by checking all masks 0..1023 against all 120 permutations. Exactly 20 orbits remain. All binary edges are assigned first. At each subsequent edge, use only partitions of rank 1 if it is binary, and ranks >=2 otherwise. The total rank budget is 15. For row-label symmetry, the first partition is canonical under all row permutations; each next partition is canonical under the stabilizer of all earlier partitions, and we restrict to its new stabilizer. This procedure retains a representative of every full profile: inductively relabel the still-unfixed rows by a permutation in the current stabilizer to reach the next chosen representative.

### 2. Exact necessary cancellations

For any two distinct rows a,b, the five coordinate differences d_i=X_i(a)-X_i(b) are nonzero. The set of edges ij for which Y_ij(a)=Y_ij(b) is the union of disjoint complete bipartite components (plus isolated vertices): a connected component alternates values d and -d. Conversely every such graph is realized by some nonzero differences, by choosing distinct absolute magnitudes per component. Exactly 136 out of 1024 edge masks have this structure.

At each search depth precompute projections of these masks to the edges already assigned. For each row pair, a partial assignment must extend to one of these masks. The two possible equality bits at the next edge are tested; a unique possible bit is forced. This is a necessary condition, not an assertion that all pairwise-consistent profiles are arithmetic.

### 3. Partition subspace rank-density pruning

For any partition Q, let L_Q be the space of block-constant functions modulo constants. The intersection L_Q intersect L_P is the space for the common coarsening obtained by closing M(Q) union M(P) under transitivity. Thus its rank is the number of connected components of the union equality graph minus one. The program precomputes this integer for all partition pairs. If at any search depth the sum of intersection ranks already reaches 4r(Q) for any nonconstant Q, the negative-minimum rank-density condition fails. Remaining intersections are nonnegative, so discarding that subtree is safe.

The checker uses only these partition-space witnesses, not a purported complete enumeration of all real subspaces. Consequently the remaining profiles may include extra cases.

### 4. Exact arithmetic feasibility

Subtract X_i(0) from each coordinate and use the 20 real variables x_{i,r}=X_i(r)-X_i(0), i=0,...,4, r=1,...,4. Each equality bit on reading ij is the homogeneous integer linear equation
    x_{i,a}-x_{i,b}+x_{j,a}-x_{j,b}=0
(with x_{i,0}=0).

Maintain the rational span of all assigned equality rows by exact integer echelon elimination. A forbidden equality is forced iff its row lies in the span. Reject if a coordinate pair of distinct rows is forced equal, if any assigned reading inequality is forced equal, or if all differences of two coordinate columns are forced zero (affine pair). A genuine negative model satisfies none of these forbidden equalities. Adding an equation or checking a row uses gcd reduction and exact integer operations; intermediate products use signed 128-bit arithmetic and the program throws on any value outside the supported signed 64-bit range rather than silently overflowing. No overflow occurred. The rejection criteria are necessary; the proof would remain valid if extra infeasible profiles passed.

### 5. Entropy certificates for every remaining leaf

The surviving search leaves are 189 ordered partition profiles under the stated symmetry restrictions. For the entropy step only, take the lexicographically least sorted multiset of masks over all row permutations. This further reduction is safe because the proposed sum of ten entropies depends only on that multiset and the law can be permuted. It yields 26 distinct profiles.

For 137 of the 189 leaves (22 of the 26 profiles), there exist four disjoint groups of readings each of whose joint partitions is discrete. The verifier computes the bitwise intersections of all subset masks and exhaustively packs four disjoint nonempty groups with intersection zero. Each such group contributes at least H(U) by entropy subadditivity.

For the other 52 leaves, there are exactly four distinct multiset profiles, listed in the source with explicit integer certificates. If H(M) denotes entropy of the partition with equality mask M, the universally nonnegative Shannon gaps are

    H(M)-H(N),                         if M & N = M;
    H(M)+H(N)-H(M & N)-H(cl(M | N)).

Here cl is transitive closure. The first is monotonicity under refinement. The second follows because the joint partition is M & N and the common coarsening cl(M | N) is a deterministic function of each variable, so its entropy is at most their mutual information.

Each certificate has a positive integer scale c, and subtracts a nonnegative integer linear combination of these gaps from c times the sum of reading entropies. The remaining coefficients at all nonconstant partitions are nonnegative, with coefficient at mask 0 at least 4c. The constant partition has zero entropy. The verifier checks the identities as exact integer coefficients, computes the closures itself, and rejects if a term is not a valid partition or monotonicity pair. Thus every certificate proves the desired inequality for every probability distribution, not just for a numerical optimizer's sampled distributions. The certificates can be found using a linear program over monotonicity and submodularity on the 52 partitions, but the replay does not require the LP solver.

For transparency the four hard profiles and their scales are:

    1,134,198,198,266,298,298,896,1008,1008 ; c=1
    1,20,24,184,184,340,340,524,910,910    ; c=5
    1,134,198,198,266,298,298,524,540,540   ; c=1
    1,134,136,184,184,198,198,266,298,298   ; c=1

The exact checker validates all leaves; hence no support-minimal negative counterexample on five rows exists. QED.

## Reproduction

[Self-contained C++17 checker](../sims/weighted_entropy5_agent26.cpp), local replay with assertions enabled:

    g++ -std=c++17 -O3 -Wall -Wextra weighted_entropy5_agent26.cpp -o /tmp/weighted_entropy5
    /tmp/weighted_entropy5

Pinned Git blob: 0d82e3da0afed31b5c637a6ba0459c780df4c835.

    valid cancellation graphs 136
    graph 31: leaves 0
    graph 55: leaves 0
    graph 59: leaves 10
    graph 62: leaves 6
    graph 63: leaves 0
    graph 126: leaves 24
    graph 127: leaves 0
    graph 183: leaves 128
    graph 185: leaves 2
    graph 187: leaves 0
    graph 191: leaves 0
    graph 207: leaves 0
    graph 220: leaves 5
    graph 221: leaves 14
    graph 223: leaves 0
    graph 254: leaves 0
    graph 255: leaves 0
    graph 495: leaves 0
    graph 511: leaves 0
    graph 1023: leaves 0
    canonical profiles 26; four-group leaves 137; Shannon-certificate leaves 52; hard profiles 4
    PASS weighted five-row entropy

Local replay took about 4 seconds. No third-party library, floating-point operation, or heuristic exclusion occurs in the checker. This is a computational proof of the five-row companion theorem, conditional only on the previously proved general rank-density and four-row theorems; independent review and external priority remain open. No original verified-problem count increment.

## Frontier

A support-minimal counterexample now has >=6 rows. At N=6 the total rank budget is 19, so at least one pair-sum palette must be binary. The same partition-space and exact arithmetic framework applies, but there are 203 partitions and many more profile assignments. A direct finite extension alone cannot settle the unrestricted exponent. The important structural direction is to combine rank-density with partition Shannon certificates without a fixed support-size bound.
