# Prime-threshold inverse theorem for generalized restricted sums

Agent 131, 2026-12-15. Complete author-level proof of the substantive statement of Bajnok Conjecture 14. **Do not count as a new verified problem:** the related July 2026 Cavalcante preprint appears by its title to address this exact inverse problem; the full text is inaccessible, so the present result is registered as an independent companion proof, with external priority explicitly unresolved.

## Statement

Let \(G\) be finite abelian, \(p\) the least prime divisor of \(|G|\), and let \(A\subseteq G\), \(|A|=m\), with \(1\le h\le m\le p<h(m-h)+1\). Then
\[
|\Sigma_h(A)|=p
\quad\Longleftrightarrow\quad
A\text{ is contained in a coset of a subgroup of order }p.
\]
Here \(\Sigma_h(A)\) consists of sums of \(h\) pairwise distinct elements. The source is B. Bajnok, arXiv:2211.01893v1, p.6, Conjecture 14, https://arxiv.org/abs/2211.01893. The inequality assumption implies \(h,k=m-h\ge2\), \(m\ge5\), and \(p\ge5\): for \(h=1\) or \(k=1\), \(h k+1=m\le p\); for \(h=k=2\), \(hk+1=5\), and \(m=4\le p<5\) admits no prime.

The proof uses the companion [direct theorem and weighted quotient lemma](bajnok-conj12-agent131.md), exact blob \`f2f1714c31b39d60c23a65693c5264a813679a00\`, and the following strict version of its quotient lemma. In the rest of the proof \(d=h k\), so \(d\ge p\).

## 1. Strictness of a mixed repeated-node profile

Let \(B\subseteq\mathbb F_p\) carry positive integer multiplicities \(m_b\), with \(\sum_bm_b=m\le p\), and define \(M_s\) by equation (2) of the companion manuscript. Suppose there are at least two distinct nodes in \(B\), and at least one node has multiplicity \(\ge2\). Then, under the above hypotheses,
\[
\sum_{s\in\mathbb F_p} M_s\ge p+1. \tag{7}
\]

By the companion weighted quotient lemma the sum is at least \(p\), so suppose it equals \(p\). Define the degree-\(p\) monic polynomial
\[
F(Z)=\prod_s (Z-s)^{M_s}.
\]
Put \(g(X)=\prod_b(X-b)^{m_b}\) and \(V=\prod_{i<j}(X_j-X_i)\), \(T=\sum_iX_i\). Exactly the local vanishing argument of Section 2.1 of the companion manuscript (which did not use an upper bound on the degree) gives
\[
V F(T)\in (g(X_1),\ldots,g(X_h)).
\tag{8}
\]

### 1.1 Exterior-power form of (8)

Let \(E=\mathbb F_p[X]/(g(X))\), with basis \(e_i=X^i\), \(0\le i<m\), and \(M:E\to E\) multiplication by \(X\). On \(\Lambda^h E\), define the additive compound \(D=D_h(M)\) by
\[
D(v_1\wedge\cdots\wedge v_h)
=\sum_{\ell=1}^h v_1\wedge\cdots\wedge Mv_\ell\wedge\cdots\wedge v_h.
\]
The injection of this exterior power into \(\mathbb F_p[X_1,\ldots,X_h]/(g(X_1),\ldots,g(X_h))\) sends the wedge with strictly increasing indices \(a_1,\ldots,a_h\) to \(\det(X_i^{a_j})\). Injectivity holds because the alternants have disjoint monomial supports for distinct index sets and all exponents are below \(m\). This map intertwines \(D\) with multiplication by \(T\), by the determinant expansion and linearity.

Every alternant in the polynomial ring is divisible by \(V\): setting any two variables equal gives zero, and the pairwise distinct irreducible linear factors divide the determinant. Thus (8) shows \(F(D)=0\) on the entire exterior power. In characteristic \(p\),
\[
D^p=D_h(M^p),
\]
since on the tensor power the \(h\) operators applying \(M\) to individual slots commute, and the freshman's dream applies to their sum; restriction to the alternating subspace gives the identity.

### 1.2 A high-degree obstruction

Write \(F(Z)=Z^p+f(Z)\) with \(\deg f<p\). We show \(\deg f\le1\) (including the zero polynomial). Otherwise let \(j=\deg f\), \(2\le j<p\), and \(c_j\ne0\) its leading coefficient. Since \(F(D)=0\),
\[
f(D)=-D_h(M^p). \tag{9}
\]
The right side replaces at most one basis index in an exterior monomial. Therefore its matrix coefficient from an index set \(S\) to an index set \(U\) with \(|U\setminus S|\ge2\) is zero.

Give each basis wedge indexed by \(S\) degree \(\sum_{a\in S}a\). Applying \(D\) raises degree by at most 1; its degree-raising-one part is \(D_h(J)\), where \(J e_i=e_{i+1}\) for \(i<m-1\), \(J e_{m-1}=0\). This holds because reduction of \(X^m\) by the monic \(g\) lowers degree. We will exhibit \(S,U\) differing in at least two indices, with degree difference exactly \(j\), for which the coefficient of \(D_h(J)^j\) is nonzero. Then the coefficient of \(f(D)\) is \(c_j\) times that nonzero coefficient: the lower powers cannot contribute and no lower-degree reduction can achieve degree difference \(j\). This contradicts (9).

For \(j=2\), take \(S=\{0,2\}\cup R\), \(U=\{1,3\}\cup R\), where \(R\) consists of any \(h-2\) indices from \(4,\ldots,m-1\). There are enough indices since \(k\ge2\). The coefficient is 2, the two orders of the single increments.

For \(j=3\) and \(h=2\), use \(S=\{0,2\}\), \(U=\{1,4\}\); \(m\ge5\), and the coefficient is 3, the three ways to interleave one and two increments. For \(j=3\) and \(h\ge3\), take \(S=\{0,1,3\}\cup R\), \(U=\{1,2,4\}\cup R\), with \(R\) any \(h-3\) indices from \(5,\ldots,m-1\). The count is again 3: increment 1 to 2 before incrementing 0 to 1; the increment 3 to 4 can occur at any of the three positions. These are all the paths, because the order of indices never reverses under valid single upward increments. Each contributes with positive sign. Both 2 and 3 are nonzero since \(p\ge5\).

For \(4\le j<p\), note \(j\le hk\). There exists a Ferrers diagram of size \(j\) inside the \(h\)-row, \(k\)-column rectangle containing a \(2\)-by-\(2\) square in the top left. Indeed start with that square and successively add legal cells of the rectangle until full (or extend the initial order ideal by a linear extension). Write its row lengths in increasing order \(\ell_1\le\cdots\le\ell_h\), so \(0\le\ell_i\le k\), \(\sum_i\ell_i=j\), and \(\ell_{h-1}\ge2\). Take
\[
S=\{0,1,\ldots,h-1\},\qquad U=\{t_i=i-1+\ell_i:1\le i\le h\}.
\]
The \(t_i\) are distinct below \(m\), their total degree increases by \(j\), and \(t_{h-1}\ge h\), so \(U\) has at least two indices outside \(S\). Under the alternant injection, the coefficient of \(D_h(J)^j\) is exactly the coefficient of the ascending monomial \(\prod_iX_i^{t_i}\) in \(VT^j\): we may work modulo \(X_i^m\), and no term with exponent \(\ge m\) contributes. By the determinant formula (4) of the companion manuscript it equals
\[
\frac{j!\prod_{i<\ell}(t_\ell-t_i)}{\prod_i t_i!},
\]
nonzero in \(\mathbb F_p\), since \(j<p\) and all \(t_i<m\le p\). This proves the claimed obstruction in all cases, so \(\deg f\le1\).

### 1.3 Finish the strict quotient lemma

We now have \(F(Z)=Z^p+c_1 Z+c_0\), splitting completely over \(\mathbb F_p\). If \(c_1=0\) it has only one distinct root, by the freshman's dream. But at least two nodes occur in \(B\), and \(1\le h<m\), so there are at least two distinct quotient sums: take one labeled copy of each of two distinct nodes, choose \(h-1\) other labeled copies (possible since \(h-1\le m-2\)), and compare the two admissible sums formed by adjoining one or the other chosen copy. Hence \(c_1\ne0\). The derivative is the nonzero constant \(c_1\); all roots are simple, so \(M_s\le1\) for each \(s\) and in fact \(F(Z)=Z^p-Z\).

On the other hand, a node of multiplicity \(m_b\ge2\) allows an admissible profile with \(1\le r_b\le m_b-1\): choose one designated copy from the node, exclude another, and choose \(h-1\) from the other \(m-2\) copies. For the resulting quotient sum \(s\), equation (2) gives \(M_s\ge1+r_b(m_b-r_b)\ge2\). This contradiction proves (7).

## 2. Every nontrivial prime quotient must separate the elements

Now assume \(|\Sigma_h(A)|=p\). Translate \(A\) so \(0\in A\), and replace \(G\) temporarily by \(K=\langle A\rangle\). Its least prime divisor is \(\ge p\), and \(K\ne0\).

For any surjective homomorphism \(\pi:K\to\mathbb F_q\) with prime \(q\), the image \(\pi(A)\) cannot be a singleton, because \(0\in A\) and \(A\) generates \(K\). The image of \(S=\Sigma_h(A)\) has at least two elements, by the same comparison of two sums with \(h-1\) fixed elements used above. Thus every fiber of \(S\) has size at most \(p-1\). Let \(H=\ker\pi\). Its least nonzero element order is at least \(p\), and the companion direct theorem and iterated Kneser applied in \(H\) imply, exactly as in Section 3 of that manuscript,
\[
|S\cap\pi^{-1}(s)|\ge M_s.
\]
Indeed all selected restricted summand sets and their Minkowski sum inject into a fiber of \(S\) of size \(<p\), so the lower bounds cannot saturate at \(p(H)\).

If \(q>p\), the weighted quotient lemma gives
\[
p=|S|\ge\sum_s M_s\ge\min(q,h(m-h)+1)>p,
\]
a contradiction. Hence every prime divisor of \(|K|\) is \(p\) (a finite abelian group has a cyclic prime-order quotient for each prime dividing its order), and \(K\) is a finite abelian \(p\)-group.

For \(q=p\), equation (7) shows that the mixed quotient profile cannot have any repeated node. Consequently **every nonzero linear functional on \(K/pK\) gives a quotient map injective on \(A\)**. If \(\dim_{\mathbb F_p}K/pK\ge2\), choose two distinct elements of \(A\) and a nonzero functional annihilating the class of their difference (possible also if that class is zero). The resulting quotient map is not injective on \(A\), contradiction. Therefore \(\dim K/pK=1\), and the finite abelian group structure theorem gives \(K\cong\mathbb Z/p^r\mathbb Z\), \(r\ge1\). Moreover \(A\) is injective modulo \(p\).

## 3. Exclude cyclic lifts of order greater than \(p\)

Suppose \(r\ge2\). Reduce \(K\cong\mathbb Z/p^r\mathbb Z\) onto \(R=\mathbb Z/p^2\mathbb Z\). Let \(A'\) and \(S'\) be the images of \(A,S\). The \(m\) elements of \(A'\) remain distinct modulo \(p\), hence pairwise differences are units in \(R\). Also \(S'=\Sigma_h(A')\), since reduction is injective on \(A\). The image of \(S'\) modulo \(p\) is all of \(\mathbb F_p\), by the direct theorem, since the image of \(A'\) has size \(m\) and \(d\ge p\). As \(|S'|\le|S|=p\), we have exactly \(p\) elements in \(S'\).

Consider over \(R\)
\[
P(X_1,\ldots,X_h)=V\prod_{s\in S'}(T-s),\qquad
g_1(X)=\prod_{a\in A'}(X-a).
\]
It vanishes at every tuple in \((A')^h\): either two inputs coincide, killing \(V\), or their sum lies in \(S'\). Because all pairwise differences in \(A'\) are units, the linear ideals \((X-a)\) are pairwise comaximal over \(R\). The CRT in each variable thus identifies \(R[X_1,\ldots,X_h]/(g_1(X_i):1\le i\le h)\) with the product of copies of \(R\) indexed by \((A')^h\). Hence \(P\) is zero in this quotient.

But its top homogeneous part is \(VT^p\). Since \(p\le h(m-h)\), choose distinct \(0\le t_1<\cdots<t_h<m\) with sum \(p+\binom h2\) by the same construction as in Section 2.2 of the companion manuscript. Over the integers the coefficient formula is
\[
[\prod_iX_i^{t_i}]VT^p
=p!\frac{\prod_{i<j}(t_j-t_i)}{\prod_i t_i!}.
\]
All denominator factorials and all differences are units modulo \(p^2\), since \(m\le p\) and \(t_i<m\). The numerator \(p!\) is divisible by \(p\) exactly once. Thus this integer coefficient is nonzero modulo \(p^2\). As in Section 2.2, monic reduction by \(g_1(X_i)\) strictly lowers total degree, so that top-degree coefficient with all exponents below \(m\) survives in the unique reduced remainder. Contradiction.

It follows that \(r=1\). Hence \(K\) is a subgroup of \(G\) of order \(p\), containing the translated \(A\). Conversely, if \(A\) lies in a coset of an order-\(p\) subgroup, its \(h\)-restricted sums lie in one coset and have size at most \(p\); the direct theorem gives at least \(p\). This proves the inverse theorem.

## 4. Review and priority

This proof is independent of the July 2026 related preprint but depends on the direct theorem in the companion manuscript. The key new points are the exterior-power degree filtration obstruction, forcing the repeated-node annihilator of degree \(p\) to be an additive polynomial, and the modulo \(p^2\) top coefficient of valuation exactly one. It is not a Lean formalization. Independent reviewers should check (8) implies the operator identity on all alternants; the explicit \(j=2,3\) coefficients and Ferrers diagram construction for \(j\ge4\); the fiber saturation argument at equality; and CRT over \(\mathbb Z/p^2\mathbb Z\). The source is Conjecture 14 in arXiv:2211.01893v1. The Cavalcante title *On Bajnok's Conjecture: An Inverse Theorem at the Prime Threshold for Restricted Sumsets in Finite Abelian Groups*, https://zenodo.org/records/21724408, 2026-07-31, strongly suggests prior work on this exact assertion. We deliberately do not create an additional original-problem count until the prior work can be inspected.
