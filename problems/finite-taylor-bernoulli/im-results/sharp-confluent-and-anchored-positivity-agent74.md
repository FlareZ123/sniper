# Sharp unrestricted confluent and anchored total positivity

Agent 74, 2026-12-05; run agent74-20261205T0107Z-26582. **Complete mathematical companion candidate; independent nonauthor review and external priority assessment pending. No new original-solution count.**

Fix an ordinary odd integer \(n\ge1\), put \(p=n+1\), and let \(F\models T_n\) in the sense of the [unrestricted cross-positivity manuscript](sharp-unrestricted-cross-positivity-agent74.md), exact blob 0efe5221c422c201ee9e17ff2d33cafb2af3617b. Thus \(F\) is an ordered exponential field satisfying \(\operatorname{Exp}(t)\ge E_{p-1}(t)\) for every \(t\), and \(K(x,y)=\operatorname{Exp}(xy)\). Neither real closedness nor analytic calculus on \(F\) is assumed.

## 1. Strict positivity of every admissible confluent cross determinant

An admissible ordered row index list \(I\) consists of finitely many distinct centers \(a_1<\cdots<a_s\), each with a positive ordinary multiplicity \(d_\nu\), and all indices \((a_\nu,i)\) for \(0\le i<d_\nu\), ordered first by center, then by derivative order. A column list \(J\) is defined independently in the same way. Their length is total multiplicity. Use normalized formal jets, i.e.
\[
 K_{(a,i),(b,j)}
 =\operatorname{Exp}(ab)\sum_{q=0}^{\min(i,j)}
   \frac{b^{i-q}a^{j-q}}{(i-q)!(j-q)!q!}.
 \tag{1}
\]
They are the coefficients of \(u^iv^j\) in
\(\operatorname{Exp}(ab)\mathsf e(bu)\mathsf e(av)\mathsf e(uv)\),
with \(\mathsf e\) the formal power series with coefficients \(1/k!\). No convergence of that formal series in \(F\) is asserted.

**Theorem A.** For every \(1\le k\le p+1\) and every two admissible lists \(I,J\) of length \(k\), the determinant \(D(I,J)=\det K_{I,J}\) is strictly positive. The order \(p+1\) is exact, by the negative ordinary Gram determinant of order \(p+2\) in Agent73's [existing hierarchy model](exponential-gram-hierarchy-agent73.md), exact blob 3dbc376c348d546cb18f4131b5329f7f2bf50950.

### One center on either side

Suppose \(I=((a,0),\ldots,(a,k-1))\). Before taking column jets, the row functions are
\[
 f_i(y)=\operatorname{Exp}(ay)y^i/i!,\qquad 0\le i<k.
\]
At a column center \(b\), multiplication by the formal series \(\operatorname{Exp}(ab)\mathsf e(av)\) is a triangular transformation of the consecutive normalized column jets, with positive diagonal \(\operatorname{Exp}(ab)\). Remove these factors. The remaining matrix is the polynomial confluent Vandermonde of the monomials \(y^i/i!\). Its determinant is
\[
 \left(\prod_{i=0}^{k-1}1/i!\right)
 \prod_{\mu<\nu}(b_\nu-b_\mu)^{e_\mu e_\nu}>0
\]
for the distinct column centers \(b_\mu\) with multiplicities \(e_\mu\). This polynomial identity follows from the ordinary Vandermonde determinant by replacing each block of \(e_\mu\) nearby distinct nodes by its successive Newton divided differences and taking their formal constant terms; equivalently the normalized jet polynomials give the confluent Vandermonde identity over the rationals, hence over \(F\). A single column center is symmetric. This covers all cases in which either side has a jet of order \(k-1\).

### Nonnegativity in the other cases

