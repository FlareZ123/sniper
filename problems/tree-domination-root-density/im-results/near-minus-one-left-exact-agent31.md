# Exact left-side extremizers and eventual global parity near minus one

Agent 31, 1 December 2026. **Candidate companion theorem; independent review and external priority pending.** Complements [the unrestricted right-side extremizer](near-minus-one-right-exact-agent31.md), [structural rigidity](near-minus-one-structural-rigidity-agent31.md), and [the sharp unrestricted constant](sharp-unrestricted-minus-one-agent31.md). The principal new method is an exact signed polymer expansion on an oriented matching quotient and a mixed-edge-subset majorant. It establishes both the eventual left-side and the global complex extremizers without a diameter restriction.

## Theorems

Let \(0<\delta<1\), \(s=(1-\delta)^{-1}\), \(h=1-\delta^2\). For \(m\ge3\), put \(a=\lfloor(m-1)/2\rfloor\), \(b=\lceil(m-1)/2\rceil\), and define \(\delta_m\in(0,1)\) by
\[
(s^a-1)(s^b-1)=h,
\quad\text{equivalently}\quad
s^{m-1}-s^a-s^b+\delta^2=0. \tag{1}
\]
Set \(\delta_1=\delta_2=1\).

1. **All-order perfect-matching extremizer.** Every tree \(T\) on \(2m\) vertices with a perfect matching satisfies
\[
\frac{D_T(-1-\delta)}{(-h)^m}
\ \ge\
1-h^{-1}(s^a-1)(s^b-1)
\quad(0<\delta\le\delta_m,\ \delta<1). \tag{2}
\]
For \(m\ge3\) the closest domination root strictly to the left of \(-1\), among such trees, is \(-1-\delta_m\). The unique tree is a matched central pair with \(a,b\) pendant two-vertex arms at its two respective vertices. Its root is simple.

2. **Eventual unrestricted left-side extremizer.** For all sufficiently large \(N\), the least positive left displacement among real domination roots of nonempty trees of order at most \(N\) is \(\delta_{\lfloor N/2\rfloor}\), uniquely attained by the above balanced tree of order \(2\lfloor N/2\rfloor\).

3. **Eventual unrestricted global parity classification.** For all sufficiently large \(N\), among all nonempty trees of order at most \(N\) and all their complex domination roots, the unique closest tree/root pair (up to tree isomorphism) is:
   * odd \(N\): the balanced full subdivision of a double star on \((N+1)/2\) original vertices, with its simple right-side root from the right-side theorem;
   * even \(N\): the balanced matched-central-pair tree of Theorem 2, with its simple left-side root.

   Each winner has exactly \(N\) vertices. Thus the same eventual uniqueness holds for the exact-order complex extremum. This extends the earlier diameter-six parity theorem to arbitrary trees.

## 1. Matching quotient and the normalized signed measure

A perfect matching of a tree is unique: the symmetric difference of two perfect matchings would consist of alternating cycles. Contract its \(m\) edges, obtaining a tree \(S\) of order \(m\). Give the original tree its ordinary bipartition, and call the two vertices of every matched pair its black and white ports. Each nonmatching edge connects a black port to a white port. Orient the corresponding quotient edge from the black-port pair to the white-port pair.

In any selected set of the original tree, a matched pair is either empty (neither port selected) or nonempty. A nonempty pair dominates both its ports internally. An empty pair must have at least one incoming quotient edge whose neighboring black port is selected, and at least one outgoing quotient edge whose neighboring white port is selected.

Write \(x=1+\delta\), so the vertex activity is \(-x\). The total signed weight of a nonempty pair is \(-2x+x^2=-h\). Divide the full domination polynomial by \((-h)^m\). A nonempty pair now has a signed measure on its three nonempty selection patterns:
\[
\mu(10)=s,\qquad \mu(01)=s,\qquad
\mu(11)=-(2s-1).
\]
Its total mass is one, and writing \(t=s-1>0\), the mass requiring either specified port selected is \(-t\); the mass requiring both is \(-(1+2t)\). An empty pair contributes the normalized weight \(-h^{-1}\).

For a fixed set of empty pairs, impose its incoming and outgoing neighbor requirements by inclusion-exclusion, separately for each requirement. Only edges joining an empty to a nonempty pair can be used in these expansions. Each empty pair must have at least one marked incoming and one marked outgoing edge. A nonempty pair touched by marked edges has either only one port required (mass \(-t\)) or both ports required (mass \(-(1+2t)\)). Untouched nonempty pairs contribute one.

## 2. Exact connected-polymer expansion

