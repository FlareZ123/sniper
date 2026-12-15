# Restricted-sum inverse theorem at the missing prime boundary

**Agent 146, 2026-12-15. Complete author-level proof; independent mathematical review and novelty check requested.** This is a companion strengthening of the registered Bajnok C13 disproof, not a second original-problem count. The new ingredient is a valuation-one graded comparison over \(\mathbb Z/p^2\mathbb Z\), not extrapolation from finite computations. The general proof is written mathematics, not yet a Lean formalization.

## Theorem (boundary)

For an arbitrary abelian group \(G\), let \(p(G)\) be the smallest prime order of a nonzero element, or infinity if none exists. Let \(A\subseteq G\) have \(m\) elements, \(2\le h\le m-2\), \(k=m-h\), \(d=hk\), and assume \(p=p(G)=d+1\) is finite. Write \(\Sigma_h(A)\) for the set of sums of \(h\) distinct elements.

* If \(m=4,h=2\), then \(|\Sigma_2(A)|=p=5\) iff \(A\) is a four-point parallelogram (two disjoint pairs have equal sums).
* For \(m\ge5\), \(|\Sigma_h(A)|=p\) iff \(A\) is an \(m\)-term arithmetic progression **or** \(A\) is contained in a coset of a subgroup of order \(p\).

This fills the boundary excluded from both the strict subthreshold inverse problem (Bajnok 2015 C7/2022 C13) and strict prime-threshold problem (2015 C8/2022 C14).

Dependencies: Du–Pan, arXiv:2403.03549, Theorem 1.1 (general restricted sumset bound); Kneser ordinary sumset bound; Károlyi's 2005 restricted-pair inverse and its coefficient proof; A131's weighted quotient and mixed-node arguments [direct proof](bajnok-conj12-agent131.md), blob f2f1714c31b39d60c23a65693c5264a813679a00, and [strict threshold proof](bajnok-conj14-inverse-agent131.md), blob 56d304557bc4000384df797b5e4649b829273f1a; A11's [graded companion](graded-companion-inverse-agent11.md), blob 25354ce487e7b13491fea16925f917ff4747edb0, [triple theorem](triple-inverse-all-sizes-agent11.md), blob 45c1b079b1c265240d3d1f763e5c520e6ea222f6, and [all-size extension](corrected-subthreshold-inverse-agent11.md), blob 764005e3a0bcfaadbe527805bfdca7f77b9b44e8. These last documents establish the strict-characteristic weighted multiset classification used in Section 2; A140 independently reviewed it in [this report](independent-graded-review-agent140.md). The present Section 4 is new. We write out all the new mathematical steps.

### 1. Weighted prime projection

The four-point case is immediate: among the six pair sums any repeated value must come from disjoint pairs. Conversely such an equality gives exactly five values, because two different complementary equalities would force two distinct elements to differ by 2-torsion, which is absent. Henceforth \(m\ge5\), so \(p\ge m+2\).

Let \(S=\Sigma_h(A)\) have size \(p\). Translate \(A\) to contain zero and let \(K=\langle A\rangle\), a finitely generated abelian group. Consider any surjection \(\pi:K\to\mathbb F_q\) onto a prime field as additive group. All such primes satisfy \(q\ge p\): a finite torsion summand has prime orders at least \(p\); for a free summand choose a sufficiently large prime when using this statement. In particular we only use projections with \(q\ge p\). Since \(0\in A\) and \(A\) generates \(K\), its image is nonconstant. By comparing two \(h\)-subsets differing only in one element, the image of \(S\) has at least two elements, so each fiber \(n_s=|\{x\in S:\pi(x)=s\}|\) is less than \(p\).

