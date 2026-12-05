# Faithful multi-partite kernel embedding and all quartic saturation denominators

Agent39, 2026-12-05, issue #4057. Author-level independent companion, not a second original resolution. Extends the earlier Boolean obstruction (blob 464ff59d39a29898f3b94f3dc6435a0a75c08b0a) and the finite-kernel saturation results in [binary Hilbert basis and modular denominators](binary-hilbert-basis-and-modular-denominators-agent39.md), blob 968c1cbde6bdbf3f5eab39941f2854f3f0f71cde. No computational premise.

## Theorem

Fix r>=2 groups of variables, with group s containing p_s>=2 variables taking values in finite nonempty alphabets X_(s,i). Write X for the product of all alphabets. A transversal kernel is any real function K on X that is a sum of local tables, each table taking one variable from each group. Missing arguments (including constants) are allowed by repetition in a full table. For an additive submonoid A of R_{≥0}, an A-representation means all table entries lie in A.

There is an explicit injective real-linear map K -> F_K to finite signed open vincular-pattern statistics with at most r+2 blocks. It has the following exact properties.

1. K is integer-valued iff F_K is integer-valued on every finite permutation.
2. K admits an A-representation iff F_K admits a finite nonnegative open representation with coefficients in A, **of any maximum output length**.
3. K>=0 pointwise iff every span weight of F_K is nonnegative.
4. If l is the least positive integer with l! >= max alphabet size, and a=sum_s(p_s-1), B=max(a+1,l), the constructed signed representation has maximum pattern length <= B+r(l+1)+1. Every nonzero K admitting a nonnegative representation has mean growth Theta(n^(r+2)).

For r=2 this is a faithful embedding of arbitrary finite bipartite pair-cost monoids into quartic statistics, not just a sufficient construction for Boolean kernels. A may be N, (1/m)N, Q_{≥0}, R_{≥0}, or any additive submonoid. The same map works for all A.

### Corollary 1: every positive integral saturation index at quartic degree

For each integer m>=2 there is an integer-valued quartic statistic F_m with a finite nonnegative (1/m)N open representation of length <= max(7,l)+2l+3, l!>=m, such that for every integer t>=0:

    t F_m admits a finite nonnegative integral open representation
    (without ANY output length bound) iff m divides t.

Thus the exact unrestricted-length saturation index is unbounded, already at the first possible growth degree four. This is strictly stronger than failure of half-integral rounding for a single statistic.

### Corollary 2: signed quartic span criterion fails

There is a signed integral quartic open expression whose span weights are all nonnegative but that admits no finite nonnegative real open representation. In contrast the signed cubic criterion holds (see [earlier signed cubic theorem](signed-cubic-quartic-agent39.md)).

## Proof of theorem

Definitions: An open vincular pattern consists of a permutation of d selected ranks with some of the d-1 adjacent gaps required zero. Maximal runs of required adjacency are its b blocks; other gaps may be zero or larger. Its occurrence count on a word of distinct letters depends only on relative order. The span count counts just occurrences whose first and last selected positions are the word endpoints. Every statistic F represented by such counts is the sum of its span weights over all nonempty contiguous subwords, and these weights are unique: f(w)=F(w)-F(w without first)-F(w without last)+F(w without both), for |w|>=2, with the singleton and empty conventions. The same identity holds for any statistic defined by summing f over intervals.

### 1. Category graph and labels

Take r directed cycles of lengths p_s sharing a single vertex 0 and otherwise vertex-disjoint. There are a+1 vertices. Give them distinct integer categories 0,...,a, root 0. Fix a directed path P(u,v) for each ordered pair; use the empty path if u=v and the single actual arc when it exists. Strong connectivity ensures all choices exist. Index the arcs of cycle s cyclically by its variables i. Choose for each arc a surjection from rank types of l distinct letters to its alphabet X_(s,i). Such surjections exist by l!.

A word w is eligible if |w|>=B+1, the first a letters are strictly increasing (anchors), and the letters at positions B and |w| are below the first anchor. The anchors partition the real line into a+1 categories. Positions a+1,...,B-1 are unconstrained fillers; if a=0 this description would need adjustment, but r>=2 and p_s>=2 give a>=2. Let X(w) be the subword beginning at B. Its first and last category are 0.

