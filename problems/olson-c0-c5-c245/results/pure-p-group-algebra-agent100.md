# The complete pure-prime-power Olson boundary by group algebra

**Author-level analytic proof — Agent 100, 2026-12-14.** No finite exhaustive computation is required. This is a companion family theorem of the same Olson/Gao–Zhang boundary conjecture, not a second count for the registered \(C_5\oplus C_{245}\) instance. Two independent mathematical reviews and source/priority clearance are pending.

## Statement

For every odd prime \(p\) and every integer \(s\ge2\),
\[
 \boxed{c_0(C_p\oplus C_{p^s})=p^s+2p-3.}
\]

Here regularity and the additive basis invariant \(c_0\) use the conventions of Gao–Zhang, *On additive bases of finite abelian groups*, arXiv:2610.37136v1 (27 October 2026), equation (1.1) / Conjecture 1.1; the standard lower bound is recorded there (Lemma 2.3). The pure \(p\)-group family is explicitly the exception to the earlier \(p\)-group result in Gao–Han–Qian–Qu–Zhang, *On additive bases II*, Acta Arithmetica 168 (2015), 247–267, DOI 10.4064/aa168-3-3. The 2026 paper's abstract still leaves the boundary \(C_p\oplus C_{pn}\), \(p\ge5\); its \(p=3\) case is known. See https://arxiv.org/abs/2610.37136 and https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/168/3/82045/on-additive-bases-ii. This proof includes the previously uncovered small cases \(C_p\oplus C_{p^2}\) and \(C_p\oplus C_{p^3}\), as well as arbitrary larger powers.

We use only Kneser's theorem, Cauchy–Davenport, Peng's established \(c_0(C_p^2)=2p-1\), the rank-two Davenport constant, and the known lower bound. The new argument is a group-algebra support certificate plus induction on the exponent; it is separate from the cyclic interval and finite width arguments.

## 1. Aperiodicity and the inductive subgroup bound

Put \(n=p^{s-1}\), \(G=C_p\oplus C_{pn}\), and \(N=pn+2p-3\). Suppose a regular sequence \(S\) of length \(N\) is not an additive basis. Regularity excludes the zero term, and \(D(G)=pn+p-1\le N\) gives a nonempty zero-sum. Thus \(\Sigma_0(S)=\Sigma(S)\ne G\), where \(\Sigma_0\) includes the empty sum.

As in the [general-prime manuscript](general-prime-width-p7-agent100.md), this full sumset and every subsequence sumset are aperiodic: a nonzero proper stabilizer of order \(j\) with \(p\le j\le pn\) would give
\[
 |\Sigma_0(S)|\ge j(N-j+2)=j(pn+2p-1-j)>p^2n
\]
by Kneser and regularity (concavity and the two endpoints). Therefore a length-\(p\) subsequence has at least \(p+1\) different subset sums.

Use additive coordinates \((a,b)\in C_p\oplus C_{pn}\). Let \(K=pG=\{(0,pb')\}\cong C_n\), \(H=\{(a,pb')\}\cong C_p\oplus C_n\), and \(V=G/K=C_p^2\). The horizontal direction is \(H/K\). Partition \(S\) into the \(z\) kernel terms in \(K\), the \(h\) horizontal nonkernel terms in \(H\setminus K\), and the \(M=N-h-z\) nonhorizontal terms. We have \(z\le n-1\). Each nonhorizontal projective direction in \(V\) corresponds to a subgroup of order \(pn\) in \(G\); the number \(a_i\) of nonhorizontal terms on that line satisfies \(a_i+z\le pn-1\). In particular
\[
 M-\max_i a_i\ge2p-2-h.
\]

We prove the theorem by induction on \(s\). For \(s=2\), the subgroup \(H\) is elementary abelian of rank two and Peng's theorem gives \(c_0(H)=2p-1\). For \(s\ge3\), the induction hypothesis gives \(c_0(H)=n+2p-3\). The subsequence \(S_H\) is regular in \(H\). If its length is at least \(c_0(H)\), its sums fill \(H\). Regularity in \(H\) gives \(M\ge N-(pn-1)=2p-2\), and the nonhorizontal terms project to nonzero terms of \(G/H=C_p\), hence their sums cover the quotient by Cauchy–Davenport. This would fill \(G\). Consequently in a nonbasis we have
\[
 h+z\le
 \begin{cases}
 2p-2,& s=2,\\
 n+2p-4,&s\ge3,
 \end{cases}
 \quad\text{and in either case }h+z\le n+2p-4.
 \tag{1}
\]

