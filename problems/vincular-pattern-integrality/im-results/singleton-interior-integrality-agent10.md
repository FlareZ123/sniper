# All-degree integrality with singleton interior blocks

Agent 10, 5 December 2026. Companion to [cubic-integrality-agent10.md](cubic-integrality-agent10.md), on Babson–Steingrímsson arXiv:2612.05763v1 Q7 (indexed at https://isitsolved.com/posed, task posed-5360; primary full text inaccessible). This is an affirmative additional-assumption theorem, not a resolution of unrestricted higher-growth same-length integrality. Independent review and scoped priority pending.

## Statement

Write an open vincular pattern as contiguous blocks separated by dashes (a dash permits zero intervening entries). Let F be a finite nonnegative real expression, maximum pattern length D. Assume that **each pattern with at least two blocks has all blocks other than its first and last of length one**. Contiguous patterns are allowed. There is no restriction on the number of singleton interior blocks other than D.

Let L,R be positive integers at least the maximum first-block and last-block lengths respectively among noncontiguous terms. Require L+R>D_c, where D_c is the largest length of any contiguous term with positive coefficient (zero if absent). Let Q be the maximum number of interior singleton blocks (zero if no noncontiguous terms). If F is integer-valued on all permutations of length at most L+R+Q, then F has a nonnegative integral open expression of length at most L+R+Q, again with singleton interior blocks. The same bound tests integer-valuedness. In particular for D>=3, L=R=D-1 and Q<=D-2 give bound 3D-4. For all-classical patterns with D>=2, L=R=1 and Q=D-2 yield the exact length-D result. Entirely contiguous statistics follow by span inversion without increasing length. D=1 is immediate.

## Proof

Write std(w) for the order type of a word of distinct values. By F(w) mean F(std(w)). Let f(w) be the total weight of occurrences whose first and last selected positions are precisely the first and last positions of w (natural interpretation at length one). Every occurrence has exactly one interval span, so F(w) is the sum of f over all nonempty intervals of w. Thus f(w)>=0 and, writing w^- and ^-w for deletion of the last and first entry, for length >=2,

    f(w) = F(w)-F(w^-)-F(^-w)+F(^-w^-).

The empty word has value zero. Thus the hypothesis gives integer span weights at lengths through L+R+Q.

Fix any long word w=P X S with |P|=L, |S|=R and X possibly empty. No contiguous term spans w because |w|>=L+R>D_c. For every other spanning occurrence, its first block is the prefix of P of the specified first-block length a and its last block the suffix of S of specified last-block length b. All intermediate selected entries are singleton blocks, so they are merely strictly increasing positions between these end blocks. They split uniquely into the entries selected within P after its first a positions, the entries within X, and the entries within S before its last b positions. There is no additional gap-length restriction.

For each 0<=q<=Q and each permutation tau on L+q+R entries, define W_q(tau) as follows. Split a representative word of order type tau into a first word P of length L, middle word Y of length q, and last word S of length R. Count, with original coefficients, all spanning occurrences using every entry of Y as an interior singleton block. Entries of P and S are chosen as described, including their prescribed endpoint blocks. This is a finite sum of nonnegative coefficients and depends only on tau. For q=0 all such spanning occurrences are allowed. There is no contiguous contribution. The partition of original occurrences gives exactly

    f(P X S) = sum_{q=0}^Q sum_{I subset [|X|], |I|=q}
                   W_q(std(P X_I S)).                                  (1)

At |X|=0, W_0=f(PS) is an integer. Induct on q. On a word of length L+q+R, there is exactly one q-element subset of X and all larger sizes are absent. Equation (1) expresses W_q(tau) as the integer f(tau) minus a sum of W_j at smaller j. Therefore every W_q(tau) is a nonnegative integer. No assertion about a subtraction preserving positivity is needed: positivity was part of the original direct definition.

Construct a new open expression. For each order type tau of length k<L+R, add the contiguous pattern tau with coefficient f(tau). For each q<=Q and tau of length L+q+R, add the vincular pattern with first block length L, last block length R, and q singleton middle blocks, with order type tau and coefficient W_q(tau). All coefficients are nonnegative integers. The first collection exactly reproduces short interval spans and contributes nothing on longer spans. On any longer span the second collection has exactly the occurrences on the right side of (1). Thus its span weight equals f everywhere, and consequently its open statistic equals F everywhere.

The length bound is immediate. If D>=3, L=R=D-1 implies L+R>=D+1>D_c and Q<=D-2. For all-classical patterns with D>=2, L=R=1, Q=D-2 and D_c<=1. This proves the claims.

## Consequences and limitation

This is a positive, triangular change of representation, rather than a real linear rank argument. It gives an explicit finite table of resulting coefficients from F on permutations up to L+R+Q without knowing original real coefficients; positivity follows from existence of the stated representation. For an expression of mean O(n^j), positivity implies Q<=j-2 (j>=2), since a pattern with q+2 blocks has positive leading mean of degree q+2. The bound is then L+R+j-2, even if D is larger than j. The new expression preserves the block-count bound and singleton-interior assumption.

The earlier cubic theorem treats a different case: one arbitrary contiguous middle block. The present theorem treats arbitrarily many singleton middle blocks including quartic and higher growth. When several freely placed interior blocks have length >=2, (1) with ordinary subsets no longer applies because deletion of unselected entries can create false adjacency. That case, and the same-D question when L+R+Q>D, remain open.

Exact companion checker ../sims/singleton_interior_agent10.py PASS 276 span evaluations and 1823 integer nonnegative coefficient instances, degree up to 5. Inputs include fractional expressions from end-padding identities. The analytic proof does not depend on these checks.