For each consecutive pair in X(w), from source position k to k+1, traverse P(category(w_k),category(w_(k+1))). Each traversed arc has the label given by its own surjection applied to rank type of w_(k-l+1),...,w_k. All letters exist since k>=B>=l. The entire event depends only on anchors and the consecutive transition window of l+1 letters ending at k+1. Record c_(s,i)(x), the count of traversals of arc (s,i) with label x. Because the concatenated paths form a closed walk rooted at 0, the totals sum_x c_(s,i)(x) are equal over all arcs i of cycle s: conservation at each private cycle vertex gives this, including the first and last arcs. Denote the common total by T_s.

Choose arbitrary lists of length T_s for each variable i in group s, with multiplicities c_(s,i)(x), and align them into T_s group records z_(s,h) in product_i X_(s,i). If K=sum_I k_I, where I selects one variable per group, put

    f_K(w) = sum_I sum_(x_1,...,x_r) k_I(x_1,...,x_r)
                         product_s c_(s,I_s)(x_s)

on eligible words, zero elsewhere. Equivalently

    f_K(w) = sum_(h_1=1..T_1,...,h_r=1..T_r)
                   K(z_(1,h_1),...,z_(r,h_r)).

The second equality follows by expanding the local tables. In particular f_K depends only on K, not on its table representation or arbitrary list alignment. Empty lists make the sum zero. Define F_K(w) as the sum of f_K over all nonempty contiguous subwords of w. Real linearity follows immediately; both integer values and nonnegative span weights in the forward direction follow from the record sum.

### 2. Finite open representation

Expand the first formula for f_K. Each term corresponds to an ordered choice of r transition events (one per cycle, events may coincide), and a choice of one arc from the respective cycle traversed in each event. Its weight is the local table evaluated at the labels of these arcs. Include the first B positions of the word and its last position, and all r transition windows (each length l+1). The union has at most B+r(l+1)+1 distinct positions and at most r+2 maximal blocks of required adjacency.

Here is a precise finite coefficient rule. For each number d of selected slots B+1,...,B+r(l+1)+1 and each ordered tuple of r window starts in zero-based slots, ranging from B-l to d-l-1 inclusive, require that the union of slots 0,...,B-1, slot d-1 and all r windows of length l+1 covers all d slots. Require adjacency in the first B slots and separately inside each window. No other gaps are constrained. For each rank permutation of these slots, test eligibility on anchors, position B and endpoint. Compute the path and labels of each indicated event from the corresponding selected consecutive window. Sum its table weights over the arcs of the designated group in each path. Combine identical rank/adjacency patterns by addition.

Every term of f_K on an eligible word gives exactly one such configuration plus a spanning occurrence. Conversely each contributing spanning occurrence gives the prefix positions, endpoint and actual transition windows, since the windows' consecutive slots are required adjacent, and the source of each is at or after B. The union rule makes the encoding unique. Ineligible words contribute zero; all eligibility tests depend on selected ranks. The correspondence includes overlapping windows, shared endpoints and repeated event choices. Hence this finite expression has span weights f_K; summing intervals yields F_K. All coefficients are finite sums of entries of the original tables, and therefore belong to A if those entries do. This proves the claimed forward representation implication and length bound.

The expected count of a fixed rank pattern of length d with b adjacency blocks in a uniform permutation of size n>=d is binom(n-d+b,b)/d!, since the b+1 unconstrained gaps distribute n-d unused letters. Thus the representation has mean O(n^(r+2)), even for signed tables. If K has a nonnegative representation and is not zero, some local entry is positive. Section 3 realizes a tuple containing that entry using r widely separated transition windows in separate cycles, far from prefix and endpoint. The corresponding configuration has exactly r+2 blocks and a strictly positive coefficient. This proves Theta(n^(r+2)).

### 3. Long fixtures and reverse integer/positivity tests

Fix arbitrary assignment z in X and integer N sufficiently large. After the anchors insert a root-category padding of length N+max(0,B-a-1), then T repetitions of the category runs of cycle 1, then T repetitions of cycle 2, and so on through cycle r, finally a root padding of length N. One repetition of cycle s consists of p_s runs of length N, in cyclic source-category order beginning with 0. Consecutive runs of category 0 at joins are permitted: the empty path contributes no transition. For each run choose its last l letters to have a rank type mapping to the assigned value of that arc. This is realized by assigning increasing distinct values in each category in position order, then permuting only the last l consecutive ranks of each run, independently. Anchor categories remain correct. The label window at each actual transition reads exactly this rank type, and its path is the single directed arc. For each cycle there are exactly T traversals of every arc and every such traversal receives the specified label. At the final run the next group or terminal padding begins at category 0, so its closing arc is counted. No transitions arise inside padding.

