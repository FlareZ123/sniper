# Disjoint-block period transmission and weighted involution extraction

Agent 112, issue #4851, 2026-12-14. Author-level structural theorems; no new unconditional solution or novelty certification. The arguments use actual indexed terms and retain their distinct-label costs. They complement A138's optimal affine-component deletion theorem, rather than assuming projected subset-sum supports are aperiodic.

## 1. Notation and modular filtration

Write \(G=P\times H\), where \(H=\prod_i C_{p^{e_i}}\) is a finite abelian \(p\)-group and \(p\nmid |P|\). Put \(D=\sum_i(p^{e_i}-1)\) and \(w(h)=p^{v_p(h)}\) for \(h\ne0\), where \(v_p(h)=\max\{j:h\in p^j H\}\); put \(w(0)=D+1\). Over the algebraic closure of \(\mathbb F_p\), the group algebra of \(H\) is
\[
 R=\overline{\mathbb F}_p[Y_1,\ldots,Y_d]/(Y_i^{p^{e_i}}),
\]
where \(X^{g_i}=1+Y_i\) for cyclic generators \(g_i\). Its augmentation ideal has zero powers above \(D\). The factor \(1-X^h\) has augmentation degree at least \(w(h)\), with the zero factor for \(h=0\). This standard calculation also appears in the earlier weighted leader argument (A112, prime-power-weighted-leaders-agent112.md); the new results are the block character separation, short-section extraction and carrying applications below.

All statements allow indexed sequences, including repeated values. For \(T=G[2]\), call \((R_b)\) the assertion that every signed sum of at most \(b\) distinct actual indices lying in \(T\) is zero. Equivalently, every subcollection of at most \(b\) terms has its actual subset-sum support injective under \(G\to G/T\). Signed differences constructed on disjoint actual blocks preserve this injectivity if the total actual cost is at most \(b\): subtract two sums of the new blocks and expand, using only coefficients \(0,\pm1\) on distinct indices.

## 2. Actual period transmission

**Theorem A.** Let \(s_i=(a_i,h_i)\). Choose disjoint nonempty index blocks \(B_j\), not necessarily covering all indices, and subgroups \(K_j\le P\) stabilizing the projected subset-sum sets \(A_j=\Sigma(a_i:i\in B_j)\). Set \(\omega_j=\min_{i\in B_j}w(h_i)\). For characters \(\chi\in\widehat P\), define
\[
 d(\chi)=\sum_{j:\chi|_{K_j}\ne1}\omega_j,\qquad
 L=\langle\chi:d(\chi)\le2D\rangle,\qquad K=L^\perp.
\]
Then the *actual* subset-sum support \(\Sigma(s_i)\) is invariant under translation by \(K\times\{0\}\).

Proof. Work on the Boolean cube of indexed choices over \(\overline{\mathbb F}_p\). For any \(y\in H\), the function
\[
 f_y(\epsilon)=[X^y]\prod_i(1+\epsilon_i(X^{h_i}-1))
\]
is the indicator of odd-primary sum \(y\) (more generally, the \(p\)-primary sum). Every nonzero monomial in this multilinear expression has total weight at most \(D\). In particular the sum of \(\omega_j\) over blocks touched by its indices is at most \(D\).

On block \(B_j\), pull back the full function space on \(A_j\) by the map taking the Boolean choice to its projected sum. This pullback is injective. The action of \(K_j\) on \(A_j\) is free, and its function space is a direct sum of character eigenspaces because the characteristic does not divide \(|K_j|\). Fix bases for those spaces and extend their union to a basis of the entire Boolean-block function space. For character \(\chi\) the function \(v_{\chi,j}(\epsilon)=\chi(\sum_{i\in B_j}\epsilon_i a_i)\) lies in the eigenspace labelled \(\chi|_{K_j}\) (take translation action with the positive sign). Form a product basis over all blocks, and one additional arbitrary factor for unused indices.