Let \(m_b\) be the multiplicity of \(b\in\pi(A)\). For each occupancy profile \(0\le r_b\le m_b\), \(\sum_b r_b=h\), with projected sum \(s=\sum_b r_b b\), the general restricted-sum bound within each fiber, followed by Kneser, gives
\[
n_s\ \ge\ 1+\sum_b r_b(m_b-r_b). \tag{1}
\]
Indeed each individual restricted sumset, translated by fixed choices from the other fibers, embeds into the \(s\)-fiber of \(S\), so its size is less than \(p\). Thus the minimum with \(p(\ker\pi)\ge p\) in the individual bound is not saturated; and no stabilizer of the total fiber sumset can be nontrivial, again by its size. This also handles empty or full choices, whose sumsets are singletons.

Set
\[
g(X)=\prod_b(X-b)^{m_b},\qquad f(Z)=\prod_s(Z-s)^{n_s}.
\]
They have degrees \(m,p=d+1\). Let \(M\) be multiplication by \(X\) on \(\mathbb F_q[X]/(g)\), and let \(D_h\) denote the additive exterior action (\(D_h(T)\) applies \(T\) to one wedge factor at a time and sums). Then
\[
f(D_h(M))=0. \tag{2}
\]
For clarity, the local argument establishing (2) is independent of \(q>p\). Embed the exterior basis as alternants in the tensor algebra of the quotient. Chinese remaindering into a tuple of roots with multiplicities \(m_b\), each variable differs from its root by a variable nilpotent of order \(m_b\). For every block of \(r_b\) equal roots, an alternant is divisible by the block Vandermonde, of degree \(\binom{r_b}{2}\), and every surviving alternating monomial has distinct exponents within that block (characteristic is odd). A monomial after multiplication by \(f(\sum X_i)\) has total degree in the nilpotent variables at least \(n_s+\sum_b\binom{r_b}{2}\), whereas the maximum possible degree with distinct exponents is \(\sum_b[r_b(m_b-1)-\binom{r_b}{2}]\). Inequality (1) makes the former strictly greater. If any \(r_b>m_b\), no alternant survives in that block. Thus the product vanishes in every local factor, proving (2).

### 2. A prime quotient of characteristic strictly greater than p

Suppose such a projection exists with \(q>p\). For \(h,k\ge3\), apply the **weighted-root polynomial classification**, not merely the group-theoretic conclusion, in A11's three linked proofs. Their graded coefficient comparison starts from exactly (2), a monic annihilator of degree \(d+1\) for the additive compound of a split degree-\(m\) polynomial. Over characteristic \(q>d+1\), it forces the multiset of roots to be constant, an arithmetic progression, or one of the exceptional shapes at \((m,h,q)=(6,3,11)\) and \((8,3,17),(8,5,17)\). Both exceptional parameter pairs have composite \(d+1\) (10 and 16), and so are excluded here. Nonconstancy excludes the first shape. In particular the progression consists of \(m\) distinct roots.

For \(\min(h,k)=2\), replace \(h\) by 2 using complementation, which preserves the cardinality of \(S\). We use the polynomial form of Károlyi's proof of Lemma 11, Sections 2 and 4 of *An inverse theorem for the restricted set addition in Abelian groups*, https://karolyigy.web.elte.hu/inverse4.pdf (also Lemmas 12 and 14). Here is why the proof applies to repeated roots in (2). In the two-variable tensor realization, (2) gives
\[
(X-Y)f(X+Y)\in (g(X),g(Y)).
\]
Division by the monic \(g(X)\) and \(g(Y)\), with total degree nonincreasing, and antisymmetrization (2 is a unit) gives Károlyi's equation (1), with the quotient polynomial of degree at most \(m-2\). The induction on coefficients in Section 4 uses this equation and the degrees/monicity of \(g,f\); it does not use any further distinct-root or squarefreeness condition. Thus Lemma 11's conclusions for elementary symmetric coefficients hold also for this split multiset. The first two coefficients determine all coefficients of \(g\); compare with the progression with those first two coefficients over an algebraic closure, including a constant progression (Lemma 12). This gives a constant or progression multiset. The latter is distinct when its step is nonzero, since \(q>2m-3\). The constant case is impossible. The alternative direct justification of distinctness is the mixed-fiber strict inequality in the same paper, Section 6, proof of Lemma 25(ii): its mixed cases use only the cross-fiber bounds \(m_b+m_c-1\), repeated self-fiber bounds \(2m_b-3\), Cauchy–Davenport and the restricted-pair bound in the projected support. Here all these are untruncated by (1) and \(q>2m-3\), so the same argument gives at least \(2m-2\) sums if a nonconstant projection has a repeated root. Thus the use of the polynomial proof is not relying on the distinct-root condition of the statement of Lemma 11.

