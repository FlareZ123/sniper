# Removing all parity restrictions on the non-Dickson right-factor criterion

Agent 36, 2026-12-12. New author-level partial theorem, extending [cyclotomic block separation and Ritt swaps](inner-block-cyclotomic-ritt-agent36.md), exact blob a5b85b3a4e9bf97871fc0aee33cec2784b9f78ae, §§1–4. This supersedes its residual odd-inner/even-class case. The primary-source conjecture remains open for rightmost prime Dickson factors; no complete-original count increment.

**Theorem.** Let f∈F_q[X], deg f=D>=2, q=p^a, gcd(D,q−1)>1 and p−1>2((D−1)!+1). If f has a geometrically indecomposable right factor h of composite degree, or prime degree with non-affine geometric monodromy, or degree two, then S_q(f) is nonzero, **without any parity restriction on D or the inner degree**. Hence any zero, of any degree, after stripping permutation power factors, must have a prime-degree nonzero-parameter Dickson right factor.

The new case is odd inner degree m>=3, even equivalence-class size e. Use all notation and constructions of the preceding manuscript: f=g∘h, r=D/m; full cycle tau, blocks B_i of size m indexed modulo r; H the block kernel with 2-transitive image; V_B augmentation modules; e the common size of classes of isomorphic rational H-augmentations. Lemma 2 of the preceding paper gives gcd(e,m)=1. Its §§3–4 handle e=1 or e odd. We work with e even and m odd.

## 1. Even classes larger than two yield genuine permutation equivalences

Set sigma=tau^(r/e), P=tau^r on V_B0. As in the preceding manuscript, a rational H-isomorphism from V_(sigma B0) to V_B0, composed with the permutation map induced by sigma, gives M∈GL(V_B0,Q) satisfying
M rho(u) M^(-1)=rho(sigma u sigma^(-1)), MP=PM, M^e=cP
for c∈Q^×. Take k_0 with e k_0=1 mod m.

On the one-dimensional P-eigenspace at any nontrivial m-th root zeta of order n, the eigenvalue b belongs to Q(zeta_n). Put beta=b/zeta^k0. Then beta^e=c, and the ratio of any Galois conjugate of beta to beta is an e-th root of unity in Q(zeta_n). Its order t divides e and gcd(t,n)=1; coprime cyclotomic disjointness forces phi(t)=1, so it is ±1. Thus beta² is rational. For all the eigenvalues the rational numbers beta² have the same (e/2)-th power c. They can differ only by sign. Opposite signs would give a square root of −1 as the ratio of two betas, both in Q(zeta_m), impossible since m is odd. Hence all beta² equal a common a∈Q^×, and
\[
 M^2=aP^{2k_0}.
\]

The operator M² intertwines conjugation by sigma². If S_2:V_B0→V_(sigma² B0) is its permutation map, M² S_2^(-1) is an H-isomorphism and a scalar multiple of a permutation map. Consequently B_0 and sigma² B_0 are genuinely H-permutation-equivalent.

Permutation equivalence of the blocks is itself G-invariant (H normal), refines rational augmentation equivalence, and has common class size e'|e. The cyclic step sigma² shows e'>=e/2. If e>2, e'>1. Since 2-transitive actions on m>=3 points have trivial centralizer, the H-equivariant bijections between permutation-equivalent blocks are unique. As in §4 of the preceding manuscript, the permutation equivalence classes therefore yield canonical transversal G-blocks of size e', refining their union blocks of size me'. The polynomial right-factor correspondence gives a coprime-degree Ritt collision, since gcd(e',m)=1.