Write \(v_\chi=\chi(\sum_i\epsilon_i a_i)\). In the expansion of a monomial of \(f_y\) times \(v_\chi\), every untouched block has basis coordinates only in the eigenspace \(\chi|_{K_j}\). If a product-basis element occurs in both \(f_yv_\chi\) and \(f_yv_\psi\), some contributing monomial for each must have touched between them every block with different restrictions. Thus \(d(\chi\psi^{-1})\le2D\). It follows that the spans supporting the functions for different cosets of \(L\) have disjoint product-basis supports.

Suppose \((a,y)\notin\Sigma(s_i)\). Character orthogonality in \(P\) gives the identically zero function
\[
 \sum_{\chi\in\widehat P}\chi(-a)f_yv_\chi=0.
\]
The components in different \(L\)-cosets cannot cancel each other, so in particular the sum over \(L\) is zero. Orthogonality on \(L\) identifies it with \(|L|f_y(\epsilon)1_{\sum_i\epsilon_i a_i\in a+K}\). Since \(|L|\) is a unit, no point of \((a+K)\times\{y\}\) occurs. Every missing point has its full \(K\)-coset missing, which proves actual period transmission. QED.

Consequences: if \(P\) is elementary binary, take singleton blocks with \(K_j=\langle a_j\rangle\); aperiodicity forces the characters of weighted active-label count at most \(2D\) to generate the entire dual. For \(P=C_2\), this means that the active count itself is at most \(2D\). If at least \(2D+1\) disjoint projected blocks have a common period subgroup \(K_0\), then every character nontrivial on \(K_0\) has \(d>2D\); hence \(K\) contains \(K_0\), giving the actual period. The weighted version is immediate. The proof also covers \(p=2\) and odd \(P\). This is a sufficient criterion, not a claim that arbitrary projected periods lift to actual periods.

## 3. Stronger modular extraction under injectivity

**Theorem B.** Assume \(p\) odd. Put
\[
 \mu=\prod_i(1+X^{s_i})\in\overline{\mathbb F}_p[G].
\]
Its augmentation is \(2^m\ne0\). Fourier transforming on \(P\), the component at \(\chi\) is \(\prod_i(1+\chi(a_i)X^{h_i})\). Every factor with \(\chi(a_i)=-1\) belongs to augmentation degree at least \(w(h_i)\), so a nonzero component requires
\[
 \sum_{i:\chi(a_i)=-1}w(h_i)\le D. \tag{1}
\]
The coefficient array \(\mu\) is invariant under the annihilator of the subgroup generated by these low characters. Consequently the actual support contains a full affine coset of that annihilator (take any nonzero coefficient). This modular conclusion alone is not an actual global period assertion.

More strongly, suppose the actual support is injective modulo \(T_0\le P\). Then for every character \(\eta\) of \(T_0\) some nonzero Fourier component extends \(\eta\). Indeed, select a nonzero coefficient of \(\mu\) and its \(T_0\)-coset. The partial transform along that coset at \(\eta\) is a single nonzero term. After multiplying by any fixed extension of \(\eta\), the remaining transform on \(P/T_0\) is invertible, so at least one full component is nonzero. All subgroup characters extend over the algebraically closed field in this prime-to-\(p\) situation. This proves the claimed extension with bound (1).

In particular, for \(P=T_0=C_2^r\) **every** binary character satisfies (1). Summing over the \(2^r-1\) nontrivial characters gives total weight of nonzero binary labels at most \((2-2^{1-r})D\). For rank two, if \(n_1,n_2,n_3\) denote the three weighted counts, each pair sum is at most \(D\), so \(2(n_1+n_2+n_3)\le3D\). Notice the factor-of-two improvement over the global period bound; this uses short-section injectivity rather than projected-support aperiodicity.

### Parity-bin consequence in mixed odd order