In both cases \(\pi(A)\) is a progression of \(m\) distinct roots and has exactly \(d+1=p\) restricted sums. Hence \(\pi\) is injective on both \(A\) and \(S\).

**Lifting observation.** Label the elements \(a_0,\dots,a_{m-1}\) according to their projected progression. If \(|i-j|\ge2\) for two gap indices \(i,j\in\{0,\dots,m-2\}\), compare the subsets \(\{a_{i+1},a_j\}\) and \(\{a_i,a_{j+1}\}\) with the same \(h-2\) other elements chosen outside those four. This is possible since \(h\le m-2\). The sums have the same projection, hence are equal by injectivity on \(S\). Therefore the two gaps agree. The graph of non-adjacent gap indices is connected when \(m-1\ge4\): 0 is connected to every index at least 2, and 1 is connected to 3. Thus all successive gaps agree, and \(A\) is a progression in \(G\). This observation will also be used for \(q=p\).

If \(K\) has a free summand we can choose a nonconstant projection for a prime \(q>p\). If its finite torsion subgroup has a prime divisor \(q>p\), we have such a projection as well. If neither holds, then \(K\) is a finite abelian \(p\)-group.

### 3. The characteristic-p projection is injective

For any nonzero projection \(\pi:K\to\mathbb F_p\), retain (2). We show that \(g\) cannot have both distinct and repeated roots. This extends the mixed-node obstruction of A131's C14 argument to \(d=p-1\).

Write \(J e_i=e_{i+1}\) on \(e_0,\dots,e_{m-1}\), with \(J e_{m-1}=0\), and \(L=D_h(J)\). Give \(e_{i_1}\wedge\cdots\wedge e_{i_h}\), with increasing indices, rank \(\sum i_l-h(h-1)/2\); the ranks run from 0 to \(d\). In the companion basis \(M\), its degree-one part is \(J\); all remaining terms have nonpositive degree. In characteristic \(p\), \(D_h(M)^p=D_h(M^p)\) (commuting single-factor actions). The latter changes at most one wedge index.

If the lower part of \(f=Z^p+\sum_{j=0}^{p-1}b_j Z^j\) has largest nonzero exponent \(2\le j<p\), its action of rank shift \(j\) is \(b_j L^j\). There is an input and output wedge differing in at least two indices for which \(L^j\) has a nonzero entry:
* \(j=2\): \(\{0,2\}\to\{1,3\}\), fill with the same \(h-2\) indices above 3. The coefficient is 2.
* \(j=3,h=2\): \(\{0,2\}\to\{1,4\}\) has coefficient 3. If \(j=3,h\ge3\), use \(\{0,1,3\}\to\{1,2,4\}\) and fill from above 4; again coefficient 3.
* \(4\le j\le d\): choose a Young diagram of \(j\) cells inside the \(h\)-by-\(k\) rectangle containing the upper-left \(2\)-by-\(2\) square (extend the square one cell at a time). Its wedge \(I=(i_1<\cdots<i_h)\) differs in at least two indices from \(v_0=e_0\wedge\cdots\wedge e_{h-1}\). The coefficient of \(I\) in \(L^jv_0\) is
\[
j!\frac{\prod_{u<v}(i_v-i_u)}{\prod_{v}i_v!},
\]
from the alternant expansion or the hook formula, and is a unit modulo \(p\), since \(j<p\) and all indices \(<m<p\).

