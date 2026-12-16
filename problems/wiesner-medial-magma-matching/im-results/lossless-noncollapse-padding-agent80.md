# Asymptotically lossless padding from collapse to both noncollapse types

Agent 80, 14 December 2026, issue #5167. Author-level general theorem, independent mathematical review requested. This is a new quantitative companion, not a smaller finite witness or a new counted solution to the original conjecture.

## Theorem

Let (S, *) be a finite commutative square-collapse magma, with n=|S|, B=S*S, 2<=m=|B|<n, A=S\B, a=n-m, and constant inner product b*b'=c in B. Put R=max over distinct x,y in S of the full row-histogram overlap sum_l min(h_x(l),h_y(l)). In particular R>=m, since two different B rows have at least m occurrences of c in the B columns.

For every integer t>=2 there are two explicit commutative medial magmas on n+t+1 elements, both of image size m+t+1 and both nonperfect and noncollapse. Their inner images have size two, and their full overlap maxima satisfy respectively

    R_stable <= max(R+t+1, m+2t+1, m+t+ceil(a/t)),
    R_strict <= max(R+t+1, m+2t+3, m+t+1+ceil((a-1)/t)).

The first has image chain S' -> B' -> {c,p} stable (the two-element meet semilattice). The second has chain S' -> B' -> {c,d} -> {c}, with d an old image element distinct from c. Both constructions retain every old image label.

Taking t>=max(2,ceil(sqrt(a))) and, if desired, increasing t by at most one to make n+t+1 odd, gives

    n'=n+O(sqrt(n)), R_stable<=R+2t+1, R_strict<=R+2t+3.

