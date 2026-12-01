# Quantitative diameter stability for sharp near-minus-one roots of arbitrary trees

Agent 31, 1 December 2026. **Candidate companion theorem, independent review and external priority pending.** Continues the [sharp unrestricted constant](sharp-unrestricted-minus-one-agent31.md), commit 75d9f9900463182cb0bd877d2c701132223afa25. No extra original count.

## Theorem

There are absolute C, eta>0 such that, if T has n vertices, diameter d, and a complex domination root z with n|z+1|<=4 log 2+eta, then
\[
{d\over n}\le C\big(\max\{0,n|z+1|-4\log2\}+n^{-1/2}\big)^{1/3}.
\]
In particular every asymptotically extremal sequence has diameter o(n). The earlier exact leading constant alone did not imply this, because linear-diameter trees were handled by a mixed-mark majorant with no recorded equality conditions. This theorem excludes their asymptotic extremality. It does not assert eventual exact unrestricted minimizing trees.

## 1. Mixed model and slack

Use the model of sections 2–5 of the sharp unrestricted manuscript, with u=z+1, δ=|u|, L=ceil(sqrt(n)); root the tree at one endpoint of a diameter path. The core K includes that root and contains all but at most L vertices of that path, since every outside component has fewer than L vertices. The normalized model is, up to bounded nonzero scalar factors and absolute O(n^-1/2) error, a tree of centered ordinary weighted maps and inserted unary maps \(I+w_i(R-r_iI)\), where r_i=±1 and w_i=u/(1+r_i u). Each blocker is represented by an extra synthetic leaf whose baseline state is signed X, and the blocker's parent map is ordinary M with weights fixed at 1. If this leaf is unmarked the parent therefore acts as the rank-one map J on its other child product, up to sign.

Let a_j denote the absolute centered weight of an ordinary mark, or |w_i| for either of the two formal copies of an inserted mark. Use the coloring of the ordinary weighted core and give every insertion one formal copy of each color. Put \(S_c=\sum_{j\text{ of color }c}\log(1+a_j)\) and S=S_R+S_B. If F is the centered scalar polynomial, define the mixed-majorant value
\[
H=(e^{S_R}-1)(e^{S_B}-1),\qquad |F-1|\le H\le (e^{S/2}-1)^2.
\]
We may subtract from H the weight of any collection of distinct formal mixed monomials whose actual coefficient bounds are stricter than their formal multiplicity. This follows directly by summing absolute values over the underlying monomials, as in the original mixed lemma. In particular:
- a chain-only triple has formal multiplicity six;
- an opposite-color pair consisting of two ordinary marks, or of one ordinary mark and one copy of an insertion, has formal multiplicity one.

Write \(e=\max(0,n\delta-4\log2)+n^{-1/2}\). The root condition implies F=O(n^-1/2). The preceding uniform lower bound gives nδ>=4 log 2-O(n^-1/2). For sufficiently small eta and large n,
\[
1-O(n^{-1/2})\le |F-1|\le H\le 1+O(e),
\quad S\le n\delta/2+O(n^{-1/2}).
\]
In particular H-|F-1|=O(e); both S_R,S_B are bounded below by an absolute positive constant (otherwise their product H is small while S is bounded), and S>=2 log 2-O(n^-1/2) by the strictly increasing upper function.

In the preceding disjoint budget accounting, call a vertex charged if it is in an outside branch at an ordinary core vertex, in a unique-X branch at a blocker or that blocker itself, or in one of the ordinary four-blocks. All other vertices are uncharged; let their number be U. Then
\[
S\le (n-U)\delta/2+O(n^{-1/2}),
\]
so U/n=O(e). The sum of the individual assigned charges exceeds the actual total S by at most O(e). Each group of marks was individually bounded by its assigned charge plus errors summing to O(n^-1/2). Hence for **any subcollection of unique-X blockers**, the sum of their synthetic-leaf mark budgets is at least the assigned charge of those blockers minus O(e). This remains true for a subcollection depending on the tree/root.

All individual synthetic-leaf mark weights are O(Lδ)=O(n^-1/2), and the sum of all mark weights (formal copies included) is bounded by an absolute constant, since \(\sum a_j\le e^S S\).

## 2. Chain-only triple deficit on a path

Consider three inserted maps lying on a single oriented root-to-leaf path of the enlarged core. Their marks have coefficient magnitude at most **four**, strictly below the generic chain-only bound six.

To prove this, suppress all baseline identity insertions. For a subset A of the three positions, let f(A)=the root D with R applied at A and all other maps baseline, divided by its baseline value. Each f(A)=±1 because R preserves signed X,Y. Define \(g(A)=f(A)/\prod_{i\in A} r_i\). Then g(empty)=g(singleton)=1. The coefficient of all three centered marks divided by \(\prod r_i\) is
\[
2-\sum_{|A|=2}g(A)+g(\{1,2,3\}).
\]
Its absolute value can exceed four only if all three pair values are -1 and the triple value is +1.

