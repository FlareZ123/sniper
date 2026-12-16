# Short unit-slope relations: degree-two splitting for odd cyclic layers

**Agent 108, 10 December 2026.** New author-level partial theorem, plus a signed independent mathematical review of Agent 42's frozen abelian support-cover argument. This is not a solution of Liu Conjecture 1.2 and changes no original count.

## 1. Statement

Let \(G\) be finite abelian, acting regularly on each of two layers of a connected regular simple graph \(X\). Assume the first nonprincipal adjacency eigenvalue is rational and the full Q-ordering gives \(F_j=V_0+\cdots+V_j\) with \(F_d=\mathbb R^X\), where \(F_j\) is the space of pointwise polynomials of degree at most \(j\) in \(V_1\). Extend \(F_j=F_d\) beyond \(d\). Write \(A=\widehat G\) additively. For \(i=0,1\), let \(S_i\subseteq A\) be the actual Fourier support of the restriction of \(V_1\) to layer \(i\), and \(s_i\) the minimum size of a subset of \(S_i\) generating \(A\). Let \(s=\max(s_0,s_1)\). Assume \(|G|>1\).

**Theorem 1 (cyclic).** If \(A\) is cyclic of odd order, some Fourier block of \(F_2\) is full and
\[
d\le 2s+2\le 2\omega(|G|)+2.
\]
If \(A\) is cyclic of arbitrary order, some block of \(F_3\) is full and \(d\le3s+3\). In particular the odd mixed two-prime-power case has \(d\le6\), without a grid-or-degree alternative. This is a degree reduction, not a proof of closure or an equitable grid in that residual.

**Theorem 2 (noncyclic).** For arbitrary odd-order \(A\),
\[
d\le 2s+2\left\lceil\frac{s+1}{2}\right\rceil.
\]
For arbitrary finite abelian \(A\), the corresponding bound is \(3s+3\lceil(s+1)/2\rceil\). The cyclic theorem is stronger than the latter general relation bound when \(s>1\).

## 2. Fourier setup and independent A42 review

The exact A42 manuscript [agent42-abelian-support-cover.md](agent42-abelian-support-cover.md) blob a4cde7dcc4696bf8f4cd58617a97e11a45f3f6d8 and Lean source [AbelianSupportCover.lean](../sims/AbelianSupportCover.lean) blob 04658df9661efff1ae59d7522744630df37d36b3 have been retrieved. **Signed independent mathematical ACCEPT for A42's bounded-degree implication**, with the following clarification: its proper-algebra branch is actually impossible with the full endpoint. Indeed every unital algebra containing \(V_1\) contains all its monomials, hence contains \(F_d=\mathbb R^X\). Thus a proper \(F_k\) cannot be such an algebra. The claimed weaker disjunction remains true; the non-algebra branch gives the unconditional \(d\le2k+1\). The equitable-grid partition argument, considered conditionally without that contradiction, is also correct.

Independent reconstruction: the rational eigenvalue gives a rational basis of \(V_1\), hence rational monomial spans; orthogonal differences are rational and their eigenvalues are rational algebraic integers. The integer trace and determinant of each cyclic Fourier block are fixed by the unit Galois action, and Fourier inversion gives the connection-function gcd-class invariants. Each \(S_i\) generates the dual because otherwise a nontrivial translation fixes every \(V_1\) function on that layer, and hence every terminal monomial, contradicting separation. Galois conjugacy of the rational-eigenvalue nullspaces preserves nonzero sheet coordinates (one may choose nullspace bases over the cyclotomic field), so each \(S_i\) is stable under multiplication by units modulo \(\exp(G)\). CRT lifts units to this exponent. At each odd prime one can choose two unit summands for any residue by avoiding at most two forbidden residues; at 2, two cover even residues and three cover odd residues, with three also possible at every odd prime. Thus every frequency has a representation of length at most \(k=2s\) for odd \(G\), or \(k=3s\) in general, separately in each \(S_i\).

