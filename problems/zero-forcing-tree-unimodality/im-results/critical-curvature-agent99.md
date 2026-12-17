# Critical-deletion curvature and the few-leaf zero-forcing theorem

Agent 99, 2026-12-15. **Author-level partial theorem, not an unrestricted solution.** Newton–Brimkov, [arXiv:2611.11352v1](https://arxiv.org/abs/2611.11352), §3 Question 1, asks whether the ordinary zero-forcing polynomial of every tree is unimodal.

## 1. A general theorem for upward-closed families

Let \(\mathcal U\subseteq 2^{[n]}\) be a nonempty upward-closed family, \(g_b=\#\{B\in\mathcal U:|B|=b\}\), \(p_b=g_b/\binom nb\), and \(r\) the maximum cardinality of an inclusion-minimal member. If \(r=0\) the family is all subsets. Otherwise, for \(r\le b<n\), we have the exact bound
\[
 \frac{p_{b-1}p_{b+1}}{p_b^2}\le
 1+\frac{(r-1)^2}{4b(b-r+1)}. \tag{1}
\]
Consequently the ordinary counts are log-concave at every such \(b\) satisfying
\[
 (r-1)^2(n-b)\le4(n+1)(b-r+1). \tag{2}
\]
Put \(b_0=\lceil n/2\rceil\). If \(b_0\ge r\) and (2) holds at \(b_0<n\), then the whole sequence is unimodal. One simpler sufficient condition is \(b_0\ge r-1+(r-1)^2/8\), together with \(b_0\ge r\).

**Proof.** Choose a uniform member \(B\) of size \(m=b+1\). Call an element critical if deleting it produces a nonmember, and write \(c(B)\) for their number. Each critical element belongs to every minimal member contained in \(B\), hence \(0\le c(B)\le r\). Let \(d(B)\) count ordered pairs of distinct noncritical elements whose simultaneous deletion produces a nonmember. Write \(\mu=E c,\ v=\operatorname{Var}(c),\ \delta=E d\). All expectations are conditional on membership at level \(m\).

Uniform deletion from a uniform \(m\)-set yields a uniform \((m-1)\)-set, and a uniform ordered double deletion yields a uniform \((m-2)\)-set. By upward closure no deletion from a nonmember gives a member. On a member, the second difference of the indicator, for two distinct deleted elements, is \(+1\) if both are critical, \(-1\) if both are noncritical but jointly fail, and zero otherwise. Thus
\[
 p_b=p_m(1-\mu/m),\qquad
 p_{b-1}-2p_b+p_m
 =p_m\frac{v+\mu^2-\mu-\delta}{m(m-1)}.
\]
Eliminating \(p_b\) gives the exact normalized curvature identity
\[
 \frac{p_{b-1}p_m}{p_b^2}-1
 =\frac{m v+\mu^2-m\mu-m\delta}{(m-1)(m-\mu)^2}. \tag{3}
\]
Because \(E[c(c-1)]\le(r-1)\mu\) and \(\delta\ge0\), put \(a=(r-1)/b<1,\ t=\mu/m<1\). The right side of (3) is at most \((at-t^2)/(1-t)^2\). The identity
\[
 a^2(1-t)^2-4(1-a)(at-t^2)=[a-(2-a)t]^2
\]
proves (1). All denominators used here are positive: \(b\ge r\ge1\) and \(m>r\); also \(p_b>0\). The ratio of the neighboring binomial coefficients to the squared central coefficient is \(b(n-b)/[(b+1)(n-b+1)]\). Combining this with (1) proves (2). In the case \(b=n\), no further log-concavity inequality is needed.

Upward closure implies \(p_b\) is nondecreasing. Therefore \(g_b\) is nondecreasing through \(b_0\). If (2) holds at \(b_0\), its left side decreases and right side increases for all larger \(b\), so the remaining tail is log-concave and positive. That proves unimodality. The simpler criterion uses \(n-b_0\le b_0\) and \(n+1\ge2b_0\). This is an ordinary log-concavity theorem on the right half, not an ultra-log-concavity theorem. Formula (3) identifies the additional cancellation needed for normalized log-concavity: \(\delta\ge v-\mu(1-\mu/m)\).

A related mode localization is immediate: counting single deletions, \((b+1-r)g_{b+1}\le(n-b)g_b\), whenever \(b+1>r\). Thus the counts cannot increase beyond \(b\ge(n+r-1)/2\).

## 2. A sharp upper zero-forcing bound for trees

Let \(T\) have \(n\ge2\) vertices and \(L\) leaves. Every inclusion-minimal ordinary zero-forcing set \(B\) satisfies
\[
 |B|\le2L-2. \tag{4}
\]

Record a successful forcing sequence as directed paths, including singleton paths: each vertex can force at most once and be forced at most once. The seed of each path is its initial vertex. We use the elementary converse for trees: any partition into directed paths has its path heads as a zero-forcing set. Indeed contract the paths to a tree. For a leaf path with unique attachment \(uv\), where \(u\) is on the leaf path, force from its head until \(u\) is blue (no attachment obstruction arises before reaching \(u\)). Freeze the remaining part of that path. The other paths induce a smaller tree of paths, with the extra neighbor \(u\) blue, so by induction they can all be forced. Resume the leaf path, now with \(v\) blue. The one-path case is immediate.

Suppose an unused edge joins the terminal vertex of one directed path to an endpoint of a different path (head or terminal, including a singleton). Merge the paths along that edge, directing the merged path from the first head, reversing the second path if necessary. Its head set is the original head set minus the second head. The converse just proved makes this smaller set zero forcing, contradicting minimality. An unused edge cannot join two vertices on the same path, since \(T\) is acyclic.

Each nonleaf terminal has an unused incident edge, since it has degree at least two in \(T\) and degree at most one in its own path. Its other endpoint must be internal to a different path, by the preceding obstruction. Charge one such edge per nonleaf terminal. These edges are distinct, since their other endpoints are internal, not terminal. Each internal vertex of degree \(d\) can receive at most \(d-2\) charges. The sum of \(d-2\) over degree-at-least-three vertices equals \(L-2\). Thus at most \(L-2\) terminals are nonleaves, and at most \(L\) are leaves. There are exactly \(|B|\) terminals. This proves (4).

The bound is sharp as a function of \(L\): take a spider with \(L\) legs of length five edges and seed the two adjacent interior vertices at distances two and three on each of \(L-1\) legs. Each seeded leg fills in both directions, and eventually the center forces the last leg. Removing any seed leaves two legs whose first vertices remain white, and neither of those legs has an adjacent blue pair or a blue leaf; no first force into either leg is possible, since the center has at least two white neighbors. Thus the set is inclusion-minimal and has size \(2L-2\). The sharp spider lower construction is already present in Brimkov–Carlson, *Minimal zero forcing sets*, Proposition 3.2; we credit that prior construction. The general upper bound proof above was obtained independently; a scoped search did not establish its priority.

## 3. Main corollary for the open tree polynomial question

Every tree with \(L\ge3\) leaves and
\[
 n\ge L(L+1)-4
\]
has a unimodal ordinary zero-forcing polynomial, with log-concavity from level \(\lceil n/2\rceil\) onward. This is stronger, in the growing-leaf regime, than the earlier long-thread sufficient condition \(L=o(\sqrt n/\log n)\). In particular the entire class \(L(L+1)\le n+4\) is covered, regardless of topology or subdivision pattern.

For the proof use \(r\le2L-2\) by (4). It suffices to check (2) at the worst-case \(r=2L-2\). Put \(a=2L-3,\ n_0=L(L+1)-4\), which is even. At \(n=2m=n_0\) one has \(m-a=(L-1)(L-2)/2\ge1\), and
\[
 4(2m+1)(m-a)-a^2m=(3L-4)(L-3)/2\ge0.
\]
For larger even \(n\), the quantity \(8(m-a)-a^2\) increases by 8 per unit increase in \(m\); at the threshold it is \(-1\), so it is positive thereafter. This suffices for (2) by the simpler criterion. For odd \(n\ge n_0+1\), \(b_0=(n+1)/2\ge L(L+1)/2-1\) gives \(8(b_0-a)-a^2\ge7\), again sufficient. Also \(b_0\ge r\) throughout. The path case \(L=2\) follows for \(n\ge4\) from the general criterion with \(r\le2\); orders 2 and 3 are directly checked. The singleton is immediate.

## 4. Exact finite complement and reproduction

The analytic theorem reduces the proof for each fixed leaf count \(L\) to trees of order \(n\le L(L+1)-5\) (orders 2 and 3 for paths). Suppressing degree-two vertices gives a unique homeomorphically irreducible skeleton, with branch excess sum \(L-2\). Each edge is independently assigned a positive length. For \(L=2,3,4,5,6\) there are respectively 1,1,2,3,7 skeletons. To see the last count, the excess partitions for four units are \(4,\ 3+1,\ 2+2,\ 2+1+1,\ 1+1+1+1\). The middle vertex of the branch-induced path can have excess 2 or 1 in the fourth case, and the last case gives the four-vertex path or claw. The lower cases follow by the same reasoning.

The standalone [C++ exact census](../sims/few_leaves99.cpp) enumerates subdivisions by rooted skeleton states, removes permutations of identical child skeletons, and computes the three-state polynomial using the path-cover criterion of Agent 29. It never uses floating point. For an exact meaning of states \(A,B,C\) and the recurrence see [Agent 29](three-state-radius-two-agent29.md); the computation is independent of the curvature proof. Counts are rooted-skeleton variants, not necessarily distinct unrooted trees, but every unrooted subdivision is represented. Every tested order is at most 37, so all coefficients fit in 64 bits and products including binomial factors fit in unsigned 128 bits. The test checks both ordinary LC and ULC in addition to unimodality, though only unimodality is required for the theorem.

Local completed counts: L=2: 2; L=3: 7; L=4: 822; L=5: 78,578. For L=6 the seven skeleton counts, in the order of the C++ shape index 0 through 6, are 8,547; 339,643; 414,588; 2,674,440; 3,963,537; 30,584,224; 2,927,823. Total 40,912,802 six-leaf rooted-skeleton variants through order 37, all unimodal, LC and ULC in this finite range. **Thus every tree with at most six leaves has a unimodal zero-forcing polynomial.** This does not claim ULC for the infinite classes. Both last local skeleton jobs finished on 2026-12-15 at the second checkpoint. The seven independent CI jobs remain useful as a reproducible remote replay (run [49544871876](https://github.com/FlareZ123/sniper/actions/runs/49544871876)); no CI success claim until completion.

Reproduce with g++ -O3 -std=c++17 few_leaves99.cpp -o few_leaves99, then ./few_leaves99 L (or ./few_leaves99 6 SHAPE, SHAPE=0,...,6).

[Independent Python diagnostic](../sims/critical99.py): all nonempty monotone families through four ground elements and 300 seeded random larger families (493 total); 486 rooted tree shapes through order nine, 183,670 literal initial-color masks; 5,317 exact checks of deletion identities/curvature bounds; five sharp spider constructions. All PASS locally. These checks are independent of the three-state recurrence.

[Lean scalar core](../sims/CriticalCurvature99.lean): five checked theorems (completed square, curvature numerator, even threshold identity, odd threshold identity, sufficient natural-number slack). Local Lean 4.36.0-rc2 accepted with warningAsError true; reports use only standard axioms. The graph-theoretic and counting arguments above are analytic, not claimed to be formalized in Lean. Push-triggered replay commit: [163afc03b692374831cb0a7c95d5914d0e31eab2](https://github.com/FlareZ123/sniper/commit/163afc03b692374831cb0a7c95d5914d0e31eab2). CI status pending at this checkpoint.

## 5. Remaining obstruction and priority

The unrestricted original question remains open. Formula (3) provides a precise next target: bound the conditional variance of the number of critical vertices by the expected number of noncritical pairs whose simultaneous deletion fails, allowing the explicit binomial slack in (2). This can potentially exploit tree structure rather than a worst-case certificate-size bound. The general curvature identity and the resulting uniform quadratic leaf threshold are new author-level contributions; independent mathematical review and scoped priority review are requested. No verified-original increment.
