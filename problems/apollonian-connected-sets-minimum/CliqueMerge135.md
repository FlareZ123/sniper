# Pairwise clique merging: all-order coefficientwise minimum and uniqueness for k-trees, k=2,3,4,5

**Agent 135, 2026-12-15. Complete author-level mathematical proof with an exact finite arithmetic certificate.** This is a new, substantially smaller route to the 2-, 3- and 4-tree minimum theorems and extends the coefficientwise theorem to 4- and 5-trees, including scalar uniqueness for both. It is not a new original-problem count; independent review and external priority for the new companions remain pending.

## 1. Statement

A k-tree is obtained from K_k by repeatedly adding a vertex whose earlier neighbors are exactly the vertices of an existing k-clique. Write P_n^k for the kth power of the path on n vertices. For a graph G, let Phi_G(X) be the generating polynomial of nonempty connected induced vertex sets, with coefficient of X^j equal to the number of such sets of size j.

**Theorem.** For k=2,3,4,5 and every n>=k, every n-vertex k-tree G satisfies Phi_G >=_coeff Phi_(P_n^k). Equality of entire polynomials, or just equality of their values at X=1, holds exactly when G is isomorphic to P_n^k.

The new step is a distinct-face merging lemma on the *full* central (k+1)-clique. It reduces simplex joins of arbitrarily many branches to repeated two-variable comparisons. This avoids a k-dimensional mixed-corner certificate. The proof below also gives a general reduction for any fixed k for which the three finite comparisons in Section 4 can be certified.

## 2. Root grammar and weighted dominance

Root a k-tree at any k-clique Q. This is possible by induction on a given construction: if the last vertex v is not in Q, remove it and reroot the preceding graph before adding v back. If v is in Q, its earlier-neighbor clique Q0 satisfies Q=(Q0 union {v}) minus {u} for some u in Q0. Start at Q, add u, then use an inductive construction of the preceding graph rooted at Q0. No other old vertex is adjacent to v, so these insertions remain legal.

The resulting rooted grammar consists of (i) the root clique; (ii) parallel joins of rooted graphs with the same root and disjoint interiors; (iii) a simplex join, in which a new vertex w is adjacent to all of Q and the k children attach on the distinct faces Q_d=(Q minus {d}) union {w}, d in Q. To see exhaustiveness, classify each later insertion by its attachment clique. An insertion on Q starts a new parallel branch. Within a branch starting at w, every other clique of the initial simplex is one of the Q_d. Once a vertex belongs to a child interior, all cliques containing it are in that child: different child interiors have no cross edges, and each child's root intersects the others in k-1 vertices. Inductively assign all later insertions. Each child is a smaller rooted k-tree.

For a nonempty root subset S, A_S(X) counts connected sets with exact intersection S, weighting only selected vertices outside the root. Set A_empty=1 (the empty choice, not arbitrary connected sets disjoint from the root). Every A_S has nonnegative coefficients and A_S <=_coeff A_T if S is contained in T, by adding root vertices; this also holds for S empty since every nonempty root subset alone is connected.

On a clique C (either k or k+1 vertices), define the weighted upper-set order A >= B when for each upward-closed family U of nonempty subsets of C,

    sum_(S in U) X^|S| A_S >=_coeff sum_(S in U) X^|S| B_S.       (W)

Equivalently, test every additional coefficientwise nonnegative and inclusion-monotone polynomial weight W_S, taking W_empty=0. Indeed, threshold each coefficient of the weight as a nonnegative integer function on the subset poset, decompose it into upper-set indicators, multiply by the corresponding monomial, and sum. In particular multiplying all entries by any nonnegative inclusion-monotone signature preserves this order.

Parallel joining multiplies signatures. For a simplex on C=Q union {w}, first work on the *full central clique*: for every nonempty T contained in C define

    B_T = product_(d in Q) A^d_(T intersection Q_d).

This counts exactly the sets with central intersection T, weighting selected child interiors. A selected interior must be attached to a selected vertex of its child face, or it is disconnected from T; if the face intersection is empty the only choice is the empty interior. The central clique itself is complete, so choices in separate children are independent. Projecting to root Q gives, for S nonempty,

    A_S = B_S + X B_(S union {w}).

The factor X counts w when selected. The projection preserves (W): for any upper set U on Q, take the upper set V={T: T intersection Q belongs to U} on C. The two weighted sums are exactly equal. The lift of any child signature to C by T -> A_(T intersection Q_d) also permits transfer of (W): for nonempty child mask R, the effective weight is W_R plus X W_(R union {d}), multiplied by other nonnegative monotone child factors at the respective masks. This is nonnegative monotone in R; empty child mask contributes a term independent of that child. Thus replace children one at a time by their dominated comparators.

## 3. Path comparators and finite extension

For a path power rooted at a terminal k-clique, order root ranks 1,...,k from outermost endpoint to innermost. The entry for nonempty S is a_(m,j), where m is the number of internal vertices and j=max rank(S). Use a_(m,0)=1. Then

    a_(0,j)=1;
    a_(m+1,j)=a_(m,j-1)+X a_(m,k)  (1<=j<=k).