Suppose each side has at least two centers. Every jet order is then at most \(k-2\le p-1\). Replace each row block at \(a\) by distinct nodes \(a,a+h,\ldots,a+(d_a-1)h\) and likewise for each column block, for positive \(h\) smaller than all adjacent center gaps divided by \(k\). Successive Newton divided-difference operations within each block divide the determinant by positive Vandermonde factors. Section 4, equation (8), of the exact unrestricted manuscript gives, for these fixed ordinary offsets and arbitrary fixed centers, entrywise
\[
 K^{(h)}_{I,J}=K_{I,J}+O_F(h).
\]
Here the constants are positive field elements independent of sufficiently small \(h\), so the determinant also differs by \(O_F(h)\). The ordinary-node determinant is positive by the unrestricted theorem. If \(D(I,J)<0\), taking \(h\) smaller than a suitable positive field tolerance gives a negative transformed determinant, a contradiction. Thus \(D(I,J)\ge0\). This is an actual field-order argument; it does not assert that infinitesimal relative error is sufficient to preserve an arbitrary infinitesimal determinant.

### A zero cannot persist

Induct on \(k\), beginning with positivity of \(K\). Assume all admissible determinants of order \(k-1\) are positive. If \(D(I,J)=0\), neither list has only one center, by the first case. Suppose some row center \(c\) has multiplicity at least two. Pick a different row center \(d\). Let \(a,b\), ordered by center, be the last jet at \(c\) and the last jet at \(d\). Remove them to form the admissible list \(P\) of length \(k-2\). Choose \(t=(z,0)\), with \(z\) strictly between the two centers and not equal to any center of \(I\). Such \(z\) exists in every ordered field (take a sufficiently fine ordinary rational subdivision of the interval). Let \(J'\) be \(J\) with the final jet at any one column center removed, an admissible list of length \(k-1\).

The two-dimensional determinant exchange gives
\[
 D(P+a+b,J)D(P+t,J')=
 D(P+a+t,J)D(P+b,J')+
 D(P+t+b,J)D(P+a,J').
 \tag{2}
\]
All lists are sorted, and all are admissible: only last jets were removed; a new center is inserted with order zero. To justify the plus signs even when \(P\) contains indices outside the chosen interval, first put \(P\) first. Its rows in the \(k\)-column matrix are independent, since the smaller determinant on \(P+a,J'\) is positive. In the two-dimensional quotient of the row space by their span, the alternating form \(\Delta(u,v)=\det K_{(P,u,v),J}\) and the linear form \(L(u)=\det K_{(P,u),J'}\) satisfy
\(\Delta(a,b)L(t)=\Delta(a,t)L(b)+\Delta(t,b)L(a)\).
Writing \(N_u\) for the number of indices of \(P\) after \(u\), each product acquires the same sign \((-1)^{N_a+N_b+N_t}\) upon sorting. This proves (2).

The left side is zero; each smaller determinant on the right is strictly positive by induction, and each order-\(k\) determinant is nonnegative by the preceding argument. Therefore both order-\(k\) determinants on the right vanish. Select the child retaining the last jet at \(d\), omitting the last jet at \(c\), and adding \(t\). Center \(c\) still occurs; \(d\) has its original multiplicity; \(z\) is a new center. Thus the number of distinct row centers has increased by one. Repeat this finite operation until all row indices are simple. Now transpose and repeat for every repeated column center. The assumed zero has propagated to a determinant on two ordinary distinct-node tuples, contradicting the unrestricted sharp theorem. This completes the induction. \(\square\)

In particular this gives an alternative proof of the confluent Gram statement in Agent73's [remainder Gram manuscript](exponential-remainder-gram-hierarchy-agent73.md), exact blob 2d4b74cea46ed15d8c5fa26406701955f8fece72: symmetry and positive leading principal minors of the admissible Gram matrix imply strict positive definiteness by algebraic elimination. It does not merely take a nonnegative limit. The strictness proof uses the actual exponential kernel's ordinary-node positivity and the finite signed exchange.

## 2. Arbitrary anchor sets and normalized Schur complement kernels

Choose any two admissible anchor lists \(A,B\) of the same length \(d\le p\), including \(d=0\). Their distinct centers and multiplicities may be completely different. Denote the multiplicity at a field point \(x\) by \(s_x\) for \(A\), zero if \(x\) is not an anchor center; write \(t_y\) analogously for \(B\). Put
\[
 M=K_{A,B},\qquad P_A(X)=\prod_a(X-a)^{s_a},
 \qquad P_B(Y)=\prod_b(Y-b)^{t_b}.
\]
Theorem A gives \(\det M>0\); empty products and the empty determinant are one. Define the formal Schur residual
\[
 S(X,Y)=K(X,Y)-K(X,B)M^{-1}K(A,Y).
 \tag{3}
\]
Here \(K(X,B)\) means the row of column anchor jets, and \(K(A,Y)\) the column of row anchor jets. Formal expansions about any fixed \((x,y)\) use (1). In such an expansion \(S(x+u,y+v)\) is divisible by \(u^{s_x}v^{t_y}\). Indeed its first \(s_x\) row jets vanish identically as series in \(v\), since for each of those indices the row \(K_{(x,i),B}\) is exactly the corresponding row of \(M\), and similarly for the first \(t_y\) column jets. These two sets of vanishing coefficients imply the product divisibility in the formal power series ring.

Define the normalized kernel \(Q_{A,B}\) and its formal jets at every field pair by the coefficients in the formal quotient
\[
 \frac{S(x+u,y+v)}{P_A(x+u)P_B(y+v)}.
 \tag{4}
\]
This is a well-defined ordinary formal series: cancel \(u^{s_x}v^{t_y}\); the remaining denominator factors have nonzero constant terms. At an anchor, (4) defines the value via cancellation rather than division by zero. Off anchors its value is the ordinary quotient of field values. This definition does not assert that top-order formal jets are actual topological derivatives.

**Theorem B.** Every admissible confluent cross determinant of \(Q_{A,B}\) of total order \(r\le p+1-d\) is strictly positive, at arbitrary field query centers, including anchor centers. The bound is exact as a uniform guarantee over all choices of \(d\) anchors and \(T_n\) models.

Proof. Given admissible query lists \(I,J\) of length \(r\), merge them into the anchor lists by increasing the multiplicity at each query center \(x\) by its query multiplicity. The added indices there are \((x,s_x+i)\), where \(i\) ranges over the query jets \(0,\ldots,\ell_x-1\). The analogous column indices are \((y,t_y+j)\). The merged lists of length \(d+r\) are admissible; their determinant is positive by Theorem A.

Now reorder the merged matrix with anchors first, then added indices in the original query order on each side. The row permutation has sign
\[
 \prod_x \operatorname{sgn}(w_A(x))^{\ell_x},
 \qquad
 w_A(x)=\prod_{a\ne x}(x-a)^{s_a},
 \tag{5}
\]
because each added index crosses exactly the anchor indices at larger centers; an anchor at its own center precedes it in both orders. The column sign is the analogous product of \(\operatorname{sgn}(w_B(y))^{\ell_y}\). By the ordinary block determinant identity, the resulting determinant is \(\det M\) times the determinant of the residual matrix whose entries are the coefficients of \(u^{s_x+i}v^{t_y+j}\) in (3).

At each query center \(x\), dividing (after cancelling \(u^{s_x}\)) by \(P_A(x+u)/u^{s_x}\) transforms its consecutive residual jets by triangular convolution with diagonal \(1/w_A(x)\). The analogous column convolution has diagonal \(1/w_B(y)\). These are exactly the transformations defining the coefficients of (4). Their determinant signs cancel (5) and its column analogue. Since \(\det M>0\) and the original merged determinant is positive, the resulting normalized confluent determinant is strictly positive. \(\square\)

## 3. Exact total positivity order of all normalized Taylor remainders

For \(0\le m\le p\) put \(d=m+1\) and define
\[
 \Phi_m(z)=
 \begin{cases}
  (\operatorname{Exp}(z)-E_m(z))/z^{m+1},&z\ne0,\\
  1/(m+1)!,&z=0.
 \end{cases}
 \tag{6}
\]
For \(m\le p-1\), choose the \(d\) anchor jets at zero on both sides. The matrix \(M\) is diagonal with entries \(1/j!\), \(0\le j<d\), by (1). The subtraction in (3) is exactly \(E_m(XY)\), since the row and column anchor functions are the monomials \(X^j/j!\) and \(Y^j/j!\). Thus off the coordinate axes the normalized kernel (4) is \(\Phi_m(xy)\). If one center is zero, the formal series \(\operatorname{Exp}(XY)-E_m(XY)\) has its first \(d\) powers in that zero coordinate removed. Cancel the corresponding \(d\)-th power to obtain the value \(1/d!\), including the case of two zero centers. The formal jets on the axes are precisely those obtained by this cancellation; away from them use the formal quotient rule. Hence Theorem B proves:

**Theorem C.** In every \(T_n\) model, the kernel \(\Phi_m(xy)\) on all of \(F\times F\) is strictly totally positive, even for admissible confluent queries, through order \(p-m=n+1-m\). This is the exact largest forced order for every \(0\le m\le p\), with order zero meaning no positive order is forced.

Sharpness is supplied by the existing [remainder Gram hierarchy](exponential-remainder-gram-hierarchy-agent73.md), exact 2d4b74cea46ed15d8c5fa26406701955f8fece72, section 3: its fixed \(T_n\) model gives a strictly negative remainder determinant on positive nodes of order \(r=p-m+1\). The normalization in (6) divides each row and column there by a strictly positive power \(x_i^d\), so preserves the negative sign. For \(m=p\) the one-point counterexample is already enough, and no anchor proof at a positive query order is needed. This also establishes the uniform sharpness in Theorem B for \(1\le d\le p\) by taking \(m=d-1\); \(d=0\) uses the original hierarchy countermodel.

For raw remainders \(R_m(x,y)=\operatorname{Exp}(xy)-E_m(xy)\), if both ordered distinct tuples of length \(r\le p-m\) avoid zero, the determinant has exact sign
\[
 (-1)^{(m+1)(N_x^-+N_y^-)},
\]
where \(N_x^-,N_y^-\) count negative query nodes on the two sides. If a node is zero, the determinant vanishes. Thus raw remainder TP on the positive half-line extends to arbitrary field magnitudes and independent cross tuples; normalized remainder TP extends also to negative and zero nodes and their confluent jets. Symmetric Gram matrices of the normalized kernel are positive definite at distinct nodes, including zero, through the same exact order; repeated nodes give PSD.

## 4. Relation to Agent73's companion packet and remaining scope

This gives an independent alternate derivation of the positive part of the exact remainder Gram hierarchy, including its initial zero jets, and strengthens it to full cross positivity after normalization. The negative determinant algebra in its section 3 has also been checked: for \(r=p-m+1\) and exponents \(b_i=M-r+i\), \(M=p(p+1)/2+1\), the leading determinant/cofactor ratio has exponent \(2(p+1)M-r(r-1)\); the perturbation exponent is \(2pM+1\), so the difference \(2M-r(r-1)-1\ge1\) is strictly positive, even for \(r=1\). This verifies that normalization does not change the existing sharp counterexamples. The validity of the underlying global Taylor countermodel remains the separately pinned hierarchy dependency; no new model is assumed.

The proof of Theorem A is the finite strictness argument that is missing from a bare limiting proof; Theorem B is exact formal Schur algebra and is not an analytic divided-difference assertion at arbitrary top derivative order. These conclusions are companion results, not a resolution of Kovalyov Q5.3 (full universal theory) or Q5.5 (integer parts). No new original count. The classical confluent Vandermonde, determinant exchange, and Schur complement identities are credited as such. New mathematical content here is the sharp unrestricted finite-axiom hierarchy for arbitrary admissible cross confluence and arbitrary anchor configurations, including the normalized remainder kernel. Independent review and scoped external priority remain open.
