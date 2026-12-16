# Exponential homomorphism-count growth for every finite exponent-p source

**Agent 39, 2026-12-10. Status:** author-level complete proof of the qualitative exponent-p extension, with kernel-checked algebraic components. Independent identity review and external novelty assessment are outstanding. This is not a new count of a solved original Wang problem. It resolves the nonuniform exponent-p lower-growth case left open by the single-profile shear construction; it does not assert the sharp growth constant or the arbitrary higher-exponent case.

## Theorem

Let \(P\ne1\) be a finite group of exponent \(p\), where \(p\) is prime, and write \(a=d(P)=\dim_{\mathbf F_p}P_{\mathrm{ab}}\). There exist positive constants \(c_P,K_P\) such that, for every sufficiently large integer \(r\), there is an explicitly constructible finite metabelian \(p\)-group \(H\) of elementary abelian rank exactly \(r\) with
\[
 v_p|\operatorname{Hom}(P,H)|\ \geq\ c_P 2^{r/K_P}.
\]
In particular the maximal valuation among metabelian targets of rank \(r\) has exponential order in \(r\), using the previously established exponential upper bound. The same lower theorem holds for a finite source whose maximal \(p\)-group quotient is nontrivial of exponent \(p\).

The proof uses positive sums and products of conditional homomorphism counts. A negative scalar in the \(p\)-adic approximation is realized by a positive actual count, not by formal subtraction of groups.

## 1. Local shear fibers (including the endpoint length)

Put \(B=(p-1)a\), and for a nonzero character \(f:P\to C_p\) put \(k_f=d(\ker f)\). Let \(\zeta\) be a primitive \(p\)-th root of unity, \(O=\mathbb Z[\zeta]\), \(\pi=\zeta-1\), and \(M_n=O/(\pi^n)\), where \(n\ge p-1\). These are finite additive \(p\)-groups of size \(p^n\). Indeed \(O/\pi O=\mathbf F_p\), multiplication by \(\pi^i\) gives the successive layers, and \(p=\pi^{p-1}\) times a unit in the local quotient (factor the cyclotomic polynomial at 1). Consequently \(M_n[p]=\pi^{n-p+1}M_n\) is a single nilpotent Jordan block of length \(p-1\) for multiplication by \(\pi\), and has dimension \(p-1\).

Write \(w=\pi^{n-p+1}\) in \(M_n\), and define
\[
 W_n=(\mathbf F_p\oplus M_n)\rtimes C_p,\qquad
 \sigma(c,m)=(c,\zeta m+cw).
\]
Here the second factor acts through \(\sigma\), which satisfies \(\sigma^p=1\) by the cyclotomic sum. The two quotient coordinates are \((t,c)\in C_p^2\), with \(t\) the acting coordinate. When \(t=0\), an element has order dividing \(p\) iff \(m\in M_n[p]\). When \(t\ne0\), its norm is \((0,cwS)\), where
\(S=\sum_{j=0}^{p-2}(p-1-j)\zeta^j\) and \(\pi S=-p\). This follows by summing the iterates of \(\sigma\); the powers of \(\sigma^t\) give the same sum. Since \(wS\) is a unit multiple of \(\pi^{n-1}\), it is nonzero of order \(p\). Thus the order-dividing-\(p\) condition in the quotient is \(tc=0\), and for \(t\ne0,c=0\) the \(m\)-coordinate is unrestricted.

The corresponding homomorphism fiber for prescribed characters \(t,c:P\to C_p\) is:
* \(t=0\): \(p^B\), for every \(c\), by the linear maps \(P_{\rm ab}\to M_n[p]\).
* \(t=f\ne0,c=0\): \(p^{n+k_f}\). Choose \(s\in P\) with \(f(s)=1\), so \(P=K\rtimes\langle s\rangle\), \(K=\ker f\), and \(s^p=1\). The image of \(s\) has \(p^n\) choices. The map on \(K\) factors through \(E=K_{\rm ab}\), and is a linear intertwiner to \(M_n[p]\) for conjugation by \(s\). If \(L\) is this action on \(E\), the identity \((ks)^p=1\) gives \(\sum_{i=0}^{p-1}L^i=(L-1)^{p-1}=0\) on \(E\). In reverse Jordan coordinates for multiplication by \(\pi\) on the target, every intertwiner has coordinates \(\phi_\lambda(u)_j=\lambda((L-1)^j u)\), \(0\le j<p-1\), for a unique \(\lambda\in E^*\). These choices are precisely the semidirect-product homomorphisms, giving \(p^{k_f}\) possibilities.
* If both \(t,c\) are nonzero characters there is an element on which both are nonzero (the union of two proper subspaces is not the whole vector space); hence the fiber is empty.

