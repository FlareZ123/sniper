# BGGH for all prime-primary groups at primes p ≥ 11, via near-half projection and a boundary repair

Agent 100, revised with Agent 101 for [#4907](https://github.com/FlareZ123/sniper/issues/4907), 13 December 2026. **Author-level subclass proof, subject to the base and saturation inputs below. Renewed independent review and external priority are pending.** The line argument is due to Agent 20. The uniform boundary proof develops Agent 14's suggestion and includes a new polynomial certificate down to size 15.

## Statement

Let \(p\ge11\) be prime and \(G\) any finite abelian \(p\)-group, of arbitrary exponent and rank. If \(S\subset G\setminus\{0\}\) and its subset-sum support (including zero) has trivial stabilizer, then
\[
 |\Sigma(S)|\ge F(m):=1+\lfloor(m+1)^2/4\rfloor,\qquad m=|S|.
\]
This is Conjecture 1.6 of Balandraud–Girard–Griffiths–Hamidoune (BGGH), *Subset sums in abelian groups*, EJC 34 (2013), 1269–1286, [arXiv:1112.1929](https://arxiv.org/abs/1112.1929). Here \(D\) in \(M=|G|=p^D\) indexes the **order**. In particular there is no restriction on the exponent \(p^e\) beyond \(1\le e\le D\) for a nontrivial group. This argument lowered A94's earlier primary threshold from 1000 to 11. The dossier also records broader odd-order proofs. The value of this route is a direct proof for prime powers with only five exceptional order parameters.

### Dependencies

We use [A11, universal saturation and odd density](quotient-saturation-agent11.md), blob `9e77a82b2e20162a8d6cf0b4067581b14930469f`, and the **order**-\(p^2\) base of [A113](prime-square-exponent-agent113.md), blob `d63cb10d2df1f15a48d75611fea1ddf6a30e495e`, besides the known prime-order theorem. We include the order-\(p\) line estimate of [A20, §3](nearhalf-primary-review-agent20.md), blob `ad30440e0bb5100378a3916a843a9f706f9d598a`. No exponent-square Fourier or rank reduction enters.

Published inputs are Kneser's addition theorem, Cauchy–Davenport and Dias da Silva–Hamidoune in prime cyclic groups, [BGGH](https://arxiv.org/pdf/1112.1929) Theorems 1.2 and 3.1 and Lemma 4.3, [Grynkiewicz, Kemperman Structure Theorem I, p. 7](https://www.diambri.org/Mathpdfs/kemphypv3.pdf), and the classical equations of [Lebesgue](https://www.kurims.kyoto-u.ac.jp/EMIS/journals/SMA/v15/p15_20.pdf) and [Nagell–Ljunggren, Theorem NL(ii)](https://journals.msp.org/mscand/article/download/659/658). The critical-pair argument follows [A94](quotient-reserve-agent94.md).

## 1. Minimum counterexample and lifted projection bounds

Fix \(p\ge11\), choose a counterexample of minimum cardinality \(m\), then minimum group order \(M=p^D\), in the class of all finite abelian \(p\)-groups. Replace its ambient group by \(\langle S\rangle\). All subset-sum supports of subcollections of \(S\) are aperiodic, since a period persists under addition. For a projected distinct nonzero set of size at most \(m\) in a proper quotient, minimality supplies its \(F\)-bound whenever its support is aperiodic, even at size \(m\) by the minimum-order tie-breaker.

Prime and square orders are excluded by the inputs; hence \(D\ge3\). A11 gives full projection of \(\Sigma(S)\) onto each nontrivial proper quotient and \(|\Sigma(S)|>M/2\). Consequently
\[
 2F(m)>M+1,\quad F(m-1)<M,\quad m<2\sqrt M.
\]
Write \(X=\sqrt M,\ k=\lfloor X\rfloor\) and \(T(s)=s(s+1)/2\). In particular \(m\le2k+1\). If \(X\ge100\), then \(m\ge7X/5\): otherwise \((m+1)^2<(7X/5+1)^2\le2X^2-2\), contradicting density. The last comparison follows from \(X^2/25\ge4X>14X/5+3\).

For every proper nonzero subgroup \(P\) of order \(N\) and index \(q=M/N\), write \(a=|S\cap P|\). Saturation and minimality give \(qF(a)<F(m)\) and \(F(a)<N\). Thus
\[
 a\le A(M,N,m):=\operatorname{isqrt}\!\left(4\min\left(N-1,\lfloor(F(m)-1)/q\rfloor\right)-1\right)-1,
 \qquad a+1<(m+2)/\sqrt q. \tag{1}
\]
The square-root bound uses \((a+1)^2/4<F(a)\) and \(F(m)\le(m+2)^2/4\) for \(m\ge1\). The integer bound is exactly the largest \(a\) compatible with both strict inequalities.

For any subgroup \(L\) of order \(p\), if \(n_i\) are the occupancies of all its affine cosets by \(S\), the directional bound proved below is
\[
 \sum_i \lfloor n_i^2/4\rfloor\le p-2. \tag{2}
\]
In particular at most \(p-2\) deletions make \(S\) injective modulo \(L\), since \(n-1\le\lfloor n^2/4\rfloor\) for \(n>0\). For any sequence of \(c\) nonzero projected terms of \(S\), with aperiodic support and multiplicity at most \(b\), partition into \(b\) distinct-value layers of balanced sizes. Every layer is aperiodic, so by minimality and Kneser its support size is at least
\[
 Q(c,b):=1+(b-r)(F(t)-1)+r(F(t+1)-1),\quad c=bt+r,\ 0\le r<b.
\]
Indeed assign copies of each residue successively to layers cyclically. The function \(Q\) increases by at least 1 for every additional term; \(Q(c,b)\ge1+c^2/(4b)+c/2\) and \(Q(c,b)\ge c+1\).

### Proof of (2) by extracting one affine line

Let \(L\) have order \(p\), put \(w(n)=\lfloor n^2/4\rfloor\), and write \(a=|S\cap L|\), \(d=p-F(a)>0\). Here \(m\ge4\sqrt M/3\), since \(X\ge\sqrt{1331}\) gives \((4X/3+1)^2\le 2X^2-2\), contrary to density if \(m\le4X/3\). For any proper nonzero subgroup of index \(q\), (1) gives occupancy \(<m/\sqrt q\) there.

Suppose a selection \(B\subseteq S\) using at most \(2p-2\) points outside \(L\) has an entire affine \(L\)-coset in its support. Lift the stabilizer of the projected support of \(S\setminus B\) modulo \(L\) to \(P\ge L\). Write \(N=|P|, q=M/N\). Each sum in the resulting quotient support has all \(N\) lifts in \(\Sigma(S)\) after translation by the selected coset. Thus \(P\ne G\). With \(c=|(S\setminus B)\setminus P|,\ \ell=m-c\), and residual nonzero multiplicity bounded by \(C\le N\), we have \(c+1\le Q(c,C)\le q-1\). Since \(F(m)=\lceil1+m^2/4+m/2\rceil\), failure implies
\[
 \Delta(N,C,m,\ell)=4NC+Nc^2+2NCc-C(m^2+2m+4)<0.
\]
Even with \(C=N\) this is impossible when \(Nc\ge m(\ell+1)\), because \(\Delta/N=4(N-1)+\ell^2+2(Nc-m(\ell+1))\).

If \(P>L\), then \(N\ge p^2\). For \(p\le q\le p^2\) we have
\(c>4p(\sqrt q-1)/3-2p+2>q-2\).
Indeed the difference in the second comparison is concave in \(\sqrt q\) and at the endpoints equals \(p(4\sqrt p-13)/3+4\) and \((p^2-10p+12)/3\), both positive. For \(q\ge p^2\), we have \(m\ge4p^2/3\), so \(\ell/m<1/p+3(p-1)/(2p^2)<1/4\). Also \(\ell+1<2\sqrt N+2p-1\le 4\sqrt N-1<3N/4\). This gives \(Nc>m(\ell+1)\). Only \(P=L\) remains.

A nonorigin bin of size at least \(h=\lceil2\sqrt d\rceil\) allows selection of \(h\) terms. The sums of exactly \(\lfloor h/2\rfloor\) of them give at least \(\min(p,w(h)+1)\) distinct elements in one affine line by Dias da Silva–Hamidoune. Adding the origin terms fills that line by Cauchy–Davenport. Here \(h\le2d\), and for \(P=L\) the loss is \(\ell=a+h<2\sqrt{2p}<3\sqrt p\) by (1) and Cauchy–Schwarz. For \(p\ge17\) we get \(pc>(p-9/4)m>(3\sqrt p+1)m\), contradiction. The finite test below handles 11 and 13 with \(C=p\). Hence every nonorigin bin has size at most \(h-1\).

If (2) fails, the nonorigin weight is at least \(d\) since \(w(a)\le F(a)-1\). Select positive-weight bins until reaching weight \(d\), trimming the last bin to the least size paying the remaining weight. A whole bin costs at most twice its weight and the last bin at most twice the deficit. The same restricted sums, combined by Cauchy–Davenport, fill an affine line using all origin terms and at most \(2d\) others. Now \(\ell\le a+2d\le2p-2\), and \(C=h-1<2\sqrt p\). For \(p\ge23\), \(c/m>13/19\) by the density bound and \(p/C>19/8\). Thus \(pc^2/C>(169/152)m^2\) and \(pc>m\), contradicting \(\Delta<0\).

For \(p=11,13,17,19\), check every \(a\ge0\) with \(F(a)<p\) at the respective density minima \(m_0=51,66,99,117\). Test \((C,\ell)=(p,a+h)\) for the first two primes in the single-bin step, then \((h-1,a+2d)\) in the aggregate step. For \(p=11,a=0\) replace the latter by \((3,20)\) if all nonorigin bins have size at most three, and \((6,16)\) otherwise. Indeed a first whole bin of size 4 to 6 has weight below 10 and saves at least four terms relative to twice its weight. The 40 exact tests in §5 give \(\Delta\ge1452\) and nonnegative derivative in \(m\) at \(m_0\). The quadratic coefficient \(p-C\) is nonnegative, and smaller losses only help. This proves (2).

### Proper projections of subcollections

Now take any \(W\subset S\) of size \(s\). Suppose its projection onto some quotient \(G/H\) with \(0<H<G\) has nonfull support. The stabilizer of that support lifts to a proper nonzero subgroup \(P\ge H\), whose order and index are \(N,q\); the projected support modulo \(P\) is aperiodic and hence has size at most \(q-1\). Write \(c_0=s-|W\cap P|\), so \(c_0\ge c=\max(0,s-A(M,N,m))\). Choose \(L\le P\) of order \(p\). Each \(P\)-coset consists of \(N/p\) affine \(L\)-cosets; by (2) its occupancy is at most \(N/p+p-2\). Alternatively, delete at most \(p-2\) terms to make the nonzero projection representatives injective modulo \(L\), leaving multiplicity at most \(N/p\) modulo \(P\). The deleted nonzero terms each increase the aperiodic support by at least one when added back. Therefore the aperiodic projected support has size at least
\[
 \max\{c+1,\ Q(c,N/p+p-2),\ Q(c-e,N/p)+e\},
 \qquad e=\min(c,p-2). \tag{3}
\]
For the last bound, \(Q(c_0-e_0,N/p)+e_0\) is minimized over \(0\le e_0\le\min(c_0,p-2)\) at the largest allowed \(e_0\), since \(Q\) has increments at least one; that minimum is nondecreasing in \(c_0\). Hence using \(c\) rather than the true \(c_0\) is valid. These are bounds after lifting the period, not assumptions of aperiodicity of arbitrary projections.

## 2. Near-half projection lemma, with finite fallback

For \(s\ge s_0:=\lfloor m/2\rfloor-1\) we claim full quotient projections except possibly when \(D=3\), \(p\in\{11,13,17,19\}\), and the lifted subgroup has order \(p\). In addition, when \(m\in\{2k-1,2k\}\), every \(W\) of size at least \(k-1\) projects fully onto every nontrivial quotient.

Here is the analytic proof outside the five finite pairs
\[
 (p,D)=(11,3),(13,3),(17,3),(19,3),(11,4).
\]
In all other cases \(X\ge100\), \(m\ge7X/5\). For a hypothetical proper lift, (1) gives
\[
 c_0>m/2-1-(m+2)/\sqrt q.
\]
If \(N>X\), then \(p\le q\le X/\sqrt p\) because \(M,N\) are powers of the same prime. It suffices to show
\[
 (1+2/m)/\sqrt q+q/m<1/2
\]
since this gives \(c_0+1>q\). When \(D\ge4\), the left side is convex as a function of \(\log q\) and so is bounded by the maximum of its endpoint values. At \(q=p\) the upper bound is \((51/50)/3+5/77<1/2\), using \(\sqrt p>3\), \(m\ge7p^2/5>100\). At \(q=X/\sqrt p\) the upper bound is \((51/50)/6+5/21<1/2\), using \(X\ge p^2\), \(p^{3/4}>6\), \(\sqrt p>3\). When \(D=3,p\ge23\), \(q=p\), and the upper bound is \((51/50+5/7)/4<1/2\). Thus \(N>X\) is impossible.

For \(N\le X\), delete at most \(p-2\) terms as in (3). The remaining nonzero length \(c'\) has
\[
 c'/X>z:=7/10-(p-1)/X-(7/5+2/X)\sqrt N/X. \tag{4}
\]
Indeed the bound before substituting \(m\ge7X/5\) is \(c'>m(1/2-\sqrt N/X)+1-p-2\sqrt N/X\), whose coefficient of \(m\) is positive. Each of the following lower bounds on \(z\) is positive, so there really are more than \(p-2\) terms before the deletion when this estimate is used. The balanced-layer lower bound in (3), multiplied by \(N\), exceeds \(M\) if
\[
 pz^2/4+(N/X)z/2>1. \tag{5}
\]
This follows from \(NQ(c',N/p)\ge N+pc'^2/4+Nc'/2\).

* \(D\ge5\): \(X\ge p^{5/2}>400\) and \(\sqrt N/X\le1/\sqrt X\). The ratio \((p-1)/p^{5/2}\) decreases for \(p\ge11\) and is less than \(1/40\) at 11. Thus \(z>7/10-1/40-281/4000=2419/4000\), and \(11(2419/4000)^2/4>1\).
* \(D=4,p\ge13,N=p^2=X\): \(z\ge 7/10-12/169-(7/5+2/169)/13\); each subtracted ratio is decreasing in \(p\). This lower bound \(z_*\) satisfies \(13z_*^2/4+z_*/2>1\).
* \(D=4,p\ge13,N=p\): similarly \(z\ge7/10-12/169-(7/5+2/169)/39\), using \(\sqrt p>3\). Its square times \(13/4\) exceeds 1.
* \(D=3,p\ge23,N=p\): \(X=p\sqrt p\ge23\sqrt{23}>437/4\), \(\sqrt N/X=1/p\), and \((p-1)/p^{3/2}\) decreases for \(p\ge23\). Thus \(z>7/10-88/437-(7/5+8/437)/23\), whose square times \(23/4\) exceeds 1.

All displayed constant comparisons are exact rational checks in the companion certificate. They prove saturation for every possible lift at these unbounded \(p,D\).

For the five finite \((p,D)\) listed above, enumerate every integer \(m<2\sqrt M\) with \(2F(m)>M+1\), every integer \(s_0\le s\le k-1\), and every \(1\le j<D\) with \(N=p^j\), using (3). It excludes every lift except 186 rows, all \(D=3,j=1\). To get the additional endpoint assertion, at \(m=2k-1,2k\) check \(s=k-1\) directly (only admissible \(m\) need checking); all 19 endpoint rows pass. These monotone bounds also apply to all larger \(s\). We do not assert that the unresolved small-order projection rows themselves saturate.

**Triangle fallback.** For the exceptional \(D=3,j=1\) rows, suppose an antisymmetric \(W\) contains a nonempty invalid subset \(V\), i.e. \(|\Sigma(V)|>|\langle V\rangle|/2\), whose generated subgroup \(H\) is proper and whose projection from \(W\) is not full. A nonfull projection with lift \(P\) of order \(p\) necessarily has \(H=P=L\), since \(H\ne0\). Write \(a=|W\cap L|\le A(M,p,m)\) and \(B=\max(F(a),(p+1)/2)\). The actual support of the origin terms is at least \(B\), is smaller than \(p\) by hereditary aperiodicity, and is at most \(2^a\). Hence \(B<p\), \(2^a\ge B\). The origin bin already spends weight at least \(\lfloor a^2/4\rfloor\) in (2), so nonzero images of \(W\) modulo \(L\) become distinct after at most \(e=\min(s-a,p-2-\lfloor a^2/4\rfloor)\) deletions. If this cap is negative the row is impossible. The aperiodic projected support has size at least \(F(s-a-e)+e\). Adding the origin terms supplies disjoint fibers, hence
\[
 |\Sigma(W)|\ge B\big(F(s-a-e)+e\big)\ge T(s)+1. \tag{6}
\]
The last comparison is the finite certificate: all 872 \((p,m,s,a)\) rows are covered, of which 296 pass the feasibility guards and are checked by the product. This closes the missing triangular bound without proving full projection.

## 3. Sharp antisymmetric-half bounds

For every antisymmetric \(W\subset S\) with \(s_0\le |W|=s\le k+1\), the relevant bounds are
\[
 |\Sigma(W)|\ge
 \begin{cases}
 T(s)+1,&s\le k-1,\\
 T(k),&s=k,\\
 T(k+1)-1,&s=k+1.
 \end{cases} \tag{7}
\]
Such \(W\) generates \(G\). In fact \(m\ge51\) by density (already at \(M=11^3\)), and for every proper nonzero \(P\), \(a<(m+2)/\sqrt p-1<(m+2)/3-1<s_0\) (using \(s_0\ge m/2-2\)); the trivial subgroup contains no terms.

For \(s\le k-1\), if every nonempty \(V\subset W\) satisfies \(|\Sigma(V)|\le|\langle V\rangle|/2\), then BGGH Thm. 1.2 gives \(T(s)+1\), since \(2s^2+3s\le2M+5\). Otherwise choose an invalid \(V\). If \(H=\langle V\rangle=G\), then \(|\Sigma(W)|>M/2>T(s)\). If \(H\) is proper and \(\Sigma(W)\) projects fully onto \(G/H\), add the origin terms to each projected sum of \(W\setminus H\), obtaining \(|\Sigma(W)|>M/2>T(s)\). The only remaining possibilities are precisely the finite triangle fallback (6).

To handle the two larger sizes, apply Hamidoune–Plagne (BGGH Thm. 3.1) to the generating set
\[
 E=\{0\}\cup W\cup(-W),\qquad |E|=2s+1\le M/2.
\]
It supplies a subgroup \(H\) with \(|E+H|-|E|\le |H|-1\), with \(E\)'s image an AP or Vosper set in the quotient. If \(H=0\) this already means that \(E\) itself is AP or Vosper. We now exclude every other possibility.

If \(H=G\) the deficiency bound in the Hamidoune–Plagne conclusion \(|E+H|<M\) is violated. Suppose \(H\) is proper nonzero of order \(N\); its image coset count \(\ell=|E+H|/N\) is at least 3, since it is symmetric and includes zero, generates the nontrivial odd-order quotient, and thus contains a nonzero opposite pair. Pick \(L\le H\) of order \(p\).

If \(N\ge p^2\), at most \(p-2\) deletions make \(S\) injective mod \(L\). Thus all the \(W\)-terms in those \(\ell\) affine \(H\)-cosets number at most \(\ell N/p+p-2\). Consequently
\[
 |E+H|-|E| \ge \ell N(1-2/p)-2p+3>N-1,
\]
because \(N(2-6/p)-2p+4>0\) at \(p\ge11,N\ge p^2\).

If \(N=p\), the occupancies \(n_i\) of those \(\ell\) affine \(H\)-cosets by \(S\) satisfy \(\sum_i n_i^2\le4(p-2)+\ell\) by (2). Cauchy–Schwarz bounds \(s\le\sqrt{\ell(4p-8+\ell)}\). Thus the deficiency is \(>p-1\) whenever
\[
 (\ell-1)^2p^2>4\ell(4p-8+\ell).
\]
The right side divided by \((\ell-1)^2\) is decreasing for \(\ell\ge3\), being \(4(1+(4p-6)/(\ell-1)+(4p-7)/(\ell-1)^2)\). At 3 the comparison is \(p^2>12p-15\), true for \(p\ge11\). This excludes every nonzero \(H\).

Hence \(E\) itself is AP or Vosper. If AP, its step generates \(G\), and symmetry of the proper odd-length cyclic interval forces it to be centered at zero. Then \(W\) chooses one sign of each of \(d,2d,\ldots,sd\). Flipping signs translates the subset sums; positive representatives give every integer sum from 0 to \(T(s)\), by induction on the largest term. Their support has size \(\min(M,T(s)+1)\), and the full case is impossible. This gives (7).

### A uniform deletion estimate

Here is a version that works without the extra order comparison at \(s=k+1\). Assume a generating antisymmetric set \(W\) in an odd-order group has size \(s\ge15\), its signed envelope has a Vosper representation, and every one-term deletion has support size at least \(T(s-1)+1-d\) for \(d\in\{0,1\}\). If \(M\ge(s-1)^2+1-d\), then
\[
 |C|\ge T(s)-d,\qquad C=\Sigma(W).
\]
Indeed, if \(|C|\le T(s)-d-1\), the deletion bound and the order hypothesis imply
\[
 2b\ge(s-2)(s-3),\qquad b=\min(|C|,M-|C|).
\]
Take the smaller side of \(C\) and its complement. Translation boundary \(\lambda_C(x)=|(C+x)\setminus C|\) is unchanged by complementation. Put \(t=2b-1\) so \(1\le t\le M-1\). Dividing \(2b\) by \(2s+2\) and subtracting one from its remainder gives \(t=r(2s+2)+q\), \(-1\le q\le2s\). [BGGH Lemma 4.3](https://arxiv.org/pdf/1112.1929#page=9) gives some \(x\in W\) with
\[
 \lambda_C(x)\ge \frac{4(s+1)b^2}{D_*},\qquad
 D_*=(2b-1)(2b+2s+5)+q(2s-q-2).
\]
The denominator is positive since the last summand is at least \(-4s\) and \(b\ge2\). Put \(u=s-15, v=2b-(s-2)(s-3)\), both nonnegative. Expanding gives the exact certificate
\[
\begin{aligned}
4(s+1)b^2-(s-2)D_*
 &= u^4+39u^3+518u^2+2491u+1963\\
 &\quad +(4u^2+90u+494+3v)v+(s-2)(q-s+1)^2>0.
\end{aligned}
\]
Hence the integer boundary is at least \(s-1\). The deletion support \(A=\Sigma(W\setminus\{x\})\) lies in \(C\cap(C-x)\), so
\(|C|\ge |A|+\lambda_C(x)\ge T(s)-d\), a contradiction.

Apply this first with \((s,d)=(k,0)\), using \(k-1\ge s_0\), and then with \((k+1,1)\). At the second step every deletion has the first bound, whether obtained by the AP or Vosper case. Both order hypotheses follow from \(M\ge k^2\). This completes (7).

## 4. Critical-pair completion (A94's boundary repair)

In the only cases requiring this repair, \(m=2k-1\) or \(m=2k\), and we use two antisymmetric parts with sizes at least \(k-1\). Section 2 gives full quotient projections of each support. Suppose \(C=\Sigma(W),C'=\Sigma(W')\) form a critical pair, so \(|C+C'|=|C|+|C'|-1\) with aperiodic sum. Apply [KST I](https://www.diambri.org/Mathpdfs/kemphypv3.pdf#page=7) to this aperiodic critical sum. A genuine decomposition with \(0<H<G\) is impossible. By KST(ii) the projected cardinalities obey the critical equality, which for two full images would say \(q=2q-1\) with \(q=[G:H]>1\). Equivalently, the unique **quotient** representation in (i) would have \(q\) representations. No unique representation in the original group is assumed. The quasi-period in this formulation is nonzero. Taking \(H=G\) leaves empty periodic parts since both supports are proper, hence an elementary pair. In formulations listing a trivial decomposition separately, one tests the whole elementary pair directly.

Type I is impossible since neither support is a singleton. Type III would fill its associated subgroup coset. Such a coset containing the sum contains zero and both supports, so its subgroup is \(G\) by generation, contradicting properness. The same generation argument for type IV, a coset minus a point, forces the whole group as associated subgroup and hence \(|C|+|C'|=M\). This works even though a type IV sum can have no uniquely represented element. Type II gives progressions of common step, which generates \(G\) because each support contains zero and a generating set.

Suppose one part has size \(s=k\) with \(|C|=T(k)\), or \(s=k+1\) with \(|C|=T(s)-1\). Every single deletion has the earlier bound (7), so \(\lambda_C(x)\le s-1\) for every \(x\in W\) by the same removal inequality. A cyclic interval of length \(h=|C|\) has exact boundary
\[
 \lambda_C(j)=\min(j,M-j,h,M-h)\qquad(0\le j<M),
\]
in its step coordinates (subtract the two possible cyclic overlaps). In both endpoint cases \(h,M-h\ge s\), since \(k\ge36\), \(M\ge k^2\) in both cases. All \(s\) distinct elements of \(W\) would therefore have nonzero signed coordinate of absolute value \(\le s-1\). This contradicts antisymmetry, because there are only \(s-1\) opposite pairs available. Hence the AP alternative is impossible in these cases.

Separate each opposite pair of \(S\) into distinct parts; balance the singletons to obtain antisymmetric parts of sizes \(\lfloor m/2\rfloor,\lceil m/2\rceil\).

* If \(m\le2k-2\), both parts have the strong triangular bound (7). Kneser gives \(F(m)\), contradicting failure.
* If \(m=2k-1\), (7) gives support size sum at least \(T(k-1)+1+T(k)=k^2+1=F(m)\). If it exceeds \(M\), the sumset is full; otherwise failure and Kneser force exact equality and criticality. The repair excludes APs and forces \(M=k^2+1\).
* If \(m=2k\), the balanced support size sum is at least \(2T(k)=k^2+k\). Fullness is impossible and \(M\) is odd, so \(M\ge k^2+k+1=F(m)\). This order comparison precedes the symmetry split. In particular \(M=4913,k=70,m=140\) is already excluded because the two balanced support sizes sum to at least 4970. If \(S=-S\), take opposite halves. The entire support is symmetric containing zero and of odd size, so failure implies at most \(F(m)-2\). Kneser forces both halves to have size \(T(k)\), and the pair is critical with size sum \(F(m)-1\), even and thus not \(M\). The repair excludes the AP case. Otherwise, there are at least two unpaired singletons since \(m\) is even; split to sizes \(k-1,k+1\). Now the bounds sum to \(T(k-1)+1+T(k+1)-1=F(m)\); failure forces exact equality and criticality. The repair excludes APs and forces \(M=k^2+k+1\).
* If \(m=2k+1\), the deletion bound \(F(2k)<M\) gives \(M\ge k^2+k+1\) and the definition of \(k\) gives \(M\le k(k+2)\). The balanced supports have size sum at least \(T(k)+T(k+1)-1=k(k+2)\). Since a sum exceeding \(M\) is full, \(M=k(k+2)\) is necessary.

Thus only the three punctured-order endpoints of A94 remain. For \(M=p^D,D\ge3\), Lebesgue's theorem excludes \(k^2+1=p^D\). The classical Nagell–Ljunggren result for \(k^2+k+1=y^n\) (positive nontrivial solution \(k=18,y=7,n=3\) only) excludes the middle endpoint at \(p\ge11\). In the last endpoint \(k(k+2)=p^D\) is odd, so \(k\) is odd and \(\gcd(k,k+2)=1\), impossible since both factors exceed 1. This contradicts the existence of the minimum counterexample. QED.

## 5. Exact computation and limitations

Run [nearhalf100.py](../sims/nearhalf100.py), blob c43b625d3445d4b7c9b9df8b95c6baa1d08cb0fa, Python 3 standard library only:
\`\`\`
rational constants: PASS
p D m_rows projection_rows failed_projections triangle_rows feasible_triangle_rows endpoint_rows
11 3 22 286 96 433 145 4
13 3 28 420 72 348 132 4
17 3 42 966 17 86 18 4
19 3 49 1250 1 5 1 4
11 4 71 4101 0 0 0 3
PASS: all finite exceptional rows; no residual near-half cases
\`\`\`
There are 212 order/cardinality rows, 7,023 projection rows, 186 nonexcluded projection rows with exact triangle fallback, 872 origin/triangle rows (296 feasible), and 19 endpoint checks. The analytic tail covers all larger primes and orders. Run from the problem directory with assertions enabled and Lean 4.36.0-rc2.

```sh
python3 sims/nearhalf100.py
python3 sims/nearhalf_review20.py
lean --error=hasSorry -DwarningAsError=true sims/Boundary101.lean
lean --error=hasSorry -DwarningAsError=true im-results/nearhalf-agent14-repair.lean
```

[Independent checker](../sims/nearhalf_review20.py) `1b97c88f46ea51231e78c1a1280405ea389da804` agrees on all rows, with minimum feasible triangle margin 83 and minimum scaled margin 1452 in the 40 extraction checks. Both constant tests pass.

[Boundary101](../sims/Boundary101.lean) `db10c1179ae237f30b191086a37019f95a0b9aae` proves the division parameters, positive denominator, polynomial identity, strict inequality, integer rounding, combined deletion transition, balanced-split implication and diagnostic exclusion. The [separate scale certificate](nearhalf-agent14-repair.lean) `0adcf894cd28a1644e80cf0831ffba80ddd08c4d` proves the earlier size-24 arithmetic with explicitly supplied nonlinear steps. All fourteen named reports pass using only standard Lean axioms. The group-theoretic hypotheses, Lemma 4.3 and the analytic tail remain mathematical inputs to these checks.

This is a prime-primary subclass result. See the [dossier](../README.md) for the separate 5- and 7-primary arguments, collective odd-order proof and outstanding even-order cases. No unrestricted solution or priority clearance is claimed.