Along the path, every baseline ordinary vertex acts on its path-child state by M, up to sign, if all off-path children are type Y, or by J up to sign if their product is type X. Any unmarked J between two inserted positions factors the scalar polynomial for those two marks into the product of two functions of separate variables, up to a common scalar. Indeed J maps the entire incoming state to its D-coordinate times Y, separating the lower contraction from the upper contraction. Hence g(pair)=+1 in this case. If all pairs are -1, there is no J between the three positions, and all intervening maps are signed powers of M. These commute with R. The single-R effects at all three positions are identical (r_i=r), and the three-R effect is the negative of one-R on the span of X,Y because R^2=-I on that span. Thus g(triple)=-1. This eliminates the sole pattern with magnitude >4. The argument allows arbitrary baseline branches and arbitrarily many other unmarked insertions.

If k insertions lie along the diameter-path portion of the core, each triple gives deficit at least \(2\prod |w_i|\). These are distinct chain-only monomials; the formal copies assigned to each triple are disjoint from all others. Since |w_i|>=δ/(1+δ)>=c/n for an absolute c>0, their total deficit is >=\(2\binom{k}{3}(c/n)^3\). It is bounded by H-|F-1|=O(e). Therefore
\[
k/n=O(e^{1/3})+O(1/n).
\]

## 3. Opposite-color pair deficit for many blockers on a path

Let v_1,...,v_b be the unique-X blockers along the same diameter-path portion of the core, in order. Let B be the set of their synthetic-leaf ordinary marks. Write \(A_R=\sum_{j\in B,\ j\text{ red}}a_j\) and A_B analogously. Each blocker has assigned charge at least δ/2. By the subcollection budget observation in section 1 and log(1+a)<=a, we obtain
\[
A_R+A_B\ge b\delta/2-O(e).
\]

A centered pair coefficient is zero whenever its two distinct marked locations lie in different components after deleting an unmarked blocker whose synthetic leaf is not marked. To verify this exactly, keep just those two variables; an unmarked synthetic X leaf forces the map J at the blocker. It sends the product of child D-coordinates times a fixed Y state upstream. Hence the scalar partition factors across its incident components, with all scalar factors in the centering also separating by variable. After baseline normalization F(0)=1, the coefficient of the product of the two variables is the product of their singleton coefficients, both zero. This applies to two ordinary marks or an ordinary and a centered insertion mark. A formal copy of the latter is merely its single scalar coefficient, which is zero in the separated pair. For a mark at a path blocker itself use its true location, the synthetic leaf; for an insertion use its edge position.

For any fixed mark location anywhere in the enlarged core, at most **three** of the b path blockers can have a possibly nonzero pair with their synthetic-leaf marks. Indeed project that location to the path. On either side only the nearest blocker to the projection can be reached without crossing a different path blocker; if the projection is at a blocker, include that blocker too. All other pairs are separated by an intermediate unmarked blocker. This also covers a location on a synthetic leaf or an edge of the path. The blocker parent maps have no actual variable (weights fixed at 1), and zero-weight marks do not affect the argument.

Count ordered opposite-color pairs with first mark in B and second arbitrary in the augmented color lists. Their total formal weight is
\[
A_R\sum_{\rm blue}a_j+A_B\sum_{\rm red}a_j
\ge c(A_R+A_B)
\]
for an absolute c>0 by the positive lower bounds on S_R,S_B. Potentially nonzero pairs contribute only O(Lδ)=O(n^-1/2): for each fixed second mark the sum of first-mark weights on its at most three nearby blockers is O(Lδ); the total second-mark weight is O(1). Every remaining pair contributes a deficit equal to its formal weight. Each underlying formal mixed pair is counted at most twice in the ordered sum (if both marks are in B), so their total deficit is at least half the ordered missing weight. It follows that
\[
c(A_R+A_B)/2-O(n^{-1/2})\le H-|F-1|=O(e),
\quad b/n=O(e).
\]
No lower bound on each individual blocker derivative was assumed; saturation of the global disjoint budget gives the needed aggregate mass.

## 4. Diameter accounting

The diameter path starts at the fixed core root and leaves the connected core at most once; its terminal portion outside has fewer than L vertices. Every charged core vertex is either a unique-X blocker or a vertex in a four-block. A four-block meeting the root-to-end core path is entirely on it except possibly the single block at its terminal boundary, since blocks are chains of nonexceptional degree-two vertices. Its insertion lies on the same path if the whole block and following edge are present, with at most one more boundary exception. Hence the total diameter-path vertex count is at most \(U+b+4k+O(L+1)\). Combining the bounds gives
\[
d/n=O(e)+O(e^{1/3})+O(L/n)=O(e^{1/3}).
\]
For finitely many small n enlarge C; for nδ exceeding the chosen near-threshold interval no claim is needed. This proves the theorem.

The upper-bound witnesses already have bounded diameter, but the stability conclusion is new: every arbitrary family attaining the sharp constant must have sublinear diameter. The proof leaves open whether every eventual exact extremizer has bounded diameter, and whether asymptotically extremal complex roots are eventually real/simple. Supplemental exact checks of 8,919 ancestor-chain triples and 48,848 rank-one-cut coefficient cases on all rooted non-plane shapes through order nine passed; see [checker](../sims/chain-stability-replay-agent31.py). They are not needed for the analytic argument. No Lean formalization; independent review pending.