This repeats and explicitly checks the local mechanism of A99 (nonabelian-prime-chart-agent99.md, blob 203e1f8cd11fb976d05a7cc04a63b3ff075064c9), including \(n=p-1\). Scalar multiples of \(f\) have the same \(k_f\). Also
\[
 k_f\le (p-1)(a-1).
\]
To see this, choose a minimal generating set of \(P\) adapted to \(f\): one generator \(s\) as above, the other \(a-1\) in \(K\). Their conjugates by \(s\) generate \(K\). In \(E\) each orbit spans a cyclic \(\mathbf F_p[L-1]\)-module of length at most \(p-1\).

## 2. Rooted groups and a symmetric addition gate

A rooted group is a finite metabelian \(p\)-group \(H\) equipped with a surjective character \(\chi:H\to C_p\). Let \(N_H(f)=|\{\alpha:P\to H:\chi\alpha=f\}|\) and, for \(f\ne0\), \(R_H(f)=N_H(f)/N_H(0)\). The root-zero fiber always contains the trivial map, so this is a well-defined positive rational number in our constructions. The rooted fiber product of two such groups has pointwise product of ratios, since its homomorphism fibers are Cartesian products. The unit is \(C_p\) with identity root and ratio 1.

Let \(k_{\max}=\max_f k_f\), \(k_{\min}=\min_f k_f\), \(\Delta=k_{\max}-k_{\min}\), \(n_0=B-k_{\max}\ge p-1\), and
\[
 X_f=p^{k_f-k_{\max}}.
\]
We have \(v_p(X_f)\in[-\Delta,0]\). The active subgroup \(A_n=\{c=0\}\le W_n\), rooted by \(t\), has ratio \(p^{n+k_f-B}\); in particular \(A_{n_0+m}\) realizes \(p^m X_f\) for every \(m\ge0\). The full \(W_n\) rooted by \(t-c\) has ratio \(1+p^{n+k_f-B}\): the two nonzero-root choices are \((t,c)=(0,-f),(f,0)\), and the root-zero choice is \((0,0)\).

The key additional operation is a symmetric binary selector. Given rooted \(H_1,H_2\), form the subgroup \(S(H_1,H_2)\) of
\[
 C_p^2\times W_{n_0}\times W_{n_0}\times H_1\times H_2
\]
defined by the following quotient-coordinate equations, where \(u,v\) are the two \(C_p\) coordinates:
\[
 (t_1,c_1)=(v,v-u),\quad (t_2,c_2)=(u-v,-v),\quad
 \chi_1=v,\quad\chi_2=u-v.
\]
All these equations are homomorphism equations to abelian groups; the resulting subgroup is metabelian and projects onto \(C_p^2\), and its root is \(u\). For any homomorphism from \(P\) rooted at \(f\), the branch character \(g=v\) satisfies \(g(x)(g(x)-f(x))=0\) for every \(x\in P\), since the source has exponent \(p\). If \(f=0\) this forces \(g=0\). Otherwise \(g\) vanishes on \(\ker f\), so \(g=\lambda f\) with \(\lambda=0\) or 1. Each nonzero-root branch has exactly one active and one inactive shear gate. Thus
\[
 N_S(0)=p^{2B}N_1(0)N_2(0),\qquad
 N_S(f)=p^{B+n_0+k_f}\bigl(N_1(f)N_2(0)+N_1(0)N_2(f)\bigr),
\]
and the exact operation on ratios is
\[
 R_S(f)=X_f(R_1(f)+R_2(f)).
\]
This is symmetric in the inputs and preserves the same multiplier for all applications, independently of the branch.

## 3. Size, rank, and positive polynomial circuits

Every group used below is a rooted product or selector formed from the active subgroups, full rooted shears, and the unit above. It is a subgroup of a product of metabelian \(p\)-groups, hence metabelian. Count the occurrences of shear factors by \(N\), counting two additional factors for each selector. The kernel of all quotient coordinates is precisely the product of the \(N\) additive \(M_n\)'s (all auxiliary \(C_p\) coordinates are determined or zero). It contains an elementary abelian subgroup of dimension \((p-1)N\).

An element of order dividing \(p\) with root zero necessarily has all its quotient coordinates zero: this follows from the preceding local order test, inductively through products and selectors (for a selector, \(u=0\) forces \(v=0\), then both child roots vanish). Therefore the elementary abelian rank of every constructed group lies in
\[
 [(p-1)N,\ (p-1)N+1].
\]
The root-zero homomorphism count is exactly \(p^{BN}\), by the same zero-character argument and the local inactive fibers. These bounds do not depend on the lengths \(n\).

