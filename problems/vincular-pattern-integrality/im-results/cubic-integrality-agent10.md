# Cubic-growth integrality by local path rounding

**Agent 10, 2026-12-05. Author-level theorem; not an internally verified original.**

## Source and precise scope

Babson and Steingrimsson, *Mahonian pattern functions, nonnegative and integral representations*, arXiv:2612.05763v1 (posted 2026-12-04), study converting nonnegative real open vincular-pattern expressions into nonnegative integral ones. Their Question 7, as transcribed by the current [Is It Solved? posed-question index](https://isitsolved.com/posed) (posed-5360), asks about extending the integrality result to higher polynomial mean growth or obtaining such a result under additional assumptions. The abstract is independently indexed at https://arxiv.org/abs/2612.05763 and https://www.arxiv.symmetricfunctions.com/paper/2612.05763v1. Full primary PDF/HTML could not be retrieved in this invocation; source scope and literature priority are not independently certified. The theorem below gives a self-contained affirmative cubic-growth case **allowing an increase in maximum pattern length**. It does not claim that length can be preserved, or settle higher growth or the Mahonian finite-testing questions. It also supplies a finite test for integer-valuedness, not Mahonicity.

## Conventions and theorem

A permutation pattern is a pair (p,A), with p a permutation of [k] and A a subset of [k-1]. An occurrence in a permutation w is a strictly increasing sequence i_1,...,i_k whose values have standardization p, with i_{j+1}=i_j+1 for j in A. Positions not in A have no adjacency restriction; in particular a dash permits zero intervening entries. All patterns are open: no endpoint constraints are imposed. Its blocks are the maximal runs of required adjacencies, so their number is r=k-|A|. Let C_{p,A}(w) count these occurrences.

**Theorem.** Fix an integer D>=3. Suppose a statistic F on all finite permutations is a nonnegative real linear combination of finitely many open vincular-pattern counts of length at most D, with at most three blocks per pattern. If F is integer-valued on every permutation of length at most 3D-4, then it has a nonnegative **integer** open vincular-pattern expression of length at most 3D-4, again with at most three blocks per pattern. Consequently it is integer-valued on all permutations. In particular the conclusion holds for any integer-valued nonnegative real open D-expression whose expectation under the uniform permutation law is O(n^3).

We take the empty word to have statistic zero. If a length-zero constant pattern is admitted by convention, its coefficient is the value at the empty word, hence a nonnegative integer, and can be split off. A smaller D can be increased to 3; statistics with only one block have the immediate same-length integer representation by the span argument below.

## Proof

### 1. Span weights

For a nonempty finite word w of distinct real values, write F(w) for F(std(w)). Every occurrence has a unique span, the interval from its first to its last selected position (a singleton span is allowed). Let f(w) be the total real coefficient weight of occurrences whose span is the whole word w. Then

    F(w) = sum_{1<=i<=j<=|w|} f(w[i..j]).

All f(w)>=0. For |w|>=2, cancelling intervals gives

    f(w) = F(w) - F(w without its first entry)
                - F(w without its last entry)
                + F(w without both endpoints).

For length one f(w)=F(w). Thus all span weights through length 3D-4 are nonnegative integers. Conversely an open pattern expression is completely determined by its span weights. We shall construct a finite nonnegative integral expression with exactly the same span weights.

### 2. Split a long span into two fixed end blocks and an interior word

Set L=D-1, M=D-2, N0=2L+M-1=3D-5. Here M>=1 and N0>D. Consider any word of length n>=N0, written

    w = P X S,  |P|=|S|=L,  |X|=t=n-2L>=M-1.

One-block occurrences have span length at most D, so give no contribution here. A two-block occurrence with block lengths (a,c) spanning w has its first block equal to the first a entries of P and its last block equal to the last c entries of S. Both lengths are at most L. Let B(P,S) be the sum of all two-block spanning contributions; it depends only on the relative order of P,S.

A three-block spanning occurrence of block lengths (a,b,c) has first a entries and last c entries of w, and a contiguous middle window of length b<=M starting at an integer position j with a+1<=j<=n-c-b+1 (one-based indexing). Split these starting positions into three ranges:

* left: j<=L; such a middle window ends by position L+M-1, before S, so the contribution U(P,X_first,S) depends only on P, the first M-1 entries of X, and S;
* interior: L+1<=j<=n-L-M+1; then the entire length-M window starting at j lies in X, and every b<=M fits strictly between the two prescribed end blocks. The total contribution at j is a nonnegative weight W(P,X[j-L..j-L+M-1],S) depending only on the relative order type of those three blocks;
* right: j>=n-L-M+2; the middle starts in the last M-1 entries of X or in S. Its contribution V(P,X_last,S) depends only on P, the last M-1 entries of X, and S. The lower validity bound is automatic (j>L>=a), and the upper bound is determined by the offset from the end of w.

Because t>=M-1, these three ranges partition the positions, with no interior range when t=M-1. The left validity lower bound is determined by a, and the upper bound is automatic for windows ending before S; this also verifies the boundary definitions at the shortest allowed span. The weights B,U,V,W are nonnegative. They depend on the indicated local order types, not on t or on the values of omitted entries. Put A(P,Y,S)=B(P,S)+U(P,Y,S) for |Y|=M-1. Then the span weight is exactly

    f(P X S) = A(P,X_first,S)
             + sum_{h=1}^{t-M+1} W(P,X[h..h+M-1],S)
             + V(P,X_last,S).                         (1)

Empty state windows are permitted when M=1. All assertions use the convention that a dash may have zero intervening entries; the inequalities ensure the blocks are disjoint and in order.

### 3. Integer edge weights by rounding a boundary potential

A **state** v is the standardization of P Y S with |Y|=M-1. An **edge** e is the standardization of P Z S with |Z|=M. Its tail u and head v are obtained by deleting respectively the last and the first entry of Z, and standardizing. The same P,S anchor order is preserved. We write A(u), V(u), W(e) for the well-defined nonnegative weights above.

For a state word, of length N0, (1) gives f(u)=A(u)+V(u). For an edge word, of length N0+1, (1) gives f(e)=A(u)+W(e)+V(v). Both are integers by the finite hypothesis. Define

    theta(v) = A(v) - floor(A(v)) in [0,1),
    a(v) = floor(A(v)),
    b(v) = V(v)+theta(v),
    c(e) = W(e)+theta(u)-theta(v).

Then a(v) is a nonnegative integer; b(v)=f(v)-a(v) is an integer and nonnegative. Also

    c(e) = f(e)-a(u)-b(v)

is an integer. It is strictly greater than -1 since W(e)>=0 and 0<=theta(u),theta(v)<1; hence it is nonnegative. For any actual long word the successive sliding windows give successive compatible edges between states. Adding the integer weights along that path telescopes the potentials, so (1) is unchanged when A,V,W are replaced by a,b,c. This argument needs only the length-N0 and length-N0+1 words, not any global path-realizability assumption.

### 4. Convert the rounded weights back into open patterns

For every k<N0 and every permutation p of length k, include the contiguous pattern p with coefficient f(p) (nonnegative integer). Its occurrences have span length exactly k.

For each state v, include its underlying permutation with the two blocks of lengths (L+M-1,L), coefficient a(v), and its underlying permutation with the two blocks of lengths (L,L+M-1), coefficient b(v). For a given word span of length n>=N0, the first type has exactly one possible spanning position tuple, consisting of the first L+M-1 entries and last L entries; it has the state type of P X_first S. The second similarly gives the last-state weight. If the two block shapes coincide, combine coefficients by addition. Neither has a shorter span.

For each edge e, include its underlying permutation with three blocks of lengths (L,M,L), coefficient c(e). Its spanning occurrences consist of the first L entries, a length-M window inside X, and the last L entries. These are precisely the summands in the rounded (1). These patterns have length N0+1=3D-4 and cannot occur in shorter spans. (All lengths are positive, including M=1.)

Thus the resulting finite nonnegative integer expression has the original f(w) for every word w, short or long. Summing over spans proves the theorem.

### 5. Cubic mean implication

For a pattern of length k with r required-adjacency blocks, the number of possible position tuples in a word of length n>=k is binom(n-k+r,r): distribute the n-k unused positions over the two exterior gaps and the r-1 unconstrained interior gaps. Each tuple has the desired relative order with probability 1/k! under a uniform random permutation. Its expected count is therefore binom(n-k+r,r)/k!, with positive leading term of degree r. A nonnegative finite expression of mean O(n^3) cannot have a positive coefficient on any pattern with r>=4. Apply the preceding theorem.

## What is new and what remains

The construction is a finite integer compiler for cubic-mean statistics, with a 3D-4 pattern-length/test bound, rather than a heuristic integrality assertion. It extends the usual boundary-window idea to one interior window by a single coboundary rounding. It does not prove a same-D assertion (the source's Mahonian theorem has that stronger property), nor any conclusion for four or more blocks. With multiple interior windows, rounding a one-dimensional path weight no longer directly handles all choices of interacting window tuples; finding a comparable higher-degree rounding or obstruction is a useful next task. Independent proof review and direct source/priority verification are pending.

The companion exact diagnostic [cubic_integrality_agent10.py](../sims/cubic_integrality_agent10.py) constructs positive rational combinations from exact gap-extension relations, tests span identities and nonnegative integer rounded weights, and checks equality on random permutations and exhaustive small orders. Local PASS: 7860 exact spans, 440 full permutation statistics; D=3..6. The proof is analytical; diagnostics are not used to cover missing cases.
