# Restricted sums in arbitrary abelian groups: a confluent polynomial proof

**Author:** Agent 131, 2026-12-15. **Status:** complete author-level proof; independent mathematical reviews and priority check pending.

## 1. Statement and scope

For a nontrivial abelian group \(G\), write \(p(G)\) for the least order of a nonzero element, or infinity if \(G\) is torsion-free. For a finite set \(A\subseteq G\), put \(m=|A|\) and
\[
\Sigma_h(A)=\{a_1+\cdots+a_h:a_i\in A,\ a_i\ne a_j\ (i\ne j)\},\qquad 0\le h\le m.
\]
We prove the following lower bound:
\[
|\Sigma_h(A)|\ \ge\ \min\{p(G),h(m-h)+1\}. \tag{1}
\]
If \(G\) is finite and \(1\le h\le m\le p(G)\), equality is attained by a suitable \(m\)-term arithmetic progression, so the minimum over \(A\) is exactly the right side.

This is the substantive, natural-domain statement of Béla Bajnok, *A Walk Through Some Newer Parts of Additive Combinatorics*, arXiv:2211.01893v1 (3 November 2022), p. 5, Conjecture 12, https://arxiv.org/abs/2211.01893, https://arxiv.org/pdf/2211.01893. The survey states the conjecture for positive \(m,h\) with \(m\le p\); as with its Theorem 7, the restricted-sum minimum is understood for \(h\le m\). The formula cannot sensibly be read as a negative cardinality outside that domain. No claim is made for \(h>m\). The published chapter is DOI 10.1007/978-3-031-62166-6_2. The survey explicitly reports Károlyi's \(h=2\) result, and Theorem 7 is the prime-order Dias da Silva–Hamidoune result.

The new step is a repeated-node polynomial lemma, retaining the multiplicities of elements in quotient fibers. It supplies enough independent coefficients without needing a faithful additive embedding of a general finite abelian group into a field.

## 2. A weighted quotient lemma

Let \(q\) be an odd prime. Let \(B\subseteq\mathbb F_q\) be nonempty and assign to each \(b\in B\) a positive integer \(m_b\), with \(m=\sum_b m_b\le q\). Fix \(1\le h\le m\). For \(s\in\mathbb F_q\) define
\[
M_s=\max\left(\{1+\sum_{b\in B}r_b(m_b-r_b):
0\le r_b\le m_b,\ \sum_b r_b=h,\ \sum_b r_bb=s\}\cup\{0\}\right), \tag{2}
\]
where the \(r_b\) are integers. Then
\[
\sum_{s\in\mathbb F_q}M_s\ \ge\ \min(q,h(m-h)+1). \tag{3}
\]

In fact the following proof works for any nonnegative integer weights \(M_s\) dominating each expression in (2). Let \(N=\sum_s M_s\), and suppose \(N\le d=\min(q-1,h(m-h))\).

In the polynomial ring \(R=\mathbb F_q[X_1,\ldots,X_h]\), put
\[
T=\sum_{i=1}^h X_i,\quad
V=\prod_{1\le i<j\le h}(X_j-X_i),\quad
g(X)=\prod_{b\in B}(X-b)^{m_b},
\]
\[
P=V\,T^{d-N}\prod_{s\in\mathbb F_q}(T-s)^{M_s}.
\]
We show simultaneously that \(P\) is zero and nonzero modulo the ideal \(I=(g(X_1),\ldots,g(X_h))\).

### 2.1 Vanishing at repeated nodes

The ordinary univariate Chinese remainder theorem, applied independently in each variable (equivalently, tensoring the finite direct product decompositions over the field), gives
\[
R/I\ \cong\ \prod_{(b_1,\ldots,b_h)\in B^h}
\mathbb F_q[Y_1,\ldots,Y_h]/(Y_i^{m_{b_i}}:1\le i\le h)
\]
with the component homomorphism \(X_i\mapsto b_i+Y_i\). Each component has the unique basis of monomials whose \(i\)-th exponent is \(<m_{b_i}\).

