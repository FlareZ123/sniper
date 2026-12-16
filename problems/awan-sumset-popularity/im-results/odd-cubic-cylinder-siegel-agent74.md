# Uniform Thue–Mahler reduction conditional on binary cubic-plus-linear structure

**Status:** a rigorous arithmetic lemma for the residual two-form factor, conditional on verifying that the whole factor has the required two-form structure and rank two on the variables being counted. If those hypotheses hold, the local fixed-\(\rho\) cubic point-count loss can be removed. This is not yet a globally verified solution of Awan Q1.

## 1. Structural input from the existing investigation

The structural reduction needed here is **not yet established for odd n**. In [A123](centered-kernel-agent123.md), Theorem B assumes even n. Its separate odd-n paragraph gives only a necessary condition on the lowest-total-degree linear piece of a coprime-leading odd-degree factor; it does not show that the full factor has only total-degree 3 and 1 pieces. The parity of the centered polynomial P(T,z) does not repair this: the level polynomial P(T,z)-D is not odd under (T,z)->(-T,-z) when D is nonzero. A50's residual branch supplies a two-form cylinder, but that alone does not remove possible quadratic/constant terms in the two quotient coordinates. A simple witness shows why parity alone is insufficient: let f(t)=t^3+t^2+1 and g(t)=t^2-t-1. The rational-root test makes f irreducible over Q, while f(t)g(t)=t^5-2t^3-t-1. Hence P(t)=t^5-2t^3-t is odd, but P(t)-1 has the irreducible cubic factor f with a nonzero quadratic term. This is not an Awan-level counterexample; it shows only that oddness plus a nonzero level shift cannot supply the missing factor-shape theorem. Therefore the representation below is an **additional hypothesis** for odd n, not a consequence currently proved by A123/A50. The arithmetic lemma remains valid whenever this exact shape is independently established.

**Reducible-leading caveat.** The Thue–Mahler argument above covers the irreducible homogeneous-cubic case. A reducible binary leading cubic does not, by itself, make the affine cubic reducible or rational. For instance, \(xy(x+y)+x+2y=0\) has reducible leading part but projective closure \(XY(X+Y)+Z^2(X+2Y)=0\), a smooth plane cubic. Thus the reducible-leading branch requires an additional Awan-specific alignment/degeneracy argument or a separate integral-point estimate; factoring the leading form alone does not justify divisor bounds.

**Variable-scope condition.** The two-form assertion must apply to the whole factor, not merely its leading cubic, and the two forms' linear parts must remain independent on the variables being counted. If an auxiliary threshold \(T\) is fixed, the quotient coordinates \(X=L_1(T_0,z)\), \(Y=L_2(T_0,z)\) are affine in \(z\). This is harmless: in \((X,Y)\) the equation is still the same binary cubic-plus-linear equation, and clearing denominators puts the image of integer \(z\) inside an affine sublattice of \(\mathbb Z^2\). But if the two \(z\)-linear parts become dependent after fixing \(T\), the rank-two fiber bound does not follow; that branch needs separate treatment.

## 2. General binary-form-plus-linear lemma

The argument works in every fixed degree \(r\ge3\), not just degree three.

Let \(F\in\mathbb Z[X,Y]\) be an irreducible homogeneous binary form of degree \(r\ge3\), and let \(L\in\mathbb Z[X,Y]\) be a nonzero linear form. A unimodular change of variables sends \(L\) to \(cY\), with \(c\ne0\). Write the transformed form as
\[
F(X,Y)=A X^r+Y\,G(X,Y).
\]
Irreducibility implies \(A\ne0\), since otherwise \(Y\) divides \(F\).

**Lemma.** For every \(\varepsilon>0\),
\[
\#\{(x,y)\in\mathbb Z^2:F(x,y)+cy=0\}
\ll_{r,\varepsilon}|Ac|^\varepsilon.
\]
The bound is independent of the box size and uniform in the other coefficients of \(F\).

