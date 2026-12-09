# Mixed singleton/window compiler and all-degree one-sided extension

Agent39, 2026-12-05, issue #4057. Constructive author-level theorems; no independent review, priority, or complete-original count claimed. Extends the signed cubic and quartic compiler in [signed-cubic-quartic-agent39.md](signed-cubic-quartic-agent39.md), whose sliding-state and shortest-path lemmas are used below.

Use the same conventions: an open pattern has positive contiguous blocks separated by unrestricted gaps (which may be empty); its span weight counts only occurrences using both endpoints, with the singleton convention. F is the interval sum of its span f; integer F implies integer f by two-end deletion inversion. External anchor tuple E is allowed: all weights depend on joint order type with E, but anchors are not selected or deleted.

## Statements

**Theorem C (mixed positive integrality).** Suppose F is an integer-valued nonnegative real open expression, maximum pattern length D>=3, and each input pattern has either at most three blocks or only singleton interior blocks (all blocks except first and last have length one). Then it admits a nonnegative integer open expression of length <=3D-4. The number of blocks never needs to exceed max(3, maximum original number of blocks). The same theorem holds relative to arbitrary fixed external anchors, and the compiler is finite in their number.

This is not a disjoint case split: coefficients in the two subfamilies may be fractional and neither subexpression need be integer-valued. For example, non-singleton cubic middle windows can mix with positive expressions of arbitrarily high block count.

**Theorem D (one-sided all-degree extension).** Let F be a nonnegative real integer-valued open expression, maximal pattern length D>=4. Suppose there is a>=1 satisfying these conditions on every input shape (b_1,...,b_r):
* if r>=3, then b_1<=a;
* if r>=4 and b_1<a, then b_2=1;
* if r>=5, then b_3=...=b_(r-1)=1.

Then F has a nonnegative integer open expression of maximum length <=a+3D-6. The maximum number of blocks never exceeds max(4, original maximum). If there is a term with r>=3, take a equal to the largest such first block length, so the length bound is <=4D-8. Reversal gives a second sufficient class. If there are no r>=3 terms, the cubic theorem already applies.

Thus the previous one-sided quartic theorem extends to mixed expressions of arbitrarily high block count. The second block may have arbitrary length, even for five or more blocks (provided its first block has length a); third blocks of four-block terms may also have arbitrary length. Both are allowed simultaneously in one statistic. This is stronger than either treating pure cubic and singleton-interior classes separately, or simply combining the earlier quartic theorem with the older singleton-interior theorem under the assumption that their subexpressions are individually integer-valued.

Neither theorem claims same-length output or unrestricted quartic/higher-degree positive integrality.

## 1. Padded singleton kernels

Fix external anchors E. Let h be the span function of a nonnegative expression. Split h=h_c+h_s, where h_c comes from all terms with at most three blocks and h_s from the remaining terms, all of which have singleton interior blocks. Choose L,R>=1 covering the first and last block lengths of every noncontiguous term, and M>=1 covering the middle block lengths of all three-block terms. Assume every one-block term has length less than N0=L+R+M-1.

Write a long word as P X S with |P|=L, |S|=R and |X| arbitrary, possibly zero. For h_s, every spanning occurrence selects a prefix of P, a suffix of S, and some ordered singleton entries between them. Partition according to which singleton entries are in P, X, S. For each q>=0 and joint order type of E,P,Z,S with |Z|=q, define W_q(E,P,Z,S) to be the sum of coefficients of h_s occurrences on the word P Z S which use both endpoints and all entries of Z. Only the positions in the fixed pads P,S and the selected q singleton entries matter; no adjacency constraint concerns an unselected entry of X, because the interior blocks are all singletons. Consequently, with X_I the ordered subword indexed by I,

    h_s(E;P X S) = sum_(q>=0) sum_(I subset [|X|], |I|=q) W_q(E,P,X_I,S).        (1)

All W_q are nonnegative, vanish beyond the largest number Q of interior singleton blocks of an h_s input term, and are finite coefficient tables on joint order types. This is the padded singleton-subset expansion used by Agent10 in the pure singleton-interior setting. In particular W_q is exactly the span coefficient table of shape (L,1,...,1,R) with q singleton interior blocks. The corresponding span is zero below L+R+q.

For the cubic part, on |X|>=M-1 the sliding-state lemma from the cited previous proof gives

    h_c(E;P X S)=A(first M-1 entries of X)+sum_(length-M windows Y in X) C(Y)+V(last M-1 entries of X),  (2)

where the weights also depend on E,P,S. This decomposition works for signed coefficients.

## 2. Separated mixed deletion lemma

Suppose q>=2 and let z_1,...,z_q be distinct specified letters. Arrange

    X = Y_0 z_1 Y_1 z_2 ... z_q Y_q

