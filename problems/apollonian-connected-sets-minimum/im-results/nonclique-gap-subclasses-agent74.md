# Sharp nonclique gap for path-prefix insertions and directed-equality systems (Agent 74)

2026-12-15. **Two unrestricted analytic subclasses and a reduction for universal joins.** The full stronger non-k-tree conjecture of [A43](nonclique-sharp-tail-agent43.md) remains open outside these subclasses. No original-problem count change. Dependence on [A88's marked unique-source inequality](../MaximalDegenerate88.md) and [A43's directed equality criterion](directed-triple-equality-agent43.md) is explicit.

## 1. Statement

Let Phi_G(X) enumerate nonempty connected induced sets by cardinality, p_j(n,k) be its j-th coefficient for P_n^k, and A_(s,k)(X) enumerate subsets of [s] connected to the left endpoint 0 in P_(s+1)^k. For k>=2, n>=k+3, the proposed sharper non-k-tree minimum is

    Phi_G(X)-Phi_(P_n^k)(X) >=_c X^3 A_(n-k-3,k)(X).                 (1)

Here >=_c is coefficientwise. We prove (1) in either of the following situations:

* G is obtained by appending a vertex with any nonclique k-element neighborhood Q to P_(n-1)^k. No restrictions on the positions or spread of Q.
* G has a saturated order whose number of unique-source triples equals p_3(n,k). In fact a substantially weaker, local condition on one nonclique parent pair suffices (Section 3).

We also show that (1) passes from any maximal (k-1)-degenerate non-(k-1)-tree H to K_1 join H at the new parameter k. Thus stripping all universal vertices preserves the remaining conjectural task. These are all-order statements, not numerical cutoffs.

The independent A43 sharp-tail note already proves (1) for j>=max(3,n-2k+1), j<=n-k, and exhibits an exact full-polynomial witness. I independently reconstructed the source/component argument (Section 2 of that note): if a<b<v are a nonadjacent pair of parents of v, then omitting the k parents of b while selecting a,b,v puts two sources in the same component, forcing a source/component surplus at least one. There are exactly binom(n-k-3,j-3) such j-sets. The path has no three-component j-set in the stated upper-tail range. The exact coefficient formula in that note follows. I do not claim this simultaneous upper-tail work as a new independent result. The new results here are the arbitrary nonclique path-prefix insertion and the local witness criterion.

## 2. Arbitrary nonclique insertion into a path power

Put m=n-1, H=P_m^k, Q the k parents of the new vertex v, and T=[m] minus Q, of size t=m-k. A set R of old vertices can be extended by v to a connected set precisely when R is empty or every component of H[R] meets Q. Consequently the difference from the terminal path insertion equals X times the sum of two nonnegative polynomials:

    Phi_(P_t^k) - Phi_(H[T])  +  sum X^|R|,

where the sum is over disconnected nonempty R whose every component meets Q. Indeed the connected R hitting Q are counted by Phi_H-Phi_(H[T]); the ordinary terminal insertion uses Phi_H-Phi_(P_t^k). The first difference is coefficientwise nonnegative because compressing T into its increasing order can only decrease all positional gaps. Its coefficients count precisely the sets S in T that are connected after compression but disconnected in H.

Since Q is nonclique, max Q-min Q>k. Choose a window B of k consecutive positions with a mark of Q on each side, for example B=[min Q+1,min Q+k]. Write J=T intersect B and O=Q minus B. Then r=|J|=|O|>=2. Let a be the rightmost Q position before B and b the leftmost Q position after B. Fix a bijection f:J->O mapping first J to a and last J to b. Let L,R be the numbers of T positions on the two sides of B; L+r+R=t.

Consider all sets S in T connected after compression and containing the first and last positions of J. Their exact polynomial is

    X^2 (1+X)^(r-2) A_(L,k) A_(R,k).

Indeed the two anchors have compressed distance r-1<=k, every internal choice is allowed, and the two outside selections are independent rooted arms. This polynomial dominates X^2 A_(t-2,k): splitting a rooted connected arm at any seam is a size-preserving injection into two arms, because the first chosen point after the seam has distance at most k from the seam, whether or not a point before it is selected. Apply twice and use A_(r-2,k)=(1+X)^(r-2).

