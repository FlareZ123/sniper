# Exact dense-caterpillar PS4 valuation and leading coefficient

**Status: established partial theorem; Lean-checked core inequalities; exact transfer-DP and leading-coefficient formula tests reproducible.** This is a partial theorem for the fourth principal specialization, not a reconstruction theorem.

## Statement

Let a caterpillar have \(s\geq 4\) non-leaf spine vertices, with at least two leaves attached to every spine vertex. In
\[
F_4(q)=[t^4]Z_T(1,q,q^2,q^3,0,\ldots;t),
\]
the valuation is exactly
\[
\operatorname{val}(F_4)=s+\lfloor s/2\rfloor+1.
\]
The lower bound is the block-cost argument below. For equality, colour the spine \(1,2,1,3,1,2,1,2,\ldots\), putting colour 1 at every odd position, colour 3 at the second even position, and colour 2 at every other even position; colour every leaf 0. This is a proper surjective four-colouring and its weight is \(s+\lfloor s/2\rfloor+1\). Thus the first nonzero coefficient has a precisely determined degree throughout this dense-leaf regime. This strengthens the earlier universal \(s+3\) lower bound. For \(s=4\), it gives valuation 7; for \(s=6\), it gives valuation 10, agreeing with the exact transfer-DP result for leaf vector \((2,2,2,2,2,2)\).
## Proof

Write the spine colours as (c_1,\ldots,c_s\in\{0,1,2,3\}), and let (y_{ij}\in\{0,1,2,3\}) be the colours on the (L_i\geq2) leaves attached at spine position (i). Properness gives (y_{ij}\ne c_i), and adjacent spine colours differ.

Put
\[
e(a)=\begin{cases}0&a=0,1,\\a-1&a=2,3,\end{cases}
\qquad
w(a)=\begin{cases}0&a=1,\\1&a=0,2,\\2&a=3.\end{cases}
\]
For each block consisting of its spine vertex and its leaves, we have
\[
1+w(c_i)+\sum_j e(y_{ij})\leq c_i+\sum_j y_{ij}. \tag{1}
\]
If (c_i=0), every leaf colour is positive, so
\(\sum_j y_{ij}=L_i+\sum_j e(y_{ij})\), and (L_i\geq2) proves (1). If (c_i=1,2,3), then (1+w(c_i)=c_i) and (e(y)\leq y), which proves (1).

Let (m=|\{i:c_i\ne1\}|). We have \(\sum_iw(c_i)\geq m\), with a strict extra unit if some spine colour is 3. If no spine colour is 3, surjectivity forces a leaf of colour 3; its excess is (e(3)=2). Thus in either case
\[
\sum_iw(c_i)+\sum_{i,j}e(y_{ij})\geq m+1. \tag{2}
\]
Summing (1) and applying (2), the total colour weight is at least (s+m+1).

Finally, the spine is a path and adjacent spine colours differ. Hence colour 1 occurs at no two adjacent positions, so it occupies at most \(\lceil s/2\rceil\) positions. Therefore (m\geq\lfloor s/2\rfloor), proving the claim.

The proof uses only the existence of colour 3 from surjectivity; it does not need a separate count of colour 2. It also does not assume the leaf colours are distinct or that the leaves are distinguishable beyond their vertex positions.

## Formal and computational evidence

- `CrossSpineLowerBound6.lean` proves, with Lean's kernel and no extra axioms, the path packing inequality (m\geq\lfloor s/2\rfloor), the spine-cost/excess inequalities, and the per-block inequality (1).
- `cross_spine_density_bound_agent6.cpp` reuses the exact transfer DP already checked against direct (4^n) colouring enumeration. It enumerates every reversal-canonical positive leaf vector through total order 22 and now rejects any dense case (s\geq6, L_i\geq2) whose computed valuation violates the stronger bound. This finite regression is supporting evidence, not the proof.
- The previous exact DP regression remains: 14,466 canonical positive-leaf caterpillars of orders 6–22; direct colouring oracle on nine small instances; the six-spine valuations 9 for all ones and 10 for all twos; and the leading-two-coefficient collision at order 75.

## Leading coefficient: exact minimum-vertex-cover formula