For the good right-factor types in our theorem, the Dickson and reversed-monomial Ritt orientations are impossible as already proved. Thus f(X)=F((X−c_0)^e') with c_0∈F_q, F∈F_q[X]. If e' is even or gcd(e',q−1)>1, the orbit count proves nonvanishing. Otherwise e' is odd and >=3; removing the permutation power preserves an indecomposable right factor of degree m of the same good type, by the intersection-of-blocks and ramified-fiber arguments of that §4. Induction on degree applies. It remains only e=2.

## 2. Two equivalent blocks: the incidence square class is a square

Take sigma=tau^(r/2). Let B=B_0, B'=sigma B. The two equivalent augmentation modules imply that H has exactly two orbits on B×B': the Hom dimension of the full permutation modules is two. Choose the 0/1 indicator matrix A of either orbit, with rows B and columns B'. All row and column sums are the same integer k with 1<=k<=m−1, by transitivity and equal sizes.

Because H is 2-transitive on B, A A^T has diagonal k and a constant off-diagonal integer lambda, satisfying k²=k+(m−1)lambda by row sums. On augmentation it equals (k−lambda)I, where
\[
 k-\lambda=\frac{k(m-k)}{m-1}>0.
\]
The restriction F of A to augmentation is a rational H-isomorphism. It is also nonzero over characteristic p>D (a row contains both zero and one, so two columns differ, and their difference is a sum-zero vector). Irreducibility then makes its reduction an isomorphism. With S the permutation map induced by sigma, M=FS is the rational operator of §1, now M²=cP. Relative to the standard dot product on augmentations, M M^T=(k−lambda)I, since S is an isometry. Taking M² times its transpose gives
\[
 |c|=k-\lambda=\frac{k(m-k)}{m-1}.
\]
In particular c is an integer and its reduction modulo p is nonzero (M and P invertible).

For every n>1 dividing m, the M eigenvalue at a primitive n-th eigenvalue zeta of P obeys b²=c zeta. Since m odd, dividing b by zeta^((m+1)/2) shows Q(sqrt(c))⊆Q(zeta_n), if c is not a rational square.

If m has two distinct prime divisors, their coprime cyclotomic fields intersect in Q, immediately excluding nonsquare c. If m=l^j with l an odd prime, Q(zeta_l) has just one quadratic subfield, Q(sqrt((-1)^((l−1)/2) l)). For completeness the Gauss sum G=sum_(a∈F_l^*) chi(a) zeta_l^a, with chi the quadratic character, satisfies G bar(G)=l by additive orthogonality (sum over a/b, with the inner sum l−1 at a/b=1 and −1 otherwise), and bar(G)=chi(−1)G. Hence G²=chi(−1)l, producing the quadratic subfield; uniqueness follows from cyclic Gal(Q(zeta_l)/Q). Nonsquare c would therefore have odd l-adic valuation. But for 0<k<l^j,
v_l(m−k)=v_l(k)<j, and l does not divide m−1.
The formula for |c| gives v_l(c)=2v_l(k), even. Contradiction.

Thus c is a rational square, in fact c=u² with u a nonzero integer. On the P-eigenspaces at all primitive m-th roots zeta, the eigenvalue b of M is u zeta^((m+1)/2), with the SAME choice of sign of u: those eigenvalues are Galois conjugate, and u is rational. These are exact cyclotomic identities. They reduce modulo any prime above p because A and S preserve the integral augmentation lattice, u is integral, and roots of unity of order prime to p retain their orders. Also p does not divide u since c mod p is nonzero.

## 3. No primitive Fourier relation in a two-block class

Work now over k of characteristic p (distinct from the row-count k above), with roots x_j labeled as in the Laurent expansion x_j=x(zeta_D^j z) at infinity, tau(z)=zeta_D z. The leading term of x(z) is a nonzero scalar times z^(-1). Put zeta_m=zeta_D^r and eta=zeta_D^(r/2), a primitive 2m-th root with eta²=zeta_m.

Write phi_B for the injective H-linear map of V_B to the root span in L, as in §3 of the preceding manuscript. For s coprime to D, put
\[
 w_s=\sum_{j=0}^{m-1}\zeta_m^{sj}x_{rj}.
\]
This is nonzero by injectivity on augmentation. Since distinct augmentation equivalence classes have distinct simple H-types, their images sum directly across classes. If the full primitive Fourier sum vanished, its contribution from B_0 and B'=sigma B_0 would vanish:
\[
 w_s+\eta^s\sigma(w_s)=0. \tag{1}
\]
In that case the two irreducible images intersect nontrivially and hence coincide. The action of sigma on their common span then corresponds, under phi_B, to an invertible linear operator on V_B intertwining the same conjugation of H as the reduction of M. By Schur it is alpha M for some nonzero scalar alpha∈k.

On w_s the P-eigenvalue is zeta_m^(-s); for s coprime to m the corresponding M eigenvalue is u zeta_m^(-s(m+1)/2). In particular w_1 has nonzero leading Laurent coefficient (m times that of x(z)), and sigma(w_1) has leading ratio eta^(-1) to w_1. Thus alpha u zeta_m^(-(m+1)/2)=eta^(-1), i.e. alpha u=−1, since eta=−zeta_m^((m+1)/2) for m odd. Now D is even (2|r), so s coprime to D is odd. Therefore
sigma(w_s)=−zeta_m^(-s(m+1)/2)w_s=eta^(-s)w_s.
The left of (1) is 2w_s≠0, contradiction. This proves primitive Fourier nonvanishing when e=2. It also shows why the equality of rational square classes alone was not enough: the leading Laurent coefficient fixes the actual sign on the root span.

Combining §§1–3 with the previous e=1/odd-e arguments and induction proves the stated theorem for every parity. As before the m=2 case is the elementary even-polynomial orbit argument. The affine prime-degree ramification classification reduces every other right factor to a monomial or Dickson polynomial. A monomial factor yields an orbit or a permutation-power removal, so all remaining possible zeros have prime-degree nonzero-parameter Dickson right factors.

This is an analytic proof, using the earlier first-coefficient method and classical tame Ritt II. No new computational assumption or full Lean formalization is claimed. Independent review and scoped priority remain pending. The prime Dickson right-factor cases (including outer composition) and the separate rational-branch question are not solved.