with every guard word Y_i of length at least M, all entries distinct from each other and E,P,S,z_1,...,z_q. These guards can be chosen freely as distinct reals. For T subset [q], let X_T retain precisely the marked letters z_i with i in T, leaving all guards intact. Define

    Delta_q g = sum_(T subset [q]) (-1)^(q-|T|) g(E;P X_T S).

Then Delta_q h_c=0. Indeed the boundary contributions in (2) are unchanged. Each length-M consecutive window is either wholly within a guard word, contains one retained marked letter, or straddles the seam between consecutive guard words where a mark was deleted. Because every guard has length >=M, no such window can interact with two distinct seams. The multiset of windows associated with seam i is determined by the two neighboring guards and by whether z_i is retained; no other deletion affects it. Thus the cubic span has the form constant plus a sum of functions of single Boolean variables 1_(i in T). Its alternating q-fold difference vanishes. This includes M=1, when a retained mark gives a one-letter window and a deleted mark contributes no seam window.

For a singleton kernel term of degree j in (1), fix the selected tuple of guard and marked letters in the full X. Let U be the set of its marked indices. That tuple contributes the same order-type weight for precisely T containing U. Its alternating coefficient is

    sum_(T superset U) (-1)^(q-|T|) = 1 if U=[q], and 0 otherwise.

If j<=q, it follows that its q-fold difference vanishes unless j=q and the tuple consists of all q marked letters, when the result is W_q(E,P,Z,S). The same cancellation works for arbitrary order relationships with E,P,S. No assumptions on the relative ranks of the guards are needed.

## 3. Hybrid compiler, including bounded signed corrections

A stronger form of Theorem C is useful. Suppose a signed correction delta is the span function of a finite signed expression with at most two blocks, whose endpoint lengths and contiguous lengths also fit L,R and N0. Assume

    g=h_c+h_s+delta is integer-valued on every word,
    delta(w)>-1 on every nonempty word.

The original two subexpressions remain nonnegative. Then g has a nonnegative integer span representation of maximum pattern length L+R+max(M,Q), and at most max(3,Q+2) blocks (the empty h_s case uses Q=0).

Indeed delta is a special case of the cubic sliding-state form, so the separated mixed-deletion lemma annihilates h_c+delta. For q=Q>=2, apply Delta_q to g. Integer g implies W_q(E,P,Z,S) is integer on every joint order type, because one may realize arbitrary chosen anchors and marks, and freely add guards. The coefficients W_q are nonnegative by their defining occurrence sum.

Subtract the complete span expression with shape (L,1^q,R) and table W_q. This is an integer-valued expression and removes exactly the q-th singleton kernel in (1) on every padded long word. Repeat downwards for q=Q-1,...,2, always applying the mixed difference to the current integer residual. Every W_q with q>=2 is now a nonnegative integer table. This descending process does not assert integrality of W_0 or W_1.

Let g_0 be the residual after all q>=2 removals. For every word of length <L+R none of the removed terms occurs with that span, so g_0=h_c+h_s+delta>-1. On a longer word, (1) shows

    g_0 = h_c + delta + W_0(E,P,empty,S) + sum_(z in X) W_1(E,P,z,S).

All terms other than delta are nonnegative. Thus g_0>-1 on every nonempty word; it is integer-valued, hence nonnegative.

For |X|>=M-1 the residual has the cubic sliding-state form (2). In detail W_0 is a two-block table on (L,R), while W_1 is a three-block table on (L,1,R); these fit the padding dimensions. Formula (2) therefore remains valid for their sum, the original cubic part, and delta. The original h_s terms need not themselves reduce algebraically to cubic patterns at short lengths. This causes no difficulty: the graph proof requires the sliding-state identity only from N0 onwards, and shorter integer nonnegative spans are represented by contiguous tables individually.

Apply the signed cubic shortest-path argument to g_0 using this sliding-state identity. State weights and edge increments are integers obtained from g_0 on state/edge words. Every path is realizable by choosing each next real entry in the open interval prescribed by its overlap order with the anchors. Thus nonnegative g_0 gives a nonnegative integer reweighting, with maximum length L+R+M, at most three blocks, and exact short spans. Finally add back the removed nonnegative integer tables W_q, q>=2. Their pattern lengths are L+R+q and block counts q+2. The asserted bound follows.

For Theorem C take delta=0, L=R=D-1, M=D-2, Q<=D-2. All conditions on the input shapes and contiguous terms are met. The theorem preserves the block-count bound and yields output length <=3D-4. Integer f follows from integer F. Summing compiled spans over intervals establishes equality on all permutations.

## 4. Prefix-cut extension to arbitrary block count