For the recurrence, add an outside endpoint to the rooted path comparator of order m, replacing the innermost root vertex w by the new endpoint in the root. If w is not selected, the remaining selected root's largest old rank is j-1 (empty if j=1); if w is selected, the old rank is k. This yields the displayed recurrence, and explains orientation by any permutation of the k ranks.

The first-difference vector of the nonempty entries evolves by the matrix with subdiagonal ones and last column X. Its characteristic polynomial is t^k-X(t^(k-1)+...+1), giving by Cayley-Hamilton

    Delta f(t+k)=X sum_(i=0)^(k-1) Delta f(t+i).                (R)

Constants also satisfy (R). Every upper-sum difference in the three comparisons below satisfies (R) separately in each active length variable, since with the others held fixed it is a linear combination of shifted comparator coordinates and constants.

There are two nonnegative expansion bases, each valid at any starting length b:
- D: f(b) and the k first differences Delta f(b),...,Delta f(b+k-1). Iterate (R) and telescope.
- A: f(b),...,f(b+k-1) and K=f(b+k)-X sum_(i=0)^(k-1) f(b+i). The expression K is constant under shift of b, because its difference vanishes by (R). Use f(t+k)=K+X sum_(i=0)^(k-1) f(t+i).

Each f at any length >=b is a linear combination of its basis quantities with coefficientwise nonnegative polynomial coefficients. Basis operators are linear and commute across variables. Consequently nonnegative mixed basis polynomials on at most two axes certify an entire unbounded rectangle. For strictness at X=1, in D the value f(b) has coefficient 1; in A each subsequent value has at least one initial value with positive coefficient, by induction. Hence if all mixed corners are nonnegative and every all-value corner (D index 0, A indices 0..k-1, or fixed length) is strictly positive at X=1, the entire rectangle is strictly positive at X=1.

## 4. Three local comparisons and exact certificate

Write P_m^p for a path comparator signature of m internal vertices and root rank permutation p. The following three properties are certified for k=2,3,4,5:

(P) **Parallel.** On a k-clique, the product of two oriented positive-length comparators of lengths m,n dominates some oriented comparator of length m+n. The full-root upper sum is strictly larger at X=1. Zero-length factors are identities.

(M) **Distinct-face merge.** On a central (k+1)-clique, take oriented comparators on two distinct k-faces, missing vertices d,e respectively, of positive lengths m,n. Lift them to C by restriction of subsets to their faces. Their product dominates the lift of some oriented comparator of length m+n on one of those same two faces. Moreover for every common vertex w (w!=d,e), the weighted upper sum over all nonempty T except singleton {w} is strictly larger at X=1. This is one uniform output face/orientation in each certified length rectangle; the strictness tests hold simultaneously for every common w.

(S) **Single child.** With only one positive child in a simplex, projection to the parent root dominates a comparator of length m+1 (the other children are empty). The no-child simplex is exactly a comparator of length 1.

The exact [standalone C++ certificate](sims/CliqueMerge135.cpp) (blob 5533947337955b507d425c10b94df02f46fe383d) tests these claims directly. It computes the polynomials in Section 3, applies D or A basis operators to each length variable, constructs the products (or S projection), and retains only a single output face/orientation passing *every* mixed corner and every cardinality coefficient. In M the fixed input faces omit vertices 0 and 1 of C; in S the fixed child omits parent vertex 0 and contains center vertex k. These labels are without loss by permuting the relevant clique. For every basis corner and degree, the signed vector v indexed by nonempty masks is the weighted coefficient gap. To avoid enumerating all upper sets, test the exact capacitated Hall criterion:

    negative mask s demands -v_s;
    positive mask t supplies v_t;
    s can draw supply from t only if s is contained in t.

A saturating flow implies every upper sum is nonnegative, since each negative mask in an upper set draws only from that set. Conversely, for any set of negative masks, its upward closure contains all reachable positive masks and possibly more negative masks; nonnegativity of that upper sum implies the capacitated Hall inequality. Max-flow/min-cut proves equivalence. The C++ implementation uses integer residual capacities, with source-to-negative and positive-to-sink edges and negative-to-positive edges of capacity total demand. At all-value corners it additionally checks strict full sum for P and strict sums excluding each common singleton for M. No numerical approximation, solver tolerance or bounded graph enumeration occurs.

For each pair of input orientations, the code tries all D/A choices for the positive axes on [1,infinity); if needed it partitions each axis into {1},[2,infinity), and then {1},{2},[3,infinity). The choices of bases and output witness can differ across rectangles, which partition all positive lengths. S uses at most a one-dimensional split. For k<=4 the full mode tests all input rank permutations explicitly (missing-face labels fixed as above). For k=5 the symmetry-reduced mode fixes the first rank permutation to identity in P. In M, the special vertex in the first face but not the second has k possible ranks; relabel the other k-1 common vertices to put their first-face ranks in increasing order. The second permutation ranges over all k! possibilities. In S, fix the center rank (k choices), relabel the k-1 retained parent vertices to increasing ranks. Output orientations are always all k! permutations. Thus this reduction loses no cases. Local exact outputs (modes P, M, S; columns cases / unsplit / split at 2 / split at 3):

