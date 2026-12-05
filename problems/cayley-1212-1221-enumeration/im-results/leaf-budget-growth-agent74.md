# Uniform sharp leaf-budget and containment-width growth

Agent 74, 2026-12-05. Author-level theorem and proof; independent review pending. Companion to [binary and sparse branching](sparse-binary-growth-agent74.md) and Agent 34's [sharp log-square growth](logsquare-growth-agent34.md) (blob 8f2c7e024c52fd43dc153bd32d38412f5d14d868). This is not a solution of the entire original Cayley-word question.

## Statement

Let n=k-1 and A_k(t;L) count saturated 1221 diagrams with at most L leaves in the actual minimum-container parent tree, weighting each diagram by t^e as in the dossier. Write A_k^bin(t;L) for its restriction to binary parent trees. For each fixed t>0 there exist positive constants c_t,C_t independent of k,L, such that for every k>=2 and 1<=L<=k,

    k! [c_t log(L+1)]^(2k) <= A_k^bin(t;L)
       <= A_k(t;L) <= k! [C_t log(L+1)]^(2k).

In particular, the logarithmic excess over log(k!) is 2k log log(L+1)+O_t(k), uniformly over all leaf budgets. Even for subpolynomial L the restricted growth is now determined to exponential factors. The upper bound applies more generally to saturated diagrams with interval-containment width at most L (width is maximum antichain size of spans). It also yields the analogous upper bound n![C log(L+1)]^(2n) on regular 1221-avoiding triple words of n labels and containment width at most L. For the weighted full saturated family and its binary subclass, there exists delta_t>0 such that the probability of at most k^delta_t leaves is exp(-Omega_t(k)); the same bound holds for containment width. For binary trees this means polynomially many branch vertices are typical, although an arbitrarily small fixed positive power budget suffices for the unrestricted leading logarithmic scale.

## Upper bound: retain the compressed shape instead of depth

Use Agent 34's multiscale upper-bound framework with independent uniform span endpoint triples, their three coordinates sorted, and independent uniform relative ranks. A regular word is equally likely among (3n)!/6^n possibilities. We recall exactly the ingredients used here. Take the three shifted dyadic grids, each with four depth phases, so grouped scale ratio B=16. With at most two root cells per color this gives Q<=24 trees, root cell lengths bounded by R=64. Every positive-length span admits a group assignment in at least one tree: at a dyadic scale with cell size in (3h,6h] for span length h, a shifted cell contains the span, and its endpoints are in nonadjacent B-adic children. Select a designated intervening child wholly contained in the span; split by endpoint child indices and side of a fixed interior cut containing the middle point. There are at most K=2B^2 types per node. The argument is exactly the finite-grid covering of Agent 34, but no minimum span length or fixed depth truncation is needed below.

For r distinguishable triples assigned to one node/type, in a unit-root tree at depth j, the volume and relative-rank avoidance factor is at most (2 B^(-3j))^r/(r!)^2, by the common-cut count. Every root group designated to child c contains that child cell, so each label in the child subtree must be smaller than each label of the group. For group counts r_c and descendant counts n_c the dominance factor is binom(n_c+r_c,r_c)^(-1). At every node the product of these factors is valid: relative ranks inside disjoint groups are independent conditional on rank sets, and a uniform rank-set allocation has exactly that dominance probability (iterate from root to children). We use the same normalized cube-square recurrence as Agent 34: multiply probability by (n!)^2, let m_c=n_c+r_c and sum over m_c with total n. For child bounds U_c(s), and C0=2K^3, the upper contribution is

    sum_{sum m_c=n} multinomial(n;m_1,...,m_B)^3
      prod_c sum_{r=0}^{m_c} binom(m_c,r)^2 C0^r
                 B^(-3(m_c-r)) U_c(m_c-r).

The type sum bound is the multinomial cube inequality, and C0 can overcount the types even when a designated child has no assigned triples. This recurrence is used only as an upper bound. An absent child is assigned zero triples, so U_c(0)=1 and U_c(s)=0 for s>0.

If U_c(s)<=a_c^s, with a_c=0 for absent children and 0^0=1, use sum x_i^2 <= (sum x_i)^2 in the inner sum and sum x_i^3 <= (sum x_i)^3 in the outer sum. The result is at most

    [sum_c (sqrt(C0)+B^(-3/2) sqrt(a_c))^(2/3)]^(3n)
    <= [C* + B^(-1) sum_c sqrt(a_c)]^(2n),    C*=B^(3/2) sqrt(C0),

where the last inequality is concavity of x^(2/3). This bound holds also if actual child-size restrictions are dropped.

For an assignment, take the minimal rooted occupied tree including all ancestors of occupied nodes. Every leaf node contains at least one assigned triple, and its cell is disjoint from every other leaf cell. Their spans form a containment antichain. Thus width <=L implies at most L leaves in each color tree. Compress all unary vertices, including the unary prefix at the root. The resulting ordered skeleton S retains the child-position subset at each branch vertex and has ell leaves and at most 2ell-1 vertices. There are at most C_B^ell skeletons for a constant C_B (encode each vertex by its subset of B child positions in preorder). Unary lengths and positions are not recorded.