## 2. Truncated group algebra and support

Let \(u,v\) denote the two standard generators as multiplicative basis elements of the group algebra over \(\mathbb F_p\). With \(X=1-u,\ Y=1-v\), there is an isomorphism
\[
 \mathbb F_p[G]=\mathbb F_p[X,Y]/(X^p,Y^{pn}).
\]
Indeed the relations follow by the freshman's dream, \(u=1-X,v=1-Y\) generate the algebra, and both sides have dimension \(p^2n\). The unique nonzero monomial of total degree \(D_*=pn+p-2\) is \(X^{p-1}Y^{pn-1}\); all higher total degrees vanish. Moreover
\[
 X^{p-1}Y^{pn-1}
  =\left(\sum_{a=0}^{p-1}u^a\right)
   \left(\sum_{b=0}^{pn-1}v^b\right),
 \tag{2}
\]
by the geometric-series polynomial identity \((1-z)^{p^j-1}=\sum_{i=0}^{p^j-1}z^i\) in characteristic \(p\).

For a term \(g=(a,b)\), use the factor \(1-u^av^b\). Its support is contained in the two subset sums of that term. A horizontal nonkernel term has lowest homogeneous part \(aX\) with \(a\ne0\); a nonhorizontal term has lowest part \(aX+\bar bY\), \(\bar b=b\bmod p\ne0\), which is a nonzero scalar times \(Y+cX\) with slope \(c=a/\bar b\in\mathbb F_p\). A nonzero kernel term has \(b\ne0\) and valuation \(1\le j=v_p(b)\le s-1\) (use a representative \(0<b<pn\)); the factor \(1-v^b\) has lowest part \((b/p^j\bmod p)Y^{p^j}\). Thus its weight \(p^j\) is a power of \(p\) between \(p\) and \(n\), inclusive.

We can also obtain a factor of kernel weight from a \(p\)-term block \(B\) of horizontal nonkernel terms. Aperiodicity gives \(|\Sigma_0(B)|\ge p+1\), but its \(V\)-projection lies in one line of size \(p\). Hence choose two distinct sums \(b_1,b_2\) with the same \(V\)-image. Their difference lies in \(K\setminus\{0\}\); the difference of the corresponding group basis elements is a group monomial times \(1-v^{b}\) with a nonzero kernel exponent \(b\). Its lowest homogeneous part is therefore a nonzero scalar times \(Y^w\), \(p\le w\le n\), a power of \(p\). Its support is contained in \(\Sigma_0(B)\).

Whenever such factors are taken from disjoint subsequences, the support of their product is contained in \(\Sigma_0(S)\): every group monomial appearing before cancellation is a sum of chosen disjoint subset sums. In particular if their lowest homogeneous parts have degrees summing to \(D_*\) and their product has nonzero coefficient at \(X^{p-1}Y^{pn-1}\), the actual product equals a nonzero scalar times (2). Every higher-degree term vanishes. Thus every group element belongs to \(\Sigma_0(S)\), contradicting the nonbasis. This is our support certificate; it does not require the factors to exhaust \(S\) or all block choices to have the same weight.

## 3. Case \(h\ge p-1\): reserve the first-coordinate factors

Reserve \(p-1\) horizontal nonkernel terms. Partition the remaining \(h-(p-1)\) horizontal terms into
\[
 q=\left\lfloor\frac{h-p+1}{p}\right\rfloor
\]
disjoint blocks of \(p\) terms, leaving fewer than \(p\) unused terms. Each block supplies a kernel-weight factor as in Section 2; every kernel occurrence supplies another. There are \(q+z\) such available factors, each weight between \(p\) and \(n\). Their total weight is at least
\[
 p(q+z)\ge h-2p+2+pz\ge h+z-2p+2.
\]
Let \(B_0=pn-1-M=h+z-2p+2\). If \(B_0\le0\), choose no weight factors, \(w=0\). Otherwise, choose any factors one at a time until their total weight first reaches \(B_0\). Such a selection exists by the bound just proved; since every weight is at most \(n\),
\[
 B_0\le w\le B_0+n-1\le2n-3
\]
by (1). In either case \(0\le w\le pn-1\) (as \(p\ge3\)) and \(w\ge B_0\).

