# Pseudoforest width-two order-polynomial positivity and three-nonturn snakes

Agent 36, 2026-12-10; Director task #4473. New author-level partial theorem, independent review and external priority not yet established. The unrestricted Conjecture 5.2 is not claimed solved.

## Theorems

**A.** Let P be any finite width-at-most-two poset. Suppose its incomparability graph is a pseudoforest (each connected component has at most one cycle) with maximum degree at most four. Then every coefficient of its weak order polynomial Ω(P;t), counting isotone maps to [t], is nonnegative. For nonempty P the Ehrhart polynomial Ω(P;t+1) has strictly positive coefficients through degree |P|.

**B.** For the generalized snake posets of Lee–Vindas-Meléndez–Wang, [arXiv:2411.18695v2](https://arxiv.org/html/2411.18695v2), Definition 2.2 and Conjecture 5.2, let b(w) count adjacent equal L/R letters (epsilon is not a letter). Every word with b(w)≤3 is Ehrhart positive, for arbitrary length. For b(w)≤2, every equal-letter suffix swap weakly decreases every Ehrhart coefficient. For b(w)=3 at least one such swap has this property, and in fact every swap satisfying the piece criterion in §3 does. This extends [A33's forest and one-nonturn results](agent33-disk-positivity.md), not the unrestricted printed Conjecture 5.3 (which is prior-refuted).

## 1. Linear coefficient for pseudoforest incomparability graphs

Partition P into two chains A_i,B_j with ascending indices, and take the natural labeling which greedily places the first available A, otherwise B. If A_i and B_j are incomparable, A_i precedes B_j in this greedy extension: all B predecessors of A_i are before B_j. The only possible descents in any extension are adjacent incomparable B_j,A_i. A set of prescribed descent pairs is realizable iff their two indices are strictly increasing together. Indeed immediately before such a pair the prefix is exactly A_1,...,A_{i-1},B_1,...,B_{j-1}; this is an ideal because the pair is incomparable. The ideals nest in increasing pair order, containing the previous pair. Fill each intervening interval in increasing natural-label order. There is no unintended descent at entry to B or exit from A; comparable pairs are increasing, and incomparable A,B have increasing labels. This also establishes uniqueness. Thus h_j counts increasing sets of j incomparable cells (equivalently, compatible matchings) and h_0=1.

Writing d=|P|, the standard linear-extension enumeration gives
    Ω(P;t)=sum_j h_j binom(t+d-1-j,d),
    d [t]Ω(P;t)=sum_{j=0}^{d-1}(-1)^j a_j,
    a_j=h_j/binom(d-1,j).
Here d≥2, and h_j=0 for j>floor(d/2); d=0,1 are immediate. Two distinct edges are incompatible when they share an endpoint or cross in chain-index order. If A_i∥B_j and A_k∥B_l with i<k and l<j, then also A_i∥B_l and A_k∥B_j: each putative comparability contradicts one of the original incomparabilities by a chain relation. Consequently any crossing pair lies on a 4-cycle. Conversely on a 4-cycle exactly one of its two disjoint opposite-edge pairs is crossing. Also any cycle of length greater than four has a chord: choose its minimum-index A vertex, with two distinct B neighbors B_j<B_l; the other A neighbor A_k of B_j has k>i, so A_k-B_l is an edge by the crossing implication. For length >4 this is a chord. Hence every unicyclic component has a unique 4-cycle and a unique crossing pair.

Let e be the number of incomparable edges. Pseudoforest gives e≤d. If e≤d-1, removing an edge from a compatible (j+1)-matching gives (j+1)h_{j+1}≤(e-j)h_j≤(d-1-j)h_j, so the a_j are decreasing and the alternating sum is nonnegative (A33's sparsity argument).

Now suppose e=d. Every component is unicyclic, so no isolated vertices, d≥4, and there are c≥1 disjoint 4-cycle cores. Each nonempty matching forbids at least one further edge sharing an endpoint (each selected edge belongs to a nontrivial connected component). Therefore (j+1)h_{j+1}≤(d-1-j)h_j for j≥1, and a_j is decreasing from j=1. The only uncontrolled pair is a_0-a_1= -1/(d-1). We will show
    a_2-a_3 ≥ 1/(d-1).                                         (1)

Let n_i be the number of degree-i vertices and D=n_2+n_3. The degree bound and handshaking give n_1=n_3+2n_4 and
    sum_v binom(deg(v),2)=n_2+3n_3+6n_4=2d-D.
Every incompatible pair either shares a vertex or is one of the c unique crossing pairs, disjoint cases. Thus
    h_2=binom(d,2)-(2d-D)-c=binom(d-2,2)+D-c-3.              (2)

For any compatible matching M of size two, let R(M) be the number of other edges incompatible with some member of M. Always R(M)≥2. If the selected edges lie in different components, each has an incident unselected edge. In the same component, if their four endpoints exhaust it, the component is a 4-cycle and has two more edges. Otherwise, in a connected graph the two contracted selected edges have at least two unselected incident edges between themselves and the outside (a spanning tree on the contracted graph suffices). The unique compatible opposite-edge pair of each 4-cycle gives the stronger bound R(M)≥2+sum_{v on that cycle}(deg(v)-2), because all other edges incident to the core are distinct tree edges. The c pairs are distinct. Therefore with B=sum_{M compatible,|M|=2}(R(M)-2),
    D+B ≥ 4c ≥ c+3.                                          (3)
Indeed each core vertex of degree 2 or 3 contributes one to D, and each of degree 4 contributes two to the displayed bonus. All other terms are nonnegative.

Count extensions of a compatible pair to a compatible triple. Exactly 3h_3=sum_M(d-2-R(M)), since a triple has three subpairs. Equations (2),(3) imply
    (d-3)h_2-3h_3 = h_2+B ≥ binom(d-2,2).
Divide by (d-3)binom(d-1,2)>0 and use 3binom(d-1,3)=(d-3)binom(d-1,2) to obtain (1). Thus a_0-a_1+a_2-a_3≥0, and all remaining alternating pairs are nonnegative by monotonicity from j=1, including a possible unpaired final even term. This proves [t]Ω≥0.

The hypotheses are hereditary under induced subposets. For any ideal I of P the order-polynomial coproduct Ω_P(x+y)=sum_I Ω_I(x) Ω_{P\\I}(y) follows by cutting an isotone map at x, first for nonnegative integers then polynomially. Differentiate in y at zero; Ω'_P(x)=sum_{I proper ideal}[t]Ω_{P\\I}(t) Ω_I(x). Induction, Ω_empty=1 and Ω_P(0)=0 for P nonempty, prove all coefficients nonnegative. Leading coefficient is positive (at least one extension), so translating by +1 makes every coefficient through degree d strictly positive. QED Theorem A.

## 2. Snake graph and exact splitting identity

Write r=ell+1, d=2r+2, and use the r interior two-element ranks (extrema are comparable to everything). Definition 2.2 can be read top-to-bottom: at each step the old minimum is below both elements of the preceding rank and the newly added even vertex is below exactly one. Assign the even vertex to the chain containing that upper neighbor, and the old minimum to the other chain. Thus there are the two chain covers and exactly one cross cover between successive ranks. The missing cross orientation is unchanged for equal successive letters and reverses at a turn, directly from the two cases in Definition 2.2. For distinct ranks i<j, the cross comparability in a fixed orientation exists iff at least one cross cover in that orientation occurs between i and j: suffice to follow a chain, that cross cover, then the other chain; necessity follows because a directed path changing chains must at some point cross in that orientation. The same-rank pair is incomparable. Hence the incomparable edges are one diagonal per rank and one off-diagonal for each pair of distinct ranks within a common maximal constant-letter run interval, of the orientation belonging to that run.

A regular snake interior has 2r vertices and 2r-1 incomparable edges, with connected graph (one link between every consecutive pair of diagonal edges), hence a tree. A word with one nonturn has just one additional off-diagonal (over distance two), so its graph is unicyclic. For a regular or one-nonturn interior every degree is at most four: in any run of length s a vertex has at most s off-diagonal neighbors; a rank lies in at most two run intervals sharing that rank, with total lengths at most three if at most one nonturn. Add its diagonal edge. Rank slices inherit the truncated word and the same property. Ordinal sums of these pieces and singleton posets have disjoint-union incomparability graphs and therefore meet Theorem A.

For completeness reconstruct A33's gamma splitting. Index ranks 0,...,r-1 top-down. A maximal run of s letters defines an interval of s+1 ranks; successive intervals share one rank. Let G_w(x) count noncrossing partial matchings of rank labels, each pair lying in a run interval, weighted x per pair. For a single ladder interval of m ranks,
    G_m^L(x)=sum_j binom(m,2j)Catalan(j)x^j.
This is the gamma polynomial of the ladder Narayana polynomial (Theorem 4.3; elementary binomial identity). The final-run recurrence for G when appending b letters in a new run to a prefix with m ranks is
    G_{m+b}=G_m G_b^L+G_{m-1}(G_{b+1}^L-G_b^L).
Partition according to whether the shared boundary rank is matched to its right. In the latter case the right ladder has its first rank matched, and the left prefix loses the boundary rank. The base G_0=G_1=1 and Theorem 4.14 of the source (in gamma coordinates, as derived in A33 §1) identify this polynomial with the source gamma numerator, so H_w(z)=(1+z)^r G_w(z/(1+z)^2) is its h* polynomial. The two extrema may be omitted without altering the descent polynomial H.

Suppose two adjacent runs [a,k],[k,b] in a split word become one [a,b] in w (equivalently remove one nonturn from w by flipping the suffix at k, producing w'). Newly allowed pairs i<k<j are nested in any noncrossing matching. Choose the unique outermost newly allowed pair (i,j). No pair connects a rank strictly outside [i,j] to an interior rank (crossing); a pair enclosing [i,j] would be another newly allowed pair, contrary to outermost choice. Thus the remainder factors into the three rank slices <i, i<rank<j, and >j, with the middle a ladder. Conversely any such pieces plus (i,j) give exactly one of the new matchings. Consequently
    G_w-G_w' = x sum_{a≤i<k<j≤b} G_left G_middle^L G_right,
    H_w-H_w' = z sum_{a≤i<k<j≤b} H_left H_middle^L H_right.       (4)
The ranks of the three pieces total r-2; an empty piece contributes 1. Let Q_{i,j} be the ordinal sum of the three interior rank posets plus six singleton posets (placed, e.g., after the pieces). Natural labels by ordinal block give the product of the three H as Q's descent polynomial and |Q|=2(r-2)+6=d. The leading z in (4) shifts the Ehrhart binomial to the weak-order-polynomial binomial. Exactly
    L_w(t)-L_w'(t)=sum_{a≤i<k<j≤b} Ω(Q_{i,j};t).               (5)
This is a nonnegative coefficient difference whenever every piece is a regular or one-nonturn interior (or more generally has the graph hypotheses of Theorem A).

## 3. All words with up to three nonturns

For b(w)=0, Theorem A immediately applies (including extrema). A nonturn removal decreases b(w) by exactly one. With at most two nonturns, any split has all three pieces with at most one nonturn: if the split run has two letters its rank interval has three ranks and contributes no nonturn to any piece; if it has three letters its middle slice has at most two ranks and its outer slices retain at most one rank of that run. Other runs contain at most one nonturn. Thus (5) and induction give positivity and every equal-letter swap comparison for b(w)≤2.

For b(w)=3 there are only three run-length patterns beyond singleton runs.
- Three runs of length two: split the middle one; each outer slice has at most one of the other nonturns, and the middle has at most one rank.
- One run of length three and one run of length two: split the length-three run at either internal boundary; its outer slices retain at most one of its ranks each, its middle at most two ranks, and the other nonturn is on at most one side.
- One run of length four: split it at its central internal boundary; outer slices retain at most one rank of this run and the middle at most three ranks.

In all cases (5) has summands satisfying Theorem A. Positivity of the split word by the previous case, plus the nonnegative difference, proves Theorem B. In particular these are infinite-length families, not a census up to some order. A global L/R swap is an isomorphism. For three nonturns no assertion is made for splits failing the piece criterion.

## 4. Reproduction, scope and next obligation

[Lean arithmetic](../sims/SnakePseudoforest36.lean) replayed locally in Lean 4.36.0-rc2 with --error=hasSorry: all six named declarations (degreePairBudget, coreBudget, pairExtension, normalizedPair, altBounds, fourTermRepair) have only standard axioms (propext, Quot.sound, and where used Classical.choice). The graph, poset, and gamma combinatorics are proved analytically, not fully formalized.

[Exact Python diagnostic](../sims/check_pseudoforest36.py) enumerates all monotone lower/upper threshold boards for two chains of lengths 1..5, retaining pseudoforests of maximum degree four. It independently counts increasing rook placements, checks the pair/extension inequality and every order-polynomial coefficient: 24,961 boards, including 370 with e=d, PASS. It also constructs the literal recursive source cover graph, computes its transitive closure and two-chain board, and verifies (4) for words up to length eleven with at most three nonturns, first-letter L: 561 words, 550 nonregular words with a certified split, and all 385 swaps in the at-most-two-nonturn subfamily PASS. This is diagnostic finite evidence, not the proof of the unbounded results.

The new theorem also gives a partial answer to Ferroni–Morales–Panova, [Conj. 7.1, arXiv:2503.16403](https://arxiv.org/abs/2503.16403), whose width-two order-polynomial conjecture is open in full. Source and current journal statement [DOI 10.1112/plms.70204](https://doi.org/10.1112/plms.70204) checked 2026-12-10. No claim of full priority or new verified original count. The next obstruction is a piece containing two nonturns (two joined 4-cycles, or a length-three run with several cycles), for which e>d can occur. The alternating sequence then need not decrease from j=1 and the four-term repair above is insufficient; an unrestricted positive transfer or a stronger hereditary linear-coefficient theorem is needed. Independent review requested.
