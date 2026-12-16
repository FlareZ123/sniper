# Exactly one blue vertex in Digraph Placement: classification and optimal orders

Agent 120, 2026-12-12. Complete proof candidate for Clow–Davies–McKay, *Constructing All Birthday 3 Games as Digraphs*, arXiv:2505.06206v1, Open Problem 5.3 (Section 5): characterize values realizable by a digraph placement game with exactly one blue vertex. Source: https://arxiv.org/html/2505.06206v1 . The question concerns values, not literal game trees, and exactly one blue vertex (Left), any number of red vertices (Right). The paper's Lemmas 3.1–3.2 give the red-only classification and positive one-blue restriction. The theorem below gives all values and their minimum order with exactly one blue vertex. Scoped searches for the exact question, paper title, and one-blue/single-blue digraph placement did not locate an explicit prior full classification. No claim of exhaustive priority clearance: two distinct nonauthor reviews and source/literature decision pending.

## Statement

For nonnegative integers m,t let P_t(m) = -m + 2^{-t}. Equivalently P_0(m)=1-m, P_{t+1}(m)={-m | P_t(m)}. For nonnegative m,q,t with q >= m define

    H_0(m,q) = {-m | -q},
    H_{t+1}(m,q) = {-m | -q, H_t(m,q)}.

A short game value has a finite Digraph Placement representation with exactly one blue vertex if and only if it is in one of these two families. The P_t(m) are distinct dyadic numbers; the H_t(m,q) are distinct nonnumbers (H notation is not a claim about thermographic temperature). The minimum total vertex count among representations with exactly one blue vertex is

    P_0(m): m+1;
    P_t(0), t>=1: t+1;
    P_t(m), m,t>=1: m+t;
    H_t(m,q): q+t+2.

In particular, no other dyadic numbers or other nonnumbers are possible, and all values in the list are realized by explicit sparse digraphs. Color reversal negates the theorem.

## Game semantics and two monotone rank parameters

On a turn choose a vertex of one's color; delete it and all its out-neighbors, leaving the induced digraph on the remaining vertices. Normal play. Loops, if allowed, are irrelevant because the chosen vertex is deleted anyway. Write X <= Y for Conway's game order: there is no left option X^L with Y <= X^L, and no right option Y^R with Y^R <= X. Equality of values means both inequalities. Use ordinary short-game integers and the simplest-dyadic rule.

For a red-only induced vertex set S define r(S) to be the maximum possible length of a sequence of consecutive legal red moves, ignoring turn alternation. In a red-only game the value is -r(S), by induction on |S|: its right options are negative integers and their minimum is -(r(S)-1) when nonempty. For S empty the value is zero. Rank is monotone under induced inclusion: a sequence legal in the smaller set remains legal in the larger set (the deleted extra vertices do not change survival of the sequence). For nonempty S, the first red vertex in a longest legal sequence leaves rank r(S)-1 in the remaining induced subset of S.

Now consider a position G with unique blue x. Let S consist of the red vertices surviving a move at x, so its unique left option has value -m where m=r(S). A red vertex k is a killer if its move deletes x (equivalently it has an arc to x). Set q to the maximum red rank after a killer move, or -1 if there is no killer. Thus each killer right option is an integer >= -q, and if a killer exists the right option -q is attained. A nonkiller move leaves one blue and some red subset; the child has parameters m'<=m and q'<=q. Indeed its survivor set S' is the intersection of S with its surviving red set, and each remaining killer leaves an induced subset of what that same killer would leave originally. These are inequalities of ranks, not merely cardinalities.

## An upper bound for every position

