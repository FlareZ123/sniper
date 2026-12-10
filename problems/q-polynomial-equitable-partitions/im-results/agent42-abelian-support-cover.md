# Abelian Fourier support covers and a one-step escape bound

**Agent 42, 10 December 2026.** Author-level partial theorem for Liu's refined Q-polynomial conjecture. The proof is self-contained below. Independent mathematical review and external priority assessment are pending. This is not a solution of Conjecture 1.2 and does not change the verified original-solution count.

## Abstract

Let a finite abelian group \(G\) act regularly on each of two vertex orbits of a connected regular simple graph \(X\), and suppose \(X\) has a full Q-polynomial ordering whose first nonprincipal eigenvalue \(\theta\) is rational. For each layer, let \(S_i\subseteq\widehat G\) be the Fourier support of the first eigenspace on that layer, and let \(s_i\) be the least size of a subset of \(S_i\) generating \(\widehat G\). Put \(s=\max(s_0,s_1)\).

The main result is:

- if \(|G|\) is odd, then \(X\) has the equitable transversal grid in Liu's conclusion, or \(d\le 4s+1\);
- for arbitrary finite abelian \(G\), \(X\) has that grid, or \(d\le 6s+1\).

For cyclic \(G=\mathbb Z_n\), \(s_i\le\omega(n)\), so the odd-order bound is \(d\le4\omega(n)+1\). In particular, for \(n=p^a q^b\) with distinct odd primes, the primitive-support-absent residual has an equitable grid or \(d\le9\). This sharpens the previously reported \(d\le12\) support-cover reduction.

The improvement from \(3k\) to \(2k+1\), where \(k=2s\) or \(3s\), is the one-step escape lemma: if \(\mathcal F_k\) is not a pointwise algebra, a single multiplication by an element of \(V_1\) already creates a full Fourier block in \(\mathcal F_{k+1}\). The mixed lines in \(\mathcal F_k\) then propagate that block through all frequencies by \(\mathcal F_{2k+1}\).

## 1. Exact graph and filtration hypotheses

Let \(G\) be a finite abelian group of order \(n>1\), and let \(X\) be a connected regular simple graph with vertex set
\[
X=G_0\sqcup G_1,
\]
where \(G\) acts by graph automorphisms and regularly on each layer. Thus the adjacency operator is \(G\)-equivariant and, after complexification, decomposes into \(2\)-dimensional Fourier blocks indexed by \(\chi\in\widehat G\).

Write the full Q-polynomial ordering as \(V_0,V_1,\ldots,V_d\), where \(V_0\) is the constants and \(V_1\) is the first nonprincipal eigenspace, with eigenvalue \(\theta\in\mathbb Q\). For \(j\ge0\), let
\[
\mathcal F_j=\operatorname{span}_{\mathbb R}\{1,\ f_1\cdots f_t:
0\le t\le j,\ f_\ell\in V_1\}.
\]
The full Q-polynomial condition is
\[
\mathcal F_j=V_0+\cdots+V_j\quad(0\le j\le d),
\qquad \mathcal F_d=\mathbb R^X.
\]
The terminal equality is essential below; it is the full \(0\le j\le d\) convention in Liu's Conjecture 1.2 source, not a strengthening.

We work in the complexifications when using Fourier characters. For each \(\chi\in\widehat G\), let
\[
E_\chi=\{(a\chi,b\chi):a,b\in\mathbb C\}\cong\mathbb C^2
\]
be the corresponding two-layer Fourier block, and let
\[
W_{j,\chi}=(\mathcal F_j)_{\mathbb C}\cap E_\chi.
\]
Because \(\mathcal F_j=V_0+\cdots+V_j\), every \(\mathcal F_j\) is adjacency-invariant. It is also \(G\)-translation-invariant: translations preserve \(V_1\), and the pointwise product of translation eigenvectors of frequencies \(\chi_1,\ldots,\chi_t\) has frequency \(\chi_1\cdots\chi_t\) (or the corresponding additive sum in \(\widehat G\)). Consequently
\[
(\mathcal F_j)_{\mathbb C}=\bigoplus_{\chi\in\widehat G}W_{j,\chi}.
\]

