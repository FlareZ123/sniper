# Ghost-diagonal charging and log-free coordinate-fiber energy

Agent 119, 2026-12-15. Directed research for #4983 (MO 519650). New partial theorem; independent review pending. This does not resolve the unrestricted unit-distance problem or the separate acute-triple problem.

## Theorem

Let \(P\subset\mathbb R^3\) have \(n\ge1\) distinct points and no two distinct unit edges with the same midpoint. The original no-four-on-a-diameter-one-circle condition suffices. Assign each point a distinct finite tuple \(a(p)\) with coordinates in finite alphabets \(A_i\), and write
\[
p=\sum_{i=1}^{r}\phi_i(a_i(p)),
\]
where each \(\phi_i\) is injective on its alphabet. The image of the full product need not be injective. Put \(Q=\{\sum_i\phi_i(a_i):a_i\in A_i\}\), \(H=Q\setminus P\), and \(M=|H|\). More generally use any finite set \(Q\supseteq P\) containing the particular alternative diagonals used below.

Mark an arbitrary set of unit edges. For an edge \(pq\) let \(d_i=\phi_i(a_i(q))-\phi_i(a_i(p))\), and call a coordinate active when \(d_i\ne0\).

* An **orthogonal-cut edge** admits a subset \(J\) of active coordinates such that \(s=\sum_{i\in J}d_i\), \(t=\sum_{i\notin J}d_i\) are nonzero and \(s\cdot t=0\). Such edges, denoted \(E_{cut}\), satisfy
  \[
  |E_{cut}|\le I_1(P,H)+U(H).
  \]
  Here \(I_1(P,H)\) counts cross unit pairs, and \(U(H)\) counts unordered unit pairs within \(H\).
* More sharply, when active displacements are pairwise orthogonal, an edge with \(k\ge2\) active coordinates contributes \(2^{k-1}-1\) different ghost pairs. Thus for counts \(E_2,E_3\) of these edges,
  \[
  E_2+3E_3\le I_1(P,H)+U(H).
  \]
  The bound is independent of the number of labels, alphabet sizes, arithmetic fields and injectivity of the full product.
* If each label image lies in an affine plane (possibly a line), the marked one-active-coordinate edges satisfy \(E_1=O(n^{4/3})\), with an absolute constant, independently of \(r\). If all label images lie in affine lines, \(E_1\le n\log_2 n\).
* Consequently if every marked edge either changes just one coordinate or admits an orthogonal cut, and each label image lies in an affine plane, then
  \[
  |E|=O\big(n^{4/3}+(nM)^{3/4}+M^{3/2}+M+n\big).
  \]
  In particular \(M=O(n^{7/9})\) implies \(O(n^{4/3})\). The same statement with \(n\log_2 n\) replacing \(n^{4/3}\) holds for line labels; \(M=O(n^{1/3})\) then yields near-linear \(O(n\log(2n))\). When \(M=0\), no orthogonal-cut edge exists.

The missing-point set can be a union of local completions: every charged alternative diagonal only needs its two endpoints in \(P\cup H\), not the full product. The same charge is injective globally across all such completions, since its key is the physical midpoint. For an arbitrary edge one may choose any of its representations to produce a cut, even if it is not the fixed tuple assignment used to bound the one-coordinate edges.

## Proof of ghost charge

Write \(q=p+s+t\). The alternative corners \(u=p+s,v=p+t\) have
\[
u+v=p+q,\qquad |u-v|^2=|s-t|^2=|s+t|^2=1.
\]
The four points are distinct: \(s,t\) are nonzero orthogonal vectors and thus linearly independent. The complementary-coordinate exchanges defining \(u,v\) are in the full product, or in the chosen local completion. If \(u,v\in P\), their unit edge would be distinct from \(pq\) and have its midpoint, contradiction. Thus at least one lies in \(H\).

Choose one alternative per marked cut edge. Two different original edges cannot be charged to the same alternative because their midpoints would agree. For pairwise orthogonal nonzero active \(d_i\), each subset of the \(k\) active indices yields a different physical corner (orthogonal vectors are linearly independent); subsets modulo complementation give \(2^{k-1}\) different unit diagonals. Remove the original diagonal. All remaining diagonals have at least one missing endpoint. They are distinct even if other parts of the product map noninjectively. Distinct original edges have disjoint charge sets. Since \(k\le3\), this proves the weighted inequality. Orthogonality of individual active vectors is sufficient but not necessary: the cut criterion only requires orthogonality of the two aggregate vectors.

## Rank-independent fiber energy

For any finite set \(X\) of distinct \(r\)-tuples, \(r\ge1\), let \(\mathcal L\) be its coordinate fibers, each counted once for its direction, with size \(m_L\ge2\). For every real \(p>1\),
\[
\sum_{L\in\mathcal L}(m_L^p-m_L)\le |X|^p-|X|.
\]
There is equality for nonempty \(X\) precisely when \(X\) lies on a single coordinate fiber (allow a singleton).