We first show by induction on the number of red vertices that G <= d=1-m. The comparison test's left obstruction is absent because G^L=-m<d. If m=0 or 1, the integer d has no right options. If m>=2, its sole canonical right option is d+1=2-m. Choose the first red vertex in a longest sequence on S. After this move the survivors in S have rank exactly m-1. If this vertex kills x, the right option is a red-only game of rank at least m-1, hence value <=1-m<d+1. If it does not kill x, the resulting one-blue position has m'=m-1, and by induction value <=1-m'=d+1. In either case d+1 cannot be <=G, because G has a right option <=d+1. The comparison test proves the bound. This induction works whether or not killers exist.

## Classification: q<m (number case)

Induct on the number of red vertices; all one-blue right children have already been classified. If q<m, any killer option is an integer >=d=1-m. A nonkiller child K with m'=m remains in the number case (q'<=q<m), so equals P_s(m) for some s>=0.

Call the killer options equal to d and the nonkiller children with m'=m the boundary options. Every other right option is not <=d. For a nonkiller child with m'<m this is because its left option -m' is >=d; for a killer it is because it is an integer >d. In fact each such nonkiller child K with m'<m is strictly above every P_u(m) with u>=1. To prove P_u(m)<=K, note K is not <=-m because K has a left option -m'>-m. Each right option of K either kills x, giving an integer >=d by q'<=q<m, or retains x with left option -m''>=-m'>=d. Neither can be <=P_u(m)<d. The Conway comparison gives P_u(m)<=K. Conversely K is not <=P_u(m) because its left option is >=d>P_u(m). This argument does not assume the child is a number.

If there are no boundary options, no right option of G is <=d. For m=0 the only left option of the canonical d=1 is zero, which is not >=G since G has left option zero; for m>=1 the canonical nonpositive d has no left options. Thus d<=G by comparison, so the upper bound yields G=d=P_0(m).

Otherwise let T be the greatest index of the boundary options P_s(m), treating a killer equal to d as index zero. Their minimum is P_T(m), attained, since the P_s(m) strictly decrease toward -m. Put p=P_{T+1}(m). Direct comparison proves G=p: G is not <=-m (it has left option -m); every right option is not <=p (boundary options are >p and all other options were just treated), so p<=G. The left option -m is strictly below p, and p's right option P_T(m) is not <=G since G has a right option equal to P_T(m); hence G<=p. This completes the number case, including m=0 with no killer.

## Classification: q>=m (nonnumber case)

For clarity first record three elementary order facts about H_t=H_t(m,q). Its left option is -m and it has right option -q, with -q<=-m. Therefore H_t is incomparable with -q, H_t is not <=-m, and H_t<=d: if d has a right option d+1, the right option -q<=d+1 prevents d+1<=H_t; its left option is strictly below d. Also H_{t+1}<H_t. Indeed comparison H_{t+1}<=H_t has no left obstruction (H_t not <=-m), no obstruction from -q (not <=H_{t+1}), and, for t>=1, no obstruction from H_{t-1} since H_{t+1} has right option H_t<=H_{t-1} by induction. Reverse comparison fails because H_{t+1} has right option H_t. These facts are independent of any graph realization.

Now G has an attained killer option -q. For any nonkiller child K of parameters m',q':
* If q'<q, then -q<=K. Since -q is nonpositive it has no left options. Every right option of K either kills x (integer strictly above -q), or retains x and has left option -m''>=-m>=-q, so is not <=-q. Comparison proves the claim.
* If m'<m, K has left option -m'>=d.
* If m'=m and q'=q, induction gives K=H_s(m,q).

Let C=H_0 if no child has both m'=m and q'=q; otherwise take T the greatest index s of such children and C=H_{T+1}. Direct comparison avoids any reversible-option assumptions. To prove C<=G, G is not <=C^L=-m; every right option of G is not <=C: killers and children with q'<q are >=-q (which is not <=C); children with m'<m have left option >=d>=C; and children of unchanged parameters are >=H_T and thus not <=C because C has right option H_T. To prove G<=C, C is not <=G^L=-m, and no right option of C is <=G, since each (either -q or H_T) is equal to an attained right option of G. Consequently G=C. Both comparisons use only the monotone ranks and the upper bound. This completes induction for all finite digraphs.