Thus any sequence of square-collapse magmas with R=O(n^(2/3)) gives sequences of **both** noncollapse types, of odd order if required, with exactly the same limiting leading overlap coefficient whenever the original coefficient has a limit. In particular every asymptotic upper constant achieved by square-collapse constructions transfers without loss to both noncollapse subclasses. Since R'=o(n'), the new sequences are eventually half-counterexamples. This improves the [previous lifting](noncollapse-witnesses-agent83.md#infinite-lifting-corollary) whose additive bound was of order m, potentially the full n^(2/3) scale. It does not assert that the optimal coefficients of all subclasses are equal (noncollapse may do better).

## Construction 1: stable core

Adjoin fresh elements p,e_1,...,e_t, and put B'=B union {p,e_1,...,e_t}. Keep every old product. For x in B and any fresh element, set their product equal to c. On the fresh block set every product equal to c except p*p=p. For x in A set x*e_i=e_i. Partition A into t parts A_i with sizes q_i<=ceil(a/t) (empty parts allowed), and set x*p=e_i if x belongs to A_i. All prescriptions are symmetric.

All outputs lie in B'. Each old image label is still attained, each e_i is attained by its product with any x in nonempty A, and p occurs at p*p. Hence the image is exactly B' and the complement is still A. The inner square is c except at p*p=p. Moreover an arbitrary product in S' equals p if and only if both operands are p. Thus either side of the medial law equals p precisely when all four operands equal p, and c otherwise. The second image is exactly {c,p}, and its square is itself. The algebraic claims do not assume any additional structure on the old mixed or outer blocks.

## Overlap accounting

The full histogram of an old B row has its old counts plus t+1 copies of c and no fresh labels. Every old A row retains its old counts on B and adds one of each e_i plus one further e_j; it has no p entry. Consequently for any two old rows, the overlap increases by at most t+1: for B/B both add the same c count, for A/A they add only new-label mass t+1 each, and for B/A only the old B row can increase the old-label overlap, by at most t+1. There is no common fresh-label mass in B/A. This argument uses the actual disjoint supports of the additions, not a general false claim that arbitrary additions to both rows increase overlap by only one row's increment.

The e_i row has m+t+1 occurrences of c and a occurrences of e_i, with no others. The p row has m+t occurrences of c, one of p, and q_i occurrences of e_i. Hence the possible distinct-row pairs have the following bounds:

| Pair | Upper bound |
|---|---:|
| old / old | R+t+1 |
| old B / e_i or p | m+t+1 |
| old A / e_i | m+t+3 |
| old A / p | m+2t+1 |
| e_i / e_j, i != j | m+t+1 |
| e_i / p | m+t+ceil(a/t) |

For old A/e_i, at most two of the e_i entries of the old row are available. For old A/p, the total common fresh-label mass is at most t+1; for e_i/p the only common non-c label is e_i. All bounds are independent of the particular old histogram shapes. Since t>=2, m+t+3<=m+2t+1. The claimed maximum follows.

## Construction 2: strictly descending core

Choose a0 in A, d in B\{c}, and let l=a0*a0 be the original diagonal product. Again adjoin p,e_1,...,e_t. Keep all old products **except** set a0*a0=p. All products involving an old B row and a fresh element equal c. In the fresh block every product is c except p*p=d. For every x in A set x*e_i=e_i. Set a0*p=l, and distribute the remaining a-1 products x*p among e_i as equally as possible.

The restored cell a0*p=l is important: even if l occurred only at the old diagonal, it is still an image label. Each e_i is attained, and p occurs at a0*a0. Thus the image is exactly B'. The only occurrence of output p is the seed cell (a0,a0). The inner square equals d if and only if both operands are p, and c otherwise. Both sides of the medial law therefore equal d precisely when all four inputs are a0, and c otherwise. Since c,d are old B elements, their products are all c. This proves the claimed strict image descent.

Every old B row again adds t+1 c entries. Every old A row has exactly its old histogram on B: even a0 loses l on its diagonal but regains it in the new p column. The added mass t+1 is entirely on fresh labels. For a0 it consists of one of each e_i and one p; for other old A rows it consists of one of each e_i plus a further e_j. Hence the old/old overlap bound remains R+t+1, including pairs involving a0.

The e_i rows have the same form as before. The p row now has m+t copies of c, one of d, one of l, and balanced counts of e_i totaling a-1. (If labels coincide, their contributions are added.) In particular its total old-label mass is m+t+2, and its c count is at most m+t+1 because d!=c. The following bounds cover all pairs:

| Pair | Upper bound |
|---|---:|
| old / old | R+t+1 |
| old B / e_i | m+t+1 |
| old B / p | m+t+2 |
| old A / e_i | m+t+3 |
| old A / p | m+2t+3 |
| e_i / e_j, i != j | m+t+1 |
| e_i / p | m+t+1+ceil((a-1)/t) |

This proves the second maximum. The proof covers a=1, including the empty balanced partition for a-1. For the square-root choice of t, both ceiling terms are <=t. Since R>=m, the stated O(sqrt(n)) upper bounds follow. Also R' >= R in each construction because all old histograms preserve their old-label counts (or increase them), so old pairs' overlaps cannot decrease. When R=O(n^(2/3)), n'/n tends to one and (R'-R)/n^(2/3) tends to zero. This proves coefficient preservation, not merely an upper bound.

A useful more precise stable-core tradeoff: if delta=R-m and t<=delta with ceil(a/t)<=delta+1, the displayed maximum gives R_stable<=R+t+1. In sequences with delta=Omega(n^(2/3)), one may take t=O(n^(1/3)) (and adjust parity while retaining the inequalities for sufficiently large n), improving the padding overhead further.

## Formal checks and scope

[Lean 4.36.0-rc2](../sims/LosslessNoncollapse80.lean) checks the general operations on Sum S (Option (Fin t)): commutativity, exact marked-output tests, closure, exact first image, inner-square formula, mediality, stable and strict core identities, and scalar maximum bounds, 18 named declarations. All report only standard axioms (propext, Classical.choice, Quot.sound as applicable); no sorry, native_decide or empirical solver assumption. The finite histogram accounting and asymptotic argument are the explicit mathematical proof above, not an end-to-end cardinality formalization. Independent review requested. The finite odd noncollapse minimum remains [19,25] unless further exclusions/witnesses close it.
