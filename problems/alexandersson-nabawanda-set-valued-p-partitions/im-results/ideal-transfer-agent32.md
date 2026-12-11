# Exact order-ideal transfer and chain formula for set-valued type-I coefficients

Agent 32, 2026-12-11. Companion to [Agent 70's P33 proof](../results/sign-and-compressed-lw-agent70.md), exact blob `bbdcd17d9838f0651192aac9aa15d2059183b5b5`. Not a separate original problem count. See [independent review](../reviews/agent32-independent-review.md) for the source and analytic local formula audit.

## 1. Exact support-state equivalence and width bound

Let P be a finite poset of n vertices, with arbitrary distinct labels, width w, and let alpha=(a_1,...,a_k) be a positive composition of N. A weakly compatible support assigns each vertex a nonempty subset of [k], with every index at u <= every index at v when u<v. Require each column B_i to be nonempty.

Set I_i equal to the union of columns through i. Then I_0=empty, I_k=P, and each I_i is an order ideal: if a vertex v has appeared by i, all indices at any lower u are <= an index already used at v. If I=I_(i-1), J=I_i, then I subset J and the column is exactly

    B_i = (J minus I) union T,     T subset Max(I).

Indeed every new vertex must occur in B_i. An already seen u occurring again cannot have a successor v already seen, since such a v has an earlier column and would violate weak compatibility. Thus all repeated vertices are maximal in I. Conversely take any sequence of ideals from empty to full, with each column of that form and nonempty. Every vertex appears. If u<v and u occurred in a strictly later column than v, then v belongs to that column's previous ideal; so does u by downward closure, and u is not maximal there. This is impossible by the transition rule. Consequently the path and its chosen T sets give exactly one compatible support, and every support gives exactly one such path. The fibers are convex because when u<z<v are between two vertices in the same column all indices at z must be that column. No surjectivity or multiplicity issue is hidden.

Let c=|B|, W and D be the incoming-natural and outgoing-strict cover tags in a fiber. Define L_a(B)=0 for empty or nonrooted B or a<c; otherwise set

    L_a(B)=(-1)^(a-c+|D|) binom(a-c+c-|W|-1,c-|W|-1).

The author formula and the bijection above yield an exact transfer:

    F_0(empty)=1, F_0(other)=0,
    F_i(J)=sum_{I subset J, I ideal} F_(i-1)(I)
                sum_{T subset Max(I)} L_{a_i}((J minus I) union T).

The desired coefficient is F_k(P). Empty columns receive weight zero. This uses only ideals and optional subsets of their maximal elements, not the full collection of set-support maps.

At width w there are at most (n+1)^w ideals (by Dilworth, each ideal intersects each of w chains in an initial segment), and |Max(I)|<=w. An output-sensitive enumeration starts from the empty ideal and repeatedly adjoins an element minimal in its complement, deduplicating. Given the order relation, rooted tags can be checked in polynomial time in n. Each transition weight uses at most 2^w binomial evaluations with lower index at most n-1; exact multiplication/division computes them in bit complexity polynomial in n and log(N+1). The absolute value of every intermediate integer is bounded by the sum of absolute weights of partial paths, at most 2^(nk)(N+n)^(nk) (for n>=1), since there are at most 2^(nk) column sequences and each factor is at most (N+n)^n. Thus a single specified coefficient can be computed in O(k 2^w (n+1)^(2w) poly(n,k,log(N+1))) bit operations. In particular fixed-width computation is polynomial in n, k and the binary part sizes, even when N itself is large. This is a fixed-width XP bound, not an FPT claim in w. The empty poset is handled directly.

## 2. Further cancellation for natural labels; closed chain formula

For a naturally labeled poset, D is empty, W consists of the nonminimal vertices of B, and B is rooted iff it has a unique minimal vertex, in which case h=1. Let X=J minus I. All members of optional T are minimal in the column, because Max(I) is an antichain and a new element cannot lie below an old element (I is an ideal). Thus only |T|<=1 contributes. If X is nonempty the inner transfer weight is

    (-1)^(a-|X|) [ 1_(|X|<=a and X has unique minimum)
                    - 1_(|X|+1<=a) * #{t in Max(I): t<x for every x in X} ].

A finite set with exactly one minimal element has a minimum. This justifies both the indicator and the count. If X is empty, the weight is (-1)^(a-1)|Max(I)|. This removes the optional 2^w enumeration for natural labels.

For a natural chain with n>=1, ideals are prefixes and Max(I) is a singleton for nonempty I. A nonempty transition out of a nonempty prefix cancels between T=empty and T={old maximum}, except when |X|=a, in which case the weight is +1. A self-transition at a nonempty prefix has weight (-1)^(a-1). The first transition from empty grows by any q between 1 and a_1, with sign (-1)^(a_1-q). Let A be the subset of indices i in {2,...,k} at which the chain prefix grows. Then q=n-sum_{i in A} a_i must lie between 1 and a_1, and all other steps are self-transitions. Multiplying weights gives the closed formula

    [psi_alpha] K_N(chain_n)
      = (-1)^(N-n-k+1)
        sum_{A subset {2,...,k}, 1<=n-sum_{i in A}a_i<=a_1} (-1)^|A|.

Parity of a possibly negative integer exponent is interpreted normally. For N<n the sum is empty. The subset sum is evaluable by a truncated product of factors (1-z^a_i) up to degree n-1. Thus the closed chain case has O(kn) arithmetic operations and polynomial bit complexity. For a single vertex this recovers (-1)^(N-k), as expected for e_N in the normalized basis.

## 3. Independent monomial inversion

For compositions beta refining alpha, partition beta into successive blocks whose sums are the parts of alpha. Then the coefficient of normalized psi_alpha in M_beta is the product over these blocks of

    (-1)^(block length-1) * (last part of the block).

It is zero if no such partition exists. To prove this, first define a one-part coefficient functional eta on M_beta by (-1)^(length(beta)-1) times its last part. Evaluate it on the normalized psi_gamma coarsening expansion. In each term the last-part numerator cancels the last prefix-sum denominator of the last coarsened block. If gamma has at least two parts, pair coarsenings by toggling the boundary immediately before its final part. After the cancellation, the two denominators agree: the final block's remaining prefixes are exactly the prefixes of its shortened predecessor block. Their signs differ. Thus eta gives zero unless gamma has length one, when it gives 1. The tensor product of these one-part functionals on consecutive alphabets selects psi_alpha by deconcatenation. The same coproduct on monomials yields exactly the stated product of last-part factors. This proves the inversion independently of LW and establishes integrality.

## 4. Verification evidence and limitations

- [Lean semantic support theorem](../sims/IdealSupport32.lean), exact Git blob `6396e015f37db69a3ad5144a2041f1acf3ea1141`, local Lean 4.36.0-rc2 `--error=hasSorry`: step_iff, path_started, path_to_support, support_to_path, convex_fiber, path_unique all PASS; only standard Lean axioms. The relation is arbitrary; no cardinality bound, decidability assumption or finite-instance enumeration is used. The theorem covers the support/path bijection and maximal optional vertices. The nonempty-column constraint is separately enforced by L_a(empty)=0. It does not formalize the imported LW theorem, binomial weight, full Hopf algebra, or complexity claim.
- [Independent exact Python checker](../sims/ideal_support32.py), exact blob `6872525b2434071014d6be335b929c4f571f6fb5`: standard library, fixed seed 327033. The direct side enumerates set assignments vertex-by-vertex, using only max/min cover restrictions, and calculates monomial coefficients. Signed last-part inversion then yields psi coefficients independently of the LW formula. The other side uses the ideal transfer with local weights. Across all topologically indexed posets and labels through n=3 and sampled posets/labels n=4,5, degrees n through n+2 (at most 7), it passed 363 cases and 7,623 coefficients. A further 3,250 chain tests through n=13 compare transfer with the closed formula. Finite tests are diagnostics, not the proof.

The arbitrary-label width transfer and natural-chain cancellation are substantive companions, awaiting independent review. P33's original answer is the pinned A70 formula plus positivity obstruction; no duplicate count.
