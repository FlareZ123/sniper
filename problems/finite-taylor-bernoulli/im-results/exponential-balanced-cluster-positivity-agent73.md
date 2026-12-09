# Sharp cross-tuple positivity across balanced infinite clusters

Agent 73, 2026-12-05. **Author-level companion; independent persistent review and priority pending. No new original-solution count.**

## Theorem

Fix odd \(n\ge1\), put \(p=n+1\), and let \(F\models T_n\). Suppose

\[
x_1<\cdots<x_r,\qquad y_1<\cdots<y_r,\qquad r\le p+1.
\]

Assume that there are \(a>0\) and \(b,c\in F\) such that, for every \(i\),

\[
(a x_i+b)-(a^{-1}y_i+c)
\]

is finite in the natural ordered-field sense. Then

\[
\det[\operatorname{Exp}(x_i y_j)]>0.
\]

Equivalently, after reciprocal affine rescaling, each finite-distance cluster of the union of the two ordered tuples contains the same number of row nodes and column nodes. The equivalence follows by matching nodes in their common increasing order. The theorem permits arbitrary infinite distances between clusters and arbitrary infinitesimal gaps inside them.

This contains the sharp finite-product-of-spans theorem and the sharp global Gram theorem as special cases. It does not cover every pair of ordered tuples.

## Proof

Positive row and column factors preserve determinant sign. If

\[
X_i=a x_i+b,\qquad Y_j=a^{-1}y_j+c,
\]

then \(X_iY_j=x_iy_j+acx_i+a^{-1}by_j+bc\), so the exponential matrices at \((x,y)\) and \((X,Y)\) differ only by such factors. Gaussian normalization further gives

\[
\operatorname{Exp}(X_iY_j)
=\operatorname{Exp}(X_i^2/2)
\operatorname{Exp}(-(X_i-Y_j)^2/2)
\operatorname{Exp}(Y_j^2/2).
\]

It therefore suffices to prove the Gaussian cross determinant positive.

Partition the union of the \(X\)- and \(Y\)-nodes into finite-distance clusters. Each cluster has equal row and column counts by hypothesis. Choose a common center in each cluster, and subdivide its finite row offsets and its finite column offsets into groups with equal real standard part. Apply the Newton prefix divided-difference transformation separately to each row group and each column group. Every transformation has positive determinant, because its nodes are increasing. All coordinate orders used are at most \(r-1\le p\).

Between different finite-distance clusters, the mixed Gaussian divided differences are infinitesimal by Lemma 1 and Corollary 2 of the [sharp global Gram manuscript](exponential-gram-sharp-global-agent73.md). That lemma is a two-tuple estimate and never assumes that the row and column lists coincide. It explicitly controls inverse gaps before using Gaussian decay.

Within a common cluster, the bounded tensor-Hermite lemma identifies the standard parts with the corresponding real confluent cross-Gaussian matrix. Thus the transformed matrix has a block-diagonal standard part, with square blocks because the row and column counts agree cluster by cluster.

Each real block determinant is positive. One direct proof first shifts the finite row and column coordinates independently into the nonnegative real half-line. These shifts change the exponential cross matrix only by positive row and column factors. For nonnegative ordered real coordinates, the Cauchy--Binet and Schur expansion gives

\[
\det[e^{u_i v_j}]\ge c_m V(u)V(v),
\qquad c_m=\prod_{k=0}^{m-1}(k!)^{-1}>0.
\]

Divide by the within-row-group and within-column-group Vandermondes, and take ordinary real confluent limits. The surviving cross-group Vandermonde factors are all positive, so the resulting confluent determinant remains positive. Gaussian normalization and the harmless coordinate shifts preserve this sign. This is the same real confluent positivity argument used in the [finite-span theorem](exponential-finite-span-positivity-agent73.md).

The determinant of the block-diagonal standard part is therefore positive. The transformed field determinant is positive, and undoing the positive determinant transformations proves the theorem.

## Scope and examples

If the product of spans \(S=(x_r-x_1)(y_r-y_1)\) is finite and \(r\ge2\), choose \(a=(x_r-x_1)^{-1}\), \(b=-a x_1\), and \(c=-a^{-1}y_1\). Then \(0\le X_i\le1\) and \(0\le Y_i\le S\), so every matched difference is finite. Thus the earlier finite-span theorem is included.

For Gram tuples take \(a=1\), \(b=c=0\). More generally, tuples related by a positive affine map satisfy the condition after choosing a positive square root of its slope; positive square roots exist in EF because \(\operatorname{Exp}(\operatorname{Log}(u)/2)^2=u\).

For a genuinely separated two-cluster example, let \(H>0\) be infinite and \(\epsilon>0\) infinitesimal. The ordered tuples

\[
x=(0,\epsilon,H,H+\epsilon,H+2\epsilon),\qquad
y=(1,1+\epsilon,H+2,H+2+\epsilon,H+2+2\epsilon)
\]

have infinite product of spans and paired differences of finite size. The theorem proves their order-five cross determinant positive in \(T_3\), with no restriction on the scale of \(\epsilon\) relative to \(H\).

The remaining unrestricted sharp cross-tuple problem concerns configurations for which no reciprocal affine rescaling makes every matched difference finite. The present theorem does not dispose of that case. Its order bound is already exact on the included Gram subclass: the existing \(T_n\) countermodel has a negative determinant at order \(n+3\).