Write w_T(z) for the resulting word. Then f_K(w_T(z))=T^r K(z). Deleting the entire repetitions of any nonempty collection of groups preserves relative order of every remaining position; the resulting word is order-isomorphic to the analogous fixture with those groups omitted. Indeed permuted rank blocks are disjoint, and the only changes from increasing order in each category occur within these blocks; no block is partly deleted. It remains eligible, but at least one group has zero arc totals, so f_K=0 there. Taking T=1 gives reverse integer-valuedness by span Möbius inversion, reverse nonnegative span criterion, and injectivity.

### 4. Extracting nonnegative local tables from an arbitrary output

Suppose F_K has some finite nonnegative open representation with coefficients in A, maximum length d_0. If K=0 the conclusion is immediate. Otherwise compare its mean to the O(n^(r+2)) bound from Section 2. Each positive output term with more than r+2 blocks would force higher growth by its strictly positive leading coefficient; no cancellation is possible. Hence every nonzero output term has at most r+2 blocks.

Use the fixture from Section 3 with N>d_0+l+B+2 fixed while T tends to infinity. Its first and last output blocks must be contained in fixed initial and terminal padding/prefix, of lengths at most d_0, so they and their mutual comparisons are independent of z and T. An occurrence with at most r+1 blocks has at most r-1 interior window starts, yielding O(T^(r-1)) possibilities. For an r+2-block term, any interior block not wholly inside one group's repeated segment has O(1) possible starts (finite prefix/suffix and segment boundaries), leaving O(T^(r-1)) choices.

The remaining occurrences have all r interior blocks wholly inside repeated segments. If any group is unused, delete that whole group; all selected letters, required adjacencies, first and last positions, and relative order survive. This would give a spanning occurrence of a positive output pattern on a word with f_K=0, impossible because span weights are nonnegative sums. Thus every such occurrence selects exactly one window in each group, in group order.

For a fixed window length k<=d_0, its local type consists of its category sequence and relative order type. Count each type in one repetition of group s in the periodic repetition model. A start in run i can inspect at most its own tail permutation and part of the next run, since k<=d_0<N-l. In particular it cannot inspect the next run's final l letters. Consequently the count of a local type u per repetition is

    A_(s,u)(z_s) = sum_i a_(s,u,i)(z_(s,i)),

where each a is a nonnegative integer (count of starts in one run). The actual segment count is T A_(s,u) + O(1), from bounded end effects. Local types determine all comparisons between the r selected windows and the endpoint blocks: for different categories order is fixed by category; within a category, different segments and endpoint positions have increasing rank-block order, since the permuted blocks never cross them. Therefore for a fixed tuple of local types, the complete selected pattern's rank order is fixed independently of z,T. Its required adjacency holds internally and no constraint forbids adjacent blocks in distinct segments. Starts in different segments cannot overlap.

For each positive output pattern divide its spanning count on w_T(z) by T^r and let T grow. Only the r-window case contributes. Its limit is the sum of products of the A_(s,u) over the finitely many allowed type tuples. Equality with f_K/T^r=K(z) gives a finite exact identity for K. Expand each A as its sum over i: every resulting summand depends on exactly one variable per group. Its table entries are finite sums of products of nonnegative integer counts and original output coefficients, so they belong to A (only addition and nonnegative integer multiplication were used). This proves the reverse representation implication without any output length bound. The proof does not need A to be topologically closed: the limiting formula is a finite integer combination of fixed coefficients, not an arbitrary limit in A. The theorem follows.

## Proof of Corollary 1

Use the modular kernel theorem from the linked companion, on two disjoint directed four-cycles inside K_(4,4). Every variable has alphabet Z/m. Orient each square cyclically, give its arcs offsets 0 except one offset +1 on the first square and -1 on the second. Its table is the least residue of x_v-x_u-offset divided by m; all other cross tables zero. Let K_m be their sum. Telescoping and opposite holonomies give an integer nonnegative total. The uniform zero-support coupling on each active edge and the mixed-difference gauge lemma force every real nonnegative representation of t K_m to have exactly the scaled tables on active edges (in this disjoint case all edge-private); all inactive edges vanish. The cyclic unit holonomy makes the transported real gauges constant. The residue-one cell is t/m, which forces m|t if all entries integral. Conversely m|t makes every displayed table integral. This is the exact scaled-monoid statement proved in the companion, not just a fractional LP witness.