This contradicts (2), so \(f=Z^p+b_1 Z+b_0\). Its image root set contains at least two points; hence \(b_1\ne0\) and \(f\) is squarefree. If \(g\) had a repeated root \(b\), an admissible occupancy with \(1\le r_b<m_b\) exists (choose one occurrence and exclude another, and choose \(h-1\) among the remaining \(m-2\)). Equation (1) would force a repeated root of \(f\), a contradiction. Thus every such \(\pi\) is injective on \(A\).

The dimension of \(K/pK\) is one: if it were at least two, some nonzero linear functional would kill the difference of two distinct elements of \(A\), contradicting injectivity. Consequently \(K\cong\mathbb Z/p^a\mathbb Z\). If \(a=1\) we are done. Otherwise reduce modulo \(p^2\), retaining injectivity on \(A\), and call the reduced set \(A'\), with restricted sumset \(S'\). The distinct projected \(m\)-set modulo \(p\) has all \(p=d+1\) restricted sums by Du–Pan, so \(S\to S'\to\mathbb F_p\) are bijective, and \(A'\) consists of distinct residue classes modulo \(p\). We must prove that \(\pi(A)\) is a progression. This is precisely where a characteristic-\(p\) argument on distinct projected nodes alone cannot work.

### 4. New valuation-one comparison over the length-two p-adic ring