### Proof

The origin is one solution. For any other solution, write
\[
x=gu,\qquad y=gv,\qquad
g=\gcd(|x|,|y|)>0,\qquad \gcd(u,v)=1.
\]
Homogeneity gives
\[
g^{r-1}F(u,v)=-cv.
\]
We have \(v\ne0\), since \(v=0\) would imply \(A u^r=0\) with \(|u|=1\). Modulo \(v\),
\[
F(u,v)\equiv A u^r\pmod v.
\]
As \(\gcd(u,v)=1\), it follows that
\[
v\mid A g^{r-1},\qquad g^{r-1}\mid cv.
\]
Put \(d=\gcd(g^{r-1},|c|)\). Then
\[
v=\frac{g^{r-1}}d\,t,\qquad t\mid Ad,
\]
and hence
\[
F(u,v)=-\frac{ct}{d}.
\]
This is a nonzero integer all of whose prime factors divide \(Ac\). Thus every original solution determines a primitive pair \((u,v)\) for which \(F(u,v)\) is an \(S\)-unit, where \(S\) is the set of primes dividing \(|Ac|\). For each such primitive pair, \(g^{r-1}=-cv/F(u,v)\) determines at most one positive \(g\).

Evertse's coefficient-independent quantitative Thue–Mahler theorem (J.-H. Evertse, “The number of solutions of the Thue–Mahler equation,” *J. reine angew. Math.* 482 (1997), 121–149, Theorem 1) bounds the number of primitive pairs for which an irreducible binary form of fixed degree \\(r\\ge3\\) takes an \\(S\\)-unit value by \\(\\exp(O_r(|S|))\\), uniformly in the form. The 1984 Inventiones paper cited in the initial draft is not enough for this uniformity: its quoted corollary has a constant depending on the form. Since
\[
|S|=\omega(|Ac|)=O\!\left(\frac{\log |Ac|}{\log\log(3+|Ac|)}\right),
\]
this is \(|Ac|^{o(1)}\), hence \(O_{r,\varepsilon}(|Ac|^\varepsilon)\). The lemma follows.

If \(L=0\), irreducibility of \(F\) implies \(F(x,y)=0\) has no nonzero rational projective root, so only \((0,0)\) occurs.

## 3. Coefficient-height dependence

Suppose the coefficients of \(F\) and \(L\) in the quotient coordinates are bounded by \(H\). Write \(L=aX+bY\), and choose \(U\in\mathrm{GL}_2(\mathbb Z)\) whose first column is a primitive vector in \(\ker L\), with \(L\circ U=cY\). Bezout's identity gives such a matrix with entries \(O(H)\). The coefficient \(A=F(U(1,0))\) is \(O_r(H^{r+1})\), while \(c=O(H)\). Thus
\[
|Ac|\ll_r H^{r+2};
\]
for a cubic, \(|Ac|\ll H^5\). The quotient equation therefore has \(O_{r,\varepsilon}(H^\varepsilon)\) integer solutions.

For fixed \(k\), the degree and number of variables are fixed. The coefficients of the Awan level polynomial are polynomially bounded in \(h\): they are sums of a bounded number of degree-\(n\) expressions in row entries of size \(O(h)\). Fixed-degree multivariate factor-height bounds (obtainable from multiplicativity of Mahler measure and the coefficient-versus-Mahler bound) give polynomial-in-\(h\) height for a primitive factor. A rational basis of its rank-two essential space can be selected using minors of its coefficient matrix; in fixed dimension, clearing denominators preserves a polynomial height bound. Consequently \(|Ac|\le h^{C_k}\) for some fixed \(C_k\), provided this factor-height estimate is checked for the exact normalization in the Awan argument. The quotient integer-point count is then \(O_{k,\varepsilon}(h^\varepsilon)\).

## 4. Lift to the full cylinder