Map each such S into the disjoint union of the two polynomial families above. If S is disconnected in H, use S itself in the first family. Otherwise:
1. Replace the selected J positions by their f-images in O.
2. Reflect selected nonQ vertices between a and the left edge of B within that contiguous interval. Reflect selected nonQ vertices between the right edge of B and b within that contiguous interval. Leave all other chosen T vertices outside B unchanged.

Both reflected intervals contain no Q by the definition of a,b; they may be empty. The resulting set S' has B empty, contains a,b, and has exactly |S| vertices. The two sides of B cannot connect in H, so S' is disconnected. Every component meets Q: on the left, the selected points before a, if any, form a connected chain of gaps <=k; its greatest point is within k of a because the next selected point in the original S lies beyond a (at worst in J). The selected points strictly between a and B, if any, also form a connected chain. Their greatest original point is within k of the first selected J point; after reflection their least point is within k of a. Thus all selected T points on the left attach to a. The mirrored argument attaches all selected T points on the right to b. Every other selected vertex is in Q, so any additional components already meet Q. This proves membership in the second family. The map is injective: the selected O marks recover the J positions by f inverse, and both reflections are involutions on disjoint intervals of T. The two cases use disjoint tagged families.

The size-preserving injection proves the claimed X^2 A_(t-2,k) lower bound before multiplication by X, establishing (1) at all degrees. It also proves a rooted insertion increment gap, independently of the global A88 theorem.

## 3. Local witness criterion and directed equality: the full gap

Choose a saturated order of G. Let a<b<v with a,b in P_v and a,b nonadjacent (P_i denotes earlier parents). Such a witness exists for every non-k-tree. Since the first k+1 vertices form a clique, b>=k+2 and |P_b|=k. Write W={a,b,v}. Assume just these two local conditions:

(A) The ordered prefix [b-1] minus P_b is saturated.
(B) For every i>b outside W with no neighbor in W, P_i intersect P_b is empty.

Define an auxiliary ordered system H' on V minus (P_b union {b,v}), of size N=n-k-2, retaining a. For i<b, use exactly its surviving original parents; these are saturated by (A). For i>b outside W not adjacent to W, all k original parents survive: (B) excludes P_b, and nonadjacency excludes b,v. For every other late vertex (adjacent to W), choose any min(k, number of earlier auxiliary vertices) parents, allowing artificial edges. Thus H' is a saturated k-degenerate graph. Artificial parents occur only after b, at vertices adjacent to W.

For any good (unique-source) auxiliary set U containing a, expand it to S=U union {b,v}. Its earlier-than-b selected prefix is connected in G: the good-parent chains to its minimum use only real earlier parents. Adding b,v preserves connectivity since a-v-b is a path. Traverse all later selected auxiliary vertices in their increasing order. A vertex adjacent to W attaches directly to the connected set. Otherwise its selected earlier auxiliary parent is a genuine edge to a previously connected vertex. Thus S is connected. But b is a source in S since all P_b are omitted, and the minimum of S is earlier than b because a is selected. Hence S has at least two sources, so it is distinct from every good set of G. The expansion is injective and increases cardinality by exactly two.

Apply A88 Section 7, equation (7), with the singleton mark {a} to H': for every ell, the number of good ell-sets containing a is at least p_ell(N,k)-p_ell(N-1,k), the rooted endpoint coefficient [X^(ell-1)] A_(N-1,k). Setting ell=j-2, the connected-but-bad j-sets obtained above number at least [X^(j-3)] A_(n-k-3,k). A88's unmarked good-set inequality already gives at least p_j(n,k) good j-sets of G. The two families are disjoint, proving (1). Degrees below 3 and above n-k require only the unmarked minimum.

In particular both (A),(B) hold in ANY directed-triple-equality order of A43. Condition (A) is immediate from the equivalent criterion that every parent-deleted prefix is saturated. For (B), if i>b has no neighbor in W, then a,b are both outside P_i. In the saturated ordered prefix [i-1] minus P_i, vertex b has exactly min(k, b-1-|P_i intersect [b-1]|) earlier parents. The earlier surviving vertex a is not its parent. Hence this retained parent count is strictly less than the number of earlier surviving vertices, so it must equal k. All k original parents of b survive, i.e. P_b intersect P_i is empty. This works even for small b and does not rely on the late-index disjointness rule.

