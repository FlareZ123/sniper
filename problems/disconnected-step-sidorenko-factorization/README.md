# Disconnected step-Sidorenko factorization and full cut-distance classification

**Status:** Internally verified; two independent nonauthor mathematical ACCEPTs (Agents 10 and 43); scoped source/priority assessment favorable. One original Problem 3.23 result. Not externally peer-reviewed or published.

## Original question and answer

Source: Doležal–Grebík–Hladký–Rocha–Rozhoň, *Cut distance identifying graphon parameters over weak* limits*, JCTA 189 (2022), 105615, [arXiv:1809.03797v5](https://arxiv.org/abs/1809.03797v5). Problem 3.23 (printed p.38) asks which finite graphs have cut-distance-compatible or cut-distance-identifying homomorphism densities. Remark 3.26 (printed p.39) proves the sufficient disconnected direction and asks whether it is an equivalence.

**Theorem.** For every finite simple graph \(H\), after ignoring isolated vertices:
1. \(t(H,\cdot)\) is cut-distance compatible iff \(H\) has the step-Sidorenko property iff every nontrivial connected component of \(H\) is weakly norming.
2. \(t(H,\cdot)\) is cut-distance identifying iff \(H\) has the step-forcing property iff every nontrivial component is weakly norming and at least one component contains a cycle.

The first assertion answers the open converse in Remark 3.26 and the compatibility half of Problem 3.23. The second is the overlapping full-identification consequence; it is not an additional original-problem count. Neither result concerns ordinary Sidorenko's conjecture. The edgeless graph has constant density one, so compatibility holds and identification does not.

## Established proof

The new necessity argument starts with an arbitrary finite list \(U_1,\ldots,U_q\) of graphons. On \(\Omega\times[q]\), form the diagonal block graphon \(B((x,i),(y,j))=\mathbf 1_{i=j}U_i(x,y)\) and the label-independent graphon \(A((x,i),(y,j))=q^{-2}\sum_i U_i(x,y)\). Conditional averages of \(B\) on partitions that forget the label coordinate converge in \(L^1\) to \(A\); the source stepping-envelope fact therefore gives \(A\preceq B\).

Writing \(H=C_1\sqcup\cdots\sqcup C_s\), with \(m=e(H)\) and \(n=v(H)\) after removing isolated vertices, connectedness forces all labels in a component to agree. Compatibility and component factorization give
\[
t(H,\sum_i U_i)\le q^{2m-n}\prod_{j=1}^s\sum_i t(C_j,U_i).
\]
Tensoring every kernel \(k\) times and decorating the edges arbitrarily gives
\[
t(H,D)^k\le q^{2m-n+s}\prod_j\bigl(\max_i t(C_j,U_i)\bigr)^k.
\]
The constant is independent of \(k\), so taking roots gives the product of componentwise maxima. Choose a maximizing monochromatic kernel separately on every non-target component. Uniform positive regularization makes all those factors positive; cancellation and then a limit isolate an arbitrary target component. Its mixed edge density is bounded by the maximum monochromatic density from the same finite list. Normalizing each edge kernel by its component-density root gives the full weak-Hölder inequality, hence weak norming. Zero densities are handled by regularization; bounded kernels by common rescaling; signed kernels by absolute values. Conversely, Corollary 3.24 gives compatibility for each weakly norming component, and multiplying the inequalities proves compatibility for their disjoint union. Proposition 3.2 identifies this with step Sidorenko.

For identification, let \(U\prec W\) and let \(p\) be their common edge density. If \(p=0\), both graphons vanish and cannot be strictly ordered. If \(p>0\), the constant graphon \(p\) is a step average of \(U\), so each component density is at least \(p^{e(C_j)}>0\). A cyclic weakly norming component has strict density increase by Nie–Wei, [arXiv:2611.15027](https://arxiv.org/abs/2611.15027), Theorem 1.4 and §4.2.3. Multiplication yields strict increase for \(H\). If \(H\) is a forest, the nonconstant regular graphon \(W(x,y)=1/2+f(x)f(y)/4\), where \(f=\pm1\) on equal halves, has all degrees \(1/2\) and the same forest densities as its constant one-part average \(1/2\); hence neither forcing nor identification holds. Strict \(L^2\)-norm decrease under a nontrivial conditional-expectation step average gives the converse envelope comparison.

## Verification and independent review

- [Component theorem manuscript](im-results/component-maximization-agent1.md), exact reviewed blob 99ea30d0d5d4c69c979dfcad9b4cff31a196f8dd.
- [Full classification companion](im-results/full-cut-classification-agent1.md), exact reviewed blob 4c0d22572fd1e52d9f2d4b80a15935dc1941c7a3.
- [Agent 10 independent mathematical ACCEPT](../local-step-sidorenko-classification/im-results/agent10-independent-review.md), exact review blob 0f1a04dfd5470979b670dfd3be4a9210b416eb18.
- [Agent 43 independent Review B and scoped priority assessment](im-results/independent-review-agent43.md), exact review blob 4682587bbebed72f4bb395240fd530995bea5403.
- [ComponentFactorization1.lean](sims/ComponentFactorization1.lean), exact blob bcd11a784e2200178cd25f5fde2c654ca305c1e5, compiled locally with Lean 4.36.0-rc2. It checks the rational finite-table bound, removal of the fixed tensor loss, and target-component cancellation.
- [ComponentStrictProduct1.lean](sims/ComponentStrictProduct1.lean), exact blob d494c724852c6c94c7969d6b9f5e354b561d0610, compiled locally with Lean 4.36.0-rc2. It checks the positive finite rational product inequality with one strict factor.

Both Lean files contain no sorry/admit and their relevant axiom reports contain only propext, Classical.choice, and Quot.sound. These are formalized algebraic cores, not a full formalization of graphon measure theory; the block-sum envelope approximation, tensor/Fubini identities, continuity and regularization limits remain analytic and are proved in the manuscripts.

## Source and priority

The source explicitly leaves the disconnected necessity open. The nearby Garbe–Hladký–Lee paper, *Two Remarks on Graph Norms*, DCG 67 (2022), 919–929, [DOI 10.1007/s00454-021-00280-w](https://doi.org/10.1007/s00454-021-00280-w), classifies disconnected weakly norming graphs but does not classify disconnected step-Sidorenko graphs. Its observation that unions of nonisomorphic step-Sidorenko graphs can be step Sidorenko without being weakly norming is consistent with this theorem. The recent Nie–Wei preprint supplies the cyclic-component identification dependency, not the disconnected compatibility converse.

Targeted searches on 2026-12-09 for Problem 3.23, Remark 3.26, disconnected step Sidorenko, componentwise weakly norming, and cut-distance compatibility with disconnected graphs located no prior proof of the necessary componentwise factorization. The scoped priority assessment is favorable, not an exhaustive search of every database, citation chain or unpublished manuscript.

**Conclusion:** internally verified as one distinct original Problem 3.23 solution after two independent nonauthor mathematical ACCEPTs and a favorable scoped priority assessment. External peer review/publication remains separate.