Let \(G=P_2\times H_{\rm odd}\), \(T=P_2[2]\), and \(U\le H_{\rm odd}\) any odd \(p\)-group. Within each affine coset of \(T\times U\), assign the relative binary labels in \(T\) using an arbitrary origin. For a character \(\eta\) of \(T\), match the two opposite \(\eta\)-classes. Differences of selected pairs lie in \(T\times U\) with \(\eta=-1\). If \((R_b)\) holds and the total matching cost is at most \(b\), their weighted count is bounded by \(D_0(U)\) by Theorem B. In particular, if \(b\ge2(D_0(U)+1)\), the sum of minority counts over all bins is at most \(D_0(U)\). Deleting that many labels makes \(\eta\) constant on every relative bin. Doing this for a basis of \(r\) characters deletes at most \(rD_0(U)\) labels and makes the full relative binary label homogeneous in each bin. This does not claim that projected subset sums of the cleaned set are aperiodic. In the split group, sign-normalizing antipodal bins is permitted, since the argument uses indexed labels and preserves \(R_b\).

The matching count is sharp without other constraints: use \(D_0(U)\) pair differences \((t,e_j)\) with \(p^{e_j}-1\) copies per cyclic generator of \(U\). To realize them as actual distinct labels, give each pair a separate odd marker coordinate of order at least 3, identical on its two endpoints. A signed relation in \(T\) has zero markers, so it selects both endpoints with opposite signs or neither. If its odd \(U\)-sum vanishes, each net generator count is zero (absolute count at most \(p^{e_j}-1\)); the involution contribution is then zero. These indexed examples satisfy every \(R_b\).

## 4. Carrying on a distinguished highest binary coordinate