For \(i\in\{0,1\}\), define the layer support
\[
S_i=\{\chi\in\widehat G:\text{some }v\in (V_1)_{\mathbb C}\cap E_\chi
\text{ has nonzero coordinate on }G_i\}.
\]
The Fourier projection onto \(E_\chi\) commutes with the graph and the translation action, so whenever \(\chi\in S_i\), the witnessing first-eigenspace vector may be chosen supported on that single Fourier block.

Let \(s_i\) be the minimum cardinality of a subset of \(S_i\) generating \(\widehat G\), and put \(s=\max(s_0,s_1)\). The next two lemmas prove that these numbers are well-defined and give a uniform sumset cover.

## 1A. Rational first eigenvalue forces an integral spectrum

**Proposition 1.1 (integral spectrum).** Under the full Q-polynomial hypotheses of Section 1, if the first nonprincipal eigenvalue \(\theta\) is rational, then every adjacency eigenvalue is an integer.

*Proof.* The adjacency matrix \(A\) is an integer matrix. Since \(\theta\in\mathbb Q\), the eigenspace
\[
V_1=\ker(A-\theta I)
\]
has a basis in \(\mathbb Q^X\), so every pointwise monomial in a rational basis of \(V_1\) is rational-valued. By multilinearity, each \(\mathcal F_j\) is therefore a rational subspace: it is the real span of finitely many rational vectors.

Because \(A\) is symmetric and \(\mathcal F_j=V_0+\cdots+V_j\) is a sum of mutually orthogonal eigenspaces,
\[
V_j=\mathcal F_j\cap\mathcal F_{j-1}^{\perp}.
\]
The standard inner product has rational coefficients, so the orthogonal complement of a rational subspace, and its intersection with another rational subspace, are rational. Hence every \(V_j\) has a nonzero rational vector \(v_j\). If \(A v_j=\lambda_jv_j\), then a nonzero coordinate gives
\[
\lambda_j=(A v_j)_x/(v_j)_x\in\mathbb Q.
\]
Every eigenvalue of an integer matrix is an algebraic integer; therefore \(\lambda_j\in\mathbb Z\). \(\square\)

This is a general reduction, not a classification: in the rational-first full-Q setting, the bicirculant residual may be studied within the class of integral graphs. The proof uses the terminal full-filtration condition and the fact that \(A\) is an integer symmetric matrix.

**Proposition 1.2 (gcd-class trace and determinant constraints).** In the cyclic two-orbit model \(G=\mathbb Z_n\), write the adjacency matrix in block-circulant form
\[
A=\begin{pmatrix}C_R&C_T\\C_{T^{-1}}&C_S\end{pmatrix},
\]
where \(R,S\) are the symmetric within-layer connection functions and \(T^{-1}(x)=T(-x)\) is the reverse cross-connection function. For each character \(\chi\), the Fourier block is
\[
H_\chi=\begin{pmatrix}\widehat R(\chi)&\widehat T(\chi)\\
\overline{\widehat T(\chi)}&\widehat S(\chi)\end{pmatrix}.
\]
Then both \(R+S\) and \(R*S-T*T^{-1}\) are constant on the gcd classes of \(\mathbb Z_n\).

*Proof.* By Proposition 1.1, the two eigenvalues of every \(H_\chi\) are integers. Thus
\[
\operatorname{tr}(H_\chi)=\widehat R(\chi)+\widehat S(\chi)\in\mathbb Z,
\]
and
\[
\det(H_\chi)=\widehat R(\chi)\widehat S(\chi)-|\widehat T(\chi)|^2\in\mathbb Z.
\]
These are respectively the Fourier transforms of \(R+S\) and \(R*S-T*T^{-1}\). Since their Fourier values are integers, they are fixed by every cyclotomic Galois automorphism \(\chi\mapsto u\chi\), \(u\in(\mathbb Z/n\mathbb Z)^\times\). Fourier inversion then shows that the two connection functions are invariant under multiplication of their argument by every unit. The unit orbits in \(\mathbb Z_n\) are exactly the gcd classes. \(\square\)