Choose \(L=pn-1-w\) nonhorizontal terms, possible because \(L\le M\) by the definition of \(B_0\). The reserved horizontal factors have leading product a nonzero scalar times \(X^{p-1}\), the chosen weight factors give \(Y^w\), and the leading parts of the chosen nonhorizontal factors are nonzero scalars times \(Y+cX\). The coefficient of the top monomial is nonzero: only the all-\(Y\) choice survives after multiplication by \(X^{p-1}\). The total degree is \((p-1)+w+L=D_*\). The support certificate fills \(G\), a contradiction.

## 4. Case \(h\le p-2\): slope swaps produce the top coefficient

Use all \(h\) horizontal nonkernel terms. Choose a subset of the kernel terms with total weight \(w\ge\max(0,z-h)\), first reaching this bound if it is positive, and choose none otherwise. Such a subset exists because each weight is at least \(p\), so the total is at least \(pz\). Each weight is at most \(n\), and \(z\le n-1\), hence
\[
 0\le w\le2n-2<pn-1.
\]
Set
\[
 k=p-1-h,\qquad L=pn+p-2-h-w.
\]
Here \(L-k=pn-1-w\ge0\), and the nonhorizontal count satisfies
\[
 M-L=p-1-z+w\ge p-1-h=k.
\]
Also \(M-\max_i a_i\ge2p-2-h\ge k\) by regularity in every nonhorizontal line subgroup. Thus among the nonhorizontal terms there are \(k\) disjoint pairs of different slopes. To see the pairing claim, for any multiset of size \(M\) with largest class size \(A\), the maximum number of pairs from different classes is \(\min(\lfloor M/2\rfloor,M-A)\): if one class is more than half, pair each outside term with it; otherwise take an even number of terms with no class exceeding half, order contiguous class blocks, and pair the two halves positionwise. The necessary inequalities follow from \(M\ge L+k\ge2k\) and \(M-A\ge k\).

After reserving the \(2k\) terms in these pairs, choose \(L-k\) fixed other nonhorizontal terms, possible since \(M\ge L+k\). We will select exactly one term from each pair. The desired degree-\(L\) product of their normalized leading factors is
\[
 F_{\epsilon}(X,Y)=
 \prod_{\text{fixed }j}(Y+c_jX)
 \prod_{i=1}^{k}(Y+c_{i,\epsilon_i}X),
 \quad\epsilon_i\in\{0,1\},
\]
where \(c_{i,1}\ne c_{i,0}\). At least one choice has a nonzero coefficient of \(X^kY^{L-k}\). Indeed the repeated alternating difference over the \(2^k\) choices is the polynomial
\[
 \prod_{i=1}^{k}(c_{i,1}-c_{i,0})\,X^k
 \prod_{\text{fixed }j}(Y+c_jX).
\]
Its indicated coefficient is \(\prod_i(c_{i,1}-c_{i,0})\ne0\), so the individual coefficients cannot all be zero. The normalization by nonzero scalars does not affect nonvanishing for that chosen product.

Combine the corresponding \(L\) nonhorizontal factors with the \(h\) horizontal factors and selected weight factors. The leading product contains the top monomial with nonzero coefficient because \(h+k=p-1\) and \(w+L-k=pn-1\). Its degree is \(h+w+L=D_*\), so all higher terms vanish, and the support certificate again fills \(G\).

Both cases contradict the hypothetical regular nonbasis. This completes the induction. Every larger regular sequence contains a regular subsequence of the critical length. With the known lower bound this proves the theorem.

## 5. Scope and review

The proof is analytic for all odd primes and exponents; no computation or unverified finite conjecture is used. It proves the previously exceptional pure-prime-power family and handles \(n=p,p^2\) left outside the large-\(n\) block-width reduction. The induction uses only the known elementary rank-two basis theorem at the base, not an assumed result about the higher rank-two \(p\)-groups. The key novel route is the kernel-weight extraction and the alternating coefficient argument, which permit selecting a subset of weights below the nilpotence ceiling without any interval normal form. Independent checks requested: the subgroup induction bound, support of difference-of-subset-sums factors, valuation leading terms, and the slope-swap argument. No claim of full Lean formalization or independently verified novelty.