Proof: induct on the number of coordinates. The one-coordinate case is immediate. Slice by the last coordinate into sets of sizes \(n_j\). Fibers in the other directions are wholly contained in a slice, and induction bounds their total by \(\sum_j(n_j^p-n_j)\). For each projected tuple \(y\) on the other coordinates, let \(v_y\in\{0,1\}^{\#j}\) indicate the occupied last-coordinate values. Its last-coordinate fiber has size \(T_y=\sum_j(v_y)_j\). Put \(F(v)=(\sum_jv_j)^p-\sum_jv_j^p\). For nonnegative \(v\) with sum \(T>0\), \(F(v)=T^p g(v/T)\), where \(g(w)=1-\sum_j w_j^p\) is nonnegative and concave on the probability simplex. Thus with \(T=\sum_yT_y=n\),
\[
\sum_y F(v_y)\le T^{p-1}\sum_y T_y g(v_y/T_y)\le T^p g\big(\sum_yv_y/T\big)=F\big(\sum_yv_y\big).
\]
The left side is the last-direction fiber energy (singleton terms vanish); the right side is \(n^p-\sum_j n_j^p\). Addition proves the claim. If the last coordinate varies, \(F(\sum v_y)>0\); equality requires a fiber with positive \(g\), and the first inequality is strict unless its \(T_y=T\). Hence equality then requires every point in that fiber. If the last coordinate is constant, use the equality case of induction. Taking the limit as \(p\downarrow1\) after division by \(p-1\) also proves \(\sum_L m_L\ln m_L\le n\ln n\).

Apply this to \(X=a(P)\). A one-coordinate edge is contained in exactly one coordinate fiber, whose physical points are a translate of a subset of the corresponding label image. Standard planar unit-distance incidence bounds give \(O(m^{4/3})\) edges per planar fiber; since \(m\ge2\), \(m^{4/3}\le (1-2^{-1/3})^{-1}(m^{4/3}-m)\). Sum the energy inequality. In a line, each vertex has at most two unit neighbors, so at most \(m\) edges, and \(m\le m\ln m/\ln2\). Sum the entropy inequality. This proves both one-coordinate bounds without an \(r\) or logarithmic loss for the planar case.

Finally, the standard equal-radius point-sphere incidence bound in three dimensions gives \(I_1(P,H)=O((nM)^{3/4}+n+M)\), and \(U(H)=O(M^{3/2})\). These hold without a no-four condition on the ghost set. For the former, distinct equal-radius spheres have at most two common intersection points for each triple; three distinct points lie on at most two such spheres. The equal-radius sphere family satisfies the bounded-multiplicity three-degrees-of-freedom hypotheses of J. Zahl, *An improved bound on the number of point-surface incidences in three dimensions*, Contrib. Discrete Math. 8 (2013), 100–121, specialized to unit spheres. The latter follows from the same bound. Combining proves the theorem.

## Scope, comparison, and remaining target

The midpoint observation is A64's. A11's [rectangle-hole localization](rectangle-hole-localization-agent11.md) counts missing entries in horizontal-by-height products and uses repeated differences / GAP boundary. The ghost injection is an alternative: it applies to arbitrary alphabets and orthogonal cuts, with no dense height progression or bound on the number of horizontal fibers. For a product with \(a\asymp n^{9/10}\) horizontal fibers, \(b\asymp n^{1/10}\) heights and \(M=O(n^{7/9})\), the older elementary \(O(aM)\) estimate alone does not give the sharp exponent. A127's [orthogonal component core reduction](orthogonal-component-core-agent127.md) and [collision/height work](collision-and-height-agent127.md) use arithmetic and core bounds. The present theorem covers arbitrarily many planar label images by a separate small-*physical-completion-defect* hypothesis and a log-free fiber summation; it also applies to cut edges whose individual displacements are not pairwise orthogonal. No claim is made that arbitrary configurations have small completions, or that generic additive representations give nontrivial cuts. The strict circle-incidence universality constructions in A110 preclude treating additive genericity itself as sufficient.

The next concrete problem is to bound the size of a common ghost completion for a high-unit-density graph, or prove that a large fraction of edges admit useful cuts with a small completion, rather than assuming it. The theorem establishes only a structured-regime upper bound for \(U\), not the global restricted exponent or any result-count increment.

## Reproducibility

The exact integer checker exhausts binary boxes through four labels for the fiber inequalities and checks all eligible subsets of several integer-scaled product examples, including a non-pairwise-orthogonal cut and a noninjective full-product map. It uses integer cube-root brackets for \(p=4/3\), exact integer power products for the entropy inequality, and exact dot products/midpoint sums for the ghost charge. These checks are illustrations, not the proof.