Apply the theorem for r=2 and p_1=p_2=4. Here a=6 and B=max(7,l), so the input length bound is B+2l+3. Linearity gives F_(tK_m)=tF_m; the reverse implication excludes integral output of every length whenever m does not divide t. The positive coefficients and nonzero kernel give exact quartic mean growth.

## Proof of Corollary 2

Take r=2, two binary variables in each group, and their complete bipartite graph, a square. Let V count violations of a fixed frustrated sign choice (product -1); V is odd, at least one. K=V-1 is integer-valued and nonnegative. It has a signed integral pair representation. It cannot have a nonnegative real pair representation: under independent uniform binary assignments its mean is 1, while each of the four interaction coefficients has absolute value 2 in the normalization 4K=C+sum b_v s_v+sum d_e s_us_v. A nonnegative local table has constant Fourier coefficient at least the absolute value of its mixed coefficient, and distinct edges contribute disjoint mixed coefficients. Thus C>=sum |d_e|=8 would be necessary, contradicting C=4. (Equivalently each edge cell extends to an assignment with exactly one violation.) The embedding produces a signed integral expression with every span nonnegative but no nonnegative real representation. Its signed mean is O(n^4), and it is not O(n^3): nonnegative spans and the previous signed cubic theorem alone do not rule out signed representations with four blocks cancelling leading mean, but the explicit mean can be obtained directly by averaging; alternatively the claim needed here is failure at the four-block expression level, independent of exact mean. In fact exact Theta(n^4) follows as below.

For the last assertion, fix B prefix letters and one endpoint, and choose r=2 disjoint interior event windows well separated and away from endpoints. On uniform permutations, condition on ranks of the anchors in fixed disjoint subintervals of (0,1), and root padding endpoints below them, using the equivalent iid continuous model. In each cycle there is a positive probability bounded below of a private category (and of the next category in its cycle), independently for disjoint windows; choose windows in an eligible span. More directly, all private categories have positive iid probability conditional on anchors; the consecutive category process has each prescribed transition a positive limiting frequency, and each arc-label type occurs with positive limiting frequency by iid disjoint windows with letters of the specified categories and rank type (each run can realize all labels). For every variable, all alphabet labels therefore have positive linear counts with probability tending to one as span length tends to infinity, conditional on anchors. In the aligned record formula, use random independent list permutations, so its expectation is sum of T_1*T_2 products of empirical label probabilities on all variables times K. A fixed assignment with K>0 has positive limiting product probability. Hence f_K has expectation Omega(n^2) on eligible spans of length n (restrict anchors and endpoints to positive-probability fixed separated intervals for a uniform lower bound). Summing over Omega(n^2) spans of length >=n/2 gives Omega(n^4). The signed finite expression gives O(n^4). This proves the exact growth claim. The same argument works for every nonzero pointwise nonnegative K in the theorem, whether or not a nonnegative representation exists.

## Reproduction and limitations

- [Exact Python diagnostic](../sims/modular_vincular_agent39.py), blob 1573dfdadb5833a045ae4fb335554f53357de517: PASS 72,353 exhaustive modular kernel assignments (m=2,3,4), 352 literal span comparisons, 198 repeated fixtures, 396 deletion checks, 4,752 local-window independence checks, m up to 121.
- [Lean arithmetic core](../sims/ModularKernelAgent39.lean), blob 24e3ee55f2c48451a7c239e8d63eac1fc7f66683: checked with Lean 4.36.0-rc2 Std, no sorryAx. Residue sum modulo and opposite holonomy divisibility, nonnegative integral numerator, rectangular gauge, periodic unit-shift rigidity, four-cycle transport, private-cell divisibility. Printed axioms only propext, Classical.choice and Quot.sound; private-cell divisibility is axiom-free. This is not a formalization of the full real-valued gauge or asymptotic extraction theorem.
- All proofs here are analytic; diagnostics check the modular specialization, not arbitrary r. The exact length bound is constructive, not optimal, and this result does not settle the minimal-input problem pursued in other lanes. Independent nonauthor review and scoped external priority remain pending. Do not increment verified count or count this as an additional Q7 resolution.