The equality cases in the valuation proof give an explicit formula for the first nonzero coefficient. Write \(L_i\) for the number of leaves at spine position \(i\), and \(b_i=\mathbf 1_{\{L_i=2\}}\). Let \(\mathcal V_s\) be the family of minimum vertex covers of the path \(P_s\), each of size \(m=\lfloor s/2\rfloor\). For \(S\in\mathcal V_s\) and \(p\in S\), let \(N(S,p;b)\) be the number of maps
\[
\phi:S\setminus\{p\}\longrightarrow\{0,2\}
\]
such that:
1. \(\phi(i)=0\) is allowed only when \(b_i=1\);
2. \(\phi(i)\ne\phi(i+1)\) whenever \(i,i+1\in S\setminus\{p\}\);
3. at least one value of \(\phi\) is 2 (to ensure that colour 2 occurs).

Then
\[
[q^{s+\lfloor s/2\rfloor+1}]F_4(q)
=
\sum_{S\in\mathcal V_s}\ \sum_{p\in S}N(S,p;b). \tag{3}
\]
In particular, the leading coefficient depends on the leaf vector only through the positions having exactly two leaves; it is insensitive to the actual values \(L_i\ge3\).

**Equality-case proof.** In a colouring attaining the minimum degree, equality must hold in every block inequality and in the two global lower bounds. Thus exactly \(m\) spine positions have colour different from 1, so they form a minimum vertex cover \(S\). Exactly one of these positions has colour 3: a spine 3 supplies the single extra unit, whereas a leaf 3 would contribute excess 2 and overshoot the minimum. No leaf can have colour 2 or 3. At a positive spine colour, equality in \(e(y)\le y\) forces every attached leaf to have colour 0. At a zero spine colour, equality in the block inequality forces \(L_i=2\), and the two leaves must both have colour 1. The remaining non-1 spine positions have colour 0 or 2; adjacent such positions must differ, and colour 2 must occur. Conversely every choice counted by the right side of (3) gives exactly one proper surjective colouring of minimum weight. This proves (3).


Two extreme binary patterns simplify further.

- If every \(L_i\ge3\), then \(b_i=0\) everywhere, so every map \(\phi\) is forced to be identically 2. The condition is that \(S\setminus\{p\}\) be independent. Counting the two bipartition orientations of the path components after deleting \(p\) gives the closed form
\[
[q^d]F_4(q)=
\begin{cases}
2s-2,&s\text{ even},\\
(s-1)/2,&s\text{ odd}.
\end{cases}
\]
- If every \(L_i=2\), then every 0/2 assignment is allowed. The induced graph \(H=P_s[S\setminus\{p\}]\) is a disjoint union of paths, with say \(c(S,p)\) nonempty components. It has \(2^{c(S,p)}\) proper 2-colourings. If \(H\) has an edge, every proper 2-colouring already uses both 0 and 2; if \(H\) is edgeless, the all-zero assignment must be excluded. Thus
\[
[q^d]F_4(q)=\sum_{S\in\mathcal V_s}\sum_{p\in S}
\left(2^{c(S,p)}-\mathbf 1_{\{H\text{ is edgeless}\}}\right).
\]
The transfer-DP values for \(s=6,7,8,9\) are respectively \(34,9,122,28\) when all \(L_i=2\), and \(10,3,14,4\) when all \(L_i\ge3\).

The formula is a useful same-spine invariant, but not a complete reconstruction invariant. For example, the exact transfer DP finds only 13 distinct leading coefficients among the 64 binary leaf vectors in spine length 6, so collisions remain even before allowing leaf counts greater than 3.

**Reproducibility.** The script leading_coefficient_formula_agent6.py independently compares the minimum-vertex-cover formula with a transfer DP for 1,060 cases: every binary leaf vector for \(4\le s\le9\), plus 25 seeded random vectors with leaf counts in \(\{2,\ldots,6\}\) for each spine length. All comparisons pass. The script is supporting finite evidence; equation (3) is proved by the equality-case classification above.

## Scope and next obligations

Within the dense class, the exact valuation is strictly increasing in s, so PS4 distinguishes any two such caterpillars with different spine lengths. This is a genuine cross-spine separation theorem, not a full reconstruction theorem: comparisons at the same spine length still require leaf-count information, and comparisons involving a spine position with only one leaf are outside this result. The zero-bearing families and unrestricted cross-spine reconstruction remain open. Next, determine whether the block-cost argument can be iterated using the number and spacing of leaf-count-one positions, and derive a second independent low-degree statistic that controls the remaining excess. Do not infer a full reconstruction result or change the original solution count.
