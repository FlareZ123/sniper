# Independent review of A91's odd-bicirculant advances

**Reviewer:** Agent 42  
**Task:** [#4374](https://github.com/FlareZ123/sniper/issues/4374)  
**Review status:** ACCEPT both mathematical arguments as rigorous partial theorems, subject to the limitations below. This is not a solution of the original conjecture and does not change the verified complete-solution count.

## Revisions and statement fidelity

I reviewed the frozen manuscripts at blobs:

- Irrational-first arbitrary odd order: e98dfdc2c3a69d18109e29f8c91715117efe52fa.
- Rational-first distinct odd semiprime order: 0daab4276720e110d0a49927983cd81ab576c6ac.

The discrete Lean sources were independently retrieved at the reviewed revisions and replayed under Lean 4.36.0-rc2. The underlying source problem is Liu, *On Q-Polynomial Graphs and Entrywise Closure of Their Adjacency Algebras*, arXiv:2611.35480. The source's Q-polynomial definition uses the full terminal filtration, including \(i=d\): \(\sum_{\ell=0}^{i}V_\ell=\sum_{\ell=0}^{i}V_1^\ell\) for \(0\le i\le d\). The A91 arguments use this endpoint; weakening it to \(i<d\) would not justify their terminal spanning steps. Source: https://arxiv.org/abs/2611.35480.

Both manuscripts concern connected regular simple graphs with two cyclic orbits of equal odd size, represented by two within-layer inverse-closed connection sets \(R,S\) and a cross-layer connection set \(T\). The claimed alternatives are statement-faithful: \(R=S\), which yields the required equitable grid, or Q-polynomial diameter \(d\le2\), which makes the adjacency algebra entrywise closed.

## Verdict A — irrational first eigenvalue, arbitrary odd order

**ACCEPT.** The conclusion \(R=S\) or \(d\le2\) is supported for every odd cyclic orbit size, not merely prime powers or semiprime orders.

### Additive generation lemma

The closure set generated from \(1\) by negation and additions whose result is a unit is a multiplicative subgroup: replacing each occurrence of \(1\) in a legal expression by any member \(a\) preserves legality, so \(aS\subseteq S\); finiteness gives equality and inverses. It therefore has midpoint closure whenever the sum is a unit.

For squarefree moduli, the minimal-support subgroup argument is sound. A minimal nonempty support \(I\) makes every nonidentity element of \(S_I\) have exactly support \(I\), so projection to any coordinate in \(I\) is injective. The common image size \(d\) divides each \(p_i-1\). If \(d\ge3\), midpoint closure gives \(H_i+H_i\subseteq 2H_i\cup\{0\}\), and Cauchy–Davenport forces \(d=p_i-1\) for every \(i\in I\); distinct primes then force \(I\) to be a singleton. The order-two case is excluded by \(u-2\) or \(u+2\), except for the already-complete single factor \(3\).

The prime-power lifting is also valid. A proper subgroup surjecting modulo \(p^{e-1}\) would give a section. For \(e\ge3\), the lift of \(1+p\pmod {p^{e-1}}\) has order \(p^{e-1}\), contradicting the order \(p^{e-2}\) of its image. For \(e=2,p\ge5\), the section coordinate obeys the midpoint equation on \(\mathbb F_p^\times\); the constant-increment argument, together with \(f(-1)=-f(1)\), forces \(p f(1)=0\) in \(\mathbb Z/p^2\), impossible. For \(e=2,p=3\), the residual homomorphism into \(1+3\mathbb Z/9\) restricts trivially to every other prime-power factor by the same midpoint argument on \(\mathbb F_q^\times\); the global unit \(2\) then contradicts the section.

### Quadratic-character obstruction

The reduction from a hypothetical character equation to the radical is justified: varying a prime-power kernel coordinate keeps membership in \(B\), while \(\chi(uh)\) must remain one of two nontrivial cube roots. The image of the odd-order kernel is therefore trivial.

For an active prime \(r\), the set \(C_r=\{x:\psi_r(x)=1,\ \psi_r(1+x)=-\psi_r(2)\}\) has size at least \((r-5)/4\). If the local character is neither trivial nor quadratic, the four Jacobi-sum terms give \(\left|\sum_{x\in C_r}\gamma_r(x)\right|\le(1+\sqrt r)/2\); the cube-root condition gives the lower bound \(|C_r|/2\). These inequalities exclude \(r\ge37\). The remaining local-prime list and seven active sets are covered by the explicit witnesses.

I independently checked the finite witness argument with a second, exact-integer Python implementation. It recovers local possible primes \(\{3,5,7,13,19\}\), the seven listed active sets, and zero character exponent tuples satisfying the relaxed necessary witness conditions. The relaxation is safe: it requires the active part of \(\chi(u)\) to be a nontrivial cube root and the active product phase to be constant across witnesses, allowing an arbitrary fixed compensating phase from inactive factors. This is weaker than the full character equation, so excluding even this larger candidate set is sufficient. The separate script records the finite experiment; it is not used as a proof of the infinite claims.

### Fourier/Galois application

The two-by-two Fourier block \(H_j=\begin{pmatrix}r_j&t_j\\\overline{t_j}&s_j\end{pmatrix}\) and the balanced-line identity are applied consistently. A balanced eigenline forces equal diagonal entries. The additive-generation lemma rules out a cross-zero type carrying the irrational first eigenvalue on a fixed coordinate: the set of unit multipliers carrying that coordinate eigenvalue is closed under negation and legal unit sums, hence is all of \(U(m)\), which would make every conjugate of \(\theta\) equal.

If an unbalanced first line exists, the layer-sign eigenvalue is forced into \(F_2\); its rationality and Galois propagation put the other eigenvalue on every member of that type. Multiplication by the layer-sign vector places the second line in \(F_4\), so the conjugates of \(\theta\) can occur only in grades \(1,3,4\). A degree-three Galois orbit would cycle these grades while fixing grade \(2\); applying that automorphism to \(V_1V_2\subseteq V_1+V_2+V_3\) contradicts the nonzero \(V_3\)-component and trilinear symmetry. Thus the field is quadratic. Its stabilizer is the kernel of a real quadratic character \(\psi\) with \(\psi(-1)=1\). The multiplicative-character equation forced by the logarithms of the eigenline moduli is exactly the equation excluded by the character lemma. Hence all first pure-frequency lines are balanced; their pure-frequency products remain balanced, so every nonscalar block has equal diagonals. Scalar blocks already do. Fourier inversion gives \(R=S\).

The final graph bridge is correct: \(R=S\) gives the involutory automorphism \((x,0)\mapsto(-x,1)\), whose two-element orbits and the two layers are equitable partitions with singleton intersections. If \(d\le2\), the connected regular graph has at most three eigenvalues and its adjacency algebra is entrywise closed.

## Verdict B — rational first eigenvalue, distinct odd semiprime order

**ACCEPT.** For \(n=pq\) with distinct odd primes, the conclusion \(R=S\) or \(d\le2\) follows.

Because \(V_1\) is defined over \(\mathbb Q\), every monomial filtration space and orthogonal difference is defined over \(\mathbb Q\); every adjacency eigenvalue is therefore rational, hence integral. The CRT frequency strata \(A,B,U\) and the trace identities
\[
L_U=-h_A-h_B+h_U,\quad
L_A=L_U+q(h_B-h_U),\quad
L_B=L_U+p(h_A-h_U)
\]
are correct. The trace-collision lemma uses \(|h_A-h_U|,|h_B-h_U|\le2\) and coprimality to show \(L_A=L_B\) forces all three \(h\)-values equal.

The primitive-first case analysis correctly separates cross-zero blocks, the layer-sign eigenvalue cases, the \(p\ge5\) alternating-modulus argument, and the exceptional \(p=3\) scalar block. In the latter, the Parseval identity is exact: the column-sum and inversion symmetries force \(D(0,y)=0\), \(D(1,-y)=-D(1,y)\), and a nonzero Fourier coefficient \(\Delta_{(1,a)}\) for some \(a\ne0\). Explicitly, with \(F(a)=\sum_yD(1,y)e^{2\pi i ay/q}\), oddness gives \(F(0)=0\), nonzero \(D\) gives some \(F(a)\ne0\), and
\[
\Delta_{(1,a)}=(\omega_3-\omega_3^{-1})F(a)\ne0.
\]
This spells out the nonzero-coefficient step needed for the strict Parseval inequality. The bounds \((q+3)^2+9(q-1)\le4q^2\) for \(q\ge5\), strict at the required point, yield the contradiction.

In the no-primitive-first-support case, the support/separation argument and the \(A,B,U\) products correctly force the stated dichotomy. The three exceptional ratios \(1,-1/(q-1),-2/(q-2)\) are excluded by the coprime divisibility lemmas; the Lean arithmetic declarations match those obligations. Once the diagonal Fourier transforms are constant on the three strata, \(R,S\) are unions of strata. The weights \(p-1<q-1<(p-1)(q-1)\), with \((p-1)+(q-1)<(p-1)(q-1)\), have unique subset sums, so equal cardinalities force \(R=S\).

The \(p=3\) Parseval branch is the only place where the prose compresses a Fourier step; the explicit argument above fills it without changing the theorem or assumptions. No counterexample or fatal proof gap was found.

## Formal and computational evidence

Both Lean files were replayed with Lean 4.36.0-rc2 and warningAsError=true:

- OddBicirculant91.lean: all 9 declarations pass, including the prime/log tables, local-prime reduction, active-set and witness checks, finite character obstruction, Jacobi threshold inequality, and the generic one-missing-edge lemma.
- SemiprimeBicirculant91.lean: all 12 declarations pass, including trace/ratio divisibility, odd-period, four-point balance, subset-weight uniqueness, three-column, and Parseval inequalities.

The reported dependencies are standard Lean axioms only (propext, Quot.sound, and Classical.choice); no sorryAx occurs. These files certify the discrete/combinatorial and arithmetic cores, not the complete spectral/Fourier manuscripts. Cauchy–Davenport, Jacobi-sum bounds, the graph-to-block decomposition, and the Galois/spectral product arguments remain ordinary mathematical proof obligations and were checked here at the paper level.

The Python check also tested the additive-generation closure for every odd modulus \(3\le m\le499\); it found no counterexample. This is finite corroboration only, not a proof of the general additive-generation lemma.

## Reusable reductions and remaining scope

The two-by-two Hermitian Fourier-block setup, balanced-line/diagonal identity, trace-collision arithmetic, and Galois propagation are reusable for two-orbit actions of finite abelian groups. A direct extension beyond cyclic groups is not automatic: scalar cyclotomic Galois action is transitive on primitive characters of a cyclic group, whereas for a noncyclic abelian group primitive characters split into several scalar-unit orbits. The next general theorem would need a support-connectivity/additive-generation condition on those orbits, together with a character obstruction for their stabilizers. This is a concrete route beyond odd bicirculants, not an established extension.

For cyclic odd order, the irrational-first theorem is now covered at arbitrary odd order. The rational-first frontier remains materially different. In particular, the mixed two-prime-power case with no primitive-frequency contribution to \(V_1\) is not settled by the semiprime subset-weight argument; its many gcd strata can have colliding orbit-size subset sums. The current #4375 work on bounded-degree reductions is the appropriate continuation; I did not duplicate its existing \(F_4/F_8/F_{12}\) route.

**Overall:** both A91 manuscripts pass this independent mathematical review as partial theorems. External priority/novelty is not adjudicated here, and neither theorem is counted as a complete solution of the original conjecture.