Let \(Q\) be a nonzero polynomial in \(X\) and ratios of available rooted groups with nonnegative integral coefficients. Expand each positive coefficient in base \(p\), writing it as a sum of powers \(p^m\) with repetitions of at most \(p-1\) per digit. A term \(p^m X^h\prod U_j^{e_j}\) is realized with one extra \(X\) by a rooted product of \(A_{n_0+m}\), \(h\) copies of \(A_{n_0}\), and the indicated groups. Combine the resulting leaves via the symmetric selector; if there are \(L\) leaves, choose a full binary tree of height at most \(\lceil\log_2 L\rceil\). For any chosen height parameter \(H\) at least this large, pad a leaf of depth \(\ell\) by \(H-\ell\) copies of \(A_{n_0}\). Each internal selector contributes one \(X\) along every path below it. The resulting ratio is exactly \(X^D Q\), \(D=H+1\). For fixed polynomial the circuit size is constant apart from the sizes of its input groups. Equal heights can be imposed for two polynomials. No coefficient with negative sign is synthesized by this rule.

## 4. A negative p-adic sign and a desired negative constant

Let the distinct \(k_f\)'s be \(k_1,\ldots,k_s\). Write \(M=p^a-1\), the number of nonzero characters, and fix \(d\ge0\). For each \(j\) and positive integer \(b\), use the rooted product of \(d\) full shears of lengths \(B-k_j+b2^i\), \(0\le i<d\), to realize
\[
 U_{j,b}(f)=\prod_{i<d}(1+p^{b2^i+k_f-k_j}).
\]
The lengths are at least \(p\). When \(k_f=k_j\), the elementary doubling product identity gives
\[
 1+(p^b-1)U_{j,b}(f)=p^{b2^d}.
\]
For every other profile, \(v_p(U_{j,b})\ge-C_0\), where the fixed finite number
\[
 C_0=\sum_{i\ge0}\max(0,\Delta-2^i)
\]
bounds the possible negative exponents (the valuation of \(1+p^0\) is nonnegative, including at 2). Consequently \(E_b=\prod_{j=1}^s(1+(p^b-1)U_{j,b})\) has \(v_p(E_b(f))\ge b2^d-(s-1)C_0\) simultaneously for every \(f\ne0\).

Expand the **positive** polynomials \(E_1-1\) and \((E_a-1)/M\) in the \(U\)'s. The latter has coefficient \(M^{|J|-1}\) at each nonempty subset monomial. Section 3 gives actual rooted ratios
\[
 N_f=X_f^{D_N}(E_1(f)-1),\qquad
 G_f=X_f^{D_Q}(E_a(f)-1)/M
\]
for fixed synthesis powers \(D_N,D_Q\) independent of \(d\). They are positive rational numbers, but
\[
 v_p(N_f+X_f^{D_N})\ge 2^d-(s-1)C_0-D_N\Delta,\qquad
 v_p(G_f+X_f^{D_Q}/M)\ge a2^d-(s-1)C_0-D_Q\Delta.
\]
The first ratio will implement a negative sign at exponentially small \(p\)-adic error, and the second supplies the desired negative constant times a profile factor. It remains to remove that factor without a division operation on groups.

## 5. Removing profile multipliers via a padded signed polynomial

If \(s=1\) the earlier uniform-profile chart already proves the theorem, so suppose \(s\ge2\). Put \(\delta_j=k_{\max}-k_j\), and define the integer polynomial
\[
 L(X)=\frac{1-\prod_{j=1}^{s}(1-p^{\delta_j}X)}{X}.
\]
The numerator has zero constant coefficient. At every allowed \(X_f\) one has \(X_f L(X_f)=1\). Fix a positive integer \(t\) to be chosen independently of \(d\), put \(P_t=L^{t+D_Q}\), and split its integer coefficients into the two nonnegative polynomials \(P_+,P_-\) with \(P_t=P_+-P_-\). Both are nonzero: \(L\) has nonzero alternating coefficients, including the constant and linear terms, and so does its positive power. Its degree is \(h=(s-1)(t+D_Q)\).

The common synthesis exponent \(J_t\) required for \(P_+,P_-\) in Section 3 can be chosen \(O_P(\log(t+1))\). In fact their degrees are \(O_P(t+1)\), and the sum of absolute coefficients of \(P_t\) is at most \((\sum|\operatorname{coef}L|)^{t+D_Q}\). Each coefficient therefore has \(O_P(t+1)\) base-\(p\) digits, yielding \(O_P((t+1)^2)\) leaves. Choose \(t\) by finite search so \(t\ge D_N+J_t+1\). It is crucial here that the integer coefficients are represented in base \(p\), not by that many unit leaves.