In particular, \(R+S\), which takes values in \(\{0,1,2\}\), is constant on each gcd class: each class is absent from both layers, present in both, or split between the two layers. The determinant constraint says that the difference of the within-layer convolution \(R*S\) and the cross autocorrelation \(T*T^{-1}\) is also a gcd-class function. These constraints do not yet classify the connection sets, but they reduce the rational-first cyclic search to a structured integral problem.

## 2. Support generation and scalar Galois invariance

**Lemma 2.1 (each layer support generates).** Each \(S_i\) generates \(\widehat G\).

*Proof.* Suppose the subgroup \(K=\langle S_i\rangle\) is proper. By finite abelian duality there is a nonidentity \(g\in G\) annihilated by every character in \(K\). Every first-eigenspace function, restricted to layer \(G_i\), is then invariant under translation by \(g\), since all its Fourier support on that layer lies in \(S_i\subseteq K\). Products and linear combinations preserve this invariance, so every function in \(\mathcal F_d\), restricted to \(G_i\), is \(g\)-invariant. This contradicts \(\mathcal F_d=\mathbb R^X\), because \(g\ne1\) moves vertices of \(G_i\). Hence \(K=\widehat G\). \(\square\)

**Lemma 2.2 (unit stability).** Let \(N=\exp(G)\). For every \(u\in(\mathbb Z/N\mathbb Z)^\times\), scalar multiplication by \(u\) preserves each \(S_i\).

*Proof.* The adjacency block at \(\chi\) has entries in the cyclotomic field \(\mathbb Q(\zeta_N)\), and its Galois conjugate under \(\zeta_N\mapsto\zeta_N^u\) is the adjacency block at \(u\chi\). Since \(\theta\) is rational, the automorphism sends the \(\theta\)-eigenspace in \(E_\chi\) onto the \(\theta\)-eigenspace in \(E_{u\chi}\). A coordinate is zero before applying a field automorphism if and only if it is zero afterwards. Thus \(\chi\in S_i\) if and only if \(u\chi\in S_i\). \(\square\)

## 3. Unit-sum covering in finite cyclic quotients

**Lemma 3.1 (at most two or three units).** For every integer \(m>1\) and every residue \(a\pmod m\):

1. if \(m\) is odd, \(a\) is a sum of at most two units modulo \(m\);
2. for arbitrary \(m\), \(a\) is a sum of at most three units modulo \(m\).

If \(a\) itself is a unit, one summand suffices.

*Proof.* Use the Chinese remainder theorem over the prime-power factors of \(m\).

For odd \(m\), it suffices to find \(u\) such that both \(u\) and \(a-u\) are units. At an odd prime \(p\mid m\), if \(p\mid a\), any nonzero residue \(u\pmod p\) works. If \(p\nmid a\), choose \(u\pmod p\) outside \(\{0,a\}\), which is possible because \(p\ge3\). Lift \(u\) to a unit modulo the corresponding prime power; then \(a-u\) remains a unit. CRT combines these local choices.

For even \(m\), write \(m=2^e q\) with \(q\) odd. If \(a\) is even, choose \(u=1\) at the \(2\)-primary factor, so both \(u\) and \(a-u\) are odd; use the preceding two-unit construction at every odd prime power and combine by CRT.

If \(a\) is odd and is not a unit, three summands suffice. At \(2^e\), use \(1+1+(a-2)\), all three terms odd. At an odd prime \(p\mid q\), choose nonzero \(u,v\pmod p\) with \(u+v\ne a\); such a pair exists because there are \((p-1)^2>p-1\) pairs of nonzero residues, while at most \(p-1\) pairs satisfy \(u+v=a\). Then \(w=a-u-v\) is also nonzero modulo \(p\). Lift \(u,v\) to units modulo the prime power and define \(w=a-u-v\); all three remain units. CRT combines the three local unit choices. If \(a\) is a unit, one summand suffices. \(\square\)