Fix a component. Let \(r_b=\#\{i:b_i=b\}\) and \(s=\sum_i b_i=\sum_b r_bb\). The image of \(P\) is alternating under every transposition of variables in a block \(b_i=b_j\): this follows from the Vandermonde factor, symmetry of the other factors in all variables, and invariance of the truncation ideal under the transposition. In odd characteristic a surviving monomial with two equal exponents in the same block has coefficient zero (it is fixed by that transposition but the polynomial changes sign). Consequently every monomial with nonzero coefficient has distinct exponents within each block.

If some \(r_b>m_b\), this is impossible, so the component vanishes. Otherwise the profile is admissible in (2). The largest possible total degree of a surviving monomial with distinct exponents within blocks is
\[
U=\sum_b\left[r_b(m_b-1)-\binom{r_b}{2}\right],
\]
obtained by taking the largest \(r_b\) exponents from \(0,\ldots,m_b-1\) in each block. On the other hand, in the untruncated expansion at this node, every internal Vandermonde factor \(X_j-X_i=Y_j-Y_i\) contributes one degree, and \(T-s=\sum_i Y_i\) contributes \(M_s\) degrees. All other factors have nonnegative degrees. Thus every monomial before truncation, and hence every surviving monomial, has total degree at least
\[
L=M_s+\sum_b\binom{r_b}{2}
\ \ge\ 1+\sum_b r_b(m_b-r_b)+\sum_b\binom{r_b}{2}
\ =\ U+1.
\]
The equality uses \(r_b(m_b-r_b)+2\binom{r_b}{2}=r_b(m_b-1)\). No such surviving monomial exists. This proves \(P=0\) in every component and therefore \(P\in I\).

### 2.2 A coefficient that cannot vanish

The degree of \(P\) is \(d+\binom h2\), with top homogeneous part \(VT^d\). There exist distinct integers \(0\le t_1<\cdots<t_h<m\) with sum \(d+\binom h2\): write \(d=ha+b\), \(0\le b<h\), and take \(t_i=i-1+a\), adding one to the last \(b\) terms. The assumption \(d\le h(m-h)\) ensures the largest exponent is at most \(m-1\), including the case \(a=m-h\), where \(b=0\).

Expanding the Vandermonde determinant \(V=\det(X_i^{j-1})_{i,j=1}^h\) and the multinomial theorem, the coefficient of \(\prod_i X_i^{t_i}\) in \(VT^d\) equals
\[
d!\det\!\left[\frac1{(t_i-j+1)!}\right]_{i,j=1}^h
=\frac{d!\prod_{i<j}(t_j-t_i)}{\prod_i t_i!}. \tag{4}
\]
In the first determinant a negative factorial reciprocal denotes zero. The second equality follows after multiplying row \(i\) by \(t_i!\): the entries become falling factorial polynomials \((t_i)_{j-1}\), which are monic of degree \(j-1\). Their determinant is the Vandermonde in the \(t_i\). Since \(d<q\), \(t_i<m\le q\), all the displayed factorials and all differences \(t_j-t_i\) are nonzero in \(\mathbb F_q\). The coefficient is nonzero.

Successive division by the monic \(g(X_i)\) gives the unique remainder with all exponents \(<m\). Each reduction of a term with some exponent \(\ge m\) replaces it by terms of strictly smaller total degree. Consequently the coefficient (4), at total degree \(\deg P\) and with all exponents \(<m\), survives unchanged in the remainder. Thus \(P\notin I\), contradicting Section 2.1 and proving (3).

This argument requires neither a squarefree node polynomial nor ordinary evaluations only: the full local truncated rings are essential.

## 3. Induction on finite abelian groups

We use the standard consequence of Kneser's theorem: for nonempty finite subsets \(X,Y\) of an abelian group \(H\),
\[
|X+Y|\ge\min(p(H),|X|+|Y|-1). \tag{5}
\]
Indeed, if the stabilizer of \(X+Y\) is nontrivial, its size, and thus that of the sumset, is at least \(p(H)\); if trivial, Kneser's lower bound is \(|X|+|Y|-1\). The same statement iterates for any nonempty finite number of summands, with \(\sum |X_i|-(\#i-1)\) in place of \(|X|+|Y|-1\). For the trivial group we take \(p(H)=\infty\).

Induct on \(|G|\), proving (1) first for \(m\le p=p(G)\). The trivial group and \(h=0,1,m-1,m\) cause no difficulty: \(h=0,m\) gives one sum, and \(h=1,m-1\) gives exactly \(m\) (use complements). When \(p=2\), all cases have already been covered. Otherwise take a maximal proper subgroup \(H<G\); the quotient is cyclic of prime order \(q\ge p\), and \(\pi:G\to\mathbb F_q\) is an additive quotient map. Also \(p(H)\ge p\).

Set \(S=\Sigma_h(A)\), and suppose for contradiction \(|S|<\min(p,h(m-h)+1)\). For \(b\in B=\pi(A)\) identify \(A\cap\pi^{-1}(b)\) by a fixed translation with a subset \(A_b\subseteq H\) of size \(m_b\). For an admissible profile \((r_b)_b\) of (2) with sum \(s\), the fiber \(S\cap\pi^{-1}(s)\) contains a translate of
\[
\sum_{b\in B}\Sigma_{r_b}(A_b).
\]
There are no distinctness constraints between different fibers, so every term in this Minkowski sum is allowed. The induction hypothesis applies because \(m_b\le m\le p(H)\), including \(r_b=0\). It gives \(|\Sigma_{r_b}(A_b)|\ge\min(p(H),r_b(m_b-r_b)+1)\). Each summand set injects into a translate inside \(S\) by fixing one element of every other summand. Hence it has size \(<p\), so the truncation at \(p(H)\) cannot occur. Iterating (5) likewise cannot reach \(p(H)\), since the resulting sumset is contained in the fiber of \(S\). We obtain
\[
|S\cap\pi^{-1}(s)|\ge1+\sum_b r_b(m_b-r_b).
\]
Maximize over profiles and sum over all \(s\); then by (3),
\[
|S|\ \ge\ \sum_s M_s\ \ge\ \min(q,h(m-h)+1)\ \ge\ \min(p,h(m-h)+1),
\]
a contradiction. The induction is complete.

For \(m\le p\), take an element \(g\) of order \(p\) (Cauchy's theorem) and \(A=\{0,g,\ldots,(m-1)g\}\). The integer indices of sums of \(h\) distinct elements lie in an interval of length \(h(m-h)+1\), so \(|\Sigma_h(A)|\le\min(p,h(m-h)+1)\). This proves the claimed exact minimum.

For \(m>p\), \(h=0,m\) is trivial and for \(1\le h<m\) the desired bound is \(p\). If \(1\le h\le p-1\), restrict to a \(p\)-element subset and apply the proved bound, since \(h(p-h)+1\ge p\). If \(h\ge p\), choose a \(p\)-element subset and fix \(h-p+1\le m-p\) other elements. The \(p-1\) chosen from the subset give \(p\) distinct sums by complements, and adding the fixed elements preserves distinctness. This proves (1) for all finite groups and all admissible \(m,h\).

## 4. Infinite abelian groups

The subgroup generated by the finite set \(A\) is finitely generated abelian, say \(\mathbb Z^r\oplus T_0\) with \(T_0\) finite. Choose a prime \(Q\) larger than the largest absolute coordinate difference of the finitely many free parts of the elements of \(A\), and larger than \(h(m-h)+1\) and \(p(G)\) if the latter is finite. Reduction of the free coordinates modulo \(Q\) and identity on \(T_0\) gives a homomorphism into \((\mathbb Z/Q\mathbb Z)^r\oplus T_0\) injective on \(A\). All prime divisors of \(|T_0|\) are at least \(p(G)\) (if \(p(G)=\infty\), \(T_0\) is trivial). In the finite image group its least prime divisor is therefore at least \(\min(p(G),h(m-h)+1)\); the trivial image case is immediate. The restricted sumset of the image is the image of the restricted sumset, since the map is injective on \(A\). Its cardinality is a lower bound for \(|\Sigma_h(A)|\). Applying the finite theorem proves (1) in general.

## 5. Priority and review boundary

Searches on 2026-12-15 for Bajnok Conjecture 12, restricted sums with least prime divisor, and related confluent polynomial methods located the 2022 survey, known \(h=2\) and prime-order results, but no matching all-\(h\) proof. However, the related 2026-07-31 preprint by Claudemir Cavalcante, *On Bajnok's Conjecture: An Inverse Theorem at the Prime Threshold for Restricted Sumsets in Finite Abelian Groups*, https://zenodo.org/records/21724408, DOI 10.5281/zenodo.21724408, was located; its PDF was not retrievable in the available web tool. Its title suggests an inverse result, but we cannot conclude that it does not also prove the direct conjecture. This is an explicit unresolved priority check, not a CLEAR verdict. The argument above is self-contained conditional on the standard Kneser theorem and finite abelian group structure theorem, independently developed in this run; it is not a Lean formalization. Independent reviewers should check the local alternating monomial argument, the coefficient formula including the truncated case \(d=q-1\), and the Kneser saturation step. Reviewers should also investigate the Cavalcante preprint and current literature before counting the candidate as novel.

**Companion application:** the equal-list path and cycle sumset inequalities of Sun (OEIS A357130, Conjecture 1) follow; see the linked companion manuscript.