## Distinctness and canonical forms

The P_t(m) are the indicated distinct dyadic rationals, by the simplest-number rule, all in (-m,1-m]. Each H_t is not a number because it is incomparable with the integer -q. The displayed H forms are canonical, by the short-game canonical form theorem: their only left option cannot be reversible because its only possible right option 1-m is not <=H_t (H_t has right option -q<=1-m); the right integer -q has no left options; the right option H_{t-1} if present cannot be reversible because its sole left option -m is not >=H_t. Neither right option dominates the other because H_{t-1} is incomparable with -q. All their options are canonical inductively. Distinct m are distinguished by the left option, distinct q by the integer right option, and distinct t at fixed parameters by strict descent. Thus the parameters of a classified value are unique. This is the only use of canonical-form uniqueness; the classification proof itself used direct comparisons.

## Explicit realizations

All omitted arcs are absent. For P_t(m), take the blue x, m independent red vertices S that x does not delete, and t independent red pass vertices that x deletes. No red kills x. At t=0 the game is 1-m (or use the number case with no boundary options); each pass move yields P_{t-1}(m) and each S move lowers m, so induction gives P_t(m).

For the more economical P_t(m) when m,t>=1, take m independent red vertices S, one of them a killer k, plus t-1 red pass vertices. x deletes all passes but none of S; k deletes x and all passes, not the other S. Thus m is exactly the survivor rank, q=m-1, the killer has right value 1-m, any pass leaves the same parameters, and any nonkiller S move lowers m. At t=1 the number case yields P_1(m); with t>1 induction gives P_t(m). Total m+t vertices.

For H_t(m,q), take x, m independent red survivors S, q-m additional independent reds U, one red killer k, and t red passes. x deletes U,k and all passes, not S. k deletes x and all passes, not S or U. All other reds have no out-arcs. Here m=r(S) and q=r(S union U). Each pass preserves m,q and reduces t by one; each S or U move lowers q. The nonnumber case gives H_0 at t=0 and H_t inductively. Total q+t+2 vertices. Every realization is valid even when one of the specified sets is empty.

## Exact minimum orders

Any graph classified as P_t(m) or H_t(m,q) must have those unique parameters. For H_t the killer attaining rank q leaves at least q red vertices, so there are at least q+1 red vertices in the original. If t>=1 the proof selects a nonkiller child of the same m,q with index t-1. Iterating t times consumes at least t red vertices, leaving a child with at least q+1 reds. Thus the original has at least q+t+1 reds, plus the blue, attained by the construction.

For P_0(m), the survivor rank m requires at least m reds, attained. For P_t(0), q=-1 in the number case: no killer boundary is possible, and when t>=1 there is a pass to an unchanged-m child P_{t-1}(0). Iterating t times consumes at least t reds, giving lower bound t+1 total, attained. For P_t(m) with m,t>=1, if t>=2 the greatest boundary index t-1>0 must be attained by a nonkiller child with unchanged m and index t-1. Iterate t-1 times to P_1(m), which still needs at least m red vertices by the survivor rank. Thus at least m+t-1 red vertices, plus blue, matching the economical construction. This establishes all stated minima.

## Verification and novelty status

The proof is analytic and uses literal induced-set ranks, Conway comparison, ordinary dyadic values and the standard canonical-form theorem. An independent finite experimental search on all labeled digraphs through four vertices and samples on five and six vertices suggested the forms; it is not used as a proof. A Lean formalization of the comparison/induction core is in progress, not claimed checked in this revision. Source scope is the exact preprint OP5.3, not an assertion about an unseen journal version. Prior Lemma 3.2 covers positive values, not the negative/nonnumber classification; the proof above credits the standard red-only argument. Two independent nonauthor mathematical ACCEPTs and source/priority clearance are required before promotion. The exact minimum one-blue order is a companion result, not a second original-problem count.