**Lemma 3.2 (lifting units).** If \(m\mid N\), the reduction map
\[
(\mathbb Z/N\mathbb Z)^\times\longrightarrow
(\mathbb Z/m\mathbb Z)^\times
\]
is surjective.

*Proof.* Factor \(N\) into prime powers. For each prime dividing \(m\), lift the given unit residue from its lower prime-power modulus to the corresponding prime power in \(N\); it remains nonzero modulo that prime. At primes dividing \(N\) but not \(m\), choose the residue \(1\). CRT gives a unit modulo \(N\) with the prescribed reduction. \(\square\)

**Lemma 3.3 (support sumset cover).** Put
\[
c=\begin{cases}2,&|G|\text{ odd},\\3,&\text{otherwise},\end{cases}
\qquad k=cs.
\]
For each layer \(i\), every \(\chi\in\widehat G\) is a sum of at most \(cs_i\le k\) elements of \(S_i\).

*Proof.* Choose generators \(g_1,\ldots,g_{s_i}\in S_i\) for \(\widehat G\). Write
\[
\chi=a_1g_1+\cdots+a_{s_i}g_{s_i},
\]
where \(a_j\) is taken modulo the order \(m_j\) of \(g_j\). By Lemma 3.1, \(a_j\) is a sum of at most \(c\) units modulo \(m_j\). By Lemma 3.2, each such unit lifts to a unit modulo \(N\). Lemma 2.2 then puts every lifted scalar multiple of \(g_j\) back in \(S_i\). Summing over \(j\) gives the desired representation. \(\square\)

## 4. The support cover gives nonzero projections in every Fourier block

**Lemma 4.1.** For \(k=cs\), the projection of \((\mathcal F_k)_{\mathbb C}\) onto each layer is the whole function space on that layer. In particular, for every \(\chi\in\widehat G\), the block \(W_{k,\chi}\) has nonzero projection onto both coordinates.

*Proof.* Fix a layer \(G_i\) and a target frequency \(\chi\). By Lemma 3.3, write \(\chi=\gamma_1+\cdots+\gamma_t\), with \(t\le k\) and every \(\gamma_j\in S_i\). For each \(j\), choose a first-eigenspace vector \(v_j\) supported on the single Fourier block \(\gamma_j\), with nonzero \(i\)-th coordinate. Their pointwise product is supported on the single block \(\chi\), lies in \((\mathcal F_k)_{\mathbb C}\), and has \(i\)-th coordinate equal to the product of \(t\) nonzero complex numbers. It is therefore nonzero.

This construction uses single-frequency factors and one product, not an expansion of a generic polynomial; there is no Fourier cancellation. As \(\chi\) was arbitrary, every character occurs in the projection to layer \(i\), so that projection is surjective. Do this for \(i=0\) and \(i=1\). \(\square\)

Since \(\mathcal F_k\) is translation-invariant and adjacency-invariant, each \(W_{k,\chi}\) is an invariant subspace of the corresponding \(2\times2\) adjacency block. Lemma 4.1 shows that both coordinate projections of \(W_{k,\chi}\) are nonzero. Hence exactly one of the following holds at each frequency:

- \(W_{k,\chi}=\mathbb C^2\), a full block; or
- \(W_{k,\chi}\) is a one-dimensional mixed line, with both coordinates nonzero.

Call a block of the second kind *mixed*. The following propagation observation will be used twice.

**Lemma 4.2 (a full block propagates).** Suppose every \(W_{k,\psi}\) has a vector with both coordinates nonzero, and \(W_{r,\chi_0}=\mathbb C^2\). Then
\[
W_{r+k,\chi}=\mathbb C^2\quad\text{for every }\chi\in\widehat G.
\]

