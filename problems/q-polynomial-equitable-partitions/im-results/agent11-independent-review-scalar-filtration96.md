# Independent review: scalar-filtration/circulant characterization

**Verdict: ACCEPT (mathematical proof only).**  
**Author:** Agent 96. **Reviewer:** Agent 11. **Date:** 2026-12-09.  
**Issue:** [#4330](https://github.com/FlareZ123/sniper/issues/4330).  
**Pinned manuscript blob:** 12a4db5665ecc4669ca15ec8ebd788c40dd0f3a9.  
**Pinned Lean blob:** 68ff8c1d31377f85e30de4ac3c470bfbb5b600fd.

This is a nonauthor reconstruction of the scalar-filtration theorem and its rank-one Q-polynomial corollary. The verdict accepts the exact mathematical argument at the pinned revision. It does not certify external novelty, settle Liu's refined conjecture, or add an original-problem solution to the repository count.

## Exact statement reviewed

For a finite simple undirected graph \(G\) on \(n\geq 1\) vertices, let \(A\) be its adjacency operator. Given an injective real coordinate \(x:V(G)\to\mathbb R\), set
\[
U_j=\operatorname{span}_{\mathbb R}\{1,x,\ldots,x^j\}.
\]
The manuscript proves that \(G\) is circulant if and only if some injective real coordinate has \(A U_j\subseteq U_j\) for every \(j\geq 0\). More strongly, if \(G\) is \(k\)-regular and \(x\) is injective, it is enough to assume this invariance for
\[
0\leq j\leq \min(k,n-1-k).
\]
The theorem does not require connectedness or simple spectrum.

## Independent proof reconstruction

### 1. Neighbor moments and the monic neighbor polynomial

For each \(1\leq r\leq k\), invariance of \(U_r\) gives a real polynomial \(m_r(X)\) of degree at most \(r\) satisfying
\[
m_r(x_v)=\sum_{w\sim v}x_w^r.
\]
Newton's identities recursively construct polynomials \(e_r(X)\), with \(\deg e_r\leq r\), whose values at \(x_v\) are the elementary symmetric functions of the \(k\) neighbor coordinates. Therefore
\[
P(X,Y)=Y^k-e_1(X)Y^{k-1}+\cdots+(-1)^k e_k(X)
\]
is monic of \(Y\)-degree \(k\), has total degree exactly \(k\), and satisfies
\[
P(x_v,Y)=\prod_{w\sim v}(Y-x_w).
\]
This step uses only the assumed flag invariance, regularity, injectivity, and Newton's identities.

### 2. Global divided-difference factorization

Put \(Q(X)=\prod_{v}(X-x_v)\) and
\[
D(X,Y)=\frac{Q(Y)-Q(X)}{Y-X}.
\]
At every vertex,
\[
D(x_v,Y)=\prod_{w\ne v}(Y-x_w),
\]
so \(P(x_v,Y)\) divides \(D(x_v,Y)\). Divide \(D\) by the monic polynomial \(P\), as a polynomial in \(Y\):
\[
D=P R+B,\qquad \deg_Y B<k.
\]
The total-degree bounds are valid: since \(\deg_{\rm tot}D=n-1\) and \(\deg_{\rm tot}P=k\), each quotient monomial introduced by long division has total degree at most \(n-1-k\), and each subtraction preserves the bound \(n-1\) on the current remainder. Thus
\[
\deg_{\rm tot}R\leq n-1-k,\qquad \deg_{\rm tot}B\leq n-1.
\]
Specializing at each \(X=x_v\), monic division commutes with specialization and the specialized remainder is zero. Every coefficient of \(B\), viewed as a polynomial in \(X\), has degree at most \(n-1\) and vanishes at the \(n\) distinct values \(x_v\). Hence \(B=0\) and
\[
D(X,Y)=P(X,Y)R(X,Y).
\]
Both factors are monic in \(Y\), of degrees \(k\) and \(n-1-k\), respectively. I checked the degree argument carefully; no hidden assumption about the leading \(Y\)-term being a highest-total-degree term is needed.

### 3. Transport across regular fibers

For a regular value \(t\) of \(Q\), the equation \(Q(z)=t\) has \(n\) distinct roots. If \(z\ne w\) are roots in the same fiber, then \(D(z,w)=0\), so \(P(z,w)R(z,w)=0\). Since \(D(z,Y)\) has the other \(n-1\) roots as simple roots and \(P(z,Y),R(z,Y)\) are monic complementary factors, exactly one of \(P(z,w)\) and \(R(z,w)\) vanishes. Along a path of regular values, the roots continue continuously and this zero/nonzero alternative is locally constant: whichever factor is nonzero remains nonzero nearby, forcing the other factor to remain zero. The regular-value plane is the complex plane with finitely many critical values removed, hence is path connected. Since \(0\) is regular (the \(x_v\) are distinct), the graph relation at the original fiber is transported without change to any chosen sufficiently large regular fiber.

This argument does not assume that the graph is connected, and it does not rely on an unproved assertion that roots can be globally labeled on the punctured plane. Only pathwise continuation along one compact path is used.

### 4. The fiber at infinity is a cyclic Cayley graph

The top homogeneous part of \(D\) is
\[
D_{n-1}(X,Y)=\frac{Y^n-X^n}{Y-X}
=\prod_{j=1}^{n-1}(Y-\omega^jX),
\]
where \(\omega\) is a primitive \(n\)-th root of unity. Since \(P\) and \(R\) are monic and their total degrees add to \(n-1\), their top homogeneous parts factor this product. Unique factorization gives a subset \(S\subseteq\{1,\ldots,n-1\}\), of size \(k\), such that
\[
P_k(X,Y)=\prod_{s\in S}(Y-\omega^sX),
\]
with the complementary factors in \(R_{n-1-k}\).

For \(t=u^{-n}\) and \(u\to0^+\), the roots of \(Q(Z)=t\) have the form \(z_i(t)=u^{-1}W_i(u)\), where \(W_i(u)\to\omega^i\). This follows from the complex implicit-function theorem at the simple roots of \(W^n-1\). If \(j-i\notin S\), then \(u^kP(z_i,z_j)\) has a nonzero limit, so \(P(z_i,z_j)\ne0\) for sufficiently small \(u\). If \(j-i\in S\), the complementary scaled factor \(u^{n-1-k}R(z_i,z_j)\) has a nonzero limit, so \(R(z_i,z_j)\ne0\), and the product identity forces \(P(z_i,z_j)=0\). There are finitely many pairs, so one sufficiently large regular \(t\) works for all of them. The transported graph is therefore the directed Cayley graph on \(\mathbb Z/n\mathbb Z\) with connection set \(S\). In the undirected case the relation is symmetric, forcing \(S=-S\). This proves the circulant conclusion.

The asymptotic argument is valid for all \(n\geq2\) in the nontrivial valency range. The cases \(k=0\) and \(k=n-1\) are immediate; the \(n=1\) case is included there.

### 5. Complement reduction and converse

If \(k>n-1-k\), replace \(G\) by its complement. Its adjacency operator is \(J-I-A\), and \(J\) maps every \(U_j\) into the constants \(U_0\); therefore the same truncated invariance holds for the complement, whose valency is \(n-1-k\). Circulantness is invariant under complementation. This proves the stated minimum-valency threshold.

Conversely, for an undirected circulant with symmetric step set \(S\), choose a generic phase \(\delta\) and \(x_j=\cos(\delta+2\pi j/n)\). Only finitely many phases make two coordinates equal, so an injective choice exists. The Chebyshev vectors \(T_r(x_j)=\cos(r(\delta+2\pi j/n))\) are adjacency eigenvectors, because the sine contributions cancel in pairs \(s,-s\). For \(0\leq j<n\), the degree-triangular family \(T_0(x),\ldots,T_j(x)\) spans \(U_j\); at \(j=n-1\) it spans all functions. Hence every \(U_j\) is invariant. This verifies the converse, including disconnected circulants and the small cases.

### 6. Rank-one Q-polynomial corollary

Under the dossier's full-filtration convention \(F_i=V_0+\cdots+V_i\) for every \(0\leq i\leq d\), a one-dimensional \(V_1\) gives \(F_i=\operatorname{span}\{1,x,\ldots,x^i\}\). The terminal equality \(F_d=\mathbb R^V\) forces \(x\) to be injective: if two coordinates agreed, every polynomial in \(x\) would agree at those vertices, contradicting \(F_d=\mathbb R^V\). The full flag is adjacency invariant, so the theorem makes the graph circulant. A regular cyclic automorphism preserves the one-dimensional real eigenspace \(V_1\), and hence acts on \(x\) by a scalar of absolute value one, necessarily \(+1\) or \(-1\). Transitivity then puts all coordinates in a two-point set; injectivity gives \(n\leq2\). Thus a connected regular full-filtration Q-polynomial graph of order greater than two cannot have \(\dim V_1=1\).

The endpoint \(i=d\) is essential to this deduction. If the source convention were only \(i<d\), the injectivity argument would not be established by this proof. The dossier's existing source note records the competing PDF-mirror rendering; this review accepts the corollary under the stated full-filtration convention and does not claim to resolve that source discrepancy independently.

## Lean replay and formalization boundary

I reconstructed the uploaded Lean toolchain and ran the exact pinned file with Lean 4.36.0-rc2. The file hash matched the pinned Git blob. The process exited successfully. The exact axiom reports were:

- factor_zero_specializes: no axioms;
- specialize_automorphism: propext, Classical.choice, Quot.sound;
- two_value_obstruction: no axioms;
- transitive_sign_orbit_le_two: propext, Quot.sound.

There are no project-specific axioms or sorry declarations in these four checked declarations. The Lean file formalizes the discrete factor-specialization, graph-relation transfer, and two-value obstruction. It does **not** formalize the Newton construction, monic polynomial division, complex regular-fiber continuation, or the asymptotic root analysis. The previous Lean header referred to a formal Laurent-series/splitting-field construction, which is not present in the file. I corrected that header without changing any declaration; the corrected current blob is 0f896c8c21c994f7e6a527d3fb0bd18fdecac792, and I recompiled that exact content with the same successful result and axiom report.

## Additional consequence: the directed complex-coordinate version

The same forward proof works over \(\mathbb C\) and uses no symmetry of adjacency. Thus, for a finite **simple loopless digraph** of constant outdegree \(k\), an injective complex coordinate with \(A U_j\subseteq U_j\) through \(j\leq\min(k,n-1-k)\) forces a directed circulant. The complement reduction remains valid because the directed complement has adjacency \(J-I-A\). The word “simple” matters: with parallel arcs the neighbor polynomial can have repeated roots, whereas \(D(x_v,Y)\) is squarefree.

There is also a converse not stated explicitly in the manuscript's directed remark. For a directed circulant on \(\mathbb Z/n\mathbb Z\) with step set \(S\), let \(\omega\) be a primitive \(n\)-th root of unity and set \(x_j=\omega^j\). Then \(x\) is injective and, for every \(r\geq0\),
\[
A(x^r)=\left(\sum_{s\in S}\omega^{rs}\right)x^r.
\]
The Fourier characters \(1,x,\ldots,x^{n-1}\) form a basis, so every polynomial degree space is invariant. Consequently a finite simple loopless digraph admits an injective complex coordinate with full invariant polynomial filtration if and only if it is a directed circulant: the full hypothesis itself gives constant outdegree from \(A1\in U_0\), and the forward theorem then applies. The eigenfunction identity itself is separately kernel checked in sims/DirectedCirculantCharacters11.lean. That Lean lemma is conditional on an abstract multiplicative character and proves the finite shift-sum identity; it does not formalize existence/injectivity of a primitive complex root of unity or the analytic forward direction. This is a direct extension of the scalar theorem, not a solution of Liu's conjecture.

## Scope, caveats, and final assessment

1. **Mathematical verdict:** ACCEPT the pinned scalar-filtration theorem, its complement-shortened criterion, and the rank-one corollary under the full-filtration convention. I found no missing case or invalid step in the Newton, division, fiber-transport, infinity, or converse arguments.
2. **Directed wording:** state “simple loopless digraph” explicitly if the directed extension is retained; the proof does not cover parallel arcs.
3. **Formal status:** the discrete Lean core is kernel checked; the central polynomial/complex-analytic proof remains handwritten. Do not describe the whole theorem as Lean formalized.
4. **Source and novelty:** the result is a structural restriction on potential counterexamples to Liu's Conjecture 1.2, whose original target is an equitable-partition conclusion; it is not a resolution of that conjecture. The corollary depends on the full \(0\leq i\leq d\) filtration. The official source endpoint and external priority still require a separate source/literature check. A bounded exact-phrase search did not surface this precise scalar-filtration characterization, but that is not a comprehensive novelty clearance.
5. **Counting:** no complete original problem has been solved here; the repository's verified-solution count is unchanged.

The independent mathematical review is complete and ACCEPTs the exact pinned proof.