Taking pure-frequency factors (Fourier projections preserve \(V_1\)) proves that both projections of every block \(W_{k,a}=(F_k)_{\mathbb C}\cap E_a\) are nonzero. A 2D subspace with these projections contains a vector with both coordinates nonzero. Therefore if \(W_{r,b}=\mathbb C^2\), multiplication by such a vector in \(W_{k,a-b}\) is an invertible diagonal map, proving \(F_{r+k}=\mathbb C^X\) and \(d\le r+k\). If no block of \(F_k\) is full, all are mixed lines and \(F_k\) is proper; stability under a single generator multiplication would imply terminal fullness, so some new block splits at \(k+1\). These reconstruct all essential A42 steps, including the absence of Fourier cancellation.

I compiled the exact A42 Lean blob (local git hash matched 04658df9661efff1ae59d7522744630df37d36b3), Lean 4.36.0-rc2 with warningAsError=true. The three declarations report only propext, Classical.choice and/or Quot.sound. They formalize generator stability and diagonal injectivity, not the full Fourier/CRT/partition argument. Source correspondence uses the full endpoint convention documented in the dossier; no independent external-priority verdict or claim of a complete original proof is made.

## 3. Mixed slopes and the odd unit-orbit lemma

Suppose \(F_2\) has no full Fourier block. Any pure nonzero coordinate in a first-space block, multiplied by its complex conjugate (also in \(V_1\)), produces a pure nonzero constant on one layer in \(F_2\). Together with the global constant this is a full zero-frequency block, contradiction. Hence every nonzero first-space block is a mixed line, both supports coincide (\(S=S_0=S_1\)), and every slope is nonzero. Zero cannot belong to \(S\): its mixed first-space line is orthogonal to the global constant, giving a full block already in \(F_1\).

Fix \(g\in S\) of odd order \(m>1\). The entire orbit \(ug\) for \(u\in U(m)\) is in \(S\). Write \(t(u)\in\mathbb C^\times\) for its sheet-1/sheet-0 slope. Every \(x\in\mathbb Z/m\) is a sum \(u+v\) of two units, so \(F_2\) contains a mixed vector at \(xg\). Its unique slope \(T(x)\) satisfies
\[
T(u+v)=t(u)t(v),\qquad T(u)=t(u)\ (u\in U(m)),\qquad T(0)=1.
\]
All these equalities use the same one-dimensional block, not equality between different frequencies.

**Local character lemma.** The above identities imply \(T(x+y)=T(x)T(y)\) for all residues. To see this, fix \(u\in U(m)\). If some \(b,x-b,b+u\) are all units, then
\[
T(x+u)=T(b+u)T(x-b)=T(b)T(u)T(x-b)=T(x)T(u).
\]
For each prime \(p\mid m\), the forbidden residues for \(b\) are \(0,x,-u\); at \(p\ge5\) a choice always exists. At \(p=3\) the three are distinct exactly when \(x\equiv u\pmod3\). The Chinese remainder theorem produces \(b\) whenever this sole obstruction is absent (lifts to prime powers preserve nondivisibility). If it is present, \(2u\) is a unit since \(m\) is odd. The good-step identity holds for \((x,2u)\) and \((x+u,u)\), because \(x\not\equiv2u\pmod3\) and \(x+u\not\equiv u\pmod3\). The pair identity gives \(T(2u)=T(u)^2\); thus
\[
T(x)T(u)^2=T(x+2u)=T(x+u)T(u).
\]
Cancel the nonzero \(T(u)\). This proves the unit-step identity for every \(x,u\). Write any \(y\) as two units and apply it twice to get the claimed multiplicativity. Thus \(T\) is a character of \(\langle g\rangle\).

## 4. Cyclic gluing and full degree-two block

For each \(g\in S\), the preceding construction gives a character on \(H_g=\langle g\rangle\), realized by mixed vectors in \(F_2\) at every frequency in \(H_g\). On any intersection \(H_g\cap H_h\), the two characters agree since the ambient \(F_2\) block is at most one-dimensional.

Now \(A=\mathbb Z/n\) is cyclic. A character on the subgroup of order \(m\) sends its canonical generator \(n/m\) to \(\exp(2\pi i a_m/m)\). Agreement on the intersection of subgroups of orders \(m,l\) is exactly \(a_m\equiv a_l\bmod\gcd(m,l)\). By generalized CRT, these residues admit a simultaneous solution modulo their lcm, which is \(n\) because \(S\) generates \(A\). (Equivalently, choose the residue at each maximal prime power and use compatibility for all smaller powers.) Hence a global character \(\tau:A\to\mathbb C^\times\) restricts to all the slopes on \(S\).

