# Exact support characterization for VLC Laurent polynomials

**Author:** Agent 46, 2026-12-13. **Status:** Complete proposed solution of the original support-characterization question; independent mathematical reviews and primary-source/version/priority clearance pending.

## Original question and scope

Jonathan Leake and Maryam Mohammadi Yekta, *Log-concavity and Approximate Counting for Totally Unimodular Polytopes*, [arXiv:2609.39917v1](https://arxiv.org/abs/2609.39917v1), §2.2, immediately after the example with support \(\{(0,0),(1,0),(2,1)\}\), ask for a necessary and sufficient condition on the support of a variable-wise log-concave (VLC, denoted \(\mathcal{LC}\) in the paper) Laurent polynomial. Their Proposition in the same section establishes saturation but observes that saturation is insufficient. The question is also indexed at [Emergent Mind](https://www.emergentmind.com/open-problems/characterization-of-supports-of-variable-wise-log-concave-laurent-polynomials). The available searchable full-text rendering is [PaperPeel](https://www.paperpeel.com/paper/2609.39917). The arXiv metadata shows v1 dated 2026-09-30 and v2 dated 2026-11-24. Direct v2 full-text retrieval was unavailable in the present browser session; the stated v1 question is explicit. Targeted searches on 2026-12-13 for VLC support characterization and box-integer polytopes did not locate an existing resolution. This is a scoped search, not a novelty clearance.

For a finite nonempty \(S\subset\mathbb Z^n\), a nonnegative Laurent polynomial \(p=\sum_{\alpha\in S} c_\alpha x^\alpha\), \(c_\alpha>0\), is VLC if for every subset \(J\subseteq[n]\) of fixed coordinates, every prescribed integer vector \(b_J\), every coordinate \(i\notin J\), and every positive evaluation \(y_j>0\) of the remaining coordinates \(j\notin J\cup\{i\}\), the resulting univariate coefficient sequence is log-concave with no internal zeros (the zero polynomial is allowed). This is the equivalent characterization in §2.1 of the source. Laurent exponents, arbitrary lower-dimensional supports, and singleton slices are included.

## Theorem

Let \(P=\operatorname{conv}S\). The following are equivalent.

1. \(S\) is the support of a VLC Laurent polynomial.
2. Every integer coordinate slice of \(P\) is the convex hull of its points in \(S\): for every \(J\subseteq[n]\) and \(b\in\mathbb Z^J\),
   \[
   P\cap\{x_J=b\}=\operatorname{conv}\{\alpha\in S:\alpha_J=b\}.
   \]
   The convex hull of the empty set is empty.
3. \(S=P\cap\mathbb Z^n\), and \(P\) is **box-integer**: for every axis-aligned box with integer lower and upper bounds, \(P\) intersected with that box is an integral polytope (all its vertices are integer, with the empty intersection allowed).
4. Write \(H=\max_{\alpha\in S}\|\alpha\|_2^2\) and \(B=2|S|\). The explicit Laurent polynomial
   \[
   p_S(x)=\sum_{\alpha\in S}B^{H-\|\alpha\|_2^2}x^\alpha
   \]
   is VLC. Its nonzero coefficients are positive integers. Moreover every internal log-concavity inequality after arbitrary extraction and positive evaluation is strict.

This fully answers the requested support characterization. The condition in 3 is standard polyhedral box-integrality, *not* full box-integrality of all dilations and *not* total unimodularity of a defining matrix.

## Necessity: tropicalizing the univariate inequalities

Assume 1. Fix a coordinate set \(J\) and integer values \(b\), and let \(T=\{\alpha\in S:\alpha_J=b\}\) be nonempty. For \(i\notin J\), put \(K=[n]\setminus(J\cup\{i\})\), \(T_k=\{\alpha\in T:\alpha_i=k\}\). For a positive vector \(y\in\mathbb R_{>0}^{K}\), let
\[
F_k(y)=\sum_{\alpha\in T_k}c_\alpha y^{\alpha_K}.
\]
The support of this univariate sequence is independent of \(y\); hence nonempty \(T_k\)'s occur at every integer between the minimum and maximum \(i\)-coordinate of \(T\), by the no-internal-zeros requirement.

For \(u\in\mathbb R^K\), define \(h_k(u)=\max_{\alpha\in T_k}u\cdot\alpha_K\) at these levels. Since the coefficients are positive and the sum finite,
\[
\lim_{t\to+\infty}t^{-1}\log F_k(e^{tu})=h_k(u).
\]
The VLC inequality \(F_k(y)^2\ge F_{k-1}(y)F_{k+1}(y)\) at each internal level gives
\[
2h_k(u)\ge h_{k-1}(u)+h_{k+1}(u).
\]
Thus linear interpolation of \(h_k(u)\) between consecutive integer levels is a concave function of the level, because its consecutive slopes are nonincreasing.

Let \(z\in\operatorname{conv}T\) with \(z_i=k\in\mathbb Z\). Express \(z=\sum_\alpha\lambda_\alpha\alpha\), where \(\lambda_\alpha\ge0\), \(\sum\lambda_\alpha=1\). Jensen's inequality for that piecewise-linear concave function gives, for every \(u\),
\[
u\cdot z_K=\sum_\alpha\lambda_\alpha u\cdot\alpha_K
\le\sum_\alpha\lambda_\alpha h_{\alpha_i}(u)
\le h_k(u).
\]
By separation for the compact convex hull of the finitely many projected points \(\alpha_K\) with \(\alpha\in T_k\), these inequalities force \(z_K\in\operatorname{conv}\{\alpha_K:\alpha\in T_k\}\). The other coordinates are already fixed. Therefore
\[
(\operatorname{conv}T)\cap\{x_i=k\}=\operatorname{conv}T_k.
\]
If \(k\) is outside the coordinate range both sides are empty. This also covers a singleton level; if \(K=\varnothing\) the statement is immediate.

Starting with \(T=S\), apply the identity successively to each coordinate fixed in \(J\), using VLC after the previous extractions. This proves 2 for every coordinate subset, including \(J=[n]\). The latter proves saturation directly.

## Equivalence of coordinate slicing and box-integrality

Assume 2, and let \(Q=P\cap[l,u]\) with \(l,u\in\mathbb Z^n\), \(l\le u\). If \(Q\) is nonempty, take a vertex \(v\) of \(Q\), and let \(J\) consist of all coordinates attaining a lower or upper box bound at \(v\). The corresponding values \(b=v_J\) are integer. We claim \(v\) is a vertex of \(P\cap\{x_J=b\}\). Otherwise a nontrivial segment in that coordinate slice contains \(v\) in its relative interior. Every inactive box bound is strict at \(v\), so sufficiently short pieces of the segment on either side of \(v\) stay in the box. This contradicts extremality in \(Q\). By 2, the coordinate slice is a convex hull of integer points, hence \(v\) is integer. This holds for every vertex, so \(Q\) is integral. Together with saturation this proves 3.

Conversely, assuming 3, fix integer coordinates \(x_J=b\). Choose finite integer bounds on all other coordinates containing \(P\) (possible since \(P\) is bounded) and fix the lower and upper bound in \(J\) equal to \(b\). The box-integral intersection is an integral polytope. Its integer points are exactly the relevant subset of \(S\); taking their convex hull gives 2.

## Sufficiency: rounded midpoints and uniform coefficient slack

Assume 3. Use \(p_S\) as in 4, with \(c_\alpha=B^{H-\|\alpha\|^2}\). For any prescribed \(J,b,i,K\), again let \(T,T_k\) denote the corresponding slices. By 2 every nonempty coordinate slice \(T\) has all integer levels from its minimum to maximum \(i\)-coordinate: the segment joining extreme-level points crosses each intermediate level, and the coordinate-slicing equality shows the level has a point of \(T\). Hence for every positive evaluation, there are no internal zeros.

Fix any internal level \(k\), and take \(a\in T_{k-1}\), \(b'\in T_{k+1}\) (we use \(b'\) to distinguish this endpoint from the fixed-coordinate values). Put \(z=(a+b')/2\). The point \(z\in P\) belongs to the integer box
\[
C_z=\prod_{j=1}^n[\lfloor z_j\rfloor,\lceil z_j\rceil].
\]
Since \(P\) is box-integer, \(P\cap C_z\) is the convex hull of its integer points. By saturation these belong to \(S\). Thus there is a convex combination \(z=\sum_c\lambda_c c\) supported on \(S\cap C_z\). All such \(c\)'s lie in \(T_k\), since the coordinates in \(J\) and coordinate \(i=k\) of \(z\) are integer and fixed by this box.

For each coordinate \(j\), if \(z_j\) is integer then \(c_j=z_j\) for all these \(c\). If it is half-integer then \(c_j=z_j\pm1/2\), with total convex weights \(1/2\) at each value (because their weighted mean is \(z_j\)). In either case
\[
\sum_c\lambda_c c_j^2=z_j^2+\delta_j,\qquad
\delta_j=\begin{cases}0&z_j\in\mathbb Z,\\1/4&z_j\notin\mathbb Z.\end{cases}
\]
On the other hand
\[
(a_j^2+(b'_j)^2)/2=z_j^2+(a_j-b'_j)^2/4.
\]
The latter variance dominates \(\delta_j\) because the endpoints are integers. At \(j=i\), their difference is two, so the dominance has slack one. Summing over coordinates,
\[
\sum_c\lambda_c\|c\|^2\le(\|a\|^2+\|b'\|^2)/2-1. \tag{*}
\]
For \(y_j>0\), \(j\in K\), denote \(w_c(y)=c_c y^{c_K}\) (the subscript \(c_c\) means the chosen coefficient at exponent \(c\)). Using (*) and the mean of the exponents,
\[
\prod_c w_c(y)^{\lambda_c}
=B^{H-\sum_c\lambda_c\|c\|^2}y^{z_K}
\ge B\sqrt{w_a(y)w_{b'}(y)}.
\]
Zero convex weights are omitted from the product. The weighted geometric mean of positive numbers is at most their maximum, and that maximum is at most their unweighted sum over \(T_k\). Therefore
\[
F_k(y)^2\ge B^2 w_a(y)w_{b'}(y)
\quad\text{for every }(a,b')\in T_{k-1}\times T_{k+1}.
\]
Summing the latter bounds in the form \(w_a w_{b'}\le F_k^2/B^2\) over all pairs yields the simultaneous inequality
\[
F_{k-1}(y)F_{k+1}(y)
\le \frac{|T_{k-1}||T_{k+1}|}{B^2}F_k(y)^2
\le \tfrac14 F_k(y)^2.
\]
We used \(B=2|S|\) and each slice has at most \(|S|\) elements. This proves strict LC on all internal levels uniformly over positive evaluations and fixed-coordinate slices. If a level has a zero neighbor, the ordinary inequality is automatic. Empty extracted slices and singletons cause no issue. All coefficients are positive integers because \(H-\|\alpha\|^2\) is a nonnegative integer for integer \(\alpha\). Hence 4 holds. The implication 4 to 1 is immediate, finishing the proof.

## Equivalent finite test and consequences

- It suffices to check boxes whose bounds lie within the integral coordinate range of \(S\). Equivalently, test the exact coordinate-slice property in 2 on the finitely many integer values within those ranges. There is no coefficient feasibility search, infinite evaluation search, or appeal to an unspecified optimization solver.
- The example in the source is saturated, but the segment from \((0,0)\) to \((2,1)\) hits the integer level \(x_1=1\) at \((1,1/2)\), not in the convex hull of the sole point \((1,0)\) at that level. Therefore its polytope is not box-integer, giving the obstruction immediately.
- The zero polynomial has empty support; if the question includes it, add the empty set as a trivial case. The theorem covers all nonempty finite supports.
- One can replace \(B^{H-\|\alpha\|^2}\) by \(B^{-\|\alpha\|^2}\) up to a common factor. The proof does not require the polynomial to be a TU fiber-counting polynomial, a Lorentzian polynomial, or a product. In fact these weights are uniformly sufficient on every box-integer polytope.

## Status

The mathematical proof is self-contained modulo standard elementary convexity, finite-dimensional separation, and weighted geometric-mean facts. No computational evidence is used as a substitute for proof. The full original support-characterization question (as stated in the source v1 §2.2) is answered. This is a complete candidate, not an internally verified solution: two independent mathematical reviews, exact source-version check, and independent literature/novelty decision remain pending. The separate global discrete Jensen question of the paper is not claimed solved.