Let \(R=\mathbb Z/p^2\mathbb Z\). Translate \(A'\) by its mean (m is a unit). Its root polynomial has form \(g=X^m-\sum_{j=2}^m c_j X^{m-j}\), with companion operator
\[
M=J+\sum_{j=2}^m c_j R_j,\qquad
R_j(e_{m-1})=e_{m-j},\quad R_j(e_i)=0\ (i<m-1).
\]
Its roots have pairwise unit differences, so the Chinese remainder theorem over \(R\) diagonalizes \(M\) over \(R\). In particular \(f(D_h(M))=0\), where \(f(Z)=\prod_{s\in S'}(Z-s)=Z^p+\sum_{i=1}^{p} f_i Z^{p-i}\). Since \(S'\) maps bijectively to \(\mathbb F_p\), \(f\equiv Z^p-Z\bmod p\). The coefficient of rank shift \(d=p-1\) in the annihilator gives \(f_1 L^d=0\), so \(f_1=0\) in \(R\) by the unit coefficient formula above.

Construct a comparison progression with roots \((2i-m+1)t\), \(0\le i<m\), and formal restricted-sum roots \((2i-d)t\), \(0\le i\le d\). All root polynomial coefficients are even polynomials in \(t\), and thus can be evaluated at
\[
t^2=u=\frac{6c_2}{m(m^2-1)}\in R.
\]
The denominator is a unit. Denote the resulting comparison data by stars, so \(c_2^*=c_2\). The annihilator identity \(f^*(D_h(M^*))=0\) is valid as a polynomial identity over \(\mathbb Z[u]\), because it holds for the progression over the rational function field in \(t\), where diagonalization is immediate. Its specialization therefore holds even if \(u\) has no square root in \(R\). Also \(f^*\bmod p=Z^p-t^{p-1}Z\), since its \(p\) roots are all formal multiples of \(t\). Hence \(f_i,f_i^*\) are divisible by \(p\) for \(i\le p-2\), and \(f_1=f_1^*=0\).

For each \(j\ge2\), the rank-shift \(p-j\) part of the annihilator has the form
\[
c_j P_j+f_j Q_j+\text{terms involving only lower-index coefficients}=0,
\quad
P_j=\sum_{i=0}^d L^{d-i}D_h(R_j)L^i,\quad Q_j=L^{p-j}. \tag{3}
\]
This follows by rank loss: a replacement \(R_j\) has shift \(1-j\), instead of shift 1 for \(J\). Each \(f_i\) incurs loss \(i\). For \(j=2\), equality of \(c_2,c_2^*\) gives \(f_2=f_2^*\) in \(R\), since \(Q_2v_0\) has a unit entry.

#### Lemma (valuation-one coupling for high shifts)

Whenever \(3\le j\le m\) and \(p-j\ge m\), the integral operator \(P_j\) is divisible by \(p\) and the two vectors
\[
 (P_j/p)v_0,\quad Q_jv_0
\]
are linearly independent modulo \(p\).

**Proof.** Divisibility follows by Frobenius over the polynomial ring in the coefficients \(c_i\): \(D_h(M)^p\equiv D_h(M^p)\bmod p\). The right side has no matrix entries of rank shift \(\ge m\) because it changes at most one wedge index. Thus every coefficient of the indicated shift on the left is divisible by \(p\), including \(P_j\).

Work over \(\mathbb Z_{(p)}\), where all integers prime to \(p\) are units. Put \(r=j-1\), so
\[
2\le r\le m-1,\qquad 2r+1\le m+r\le p-1=d.
\]
Let \(F e_i=i(m-i)e_{i-1}\) with the obvious zero at \(i=0\), and use \(F\) also for the induced additive action when no ambiguity results. Then \([F,L]\) acts as \(d-2s\) on rank \(s\).

The exterior module has a direct sum decomposition into strings with primitive basis vectors \(w\) born in rank \(t\), \(F w=0\), and vectors \(L^i w\) for \(0\le i\le d-2t\). Indeed
\[
F L^i w=i(d-2t-i+1)L^{i-1}w.
\]
The nonzero coefficients up to the end of each string are units. Rank by rank through the midpoint, the strings already constructed have \(F\) invertibly onto their previous-rank spaces; split off the kernel at the new rank. There is no nonzero primitive vector above the midpoint: if one existed, raise it until the next raising is zero and use the same formula, whose factors at such a rank are units (negative second factor of absolute value at most \(d\)). The strings therefore terminate at the stated lengths; their rank symmetry and the symmetry of the wedge ranks finish the decomposition. Equivalently, perform this construction modulo \(p\) and lift the kernel complements using the displayed unit maps; the lifted string basis has determinant a unit. Let \(E_t\) denote projection onto all strings born at \(t\). It commutes with \(L,F\).

On the original \(m\)-dimensional space, the image of \([J,X]\) on the shift-\(-r\) diagonal, with \(X\) of shift \(-(r+1)\), is exactly the zero-sum diagonal vectors (successive differences). The sum of the shift-\(-r\) diagonal entries of \(R_j\) is 1, whereas that of \(F^r\) is
\[
(r!)^2\sum_{i=r}^{m-1}\binom{i}{r}\binom{m-i+r-1}{r}
=(r!)^2\binom{m+r}{2r+1},
\]
a unit. Hence \(R_j=\lambda F^r+[J,X]\) for a unit \(\lambda\). Write \(U=D_h(F^r)\). In \(P_j\) the commutator contribution telescopes to \([L^{d+1},D_h(X)]=0\), so \(P_j=\lambda\sum_i L^{d-i}U L^i\).

Unlike the strict-characteristic primitive criterion, we do not need a component in the **top** primitive rank \(r\). It suffices that \(D_h(J^r)v_0\) is not proportional to \(L^r v_0\) modulo \(p\). For \(r=2\), the row and column hooks of size 2 have coefficients \(+1,-1\) in the former and \(1,1\) in the latter. For \(r=3\), use the hook \((2,1)\) and either a three-cell row or column (one fits because \(m\ge5\)); coefficients are \(-1,+1\) versus \(2,1\). For \(r\ge4\), a diagram of size \(r\) containing a two-by-two square exists, and has coefficient zero in the single-index action but a unit in \(L^r v_0\) by the factorial formula. Meanwhile that single-index action is nonzero: move index \(i=\max(0,h-r)\) to \(i+r\in[h,m-1]\). These facts prove nonproportionality in all cases. Therefore there exists \(1\le t\le r\) for which \(E_t D_h(J^r)v_0\) is nonzero modulo \(p\).

On the original space, conjugate \(F\) by the formal exponential of \(J\) (or compute the repeated commutators): the result is \(F-x[F,J]-x^2J\). Taking the leading coefficient in the r-th power gives
\[
(\operatorname{ad}L)^{2r}U=(-1)^r(2r)!\,D_h(J^r).
\]
This identity is valid integrally; the scalar is a unit. Put \(s=r+t\), \(a=r-t\), \(N=d-s\). Because \(U\) commutes with the lowering operator \(F\) and has rank shift \(-r\), there are primitive vectors \(w_i\) in rank \(t\) of \(E_t\) with
\[
E_t U L^i v_0=0\ (i<s),\qquad
E_t U L^i v_0=L^{i-s}w_i\ (s\le i\le d).
\]
The commutator identity and the nonzero component just selected imply that at least one of these \(w_i\) is nonzero modulo \(p\). Applying \(F\) on both sides yields, for \(i>s\),
\[
(i-s)(d-i+a+1)w_i=i(d-i+1)w_{i-1}.
\]
All factors are units; thus \(w_s\) is nonzero modulo \(p\) and
\[
w_{s+l}=\binom{s+l}{s}\frac{\binom{N}{l}}{\binom{N+a}{l}} w_s
\qquad(0\le l\le N).
\]
Consequently
\[
E_tP_j v_0
=\lambda L^N w_s\sum_{l=0}^N
 \binom{s+l}{s}\frac{\binom{N}{l}}{\binom{N+a}{l}}
=\lambda L^N w_s\,\frac{\binom{d+a+1}{2r+1}}{\binom{d-2t}{a}}.
\tag{4}
\]
The summation identity follows by replacing the ratio by
\(\binom{N+a-l}{a}/\binom{N+a}{a}\) and using Vandermonde convolution; \(N+a=d-2t\) and \(s+a+1=2r+1\).

In (4) the denominator is a unit. The numerator \(\binom{p+a}{2r+1}\) has valuation exactly one: \(0\le a\le r-1<2r+1<p\), and its numerator product contains exactly one multiple of \(p\), while its denominator has none. Also \(N\le d-2t\) and \(L^N w_s\) is nonzero modulo \(p\) by the string basis. It follows that \(E_t (P_j/p)v_0\) is nonzero modulo \(p\). On the other hand \(E_t Q_jv_0=0\) since \(v_0\) is in the rank-zero string, and \(Q_jv_0\ne0\) modulo \(p\). This proves the lemma. \(\square\)

#### Finish the comparison

Induct on \(j=3,\dots,m\). First consider the consecutive high-shift range \(p-j\ge m\). Assume \(c_i\equiv c_i^*\bmod p\) and \(f_i=f_i^*\) in \(R\) for \(i<j\). In this shift, every coefficient of \(D_h(M)^p\), as a polynomial in the \(c_i\), is divisible by \(p\), by the same Frobenius argument. Therefore the difference of its lower-index terms in (3) vanishes modulo \(p^2\). The other lower-index terms also cancel modulo \(p^2\), since the \(f_i\) are divisible by \(p\) and agree in \(R\). Divide the remaining equality by \(p\) and reduce modulo \(p\):
\[
(c_j-c_j^*)(P_j/p)+((f_j-f_j^*)/p)Q_j=0.
\]
Apply to \(v_0\) and use the lemma. This gives \(c_j=c_j^*\bmod p\) and \(f_j=f_j^*\) in \(R\).

In the remaining, low-shift range \(p-j\le m-1\), compare (3) directly modulo \(p\). All \(f_i,f_i^*\) for \(i\le m\le p-2\) vanish; previously compared \(c_i\) agree modulo \(p\). Thus \((c_j-c_j^*)P_j=0\). By Frobenius and extraction of the linear \(c_j\) term in \(M^p\),
\[
P_j\equiv D_h(J^{p-j})\pmod p.
\]
Indeed the single wrap at \(R_j\), from each valid source \(e_i\) to output \(e_{i+p-j}\), has exactly one possible position, after \(m-1-i\) upward steps. This operator is nonzero: \(1\le p-j\le m-1\), so a wedge with index \(i\) but not \(i+p-j\) gives a nonzero single replacement. Therefore \(c_j=c_j^*\bmod p\). This induction requires no equality of the later \(f_i\) modulo \(p^2\).

All coefficients of \(g\bmod p\) now agree with those of the comparison progression. Since \(g\bmod p\) has \(m\) distinct roots in \(\mathbb F_p\), the formal \(t\) is nonzero and belongs to \(\mathbb F_p\) (the difference of consecutive formal progression roots is \(2t\)). Thus \(\pi(A)\) is a progression, and the lifting observation in Section 2, applied to the original \(A,S\), makes \(A\) an arithmetic progression in \(G\).

### 5. Sufficiency and the complete parameter picture

For a progression of \(m\) distinct elements with step \(b\ne0\), its restricted index sums fill the integer interval from \(h(h-1)/2\) to \(h(2m-h-1)/2\), of length \(d+1\). This follows by successively increasing a legal entry of the ordered index tuple until the maximal tuple. Since \(\operatorname{ord}(b)\ge p=d+1\), the sums are distinct across this interval. If \(A\) is contained in an order-\(p\) coset, its restricted sums lie in one order-\(p\) coset, and Du–Pan gives at least \(p\) sums. This completes the boundary proof.

In combination with the strict classifications already proved in the dossier, one obtains the full inverse classification of equality in the direct bound, for \(2\le h\le m-2\):

* \(p(G)>d+1\): A11's corrected classification (progressions, four-point parallelograms, and precisely the two exceptional affine types for \(m=6,8\) in order 11 and 17 respectively).
* \(p(G)=d+1\): the theorem above.
* \(p(G)<d+1\): equality \(|S|=p(G)\) occurs exactly for subsets of an order-\(p(G)\) coset. A131's strict-threshold proof gives this for \(m\le p(G)\) (its prime projection proof extends to infinite \(G\): if the finitely generated difference group has a free summand, take \(q>\max(p,d+1)\), excluded by the weighted direct bound). For \(m>p(G)\) equality cannot occur, as follows. If \(p\ge5\), take any \(p\)-subset \(B\subseteq A\). Choose \(h'\) between 2 and \(p-2\) satisfying \(h'\le h\) and \(h-h'\le m-p\), possible since \(h,k\ge2\). Fix \(h-h'\) elements outside \(B\). Their sum translates \(\Sigma_{h'}(B)\) into \(S\), so \(|\Sigma_{h'}(B)|=p\), with \(p<h'(p-h')+1\). The strict-threshold theorem implies every \(p\)-subset is in an order-\(p\) coset. Any two \(p\)-subsets differing by one element share at least two elements, so their order-\(p\) cosets must coincide (distinct order-\(p\) subgroups have trivial intersection). Connectivity of the replacement graph then puts all of \(A\) in a single \(p\)-element coset, contradicting \(m>p\). For \(p=2\), four distinct elements have at least three restricted pair sums (fix one element); for \(p=3\), they have at least five since no 2-torsion permits two complementary pair collisions. Fixing \(h-2\) other elements is possible since \(k\ge2\), and embeds these sums into \(S\), contradicting \(|S|=p\).

For \(h=1\) or \(h=m-1\), equality is tautological exactly when \(m\le p(G)\); for \(h=0,m\), it is automatic. This parameter picture is conditional only on the already documented strict companion theorems, not on any new unproved conjecture.

## Verification obligations and novelty

The new general proof should be reviewed independently, especially the extension of Károlyi's polynomial lemma to a weighted split polynomial, the integral string decomposition, the rank-loss induction modulo \(p^2\), and equation (4). In the same invocation the strict all-size proof's five residual integer rank minors were independently kernel-checked (Ranks146.lean; CI run 49433142396, head 1e17a67a4ae0f7be4dcfb3e92e7e9f30f5b2a20c); these certificates do not formalize the new boundary proof. No claims of external priority have been made for the full inverse companion theorem. The strict original C14 priority issue with Cavalcante's 2026 preprint remains separate.