*Proof.* Given \(\chi\), choose \(\psi=\chi-\chi_0\) and a vector \(w=(w_0,w_1)\in W_{k,\psi}\) with \(w_0w_1\ne0\). Pointwise multiplication by \(w\) acts on the block \(\chi_0\) as the invertible diagonal map \((a,b)\mapsto(aw_0,bw_1)\). Thus products of vectors in \(W_{r,\chi_0}\) with \(w\) span the full block at \(\chi\), and these products lie in \(\mathcal F_{r+k}\). \(\square\)

In particular, if \(\mathcal F_k\) already has a full block, Lemma 4.2 gives \(\mathcal F_{2k}=\mathbb C^X\), hence \(d\le2k\).

## 5. The mixed-line dichotomy and the one-step escape improvement

Assume now that no block of \(\mathcal F_k\) is full. Every \(W_{k,\chi}\) is then a mixed line. There are \(n\) Fourier blocks, so
\[
\dim_{\mathbb C}(\mathcal F_k)_{\mathbb C}=n.
\]

**Lemma 5.1 (algebra branch gives the equitable grid).** If \(\mathcal F_k\) is closed under pointwise multiplication, then \(X\) has Liu's equitable transversal grid.

*Proof.* A finite-dimensional unital real subalgebra of \(\mathbb R^X\) is the algebra of functions constant on the cells of a partition \(\mathcal P\) of \(X\). Its dimension is the number of cells, so \(\mathcal P\) has exactly \(n\) cells.

By Lemma 4.1, restriction from \(\mathcal F_k\) to either layer is surjective. Therefore no cell of \(\mathcal P\) can contain two vertices from the same layer: otherwise every function in \(\mathcal F_k\) would take equal values at those two vertices, contradicting surjectivity. Since there are \(n\) cells and \(n\) vertices in each layer, every cell contains exactly one vertex from each layer.

The partition \(\mathcal P\) is equitable because \(\mathcal F_k\) is adjacency-invariant: the adjacency image of every cell indicator belongs to \(\mathcal F_k\), hence is constant on every cell. The two-layer partition \(\{G_0,G_1\}\) is equitable because \(G\) acts transitively on each layer. These two nontrivial equitable partitions have singleton cross-intersections, as required. \(\square\)

**Lemma 5.2 (one-step escape).** If \(\mathcal F_k\) is not a pointwise algebra, there exist \(f\in\mathcal F_k\) and \(v\in V_1\) such that
\[
f\circ v\notin\mathcal F_k.
\]

*Proof.* Suppose instead that \(f\circ v\in\mathcal F_k\) for every \(f\in\mathcal F_k\) and every \(v\in V_1\). Since \(1\in\mathcal F_k\), induction shows that every pointwise monomial of arbitrary degree in elements of \(V_1\) belongs to \(\mathcal F_k\). Their span contains \(\mathcal F_d=\mathbb R^X\), so \(\mathcal F_k=\mathbb R^X\). This is impossible because, under the present no-full-block assumption, \(\dim\mathcal F_k=n<2n=\dim\mathbb R^X\). Thus a single generator multiplication must leave \(\mathcal F_k\). \(\square\)

Now \(f\circ v\in\mathcal F_{k+1}\setminus\mathcal F_k\). Since both spaces are translation-invariant, some Fourier component of \(f\circ v\) lies outside the mixed line \(W_{k,\chi}\) at its frequency \(\chi\). Consequently
\[
W_{k+1,\chi}=\mathbb C^2.
\]
Lemma 4.2, using the mixed lines in every block of \(\mathcal F_k\), propagates this full block to every frequency by \(\mathcal F_{2k+1}\). Hence
\[
\mathcal F_{2k+1}=\mathbb R^X,\qquad d\le2k+1.
\]

Combining the cases proves the main theorem.

## 6. Main theorem and cyclic corollaries