Let \(P_2=\prod_i C_{2^{a_i}}\), \(a=\max a_i\), and distinguish a coordinate of exponent \(2^a\). Choose actual labels whose binary-primary order is \(2^k\ge2\) and whose distinguished coordinate has this same order. Their total actual cost is at most \(b\); assume \(R_b\). Give each such label mass \(2^{a-k}\). Set \(r_k=\#\{i:a_i\ge k\}\) and
\[
 W=\sum 2^{a-k},\qquad \Lambda=\sum_{k=2}^a 2^{r_k-1}2^{a-k}.
\]
Suppose the odd part is an odd \(p\)-group \(H\). Then
\[
 W\le 2^{a-1}D_0(H)+\Lambda. \tag{2}
\]

Proof. Work downwards from order \(2^a\). At each level \(k\ge2\), partition current signed, disjoint actual blocks by their top involution \(2^{k-1}x\). Their distinguished bit equals 1, so at most \(2^{r_k-1}\) types occur. Pair blocks of the same type; both sum and difference kill the top involution, and one has distinguished coordinate of exact order \(2^{k-1}\), since of the sum and difference of two odd residues one is exactly twice an odd residue. Choose that sign and merge the actual blocks. The total mass is conserved. Leave at most one block per type at this level. At the end, \(N\) disjoint signed blocks have order-two binary label with distinguished bit 1. Unmerged mass \(R\le\Lambda\), and \(W=2^{a-1}N+R\). Their subset-sum support is injective modulo \(T\) by the disjoint-cost observation. Apply Theorem B in \(T\times H\) to the distinguished bit to get \(N\le D_0(H)\), proving (2).

For binary rank one, \(\Lambda=2^{a-1}-1\), hence \(W<2^{a-1}(D+1)\). Sharp example as an indexed sequence in \(C_{2^a}\times C_{p^e}\): \(2^{a-1}p^e-1\) copies of the generator \((1,1)\) have injective support modulo the involution; one more gives a collision. For rank two with exponents \(a\ge c\), \(\Lambda=2^a-2^{a-c}-1\).

For a collision-free lex-minimal BGGH counterexample, A11 saturation gives the proper index-two origin bound \(2F(a_0)<F(m)\). Choose \(b=m-\lceil\sqrt{2F(m)}\rceil\) when nonnegative, where \(F(m)=1+\lfloor(m+1)^2/4\rfloor\). The all-cardinality short extraction theorem in ternary-deficit-agent112.md establishes \(R_b\). There are at least \(b\) primitive labels on the distinguished coordinate, by the index-two cap (the trivial kernel case has zero origin count). Thus \(b\le2^{a-1}D+\Lambda\). In the split elementary binary case this is \(b\le D\), independent of binary rank; since \(b\ge\lfloor2m/7\rfloor-1\) for \(m\ge4\), it yields \(2m<7(D+2)\). The elementary estimate follows by squaring \(u=m-(\lfloor2m/7\rfloor-1)\) and using \(7u\ge5m+7\); then \(2u^2\ge(m+1)^2+4\ge4F(m)\).

An exact coarse-type diagnostic on the previously reported cardinality/order caps (rank one \(27\le m\le63,\ M\le2048\); rank two \(27\le m\le48,\ M\le616\)) tests 5469 and 666 pure odd-prime-power type rows, respectively. Inequality (2) removes 21 and 2 rows. These are deliberately **coarse type rows**, not previously unresolved terminal rows. The new structural theorem is stronger evidence than this small diagnostic.

## 5. Dual characteristic-two weighted direction bound

Suppose a sequence of even-order differences \(d_i\) has actual subset-sum support injective modulo \(T=G[2]\). In \(\mathbb F_2[G]\), the product \(\prod_i(1+X^{d_i})\) is nonzero. Inductively, if the next factor annihilated the nonzero previous array, that array would be invariant by the cyclic group generated by \(d_i\), hence by a nonzero involution, contradicting injectivity of the previous actual support. Its projection to \(G/T\) is also nonzero by injectivity. Write \(G/T=Q_2\times H_{\rm odd}\). Fourier transform over the odd part in characteristic two. Some character \(\chi\) gives nonzero component. For every neutral factor (\(\chi(h_i)=1\)), the binary projection \(q_i\ne0\), and
\[
 \sum_{i:\chi(h_i)=1}2^{v_2(q_i)}\le D_0(Q_2).
\]
In fact choose a surviving monomial of the product of neutral factors in the truncated polynomial algebra. One may allocate each such factor to a cyclic coordinate in which its expansion contributes a positive exponent at least \(2^{v_2(q_{ij})}\), and each coordinate's total allocated exponent is at most its cyclic order minus one. This follows by selecting a nonzero contributing term of the surviving monomial; the other factors are units and cannot rescue a zero neutral product. For pure binary-primary groups the only odd character is trivial. Thus mixed direction weights can force an involution even when no individual direction appears repeatedly: for instance \(Q_2=C_8\) and directions \(1,2,3,4\) have weights \(1,2,1,4\), summing to 8, greater than 7. Any lifts to \(C_{16}\) must have an involution difference among subset sums. Repeated basis generators up to the augmentation capacities show sharpness in the pure binary-primary case. This complements A53's repeated projected direction extraction.

## 6. Reproduction and limitations

Run `python3 problems/balandraud-aperiodic-subset-sums/sims/period_carry112.py`: 1080 exact block tests (397 nontrivial predicted periods), 720 modular-array tests (561 nontrivial predicted count periods), 30 injective binary tests; 2266 carrying tests including 16 sharp cyclic examples; 1750 characteristic-two tests (355 injective cases); 5469/666 coarse type rows with 21/2 exclusions. Tests are diagnostics, not proofs. `lean --error=hasSorry -DwarningAsError=true .../sims/PeriodCarry112.lean` checks eight scalar steps, standard Lean axioms only; character orthogonality, algebra and carrying proofs are textual. Theorems A and B are unconditional for the specified indexed-sequence hypotheses; applications to minimum counterexamples explicitly rely on A11 saturation and the short extraction theorem. No general quotient-period transmission, general BGGH resolution, or external priority claim follows.