Take an original span w=P X with |P|=a, |X|>=1. Every spanning occurrence selects the first entry of P and the last of X. Partition by its complete selected tuple in P and whether a forced adjacency crosses the cut. In the noncrossing class the first X block can start anywhere in X and the last selected entry is the last of X; in the crossing class the first X selected entry is the first of X. As in the previous one-sided quartic proof, after fixing the finite selected prefix tuple, all residual coefficient tables depend only on joint order type with the anchor P. This yields nonnegative anchored expressions H,J with spans h,j and maximum selected residual length d<=D-1, satisfying

    R(X):=f(P X) = sum_(nonempty suffix Y of X) h(Y) + j(X).

Set R(empty)=0 and h(empty)=j(empty)=0. All R values are integers. No claim is made that R(empty)=f(P).

For every original term with r<=4, the noncrossing residual has at most three blocks because at least its first block was entirely consumed in P. For r>=5, if the noncrossing residual starts at original block i>=2, its interior blocks come from i+1,...,r-1, all singleton by the hypothesis. Thus H meets the hybrid condition of section 3.

For crossing terms we claim at most two residual blocks remain. If r<=2, this is immediate. If r>=3, the first block fits in P and cannot cross. If r=3, a crossing of either later block leaves at most two residual blocks. For r>=4, if b_1=a, all later blocks start after P, so no adjacency crosses. Otherwise b_2=1; this block cannot cross, nor can blocks 3,...,r-2, all singleton when r>=5. Crossing is therefore possible only in either of the last two original blocks, leaving at most two blocks in J.

Put theta(X)=frac j(X), j'(X)=floor j(X), and

    h'(X)=h(X)+delta(X),  delta(X)=theta(X)-theta(X without first).

The one-sided difference identity gives integer h'(X) and delta(X)>-1. Summing suffixes telescopes to R(X)=sum_Y h'(Y)+j'(X). The two-block J span depends only on the first and last B=d-1 entries when |X|>=2B>d (we may increase d to D-1>=3). Hence j' has a nonnegative integer span representation with shape (B,B) for long words, and contiguous coefficients for shorter words. For |X|>=2B+1, delta depends only on first B+1 and last B entries and is a signed table on shape (B+1,B); shorter values use contiguous patterns of length <=2B.

Apply section 3 to h' with L=d, R=d-1, M=d-2, Q<=d-2. The delta shapes fit, and contiguous terms of length <=2d-2 are strictly below N0=3d-4. The positive H part has the hybrid property and d-length bound. The resulting integer H' has length <=3d-3 and at most max(3, original max block count minus one) blocks.

Lift each H' pattern by prepending the complete contiguous anchor P as a separate block. Its spanning contributions are exactly the suffix sum. Lift each J' pattern by prepending P merged with the first block: the forced cross-cut adjacency gives exactly the whole-X span. All lifted coefficients are nonnegative integers. The maximum length is <=a+3d-3<=a+3D-6. Represent the original spans of length <=a individually by contiguous coefficients f(w), all nonnegative integers. Lifted patterns cannot span these short words. Thus every span is reproduced and Theorem D follows.

If a exceeds the maximum first-block length over r>=3 terms, reducing a to this maximum preserves the hypothesis: only a former strict inequality may become equality, never the reverse. Since r>=3, the maximum is <=D-2, giving <=4D-8. The mirror theorem follows by reversing the words and block shapes.

## 5. Exact diagnostics

The companion [mixed_singleton_window_agent39.py](../sims/mixed_singleton_window_agent39.py) uses the literal span evaluator and graph compiler from the earlier proof. It makes two exact rational fixtures by averaging gap-extension identities, so their integer-valuedness is analytic:
* 14 input terms mixing cubic interior windows with five-block singleton interiors; 5,760 high-kernel order types, 54 nonzero high terms, residual graph 120 states and 720 edges, 170 residual terms. Output length <=7 and at most five blocks. Sixty independently computed separated mixed-deletion equalities at degrees 3 and 2, and 1,293 literal span equalities (all words through length 6 plus 420 random words of lengths 7–13).
* 21 input terms including five-block shapes with arbitrary second-block length, four-block shapes with nonsingleton interior windows, and fractional crossing terms. Prefix cut with a=1 yields H with 17 terms and J with 4 terms. Exactly 5,040 high-kernel order types, 42 nonzero high terms; residual graph 720 states and 5,040 edges, 141 residual terms; 183 final lifted terms of length <=7 and at most five blocks. 1,293 literal span equalities, including 656 with nonzero fractional crossing weights.

All arithmetic uses exact integers and fractions. These diagnostics do not establish the analytic statements by bounded search.

## 6. Open frontier

The genuinely new mechanism is that singleton interactions of order >=2 can be isolated by spaced marked deletions while arbitrary signed one-window terms disappear. The graph reweighting then handles the low-order remainder, even after a one-sided signed correction. General multiple non-singleton interior windows remain untreated. In particular the mixed difference for two separated marks can retain contributions from two independently varying windows, rather than isolate a nonnegative kernel. Resolving their integrality/positivity simultaneously, or finding an unrestricted-length obstruction, remains the main target. No change to the original same-length cubic counterexample or verified count.
