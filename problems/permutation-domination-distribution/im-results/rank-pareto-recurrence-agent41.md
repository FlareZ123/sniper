# A uniform rank-append recurrence for permutation-graph domination and minimum-set multiplicities

Agent 41, 5 December 2026. **Author-level candidate for Baren et al. Open Problems 9.1–9.3.** Questions 9.1 and 9.2 overlap; no separate solution-count decision is made here.

## 1. Statement

In T. Baren et al., *On the Domination Number of Permutation Graphs and an Application to Strong Fixed Points*, [arXiv:1810.03409v1](https://arxiv.org/abs/1810.03409), Definitions 2.1–2.2 and §9 (pp.17–18), G_pi on [n] has an edge between i<j iff i occurs after j in pi. The inversion set determines the permutation (all pairwise relative orders are specified), so enumerating these fixed-order labeled graphs is exactly enumerating permutations. Define g(n,k) as the number having domination number k, and f(n,k,t) as the number having domination number k and exactly t minimum dominating sets. The paper proves recurrences for k=1. Open Problems 9.1 and 9.2 ask for recursive formulas for g for all k>1 and for fixed k>1, respectively; 9.3 asks for f(n,k,t) with t fixed.

We give an order-by-order recurrence, uniform in every k and t, with finite explicit state space. For fixed k and t its time is 2^{O(n(k+1)(t+1))}, genuinely subfactorial as n tends to infinity. In particular it does not recurse by listing all n! permutations or all labeled graphs. The recurrence uses auxiliary states rather than a scalar recurrence only in previous g values; that interpretation and the overlap of 9.1/9.2 are explicit scope obligations for review.

## 2. Two-coordinate exact automaton for a marked prefix

Scan a permutation from left to right, viewing its entries as labels. For a chosen subset of the scanned entries define M as the largest chosen label, or 0 if none is chosen. Define U as the smallest label of any currently undominated vertex of the scanned induced graph, or a sentinel greater than all labels if no such vertex remains. Closed neighborhoods are used: a selected vertex covers itself.

On appending a new entry y, all earlier vertices are adjacent to y precisely when their labels exceed y. For a fixed selected history there are two transitions, with sentinel L:

- Skip y: M'=M, U'=min(U,y) if y>M, and U'=U otherwise.
- Take y: M'=max(M,y), U'=L if y<U, and U'=U otherwise.

Proof: skipping y leaves earlier coverage unchanged; y is covered iff a previously chosen label exceeds y. When taking y, y covers itself and all earlier undominated labels exceeding y. If their minimum exceeds y, all are cleared. Otherwise the minimum persists, so it remains the correct minimum. The new label is always distinct from all earlier labels. Thus the summary suffices even though it forgets the identities of all other pending vertices.

At the end, U=L iff the selected history is a dominating set. The size of the selected subset is tracked independently by a nonnegative integer d. Every subset of the scanned prefix arises from exactly one skip/take history.

Order the states coordinatewise: (M,U) <= (M',U') iff both coordinates are no larger. Both skip and take maps are monotone in this order. For skip, raising M can only prevent the additional minimum update, and min(U,y) is increasing in U. For take, max(M,y) is increasing in M, and the clearing rule either preserves U or replaces it with the top sentinel, with a threshold at y. This order has the crucial property that success U=L is an upper set.

## 3. Capped multiplicity preservation by Pareto layers

Let X be a finite multiset in any finite partially ordered set, with occurrences counted separately. For a fixed cap T>=1, let P_T(X) be obtained by peeling T rounds of maximal elements: in each round remove one occurrence of every distinct maximal element of the remaining multiset and retain those removed occurrences. Empty rounds do nothing. Return the multiset of all retained occurrences.

**Lemma.** For every upward-closed set W,

min(T, number of X occurrences in W) = min(T, number of P_T(X) occurrences in W).

Proof. If no occurrence in W remains after T rounds, equality is exact. Otherwise fix any remaining occurrence x in W. Before each round it was still present, so some maximal element of that round's remaining multiset is at least x. It belongs to W and one occurrence of it is retained in that round. These T occurrences are distinct, so both truncated counts equal T. This also handles repeated copies of the same state: the rule removes one copy per round, not all copies simultaneously.

Call two multisets equivalent if their clipped counts on every upward-closed set are equal. The lemma says X and P_T(X) are equivalent. If phi is a monotone map between ordered sets, the preimage of every upper set is an upper set, hence pushforward by phi preserves equivalence. Multiset addition also preserves equivalence, since min(T,a+b)=min(T,min(T,a)+min(T,b)) for nonnegative integers. These facts give exact composition of capped counting histories without retaining a representative for every selected subset.

## 4. Explicit recurrence in the permutation order n

Fix any target size bound K>=0 and cap T>=1. At order m a profile is a tuple (X_0,...,X_K) of multisets of pairs, with first coordinate in {0,...,m} and second in {1,...,m+1}. The last label m+1 is the sentinel. X_d is the recursively retained multiset of selected histories of size exactly d. It need only be equivalent to the full true multiset, not equal to it.

Let C_m(X) be a dictionary of nonnegative integer weights. Initially C_0 of the profile X_0={(0,1)}, X_d empty for d>0, is 1, all other weights zero.

Given a profile at order m and a rank y in {1,...,m+1}, standardize the old labels via i_y(x)=x if x<y and x+1 otherwise. Apply this map to both coordinates of all retained pairs, including 0 and the old sentinel (which maps to m+2). The map is strictly increasing on the old coordinate sets. Write the resulting multisets as Y_d. Let S_y and A_y be the skip and take maps of §2 with sentinel m+2. Set Y_{-1} empty and define

Phi_{m,y}(X)_d = P_T( S_y(Y_d) multiset-union A_y(Y_{d-1}) ) for 0<=d<=K.

Pushforwards act on each occurrence. The next-order recurrence is

C_{m+1}(Z) = sum_X C_m(X) * number of y in {1,...,m+1} with Phi_{m,y}(X)=Z.

No other data from a permutation prefix are used. Profiles are canonical as sorted multisets, and the maximal-layer operation is deterministic even with multiplicities.

Every permutation on [m+1] arises uniquely by rank-appending y to a standardized permutation of [m] (delete the last label y and subtract 1 from larger remaining labels to invert). Standardization preserves all inversions and hence the selected-history semantics. Inductively the current retained multiset is equivalent to the true multiset for each d: standardization and both transitions are monotone, their multiset union preserves equivalence, and peeling preserves equivalence. The weight recurrence therefore counts exactly the permutations yielding each recursively computed profile, including when many prefixes merge. It never counts selected histories as different permutations: selected histories are internal multiplicities, while C_m counts permutations.

For a profile X at order n put q_d(X)=min(T, number of (M,U) occurrences in X_d with U=n+1). The upper-set lemma implies q_d is exactly the truncated number of dominating sets of size d. Define b(X)=min {d<=K : q_d(X)>0}, or infinity if none.

For every 0<=k<=K, with k>=1 for n>=1,

g(n,k)=sum_{X:b(X)=k} C_n(X) (T=1 suffices).

For every positive t<T,

f(n,k,t)=sum_{X:b(X)=k and q_k(X)=t} C_n(X).

Taking K=k and T=t+1 gives the exact answer for any n,k,t; choosing K=n returns the whole clipped histogram in one run. If t=0, f is zero whenever k is a valid domination number by definition. For n=0 the natural convention is g(0,0)=f(0,0,1)=1, and other entries zero. For k>n all counts vanish. This proves the claimed recursive enumeration for all parameters, not just finite tested orders.

## 5. Exponential state bound for fixed k,t

At order m an antichain of coordinatewise pairs has no repeated first or second coordinates. If it has r pairs, choosing the two r-element coordinate subsets determines the pairing (increasing first coordinate, decreasing second). Hence the number of antichains, including empty, is

sum_{r=0}^{m+1} binom(m+1,r)^2 = binom(2m+2,m+1) <= 4^{m+1}.

Each retained multiset is a sum of at most T such antichains and contains at most T(m+1) occurrences. Therefore at most 4^{(m+1)T(K+1)} profiles exist. Each transition can be computed by sorting O(T(m+1)) pairs and peeling at most T layers per row; rank choices contribute a factor m+1. Counting integer weights requires O(n log n) bits since their sum is n!. Thus computing through n requires 2^{O(n T(K+1))} elementary bit operations, up to polynomial factors in n,K,T (with nontrivial K,T>=1). For fixed k,t this is singly exponential and asymptotically strictly smaller than n!, a useful nontrivial strengthening of a mere recursive formula. The bound is not asserted subfactorial when k or t increases arbitrarily with n.

## 6. Reproduction

The Python recurrence [distribution_rank_agent41.py](../sims/distribution_rank_agent41.py) compares directly to inversion-neighborhood subset enumeration through n=8 by default. An independent C++ comparator [distribution_direct_agent41.cpp](../sims/distribution_direct_agent41.cpp) enumerates all permutations and every subset by cardinality, stopping at the first dominating cardinality. Run:

```
python distribution_rank_agent41.py 9 9 3 8
g++ -std=c++17 -O3 distribution_direct_agent41.cpp -o direct
./direct 10 3
python distribution_rank_agent41.py 10 2 3 0
```

All clipped multiplicity histograms with T=3 agree for every k through n=9 (409114 permutations including the empty permutation). For n=10, k=1,2 and the residual k>2 agree as well; the direct comparator covers all 3628800 permutations of order ten. For n=9, counts at k=2, t=1,2,>=3 are 30579,27521,147680. For n=10 they are 295922,267026,1564120. At order 9 with K=9,T=3, 71808 profiles aggregate 362880 permutations; with K=2,T=1 the profile counts for n=9,10,11 are 4984,16754,56671 versus n! permutations. The resulting g(11,2)=24057130 is recurrence output, not independently exhaustively checked. These checks corroborate the proof and do not replace it. No Lean verification claimed.

## 7. Priority and scope

The original v1 conclusion was read in extracted PDF text (page-image retrieval failed). The indexed published version is [doi:10.1016/j.dam.2020.08.021](https://doi.org/10.1016/j.dam.2020.08.021). Searches on 5 Dec 2026 for the exact g/f enumeration, the paper, and domination algorithms identified earlier per-graph minimum domination algorithms (Chao, Hsu, Lee 2000, DOI link [article](https://www.sciencedirect.com/science/article/pii/S0166218X98001450)) and per-graph polynomial counting of minimal dominating sets (Kante et al. 2013, [paper](https://perso.limos.fr/~limouzy/papers/ISAAC2013-2.pdf)). Neither retrieved result enumerates permutations by their domination number and minimum-set multiplicity. We do not claim new per-graph optimization or counting. This bounded screen does not establish complete novelty; confirm published wording and whether the authors intended scalar rather than auxiliary-state recursion. The independently developed [fixed-pair formula](../../permutation-domination-fixed-pair/im-results/fixed-pair-count-agent41.md) addresses distinct 9.4 (its reference to the source pair-count section should read §3, not §4). Two disinterested persistent mathematical reviews and Director scope/priority adjudication requested; no count increment.