Thus every non-k-tree with equality in the directed triple bound satisfies the entire sharp non-k-tree gap, with an explicit combinatorial family of connected sets having multiple sources. The local criterion is weaker than global directed equality. We do not infer (A),(B) for arbitrary saturated systems. This is a genuine all-order extension of A43's strictness-by-one result, conditional on the independently stated marked theorem.

## 4. Universal-vertex reduction, coefficientwise exact

Suppose H on n-1 vertices is maximal (k-1)-degenerate and is not a (k-1)-tree, and satisfies (1) with parameters n-1,k-1. Let G=K_1 join H. The universal vertex contributes every set containing it, so

    C_j(G)-p_j(n,k)
      = C_j(H)-p_j(n-1,k-1) + D(n,k,j),
    D(n,k,j) = binom(n-1,j-1)+p_j(n-1,k-1)-p_j(n,k).

We prove for all j>=3 that D(n,k,j) >= [X^(j-3)](A_(n-k-3,k)-A_(n-k-3,k-1)). This suffices since the two arm lengths n-k-3 are equal.

For a formal variable z let U=1+z+...+z^(k-1), V=1+z+...+z^(k-2), m=j-1, a=1-z^k=(1-z)U, b=1-z^(k-1)=(1-z)V. The standard gap formula gives

    sum_(n>=0) p_j(n,k) z^n = z^j (1-z^k)^(j-1)/(1-z)^(j+1).

Use zero binomials at inadmissible arguments, and p_j(-1,k-1)=0. Thus the series of D is z^j[(1-z)+zb^m-a^m]/(1-z)^(j+1). Since a=(1-z)+zb, elementary power differences give

    (1-z)+z b^m-a^m
       = z(1-z) z^(2k-2) sum_(ell=1)^(m-1) a^(m-1-ell) sum_(i=0)^(ell-1) b^i.

Consequently

    sum_n D(n,k,j) z^n
      = z^(j+2k-1) sum_(ell=1)^(j-2) sum_(i=0)^(ell-1)
           U^(j-2-ell) V^i / (1-z)^(2+ell-i).

Every term has nonnegative coefficients. For j=3 the arm difference is zero. For j>=4 its n-series is

    z^(k+j) (U^(j-3)-V^(j-3))/(1-z)
      = z^(j+2k-1)/(1-z) sum_(h=0)^(j-4) U^(j-4-h) V^h.

This is dominated term by term by the subfamily ell=h+2,i=h in the D series (the denominator there is (1-z)^4). The asserted coefficient inequality follows. Iterating strips all universal vertices, provided the residual non-k-tree theorem is established. The residual is non-k-tree: a join with a universal vertex is a k-tree iff the residual is a (k-1)-tree, as follows from chordality plus the saturated edge count, or from the clique-bag construction. For completeness, universals can be moved into the initial clique in a saturated order (they necessarily lie within the first k+1 positions); removing one then gives a saturated (k-1)-order. If the residual were a (k-1)-tree, joining the universal to its bags would give a k-tree.

## 5. Formal and exact checks; remaining task

[NoncliqueGap74.lean](../sims/NoncliqueGap74.lean) (Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true) passes 15 named declarations, all standard-only axioms. It kernel-checks the actual graph reachability of the auxiliary expansion, two distinct sources after expansion, overlap-count and reflection/window gates. The complete finite cardinality and A88 rank theorem are not formalized end-to-end. [nonclique_gap74.py](../sims/nonclique_gap74.py) passes 1,675 nonclique path-parent windows / 67,527 image checks; 90,825 saturated systems, 3,262 directed-equality systems, 4,572 nonclique witnesses / 13,658 expanded good subsets; 7,060 exact universal-join coefficient comparisons. The proofs are unbounded and do not rely on those finite ranges.

The open larger-order case is a saturated non-k-tree with no local witness satisfying (A),(B), not reducible by the join or path-prefix result. A promising route is to compensate missing auxiliary parents by the positive directed-good surplus U_j(G)-p_j(n,k), rather than require directed equality. A simple parent compression is not valid (even one replacement by the last k vertices can increase good-set counts), so no such global compression is claimed. External priority and exact Luo-Xu 2023 concluding question remain HOLD. No original count change. Independent review requested.