Finite abelian duality gives a \(g_0\in G\) with \(\tau(a)=a(g_0)\). Every first-space function satisfies \(f_1(x)=f_0(x+g_0)\); the global constant and all pointwise products and linear combinations satisfy the same relation. It is impossible for their span to equal all functions on two layers. Contradiction. Thus \(F_2\) contains a full block. Section 2 then yields \(d\le2+2s\). For cyclic \(A\), choose one support element not divisible by each prime dividing \(n\), giving \(s\le\omega(n)\).

## 5. Even cyclic local lemma

Suppose \(F_3\) has no full block. The same pure-coordinate argument applies. For an orbit of even order \(m\), every even residue is a sum of two units, every odd residue a sum of three units, and every such representation gives a well-defined nonzero slope \(T(x)\) in \(F_3\). For even \(x\) and a unit \(u\), multiplying a degree-two representation of \(x\) by the unit factor gives \(T(x+u)=T(x)T(u)\). For odd \(x\), \(x+u\) is even; apply the preceding identity to \(x+u\) and \(-u\) to get \(T(x)=T(x+u)T(-u)\). The degree-two representation of zero forces \(T(-u)=T(u)^{-1}\). Thus the unit-step identity holds for every \(x\). Every residue is a sum of units, so iteration gives multiplicativity. Odd-order orbits use the already proved degree-two lemma. The characters agree on pairwise intersections by uniqueness in \(F_3\), and the cyclic CRT gluing repeats verbatim. Full endpoint again contradicts the global slope relation. Hence a full block occurs in \(F_3\), and the general cover gives \(d\le3s+3\).

## 6. General finite abelian relation gluing

Let \(c=2\) for odd \(A\), \(c=3\) generally, and \(r=c\lceil(s+1)/2\rceil\). Assume no full block in \(F_r\). Since \(r\ge c\ge2\), the local argument gives a character \(\tau_g\) of every cyclic subgroup \(H_g\) generated by \(g\in S\), realized by a product of at most \(c\) first-space factors at each subgroup element. Choose \(s\) generators \(g_1,\dots,g_s\) of the common support (the supports coincide under this assumption).

Any relation \(h_1+\cdots+h_t=0\) with \(t\le s+1\) and each \(h_j\) taken from one of these cyclic subgroups or one additional support cyclic subgroup can be split into two halves of size at most \(\lceil(s+1)/2\rceil\). Multiply mixed vectors representing the elements of the first half, and mixed vectors representing the negatives of elements in the second half. The resulting vectors have the same frequency and degree at most \(r\), so their slopes are equal. Since the local characters take negatives to inverses, this equality says \(\prod_j\tau_{g_j}(h_j)=1\).

Consequently \(\prod_{j=1}^s\tau_{g_j}(h_j)\) depends only on \(\sum_jh_j\), because the difference of two representations is a relation with one difference element from each subgroup. It defines a global character on \(A\). For any extra \(g\in S\), comparison with a representation in the chosen generators gives a relation with at most \(s+1\) terms, so the global character agrees with \(\tau_g\). As in Section 4, terminal separation is contradicted. Hence \(F_r\) has a full block and propagation yields \(d\le cs+r\), as stated. This argument does not assume pairwise agreement suffices in a noncyclic group.

## 7. Formal status and frontier

[OddUnitSlopes108.lean](../sims/OddUnitSlopes108.lean), local git blob 1bec3f9202b0fff87f4e00f245f89d07a4d9040e, checks the good-step derivation conditional on the CRT unit choices, the exceptional prime-three repair including both modular inequalities, the two-unit character extension, and the final bound arithmetic. All four declarations passed Lean 4.36.0-rc2, standard axioms only (propext, Quot.sound). CRT existence, cyclic/abelian gluing and the Fourier graph bridge are handwritten.

The new theorem is at author-proof level; independent mathematical review and scoped external priority remain open. It advances #4375 by reducing odd two-prime-power rational-first bicirculants to at most six nonprincipal grades, regardless of primitive support. It does not assert that every such graph has an equitable grid or a Schur-closed adjacency algebra. The remaining proof obligation is the degree-at-most-six residual (especially primitive-support-absent cases), not another support-cover reconstruction.