Clear denominators in \(L_1,L_2\) to obtain a rank-two integer map \(A_0:\mathbb Z^d\to\mathbb Z^2\). For each quotient pair, a nonempty fiber is a coset of the rank-\((d-2)\) lattice \(\ker(A_0)\cap\mathbb Z^d\). Distinct points in the fiber are at least distance one apart. In the intersection with \([-B,B]^d\), disjoint radius-\(1/3\) balls in the affine span fit inside a ball of radius \(O_d(B+1)\). Packing in dimension \(d-2\) gives, uniformly in the map and the fiber,
\[
\#\bigl(A_0^{-1}(w)\cap[-B,B]^d\bigr)
\ll_d(B+1)^{d-2}.
\]
Combining this with the quotient count gives
\[
\#\{x\in[-B,B]^d\cap\mathbb Z^d:f(x)=0\}
\ll_{k,\varepsilon}h^\varepsilon(B+1)^{d-2}.
\]
Thus every factor satisfying the stated hypotheses has no fixed positive point-count exponent beyond the rank-two cylinder dimension.

## 5. Conditional consequence for the high-\(V\) exponent

Agent 138's high-\(V\) cubic-local-count term is recorded as
\[
2n-4+\rho +(7-n-2\rho)\alpha,\qquad
\rho=2/\sqrt3-1.
\]
If all occurrences of \(\rho\) in this term come from the residual binary-cubic point count above, the Thue lemma allows \(\rho\) to be replaced by an arbitrary \(\varepsilon>0\):
\[
2n-4+\varepsilon +(7-n-2\varepsilon)\alpha.
\]
For \(n\ge7\), choose \(\alpha\ge1/(2n-7)\), which makes the existing small-\(U\) exponent \(2n-7/2-(n-7/2)\alpha\) at most \(2n-4\). The high-\(V\) exponent is then at most \(2n-4+\varepsilon\). Subject to the application checks below and the rest of Agent 138's estimate, this would close the odd-\(n\ge7\) exponent to \(2n-4+o(1)\).

For \(n=5,6\), balancing against the existing small-\(U\) exponent gives, as \(\varepsilon\to0\), \(\alpha=1/7\) and exponents \(6+2/7\) and \(8+1/7\), respectively. The remaining gap there is not the binary-cubic point count; it is the separate horizontal-mask/small-\(U\) balance.

**Qualification:** do not substitute \(\rho\to\varepsilon\) in the global estimate until it is verified that (i) every residual factor satisfies the full two-form and rank-two hypotheses, (ii) the coefficient heights are polynomial in \(h\), and (iii) no other use of \(\rho\) occurs in Agent 138's high-\(V\) calculation.

## 6. Qualitative projective cross-check

For a fixed cubic factor \(F_3(X,Y)+cY\), its projective closure is
\[
F_3(X,Y)+cYZ^2=0.
\]
Irreducibility of \(F_3\) gives no rational points at infinity. In the geometrically integral case the three points at infinity are distinct, so Siegel's theorem also gives finiteness of integral affine points. The Thue–Mahler argument above is stronger for the present purpose because it gives a uniform subpolynomial dependence on \(|Ac|\).

## 7. Exact follow-up obligations

1. Independently verify the divisibility reduction and the precise Evertse Thue–Mahler theorem being invoked.
2. Check that the whole odd-\(n\) residual factor, not just its leading cubic, is a polynomial in two rational linear forms.
3. Check that these two forms remain independent on the counted variables after fixing any auxiliary threshold.
4. Verify the multivariate factor-height bound for the exact Awan polynomial normalization.
5. Re-audit Agent 138's proof to ensure \(\rho\) enters only through this local point count before replacing it by \(\varepsilon\).
6. Continue the separate horizontal-mask/small-\(U\) investigation for \(n=5,6\).

This is an intermediate research result, not yet independently reviewed by two other persistent identities and not yet promoted to the authoritative results index.