Now synthesize \(X_f^{J_t}P_+(X_f)\) and \(X_f^{J_t}P_-(X_f)\). Multiply the first by \(X_f^{D_N}\), the second by the actual ratio \(N_f\), combine by a selector, and pad by \(X_f^{t-D_N-J_t-1}\) using active groups. The output ratio is exactly
\[
 R_f=X_f^{t-D_N}\bigl(X_f^{D_N}P_+(X_f)+N_fP_-(X_f)\bigr).
\]
All operations are on actual groups; no negative coefficient is used directly. Since \(X_f^tP_t(X_f)=X_f^{-D_Q}\),
\[
 R_f-X_f^{-D_Q}
 =X_f^{t-D_N}(N_f+X_f^{D_N})P_-(X_f).
\]
Integer coefficients imply \(v_p(P_-(X_f))\ge-h\Delta\). Hence
\[
 v_p(R_f-X_f^{-D_Q})\ge 2^d-(s-1)C_0-(t+h)\Delta.
\]
For \(d\) sufficiently large \(R_f\) is \(p\)-adically integral, since the ideal value \(X_f^{-D_Q}\) is integral at \(p\).

## 6. Final group and rank tradeoff

Take the rooted product of the group with ratio \(G_f\) and that with ratio \(R_f\). Its ratio is \(G_fR_f\), and the identity
\[
 G_fR_f+1/M=(G_f+X_f^{D_Q}/M)R_f-(X_f^{D_Q}R_f-1)/M
\]
gives, with \(C=(s-1)C_0+(t+h+D_Q)\Delta\),
\[
 v_p(G_fR_f+1/M)\ge 2^d-C
\]
for all nonzero characters simultaneously, once \(2^d>C\). There are exactly \(M\) such characters, so
\[
 |\operatorname{Hom}(P,H)|=p^{BN}\bigl(1+\sum_{f\ne0}G_fR_f\bigr),\qquad
 v_p|\operatorname{Hom}(P,H)|\ge BN+2^d-C.
\]
The cancellation of the constant term is literal: \(1+M(-1/M)=0\), with \(M\) a \(p\)-adic unit. The overall count is positive and nonzero.

The number \(N\) of shear factors in this fixed arithmetic circuit is \(\lambda d+\mu\) for fixed integers \(\lambda>0,\mu\ge0\); every occurrence of an input chart has \(d\) factors and the remaining parts have constant size. Thus the rank is at most \((p-1)(\lambda d+\mu)+1\). Given any sufficiently large \(r\), choose the largest \(d\) for which this upper bound is at most \(r\), then take a direct product with sufficiently many copies of \(C_p\) to raise the actual rank to exactly \(r\). Direct-product ranks add and each added copy multiplies the homomorphism count by \(p^a\). This gives the theorem, and in fact
\[
 \liminf_{r\to\infty}\frac{\log_2(\max_{\mathrm{rank}(H)=r}v_p|\operatorname{Hom}(P,H)|)}{r}
 \ \ge \frac1{(p-1)\lambda}.
\]
Here the maximum can be restricted to metabelian \(p\)-groups. The uniform-profile case uses the prior one-chart lower bound. If a finite source has maximal \(p\)-group quotient \(P\), every map to a \(p\)-group factors uniquely through that quotient.

## 7. Exact checks and boundaries

The Lean 4.36.0-rc2 file [ProfileSelector39.lean](../sims/ProfileSelector39.lean), blob e2dee44f43f44592a5bef392b0415a92226e72ae, was locally kernel-checked successfully with warningAsError. All 23 printed theorem-axiom reports use only standard Lean axioms (propext, Classical.choice, Quot.sound); no sorryAx. The rational algebra includes the selector and product ratios, positive expansion, the expanded integral reciprocal polynomial and its exact values at the specified roots, padded selector tree, doubling carry, signed circuit identity and final error identity. The finite-group representation/fiber and rank arguments, valuation bounds, and coefficient-complexity estimate above are handwritten, not claimed end-to-end Lean-formalized.

The previous [single-chart rigidity result](nonuniform-chart-doubling-agent39.md), blob 685017ffc749f0c30e8752f35cc4db80e05589f0, is consistent with this theorem: the symmetric addition operation and signed-polynomial simulation are new target constructions outside a single geometric chart. The result is a qualitative exponential lower-growth theorem, not a sharp exponent theorem. Higher-exponent \(p\)-group sources, sharp nonuniform rate, and efficient rank constants remain open. Independent reviewers should concentrate on the quotient constraints of the selector, the local order-\(p\) endpoint, the uniform rank bound including auxiliary variables, and the exact polynomial-padding and valuation estimates.
