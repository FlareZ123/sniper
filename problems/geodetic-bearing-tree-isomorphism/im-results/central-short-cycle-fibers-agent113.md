# Exact central rank-two fibers when the central cycle is no longer

Agent 113, 15 December 2026. **Author-level analytic theorem. Independent review and scoped external priority pending.** Extends the [equal-length theorem](equal-cycle-central-fibers-agent113.md), and identifies the length-order regime from the ordinary deck. No additional original-problem count.

## Statement

Let G be a finite connected subcubic geodetic graph of rank two in the nonstable-centred class. Its two disjoint odd cycles are C1 (the canonical central cycle containing every bearing-tree centroid point) and C2, with lengths L_i=2h_i+1. The ordinary bearing deck recognizes whether h_1≤h_2.

In that regime, the ordinary deck reconstructs the individual single-cycle openings U1,U2, even if the two lengths are unequal and unknown. The whole ordinary rank-two fiber is exactly the site-orbit parametrization of the equal-length theorem: in the recovered U1, choose any off-cycle vertex with one specified rooted bearing type B and close the one specified marked chord in its descendant subtree X. There is one nonisomorphic completion per Aut(U1)-orbit of eligible sites. With m=|X|≥L_2 its size is bounded by

    min(L_1, floor((n-L_1)/m)) ≤ floor((sqrt(4n+1)-1)/2).

As before, the graph degree bound ensures all mates have disjoint cycles; the same proof is valid relative to the disjoint-cycle class at arbitrary degree. The theorem does not claim uniqueness of the site orbit or solve the longer-central-cycle regime.

## 1. Apparent deck and the length-order test

Use the canonical core-open tree T, connector ports a on C1, b on C2, and centroid point s, as in Sections 1–2 of the equal-length theorem. Its arguments for the centroid location, the smaller descendant component X below the last bridge toward b, and the orbit-flow extraction do not use equality of lengths. In particular with q=d_T(s,b)>0, the formal multiset R* recovered by the signed orbit flow satisfies

    R* = R_1 + R_2 + Q_b,    |Q_b|=2q,

where R_i is the full cycle-root subdeck of U_i and Q_b contains the rerootings of T along s to b, with endpoint weights one at real s and b and weight two at internal real vertices. For a virtual s omit its endpoint weight. Every real root type has an isomorphism-observable distance to its centroid point (possibly a half-integer).

Let

    h = min(h_1,h_2),
    A = |R*|,
    M = (A-2)/2 - h = max(h_1,h_2)+q,
    Dmax = max_{card in R*} d(root, centroid point).

Here h is the first nonzero horizontal-moment exponent, as proved earlier. All quantities on the left are deck-observable. Every root in R_1 has centroid distance at most h_1 because both the root and centroid lie on its central path of length 2h_1, centered at the root. The root distances in R_2 are exactly q+j for j=0,...,h_2, with multiplicity one at j=0 and two at j>0. This follows because C2 cuts change only X, whose size is strictly below half, and preserve the centroid point s. The error Q_b has distances at most q.

If h_1≤h_2, the maximum distance is q+h_2=M, attained only by the two opposite C2-root cards. If h_1>h_2, both h_1 and q+h_2 are strictly less than M=h_1+q, and so is q. Therefore

    h_1≤h_2   if and only if   Dmax=M.                       (1)

This is an exact recognition test, not a sufficient heuristic. In the affirmative regime the central half-length is h=h_1. It also distinguishes equal lengths from unequal via the first horizontal coefficient, although equality is no longer needed for the decoder.

## 2. First changed centroid level identifies q and h_2

Choose either farthest actual rooted card T' of R*. By (1) it is a C2-root card at a vertex r opposite b. The actual centroid point in T' is the same s as in T, since the changed cycle cut is inside X. Root both underlying trees at their canonical centroid points, inserting a virtual vertex on a balanced centroid edge when necessary. Compare their ordinary level cardinalities at this orientation.

In T, both cycle edges incident to b are present and the opposite closing edge f is missing. In T', one cycle edge incident to b is missing and f is present. Thus the whole child component starting along that missing edge is detached from b and joined to the endpoint of the other half-path by f. The latter path starts at b and has length h_2≥1. Its endpoint is at centroid depth depth(b)+h_2. The detached component's root was at depth depth(b)+1; every vertex of that component is now at depth at least depth(b)+h_2+1. All other vertex depths stay unchanged. Hence the first changed level is exactly depth(b)+1, and its cardinality decreases by one. This remains true for h_2=1; the detached root moves down one level.

Read depth(b) by subtracting one from the first changed integer level. If a virtual centroid was inserted, these integer levels count its first half-edge as one, so subtract an additional 1/2 to recover the ordinary metric q. Otherwise q is the recovered integer depth itself. Consequently

    h_2 = Dmax - q.

Both half-lengths are now individually known. The calculation uses only two unrooted tree types with their canonical orientation, not a correspondence of vertices.

## 3. Recover the large parent component and marked secondary inverse

In T' mark b by moving h_2 steps from the actual root toward its centroid point. The mark is a real vertex before the centroid (q>0). The component Y rooted at b's parent toward the centroid has size greater than half and is unchanged between T' and T. This is the same large rooted component used in the equal-length theorem, but is recovered directly from the farthest card instead of by child-operator inversion.

Enumerate oriented edges of T with large-side rooted component of type Y. Section 4 of the equal-length theorem proves that all small-side roots b' of such edges are automorphic in T: restore the deleted size m at the root of Y as vertex weight, identify the centroid point, and apply the rooted pruning-orbit lemma. Thus we know the b-rooted tree type B and its descendant subtree X. Both B and the farthest doubly marked card are exactly the b-rooted and opposite-root cards of U2. The marked opposite-card inverse proved in Section 5 of that theorem reconstructs U2 with b marked, and identifies the chord inside X. Compute its ordinary bearing deck and recover the other single-cycle deck by

    D(U1)=D(G)-D(U2)+D(T).

The unrestricted rank-one theorem then reconstructs U1. No additive ambiguity between distinct pairs of single-cycle types remains in this entire recognized length-order regime.

## 4. Exact fiber and bound

As in Section 6 of the equal-length theorem, every off-cycle vertex of U1 with rooted bearing type B has the same large parent component Y and descendant type X. Transport the marked chord in X by a rooted isomorphism. The weighted central centroid condition is unchanged and the two chord paths remain compatible. The core signed identity shows that this gives exactly the original deck. Conversely every mate comes from such an eligible site, and two completions are isomorphic exactly when their sites are in the same Aut(U1)-orbit, since the canonical central cycle is preserved.

Distinct eligible sites have disjoint descendant components of size m≥L_2, so the number is at most floor((n-L_1)/m). The number of central cut edges of U1 giving the recovered core is at most L_1; for each such cut all roots of type B are in the same tree automorphism orbit, hence give at most one graph by the core joint-orbit lemma. This gives the other bound L_1. Since L_2≥L_1≥k for a fiber of size k, n≥L_1+m k≥k(k+1).

The earlier equal-length child-subtree argument independently identifies the same b orbit in its own regime. This new decoder uses less algebra and covers unequal lengths when the central one is shorter. When h_1>h_2, (1) is a strict failure and the farthest cards need not be secondary; further separation is required. The exact general rank-two core-tree two-sum parameterization still applies without this length-order restriction.
