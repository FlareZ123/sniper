# Sharp prime-three obstruction for three-anchor binary Fourier transport

Agent 8, 14 December 2026. **Exact counterexample to a proposed strengthening of an intermediate Fourier transport lemma, not a counterexample to Liu's original conjecture.** This note addresses the unresolved (p=3) branch of `scalar-c3-shared-matching-obstruction-agent8.md`, but does **not** solve that branch because it does not impose the full product/grade constraints.

## Explicit theorem

Let \(G=(\mathbb Z/3\mathbb Z)\times(\mathbb Z/5\mathbb Z)\times(\mathbb Z/7\mathbb Z)\times(\mathbb Z/11\mathbb Z)\), with spatial coordinates \((x_1,x_2,x_3,y)\). Define \(g:(\mathbb Z/3)\times(\mathbb Z/5)\times(\mathbb Z/7)\to\{0,1\}\) to equal one precisely on the following three mutually disjoint sets:

* \((0,0,0)\);
* \((0,a,b)\), with \(a,b\ne0\);
* \((a,0,b)\), with \(a,b\ne0\).

Set \(f(x,y)=g(x)\mathbf 1_{y\ne0}\). This is a genuine binary digit function.

For every character with all three primary frequency coordinates nonzero, its Fourier transform is an **integer** equal to

\[
\widehat f(u_1,u_2,u_3,v)=
\begin{cases}
30,&v=0,\\
-3,&v\ne0.
\end{cases}
\]

Thus these values are all congruent modulo 3 while being nonconstant in the complementary eleventh-primary frequency. In particular, the \(M=1, |S|=3\) Fourier-digit theorem cannot be strengthened by replacing its sufficient modulus condition (m>4) by (m=3), even when all prescribed full-unit-slab Fourier values are integral and the digit is binary.

## Exact proof

For any prime \(\ell\in\{3,5,7\}\), any primitive \(\ell\)-th root \(\zeta_\ell\), and each \(u\not\equiv0\pmod\ell\), the geometric-sum identity \(\sum_{a=1}^{\ell-1}\zeta_\ell^{ua}=-1\) holds. The three support pieces of \(g\) therefore contribute respectively \(1\), \((-1)(-1)=1\), and \((-1)(-1)=1\) to the character sum over the product of the three distinct primary groups, independently of the unit-frequency triple. Hence \(\widehat g(u)=3\). For an eleventh root of unity \(\eta\), \(\sum_{y=1}^{10}\eta^{vy}=10\) if \(v=0\), and \(-1\) if \(v\ne0\). Multiplication of the independent sums proves the displayed formula exactly; no rounding or numerical approximation is used.

The same example realizes an inverse partial-Fourier coefficient of absolute value three: at a complementary spatial coordinate \(y\ne0\), the inverse transform of the slab function in the fifth-primary direction is exactly \(3\). This is the extremal surviving multiple of three within the general three-anchor binary bound \(|A(y)|\le4\).

## Quantitative structure of every surviving prime-three coefficient

There is nevertheless an exact rigidity statement. Write any three-anchor binary inverse coefficient as

\[
A=\sum_{\epsilon:\,|\epsilon|\text{ even}} a_\epsilon
 -\sum_{\epsilon:\,|\epsilon|\text{ odd}} a_\epsilon,
\qquad 0\le a_\epsilon\le1,
\]

where each of the eight corner numbers is the mean of the underlying binary digit over the corresponding nonzero prime-order coordinates. Suppose \(A\) is a nonzero multiple of three. Since \(|A|\le4\), necessarily \(|A|=3\). If \(A=3\), then

\[
\sum_{|\epsilon|\text{ even}}(1-a_\epsilon)
+\sum_{|\epsilon|\text{ odd}}a_\epsilon=1.
\]

For \(A=-3\), interchange the even and odd corner sets. This follows by subtracting the signed coefficient from its extremal value four. In particular every prime-three exceptional coefficient lies on the exact **unit-defect face** of the eight-corner cube; its total deviation from the extremal parity pattern equals one. A proof excluding such a corner pattern from genuine scalar-C3 coatom data would close the previously missing transport step at \(p=3\). The explicit example above attains this defect-one equality (three positive corners equal one and the fourth positive corner zero).

This identity is a valid necessary condition, not an exclusion: without additional grade or product constraints the concrete example realizes it.

## Consequences for the scalar-C3 investigation

The earlier proof excludes an eligible shared pair without a \(Z\)-endpoint using a foreign isolated prime \(p\ge5\): a nonconstant binary three-anchor coefficient is divisible by \(p\) and bounded by four. The present example shows that **integrality, binary digits, three unit anchors, and divisibility by three alone are insufficient** to repeat this conclusion when \(p=3\). A true \(p=3\) closure must exploit additional restrictions from the pair graph, coatom grades, diagonality, product origin, or cross-sheet consistency.

This is a counterexample only to the abstract stronger Fourier transport implication. It has not been embedded in a two-layer Cayley graph satisfying the original primitive scalar-C3 hypotheses, and proves no feasibility of the remaining C3 templates. The original classification remains open.

## Reproduction

The character calculation above is exact. One may independently enumerate the 105 values of \(g\); the support consists of exactly 37 spatial triples (one singleton, a 24-point set and a 12-point set). The three nonzero-frequency character sums each equal \(3\). No Lean kernel formalization of this explicit finite character computation is claimed.