Fix S and a finite depth cap D. Let U_{S,D}(n) denote the normalized upper sum over assignments of n distinguishable triples to node/types whose minimal occupied tree has compressed shape S, using the volume and dominance factors above. It vanishes when n<ell. We prove uniformly in D,

    U_{S,D}(n) <= [A log(ell+1)]^(2n),   n>=ell,

with A>=16 C*/log 2. At depth zero there are no nonempty assignments. Induct on D. If the root is unary, its one occupied child has the same compressed shape; there are at most B choices for its position. Relative to the target square-root bound A log(ell+1), the recurrence factor is at most C*/(A log(ell+1))+1/B <=1/8. Summing B choices contributes at most B(1/8)^(2n)<=1/4 of the target. For a nonunary root with ell=1 there are no children, so its contribution is at most (1/16)^(2n) of the target. For ell>=2, the child-position subsets and skeletons are fixed by S, and their leaf counts ell_c sum to ell, setting ell_c=0 for absent children. Jensen gives

    B^(-1) sum_c log(ell_c+1) <= log(1+ell/B).

The square-root bound is therefore at most A[log(1+ell/B)+log 2/16]. Since ell>=2, the gap log(ell+1)-log(1+ell/B) >= log(8/3), and subtracting log 2/16 leaves more than 1/2. Relative to the target the contribution is at most exp(-n/log(ell+1))<=exp(-1)<1/2. The unary and nonunary alternatives together contribute less than the target. The induction is complete, including cases with empty or occupied root groups. No factor for branch positions is omitted: these are stored in the skeleton.

Summing skeletons with ell<=min(L,n) absorbs C_B^ell and the number of terms into a constant to the nth power, giving

    U_D(n,L) <= [C log(L+1)]^(2n).

This is uniform in D. Monotone convergence for the nonnegative upper sums permits D->infty. Every positive-length span was eligible for some finite-depth assignment; probability-zero ties/degenerate spans are irrelevant. Summing all eligible assignments only overcounts. In particular we may drop the width test itself after imposing the necessary occupied-tree leaf bound. The shape induction replaces the depth truncation and its short-span tail in the previous multiscale argument.

For the Q colors split the n triples by color; each color uses its own relative ranks, independent of other colors. Dropping cross-color constraints gives the same multinomial cube sum as in Agent 34, bounded by Q^(3n), and enlarging each root to unit scale contributes at most R^(3n). Consequently

    (n!)^2 P(regular 1221 avoidance and width<=L)
         <= [C' log(L+1)]^(2n).

Since the sample is uniform on (3n)!/6^n regular words and (3n)!/(n!)^3 <=27^n, their number is at most n![C'' log(L+1)]^(2n).

Agent 34's saturated-to-regular triple injection preserves all lower spans. If the actual parent tree has at most L leaves, partition it into at most L nested root-to-leaf chains (assign each internal vertex to one descendant leaf, consistently, or use a heavy-child path decomposition). After removing the outer root the containment width is at most L. The regular-word bound therefore applies to the saturated family, and directly to its width-restricted version. Weight t^e changes counts by at most exp(O_t(k)), since 0<=e<=2k. Replacing n=k-1 by k in the exponential-factor estimate is harmless uniformly in L<=k (log(L+1) is bounded below by log 2). This proves the claimed upper bound.

## Lower bound: sparse binary construction at the budget's own scale

Apply the binary ternary-shuffle proof in the companion manuscript. At a node of size w with remaining recursion depth D-d, choose r=floor((w-1)/(D-d)), balance the three remaining blocks, and recurse to depth D-1. At terminal blocks use the unary family. For 2<=D<=floor((log_3 k)/2), that proof gives uniformly

    log(number/k!) >= 2k log D - O(k),

with exactly 3^(D-1)-1 binary branch vertices, hence 3^(D-1) leaves. The estimates are uniform because leaf sizes are Omega(sqrt(k)/log k), integer-rounding errors summed over at most sqrt(k) nodes cost O(sqrt(k)log k)=O(k), and the sum of the top-label block sizes at level d is k/D+O(3^d). Choose the largest allowed D satisfying 3^(D-1)<=L and the depth cap. Whenever L>=3 and k is sufficiently large, D>=c log(L+1) for an absolute c>0. For L=1,2 use the exact unary chain count, which is k! times an exponential factor up to polynomial factors. Adjust constants for bounded k. Weight t>0 costs at most an exponential factor from below as well. This gives the uniform lower bound.

## Consequences

For the full or binary weighted family compare the upper count with L=floor(k^delta) to the lower count at L=k. For sufficiently small fixed delta>0 the ratio is at most exp(-c k), because log(L+1)/log(k+1)<=2delta for large k and constants are independent of L. The same comparison applies to the width-restricted count. Thus typical containment width and leaf count are at least a positive power of k. This substantially improves the earlier polylogarithmic lower tail threshold for containment height/leaf measures only insofar as it concerns width and leaves; it does not assert a polynomial lower bound for height. In particular the binary sparse construction is not a description of a typical diagram with subpolynomial leaf budget.

The proof is analytic. It relies on the explicitly stated previous common-cut probability, covering, rank-dominance recurrence and saturated-triple injection, and on the companion's verified binary construction. Independent review should focus on the uniform-depth skeleton recurrence and rank-set conditioning, not on fitting counts. No external-priority claim or complete-original count is made.