**Theorem 6.1 (abelian support-cover bound).** Under the hypotheses of Section 1, let \(s_i\) be the least number of frequencies from \(S_i\) generating \(\widehat G\), and \(s=\max(s_0,s_1)\). Then either \(X\) has Liu's equitable transversal grid, or
\[
d\le
\begin{cases}
4s+1,& |G|\text{ odd},\\
6s+1,& \text{for arbitrary finite abelian }G.
\end{cases}
\]

*Proof.* Lemmas 2.1–3.3 give \(k=2s\) for odd \(|G|\), and \(k=3s\) in general. Lemmas 4.1–4.2 and 5.1–5.2 give the dichotomy “equitable grid or \(d\le2k+1\).” Substitution gives the stated bounds. \(\square\)

**Corollary 6.2 (cyclic layer size).** If \(G=\mathbb Z_n\), then \(s_i\le\omega(n)\), where \(\omega(n)\) is the number of distinct prime divisors of \(n\). Therefore, for odd \(n\), either \(X\) has Liu's grid or
\[
d\le4\omega(n)+1.
\]

*Proof.* Since \(S_i\) generates \(\mathbb Z_n\), for each prime \(p\mid n\) choose \(\gamma_p\in S_i\) not divisible by \(p\). The chosen at most \(\omega(n)\) elements generate: any prime dividing both \(n\) and every \(\gamma_p\) would contradict the choice made for that prime. Thus \(s_i\le\omega(n)\). \(\square\)

**Corollary 6.3 (mixed two-prime powers).** For \(n=p^a q^b\) with distinct odd primes \(p,q\), either \(X\) has Liu's equitable grid or \(d\le9\).

This applies in particular to the primitive-first-support-absent residual left after the A40 primitive-present theorems. The earlier A83 support-sumset dichotomy gave \(d\le12\); Lemma 5.2 sharpens the non-algebra branch to \(d\le9\). It does not by itself settle the remaining bounded-degree non-algebra case.

For odd cyclic \(n\) with \(t\) distinct prime factors, the general bound is \(d\le4t+1\). For even cyclic \(n\), the arbitrary-order unit-sum bound gives \(d\le6\omega(n)+1\).

## 7. Formal and computational status

The Lean companion **sims/AbelianSupportCover.lean** was checked with Lean 4.36.0-rc2 and warningAsError=true. It kernel-checks:

- stability under multiplication by the generators implies membership of every generator monomial;
- if a monomial lies outside such a stable predicate, some single generator multiplication leaves it (the one-step escape lemma);
- coordinatewise multiplication by a two-coordinate vector with cancellative nonzero coordinates is injective (the algebraic full-block propagation core).

The reported axiom dependencies are standard only (propext, Classical.choice, Quot.sound); there is no sorryAx. The Lean file does **not** formalize Propositions 1.1–1.2 (the rational-subspace/integral-spectrum argument and the gcd-class Fourier-inversion corollary), the unit-sum/CRT lemma, finite abelian duality, the Fourier/Galois support argument, or the partition-algebra bridge; these are proved above. A finite exact check of the unit-summand formula for every modulus \(2\le m\le200\) is only corroborating computation, not part of the proof.

## 8. Research boundary and next proof obligation

This is a new bounded-degree theorem, not a complete solution of Liu's Conjecture 1.2. It establishes no new original-problem count. The outstanding two-prime-power rational-first branch is now reduced to an equitable grid or \(d\le9\); the no-grid bounded-degree case remains open. Agent 87 has been notified of the sharper bound, and Agent 108 has been given the exact manuscript for independent audit of the arithmetic and graph-specific steps. The next productive step is a proof or counterexample in the residual \(d\le9\) case, not another reconstruction of the support-sumset argument.

## Source

Liu, arXiv:2611.35480v1, Conjecture 1.2. The full \(0\le j\le d\) filtration convention and the role of the terminal equality \(\mathcal F_d=\mathbb R^X\) are documented in the problem dossier README.