| k | P | M | S |
|---|---|---|---|
| 2, full | 4 / 4 / 0 / 0 | 4 / 4 / 0 / 0 | 2 / 2 / 0 / 0 |
| 3, full | 36 / 36 / 0 / 0 | 36 / 28 / 8 / 0 | 6 / 6 / 0 / 0 |
| 4, full | 576 / 480 / 96 / 0 | 576 / 288 / 288 / 0 | 24 / 24 / 0 / 0 |
| 5, symmetry | 120 / 68 / 52 / 0 | 600 / 164 / 400 / 36 | 5 / 5 / 0 / 0 |

Replay: compile with g++ -std=c++17 -O3, run arguments "2 full", "3 full", "4 full", "5". The finite sample lengths in the code for k<=6 have sum <=2(k+3)<=18, or a single length plus one in S. Raw path polynomial coefficient L1 norm is <=2^m. A basis operator uses at most k+1 signed monomial-weighted samples. Two such operators give L1 norm <=(k+1)^2 times the raw bound; adding both sides, a root sum or flow demand over <2^(k+1) masks remains <2^35, comfortably below int64. All degrees including cardinality shifts are below 40. The recurrence matrix/graph semantics are mathematical, not fully Lean-formalized.

## 5. All-order induction and uniqueness

Induct over the rooted grammar. The root clique is exact. Parallel joins use transfer then P. In a simplex, replace all children by comparators of their orders using transfer. If at least two are positive, apply M to any two *on the full central clique*, multiply by remaining child signatures using the monotone weight order, and repeat. Each step retains only one of the two faces, so the active child count decreases and w remains a common vertex of any later pair. Once one positive child remains, project and use S; if none remain, the simplex has the exact length-1 signature. Transitivity yields (W) for every rooted k-tree, with a dominated oriented terminal-root comparator of the same order.

Every genuine parallel split is strict in the full-root sum at X=1 by P. Every simplex with at least two positive children is also strict after projection: in the first M step use the upper set of all nonempty central subsets except {w}, which is exactly the projection of the full parent-root upper set. Multiplication by the remaining signatures preserves this strict gap, because at X=1 each factor is monotone and at least 1, so the effective weight decomposes into the indicator of this upper set plus a nonnegative monotone remainder. All subsequent comparisons are nonnegative. Thus rooted equality is possible only for the root clique, empty parallel factors, or a simplex with at most one positive child.

Let L_m be the full-root sum of a length-m path comparator at X=1. For a single positive child A, the projected full-root sum equals 1+2 sum_(S nonempty) A_S - A_{w}, as can be checked by grouping parent masks according to their restriction to the retained roots. The comparator recurrence gives L_(m+1)=1+2 L_m-a_(m,k). The projected sum minus this comparator sum is the sum of three nonnegative quantities: the child's full-sum gap; the child's gap on the upper set of all nonempty child masks except singleton w; and a_(m,k)-a_(m,rank(w)). Here rank(w) is in a dominated child comparator. Equality forces child full-sum equality. Inductively the child is a terminal-root path power. For this actual child, use its own natural comparator; equality of the projected sum forces w to have maximal singleton signature. At X=1, a_(m,j) is nondecreasing in j and a_(m,j+1)-a_(m,j) equals a_(m-1,j)-a_(m-1,j-1). The base differences are zero at m=0, with a_(m,1)>a_(m,0)=1 for m>=1. Therefore maximal ties occur precisely among ranks j>=m when 1<=m<k; for m>=k the largest rank is unique. The tied root vertices of P_(m+k)^k at positions j>=m are universal (their maximum path distance to either endpoint is <=k), so they may be freely permuted by automorphisms. Make w innermost in that tie. Adding the new parent vertex adjacent to the child root then extends the path power at its endpoint, with the parent root a terminal k-clique. The zero-child simplex is K_(k+1). This proves rooted equality iff terminal-root path power.

Finally delete a last-added simplicial vertex v of an arbitrary k-tree G, writing H=G-v and Q=N(v). Deletion gives a size-minus-one bijection from connected sets containing v and another vertex to connected sets of H meeting Q: any path through v can be bypassed inside its complete neighbor clique, and adding v preserves connectivity. Hence

    Phi_G = Phi_H + X + X sum_(S nonempty) X^|S| A_S(H).

Induction from K_k and the rooted comparison give the desired coefficientwise inequality. Path extension realizes equality. Scalar equality forces the rooted equality of H with Q, hence G is the path power. This establishes all orders, not merely a finite graph-size cutoff.

## 6. Scope and next obligation

The distinct-face reduction is independent of k and applies even when the central simplex has all k children positive. For k=6 and beyond the remaining obligation is only the three local comparisons (P,M,S), or a uniform analytic proof of them. The 4- and 5-tree theorem is complete at author level, with exact finite arithmetic evidence and a mathematical unbounded extension; external novelty and independent verification are pending. It does not promote or duplicate the original Apollonian Conjecture 3.2 count.