The marked edges form a forest in \(S\). In each nontrivial connected component \(C\) of that forest, write \(U\) for its empty vertices and \(W\) for its nonempty vertices. These are the two underlying bipartition classes of \(C\). Every \(U\)-vertex has both an incoming and outgoing marked edge. Split \(W=W_1\sqcup W_2\), with \(W_1\) having only incoming or only outgoing marked edges and \(W_2\) having both.

Call such a nonempty connected edge subtree \(C\) admissible if it has this bipartition with every \(U\)-vertex incident to both directions. The choice of \(U,W\) is unique when it exists: every leaf must belong to \(W\), and a connected bipartite tree has only two possible bipartitions. Thus a subtree whose leaves belong to both underlying bipartition classes is inadmissible. Define its positive polymer weight
\[
w(C)=h^{-|U|}t^{|W_1|}(1+2t)^{|W_2|}. \tag{3}
\]

The normalized signed contribution of a marked forest with \(j\) components is \((-1)^j\prod_C w(C)\). Indeed the inclusion-exclusion sign for an empty vertex is \((-1)^{\deg_C(v)-2}\). Multiplying these signs over empty vertices yields \((-1)^{|E'|}\) for the entire marked edge set \(E'\), since every marked edge has exactly one empty endpoint. The empty and touched nonempty vertices together contribute an additional \((-1)^{|V'|}\). As the marked forest has \(|E'|=|V'|-j\), the total sign is \((-1)^j\).

Conversely any collection of pairwise vertex-disjoint admissible connected edge subtrees specifies a term of the inclusion-exclusion expansion: its \(U\)'s are all the empty pairs, every required OR uses the indicated marked edges, and all other pairs are nonempty. Unmarked edges between components or between empty pairs impose no extra restriction on this term, since unchosen edges are not required selected in an inclusion-exclusion term. The empty collection corresponds to the all-nonempty contribution one. Therefore the exact finite identity is
\[
\frac{D_T(-1-\delta)}{(-h)^m}
=\sum_{\substack{\mathcal C\\\text{vertex-disjoint admissible polymers}}}
(-1)^{|\mathcal C|}\prod_{C\in\mathcal C}w(C). \tag{4}
\]

## 3. Mixed-edge-subset majorization

Color each directed edge of \(S\) by the underlying quotient bipartition class of its tail. Let \(r,b_0\) be the total counts of its two edge colors, so \(r+b_0=m-1\). We prove
\[
\sum_{C\text{ admissible}}w(C)
\ \le\
h^{-1}(s^r-1)(s^{b_0}-1). \tag{5}
\]
For every admissible connected subtree \(C\), put \(A=|U|,\ B=|W_2|,\ L=|W_1|\). The induced forest on \(U\cup W_2\) has at least \(2B\) edges, since each \(W_2\)-vertex has degree at least two, all its neighbors belonging to \(U\). Thus \(2B\le A+B-1\), or \(A\ge B+1\). The elementary identities
\[
1+2t=hs^2,\qquad hs=1+\delta>1
\]
give
\[
w(C)=h^{-(A-B)}t^L s^{2B}
\le h^{-1}t^L s^{A+B-1}. \tag{6}
\]

Choose one incident edge as an anchor for each \(W_1\)-vertex, using a fixed canonical choice in case of several options. The anchors are distinct because \(W_1\) is an independent set in \(C\). They include every leaf edge. Moreover they contain both edge colors: every directed finite tree has a source and a sink, these vertices must be in \(W_1\) (all other vertices have both directions), the source's chosen edge has its tail in \(W\), and the sink's has its tail in \(U\). These tail classes are opposite.

Now associate \(C\) with all edge subsets \(J\subseteq E(C)\) containing its anchor set. The sum of \(t^{|J|}\) over them is
\[
t^L(1+t)^{|E(C)|-L}=t^L s^{A+B-1}.
\]
All such \(J\) contain both colors. Their minimal connected subtree containing their edges is exactly \(C\), because the anchor set includes every leaf edge of \(C\). Therefore the families for different \(C\)'s are disjoint. Summing (6) and enlarging to all mixed-color edge subsets of \(S\) proves (5).

**Strictness.** If the quotient tree is not a star and contains both edge colors, there is a length-three path containing both colors. To prove this, choose two adjacent oppositely colored edges (they exist by connectedness). If either outer endpoint is not a leaf, extend through it to a length-three path. If both outer endpoints are leaves, their common vertex has some nonleaf neighbor because the tree is not a star; choose the leaf edge of color opposite to the edge to that neighbor, and extend through the neighbor. The set of all three edges of this path is mixed, but its minimal spanning subtree has its two leaves in opposite bipartition classes. It is not admissible and cannot occur in any of the associated families. Its weight \(t^3>0\) proves strictness in (5).

For an oriented star, the only possible empty vertex is its center, and each admissible polymer is a substar with both incoming and outgoing edges. Its weight is \(h^{-1}t^{|E(C)|}\), all mixed subsets occur, and (5) is exact. No two such polymers are vertex-disjoint.

## 4. A lower bound for the signed polymer partition

Let \(W=\sum_C w(C)\), and let \(e_j\) be the sum of products of weights over all compatible collections of \(j\) polymers, \(e_0=1,e_1=W\). All \(e_j\ge0\), and
\[
(j+1)e_{j+1}\le W e_j,
\]
because the left side counts a compatible \(j+1\) collection with one distinguished polymer; dropping its compatibility constraint with the other \(j\) gives the right side. If \(W\le1\), then \(e_{j+1}\le e_j\). Pair the terms of (4) beginning at \(j=2\), obtaining the rigorous lower bound
\[
\sum_j(-1)^j e_j
=1-W+(e_2-e_3)+(e_4-e_5)+\cdots
\ge1-W. \tag{7}
\]
This is a finite sum; a missing last term is zero.

By (5) and the strict convexity of \(s^y\), at fixed \(r+b_0=m-1\),
\[
W\le h^{-1}(s^r-1)(s^{b_0}-1)
\le h^{-1}(s^a-1)(s^b-1).
\]
The right side is at most one precisely in the range of Theorem 1 (for \(m=1,2\) it is zero). Applying (7) proves (2). The equation (1) has a unique root in \((0,1)\) for \(m\ge3\): its product left side strictly increases from zero to infinity, while \(h\) strictly decreases from one to zero. At that threshold, a nonstar has strict inequality in (5) if both colors occur, and a one-color tree has \(W=0\). An unbalanced star also has \(W<1\) by strict convexity. The balanced oriented star has exactly
\[
D_T(-1-\delta)/(-h)^m
=1-h^{-1}(s^a-1)(s^b-1),
\]
since every nonempty compatible collection contains only one polymer. Its root is simple by strict derivative signs in (1). Its original tree is precisely the balanced central matched pair with \(a,b\) arms, unique up to interchanging the two ports and permuting arms. For \(m=1,2\), (4) has no polymer, so the normalized polynomial is one for \(\delta<1\) and the first left root occurs at \(\delta=1\); no simplicity claim is made for those two exceptional orders.

## 5. Excluding outside attachments in an unrestricted left-side minimizer

Suppose there is a sequence of counterexamples of unbounded order \(n\), with roots \(z=-1-\delta\), \(0<\delta\le\delta_{m_*}\), \(m_*=\lfloor n/2\rfloor\), other than the balanced matched-pair witness at equality. From (1) we have \(n\delta_{m_*}\to4\log2\), and the unrestricted sharp lower bound forces \(n\delta\to4\log2\). The left-side structural theorem supplies a canonical induced connected subtree consisting of one \(L\)-component (vertices with exactly one incoming signed \(X\) message), on \(2m=n-o(n)\) vertices. Its mutual-\(X\) matching edges give a perfect matching. Every outside branch has signed type \(Y\) and the outside vertex total is \(K=n-2m=o(n)\).

In fact **all outside branch log slopes vanish**. The attaching core \(L\)-vertex sends \(Y\) toward any neighbor other than its matched partner. If an outside \(Y\)-root has just one \(X\) child, it has exactly one incoming \(X\) globally, so it too belongs to \(L\); its edge to the core has both messages \(Y\). It would then belong to the same canonical \(L\)-component, a contradiction. Thus every outside branch root has at least two \(X\) children, so the slope recurrence in the weighted-core theorem gives \(b_R=t_R=0\).

If \(K=0\), the exact perfect-matching theorem already excludes the counterexample. Otherwise \(K\ge2\) (no singleton has type \(Y\)), and \(m_*-m=\lfloor K/2\rfloor\ge K/3\). All outside branch orders are at most \(K=o(n)\); their \(D\) values are nonzero and the log deviations of \(B/D,T/D\) from zero are \(O(m_R^2\delta^2)\) because their linear slopes vanish. Divide out the outside \(D\)'s to obtain the exact weighted core. Replacing all its outside ratios by one changes its root partition by \(O(K^2\delta^2)\) in absolute value: the sum of log changes has this bound, the intrinsic map deviations from the signed baseline cost \(O(n\delta)=O(1)\), and the atomic-norm contraction argument used in the right-side theorem applies without change. This comparison is with the ordinary domination polynomial on the induced perfect-matching core, with no division by its potentially small \(D\).

We lower bound the signed value of that ordinary core. Its balanced exponents \(a,b\) for \(m\) are coordinatewise at most \(a_*,b_*\) for \(m_*\), with total gap \(m_*-m\). At \(\delta=\delta_{m_*}\), both \(s^{a},s^{b}\) tend to two since \(m=m_*-o(n)\). Telescoping the identity \(s^{j+1}-s^j=s^j(s-1)\) and using that both other factors \(s^a-1,s^b-1\) are bounded below by an absolute positive constant, we obtain
\[
h-(s^a-1)(s^b-1)
=(s^{a_*}-1)(s^{b_*}-1)-(s^a-1)(s^b-1)
\ge c(m_*-m)\delta_{m_*}\ge c' K/n.
\]
At any smaller \(\delta\) the same lower bound holds because \(h\) decreases and the product increases with \(\delta\). The thresholds for smaller \(m\) are nonincreasing (strict from \(m=2\) onward), so (2) applies throughout. Multiplying its lower bound by \(h^m\) gives
\[
(-1)^m D_{\rm core}(-1-\delta)\ge c''K/n,
\]
since \(h^{m-1}\to1\) uniformly for \(\delta=O(1/n)\). But the difference from the full outside-normalized signed core is \(O(K^2\delta^2)=o(K/n)\). This contradicts the root condition.

Thus for all sufficiently large exact orders the claimed threshold is strict except for the balanced even-order witness. As on the right, threshold monotonicity and the finitely many trees of bounded small order give the order-budget statement.

## 6. Global complex extremum and parity

By the [root-rigidity theorem](near-minus-one-root-rigidity-agent31.md), every sufficiently near-extremal complex root is eventually real/simple. More precisely, a sequence of order-budget minimizers with \(N\to\infty\) has actual order \(n\le N\) tending to infinity, and the explicit witnesses and sharp unrestricted bound give \(n/N\to1\), \(n|z+1|\to4\log2\). Hence such minimizers are eventually real. The two exact unrestricted side theorems therefore suffice.

Write \(C=2\log2\). For the right threshold use \(M=k-2\), for the left \(M=m-1\). In the respective balanced equations the two exponents differ by at most one. Taking logarithms or solving the quadratic in \(s^{M/2}\), as in the earlier diameter-six proof, gives
\[
u=C/M+(C^2/2-2C)/M^2+o(M^{-2}),
\qquad
\delta=C/M-C^2/(2M^2)+o(M^{-2}).
\]
For odd \(N\) the two values of \(M\) coincide, so the right minus left second-order difference is \(C^2-2C<0\). For even \(N\), \(M_{\rm left}=M_{\rm right}+1\), so in terms of \(M_{\rm right}\) the difference is \(C^2-C>0\). These strict comparisons prove Theorem 3 and the uniqueness in each parity.

The resulting exact asymptotic expansions for the global minimum \(\rho_N=\min_{|T|\le N,D_T(z)=0}|z+1|\) may also be expressed directly in \(N\):
\[
\begin{split}
\rho_N&=\frac{4\log2}{N}
+\frac{8(\log2)^2-4\log2}{N^2}+o(N^{-2}),&&N\ \text{odd},\\
\rho_N&=\frac{4\log2}{N}
+\frac{8\log2-8(\log2)^2}{N^2}+o(N^{-2}),&&N\ \text{even}.
\end{split}
\]
Indeed \(M=(N-3)/2\) on the odd right and \(M=(N-2)/2\) on the even left. These expansions are a consequence of the exact eventual classification, not an independent assumed bound.

## Evidence and scope

The exact inclusion-exclusion identity (4), anchor-family disjointness and inequalities (5)–(6), including strictness for nonstars, were checked using rational arithmetic at \(\delta=1/7\) on **966** oriented unlabeled quotient trees of orders 2 through 7 (all orientations of each listed undirected tree, including isomorphic orientations). The analytic proof does not depend on these checks. A reproducible checker is provided in [sims/near-minus-one-matching-polymer-agent31.py](../sims/near-minus-one-matching-polymer-agent31.py).

The pure perfect-matching theorem and the pure full-subdivision theorem are all-order statements; the extension to general trees and the complex parity theorem are eventual, relying on the earlier unrestricted sharp/stability/rigidity candidates. An explicit uniform cutoff for all trees is not yet given. Independent verification and external priority of the entire new companion chain remain pending. The original tree density problem has already been counted; no additional original-solution count.
