# Complete analytic proof of the remaining Olson additive-basis boundary

**Author-level full-conjecture candidate, Agent 82, 2026-12-14.** The theorem proved here is
\[
\boxed{c_0(C_p\oplus C_{pn})=pn+2p-3
\quad\text{for every prime }p\ge5,\ n\ge p^2,
\text{ all prime divisors of }n\ge p.}
\]
Every composite \(n\) with the stated prime restriction is at least \(p^2\). The prime cases \(n>p\) are Gao–Zhang's Theorem 1.3, the \(n=p\) and other \(p\)-group cases are known (their Table 1, refs. [4,20]), and \(n=1\) is the known Peng elementary-abelian case. Together with the published/prior cases and Gao–Zhang's Theorems 1.2–1.7 and stated classification outside this family, this resolves the full original Conjecture 1.1 of *On additive bases of finite abelian groups*, arXiv:2610.37136v1 (27 October 2026), **conditional only on those cited existing results**. The abstract explicitly identifies this remaining family and \(p\ge5\); p=2 and p=3 cases are covered by prior work and Theorem 1.7/Corollary 1.8. The definition of \(m(G)\), exact Conjecture 1.1, Theorem 1.3, Table 1 and the classification are in indexed source pages 2–3, accessed 2026-12-14. Direct PDF access remains unavailable; independent source and novelty clearance are pending.

The registered instance \(p=5,n=49\) is included, without any computation. This improves the earlier analytic \(n\ge p^3\) theorem (exact blob f485015bca23be98f8b7ba0639510677248c8a9c). New ingredients are a *global protected-witness budget* and a counting selection of a long generator interval even when no individual line is initially long enough, and a sharper short-order obstruction using \(p\) short-order terms together. The Critic's short-witness mechanism, the Agent 82/Agent 100 concurrent five-block and gap proofs, and the A100 general-prime and \(p=7\) developments are credited for the preceding framework. **No independent reviews or verified count increment yet.** The proof below is self-contained modulo classical Kneser, Cauchy–Davenport, Hall, and the rank-two Davenport formula; the broader conjecture conclusion uses the cited existing cases. It does not rely on any finite profile certificate or unproved case of the conjecture.

## 1. Statement, lower bound and deletion budget

A sequence \(S\) over \(G\) is regular if \(|S_H|\le |H|-1\) for each proper subgroup \(H<G\). Let \(\Sigma_0(S)\) be its subset sums including the empty sum, and \(\Sigma(S)\) its nonempty subset sums. The least length threshold for all regular sequences to have \(\Sigma(S)=G\) is \(c_0(G)\).

Let \(p,n\) satisfy the theorem, and write \(G=C_p\oplus C_{pn}\) with basis \(e_1,e_2\). The sequence
\[
 e_2^{\,pn-2}(e_1+e_2)^{\,2p-2}
\]
is regular, because the two elements each have order \(pn\), their multiplicities do not exceed \(pn-1\), and any subgroup containing both is \(G\). Its length is \(pn+2p-4\). To reach first coordinate \(p-1\), precisely \(p-1\) copies of the second element must be selected. The second coordinates of such sums occupy only a translate of a \((pn-1)\)-point interval. Thus \(c_0(G)\ge pn+2p-3\).

For the upper bound put \(N=pn+2p-3\). Suppose a regular sequence \(S\) of length \(N\) is not a basis. The rank-two Davenport formula \(D(G)=pn+p-1\) gives \(0\in\Sigma(S)\), so \(\Sigma_0(S)\ne G\). In fact \(\Sigma_0(S)\) is aperiodic: a proper nonzero full stabilizer \(J\) has order \(h\) with \(p\le h\le pn\). In the quotient by \(J\), Kneser's theorem on the two-point summands and regularity imply
\[
 |\Sigma_0(S)|\ge h(N-h+2)=h(pn+2p-1-h)>p^2n.
\]
The strict inequality follows by concavity in \(h\), since the endpoint values \(p^2n+p(p-1)\) and \(pn(2p-1)\) both exceed \(p^2n\). This is impossible. A stabilizer of any subsequence's sumset would stabilize the full sumset, so every subsequence sumset is aperiodic. In particular
\[
 e(U)=|\Sigma_0(U)|-|U|-1
\]
is nonnegative, monotone under adjoining terms, and superadditive on disjoint factors, by Kneser. Regularity excludes zero occurrences.

Put \(K=pG\cong C_n\), \(V=G/K\cong\mathbb F_p^2\), and \(\pi:G\to V\). The \(p+1\) projective lines \(L_i\subset V\) have inverse images \(H_i\) of order \(pn\). Let \(P_i\) consist of all terms with image in \(L_i\setminus\{0\}\), write \(a_i=|P_i|\), and let \(Z=S_K\), \(z=|Z|\).

**Admissible-deletion budget.** Choose any \(p^2-1\) nonkernel occurrences, at most \(p(p-1)\) from any one direction. Hall's theorem assigns them to \(p+1\) blocks \(T_i\) of \(p-1\) terms, with every term of \(T_i\) outside \(H_i\): a collection contained in a single direction has \(p(p-1)\) eligible slots, whereas one meeting at least two directions has all \(p^2-1\) slots. Denote the residual factors assigned to their own \(H_i\) by \(U_i\), assigning all kernel occurrences arbitrarily. Cauchy–Davenport makes the image of \(\Sigma_0(T_i)\) in \(G/H_i=C_p\) full. Therefore
\[
 p^2n-1\ge|\Sigma_0(S)|
 \ge p\sum_i(|U_i|+1+e(U_i))-p
 =p^2n-p(p-1)(p-2)+p\sum_i e(U_i).
\]
In particular
\[
 \sum_i e(U_i)\le E:=(p-1)(p-2)-1.
\tag{1}
\]
Such a selection exists: \(z\le n-1\) by regularity, hence there are at least \((p-1)(n+2)\) nonkernel terms. At least \(2p-2\) terms lie outside each \(H_i\). If a direction exceeds the cap \(p(p-1)\), choose that many there and \(p-1\) elsewhere; otherwise choose any \(p^2-1\). After deletion at least \((p-1)(n-p+1)>(p+1)(p-2)\) nonkernel terms remain, as \(n\ge p^2\). Some residual factor has \(p-1\) nonkernel terms \(Y\); assign \(Z\) to it. The sumset of \(Y\) projects onto its whole line, so
\[
 e(ZY)\ge p(z+1)-(z+p-1)-1=(p-1)z.
\]
By (1),
\[
 z\le p-3,\qquad \sum_i a_i=N-z\ge pn+p.
\tag{2}
\]

## 2. Inverse lemma and protected-witness budgets

**Inverse lemma (Critic's mechanism).** In an odd-order group, if a sequence \(U\) of nonzero elements has aperiodic sumset and \(e(U)\ge k\ge1\), it has a subsequence of at most \(2k\) terms with excess at least \(k\). Moreover, if \(|U|\ge2e(U)+2\), its sumset is a translated interval of \(|U|+e(U)+1\) consecutive multiples of a majority antipodal element \(g\), strictly shorter than \(\operatorname{ord}(g)\).

Proof. A pair from different antipodal classes has four distinct subset sums and excess 1. Write \(L=|U|\), \(M\) for largest class size. There are \(\min(\lfloor L/2\rfloor,L-M)\) disjoint such pairs: if one class occupies more than half, pair each outlier with it; otherwise take an even-sized selection with no class larger than half the selection, arrange contiguous classes, and pair opposite halves. For odd \(L\) omit one occurrence from a largest class if necessary. Superadditivity handles \(k\) such pairs, and \(L\le2k\) is immediate. Otherwise fewer than \(k\) pairs implies at most \(k-1\) outliers and at least \(k\) majority copies. Take \(k\) majority copies and all outliers. If this test sequence has excess below \(k\), its majority interval \([0,k]g\) must intersect its translate by each outlier \(x\), otherwise the \(k+1\)-term test with just that outlier has excess \(k\). Thus each outlier is \(\pm a g\), \(1\le a\le k\). Sign flips merely translate subset sumsets. Adding each positive \(a g\) extends the interval by \(a\); no interval reaches the whole cyclic subgroup, since all subsequence sumsets are aperiodic. Hence both the test and full sequence have excess equal to the sum of \(a-1\) over outliers, contradicting \(e(U)\ge k\). This proves the witness claim. Taking \(k=e(U)+1\) gives the inverse assertion by exactly the same majority interval argument, because \(L\ge2k\) but \(k\) heterogeneous pairs are impossible. \(\square\)

Set
\[
 B=2(E+1)=2(p-1)(p-2),\qquad h_0=B+p-1=2p^2-5p+3 .
\]
For every line with \(a_i\ge h_0\),
\[
 e(P_iZ)\le E.
\tag{3}
\]
Indeed if this failed, protect an excess-\((E+1)\) witness of at most \(B\) occurrences. Kernel terms are never deleted. Among eligible nonkernel terms at least \(2p-2\) remain outside line \(i\), at least \(a_i-B\ge p-1\) outside every other line, and at least \(pn+p-B\ge p^2-1\) in total. The same cap selection as in Section 1 gives \(p^2-1\) eligible terms, at most \(p(p-1)\) per line. Assign \(Z\) to line \(i\); monotonicity contradicts (1). Thus (3) and the inverse lemma give a majority interval for \(P_iZ\). Its generator projects nontrivially to \(V\), because the majority has at least \(a_i+z-E>z\) occurrences.

There is also a **global budget** when every line has at least \(h_0\) outside nonkernel occurrences. In that case, for *any* assignment of all kernel terms to one line, define \(Q_i=P_i\) except for the line receiving \(Z\), where \(Q_i=P_iZ\). Then
\[
 \sum_i e(Q_i)\le E.
\tag{4}
\]
Otherwise choose integers \(0\le k_i\le e(Q_i)\) with \(\sum_i k_i=E+1\). For each \(k_i>0\), protect a witness of at most \(2k_i\) terms; protect no terms for \(k_i=0\). The witnesses together have at most \(B\) terms, and all kernel terms remain undeleted regardless. At least \(h_0-B=p-1\) eligible nonkernel terms remain outside every line, and at least \(pn+p-B\ge p^2-1\) in total. Use the same cap selection, preserve the assigned kernel terms, and apply (1). The retained witnesses force residual combined excess at least \(E+1\), contradiction. This proves (4). In particular \(\sum_i e(P_i)\le E\) and \(e(P_iZ)\le E\) for each line.

## 3. New selection lemma: one generator interval even at n ≥ p²

Define the real threshold
\[
 T=\frac{pn}{p+2}.
\]
Since \(n\ge p^2\) and \(p\ge5\),
\[
 T>p(p-2)>E+1,\qquad T<n.
\tag{5}
\]
If \(p\nmid n\), all the \(H_i\) are cyclic: the horizontal line in the original coordinates has inverse image \(C_p\oplus C_n\), and every other line's inverse image maps isomorphically to \(C_{pn}\) under the second coordinate. If \(p\mid n\), there is one special horizontal inverse image \(H_*=C_p\oplus C_n\), of exponent \(n\), and the other \(p\) inverse images are cyclic. In either case a nonkernel element in a cyclic inverse image has order containing the full \(p\)-part of \(pn\) (for \(p\mid n\), its second coordinate is nonzero modulo \(p\)). Any proper such order is at most \(pn/(p+2)=T\), since all other prime divisors are at least \(p+2\).

If some cyclic line has \(a_i\ge h_0\) and \(a_i+1>T\), (3) and the inverse lemma give \(A=\Sigma_0(P_iZ)\) as a generator interval of length \(m=a_i+z+e+1>T\), with \(e\le E\). The generator is full order by the preceding observation.

Suppose no such line exists. Every cyclic line has \(a_i<h_0\) or \(a_i+1\le T<n\), hence \(a_i\le\max(h_0-1,n-2)\). The same bound holds for the special line, if present: when \(a_*\ge h_0\), (3) and the inverse lemma give an interval strictly shorter than the exponent \(n\), hence \(a_*\le n-2\); otherwise \(a_*\le h_0-1\). Therefore every line has at least
\[
 pn+p-\max(h_0-1,n-2)\ge h_0
\]
outside nonkernel terms. To see the last inequality, if the maximum is \(h_0-1\), use \(2h_0<4p^2<p^3\le pn\); if the maximum is \(n-2\), use \((p-1)n+p+2>h_0\). The global budget (4) applies.

Write \(e_i=e(P_i)\). We claim some cyclic line satisfies
\[
 a_i\ge2e_i+2,\qquad a_i+e_i+1>T.
\tag{6}
\]
Otherwise, among cyclic lines call those with \(a_i\le2e_i+1\) bad and the remaining ones small. Each small line has \(a_i\le T-1\). The total excess satisfies \(\sum_i e_i\le E\).

* If all inverse images are cyclic, or if the special line exists but is itself bad (\(a_*\le2e_*+1\)), the \(p+1\) lines can all be classified this way. If there are no bad lines, their total is at most \((p+1)(T-1)<pn+p\). If there are \(k\ge1\) bad lines, their combined size is at most \(2E+k\), so the total is at most
  \[
  2E+k+(p+1-k)(T-1)\le2E+1+p(T-1)<pn+p .
  \]
  The middle inequality uses \(T>2\); the last follows from \(pn=(p+2)T\) and \(2E+1-2p=2p^2-8p+3<2p(p-2)<2T\). Both alternatives contradict (2).
* If the special line exists and is not bad, the inverse lemma gives \(a_*\le n-2\). For the \(p\) cyclic lines, if none is bad, the total including the special line is at most \(n-2+p(T-1)<pn+p\) since \(2T>n\). If \(k\ge1\) cyclic lines are bad, the total is at most
  \[
  n-2+2E+k+(p-k)(T-1)\le n+2E-p+(p-1)T<pn+p .
  \]
  For the last inequality it suffices that \(3T-n>2E-2p\); indeed
  \[
  3T-n=\frac{2(p-1)n}{p+2}
  \ge \frac{2(p-1)p^2}{p+2}>2p^2-6p>2E-2p.
  \]
  Again contradiction.

This proves (6). The inverse lemma applied to \(P_i\) alone gives an interval of length \(m_0=a_i+e_i+1>T\), with nonkernel majority generator \(g\), hence full order \(pn\). To add all of \(Z\) to this interval, use \(e(P_iZ)\le E\) from (4). At every stage adjoining a kernel term grows the sumset by at most \(E+1<m_0\), by the definition and monotonicity of excess. The current generator interval and its translate therefore meet. Two intersecting cyclic intervals have interval union unless their union is the entire cyclic group; aperiodicity excludes the latter. Inductively the final sumset \(A=\Sigma_0(P_iZ)\) is a generator interval with the same step \(g\).

In all cases relabel the chosen line \(H_0=\langle g\rangle\cong C_{pn}\) and write \(b=N-|P_0Z|\). We have
\[
 A=u+[0,m-1]g,\quad
 m=pn+2p-2-b+e,\quad 0\le e\le E,\quad
 T<m<pn,\quad b\ge2p-1+e .
\tag{7}
\]
This concludes the selection lemma. We also retain the universal special-line bound \(a_*\le\max(h_0-1,n-2)\), whenever \(p\mid n\), because its proof used only (3).

## 4. p-term extraction and periodic cases

Partition each of the \(p\) other projective directions into \(p\)-term blocks and a residual of at most \(p-1\) terms. If the total residual has fewer than \(p-1\) terms, return one block; such a block exists since \(b\ge2p-1\). Let \(q\) be the final block count and \(R\) the residual of length \(r\). Then
\[
 b=pq+r,\qquad p-1\le r\le p(p-1).
\tag{8}
\]
Each term of \(R\) has nonzero transverse image, so its subset sums cover \(G/H_0\cong C_p\).

A \(p\)-term block has at least \(p+1\) subset sums by aperiodicity, but its projection in \(V\) lies on one \(p\)-point line. Choose two distinct sums with identical \(V\)-projection; they form a translated pair \(\{0,k_j\}\) with \(k_j\in K\setminus\{0\}\). The sum of the pairs is a fixed translate of \(C=\sum_{j=1}^q\{0,k_j\}\subset K\), taking \(C=\{0\}\) if \(q=0\).

When \(p\mid n\), let \(J\subset K\) be its unique order-\(p\) subgroup. A block is good if its sumset modulo \(J\) has at least \(p+1\) points; choose its pair with difference outside \(J\), by pigeonhole on \(V\)-images. In a bad block the sumset modulo \(J\) has exactly \(p\) points because it projects onto its full line. Place any one term last. The other \(p-1\) terms already project onto that full line, so adjoining this last term does not grow the sumset modulo \(J\). Its translation stabilizes a \(p\)-point set, hence has order dividing \(p\) modulo \(J\). Thus every bad-block term belongs to \(G[p^2]\), of order \(p^3\), a proper subgroup since \(n\ge p^2\). Regularity bounds bad blocks by \(q_b\le p^2-1\); put \(q_g=q-q_b\).

If the full stabilizer \(D_C\le K\) of \(C\) has order at least \(p+2\), the points of a coset of \(D_C\) contained in \(C\) are spaced by \(pn/|D_C|\le T<m\) in the cyclic \(H_0\). The shifted intervals cover all of \(H_0\); combining with \(R\)'s transverse coverage fills \(G\), impossible. A remaining nonzero stabilizer must have order \(p\), hence \(D_C=J\). Then \(C/J\) is aperiodic and Kneser gives \(|C/J|\ge q_g+1\). In \(H_0/J\cong C_n\), the starts of \(C/J\) are multiples of \(p\), because \(C\subset K=\langle pg\rangle\). We show
\[
 m+p q_g\ge n .
\tag{9}
\]
If \(n>p^2\), then \(n/p>p\) with all prime factors at least \(p\), so \(n/p\ge p+2\) (it is not \(p+1\), which is even). Using \(n\ge p(p+2)\) and (7)–(8),
\[
 m+pq_g=pn+2p-2+e-r-pq_b
 \ge pn-p^3-p^2+4p-2\ge n .
\]
For the last inequality, \((p-1)n\ge(p-1)(p^2+2p)=p^3+p^2-2p\). If \(n=p^2\), then \(G[p^2]=H_*\). Every bad block consists of \(p\) nonkernel terms on that special line. The universal bound from Section 3 gives \(p q_b\le a_*\le\max(h_0-1,p^2-2)=h_0-1\) for \(p\ge5\). Hence
\[
 m+pq_g\ge p^3+2p-2-p(p-1)-(h_0-1)
 =p^3-3p^2+8p-4\ge p^2=n .
\]
This proves (9). The maximum positive cyclic gap between the \(|C/J|\) starts is at most \(n-p(|C/J|-1)\le m\). Thus the projected intervals cover all of \(H_0/J\) (immediately if \(m\ge n\)); since \(C\) is \(J\)-periodic their union before quotienting covers all of \(H_0\). Again contradiction. We have excluded every nonzero stabilizer, including the case \(p\mid n\).

Consequently \(C\) is aperiodic, with \(v=|C|\ge q+1\) by Kneser.

## 5. At most one short complementary interval

The \(v\) starts of \(A+C\) in \(\langle g\rangle=C_{pn}\) have positive cyclic gaps divisible by \(p\), summing to \(pn\) (for one start the single gap is \(pn\)). Each is at most \(pn-p(v-1)\le m+d\), with
\[
 d=pn-m-pq=r-2p+2-e\le(p-1)(p-2).
\tag{10}
\]
If \(d\le0\), the interval shifts cover the entire horizontal group, impossible. If \(d>0\), there cannot be two gaps exceeding \(m\), since otherwise
\[
 pn\ge2(m+1)+p(v-2)\ge2m+2+p(q-1).
\]
Comparing with \(pn=m+pq+r-2p+2-e\) gives \(m\le r-p-e\le p(p-2)\), contrary to (5) and (7). Thus the complement of the union is empty or a single consecutive interval of at most \(d\) points. If \(x\) is a missing target of \(\Sigma_0(S)\), the corresponding transverse fiber of \(\Sigma_0(R)\) must be nonempty and lie in a translate of the negative of that missing interval. In particular
\[
 r\ge2p-1,\qquad
 1\le D\le r-2p+2-e,\qquad
 D\le(p-1)(p-2)<n ,
\tag{11}
\]
where \(D\) is its containing interval length.

## 6. Sharp analytic width lemma (no profile or direction hypothesis)

In the cyclic-horizontal decomposition \(G=H_0\oplus C_p=C_{pn}\oplus C_p\), write an element as \((x,b)\), \(x\) its horizontal coordinate relative to \(g\) and \(b\) transverse. The decomposition exists because \(G[p]\) has order \(p^2\), intersects the cyclic \(H_0\) in order \(p\), and contains an order-\(p\) element outside \(H_0\) giving the complement.

**Lemma.** Let \(R\) have \(r\ge2p-1\) terms of nonzero transverse coordinates, and let every subsequence sumset be aperiodic. If \(1\le D\le r-2p+2\) and \(D-1<n\), then no transverse fiber of \(\Sigma_0(R)\) lies in a cyclic interval of \(D\) horizontal points.

Proof. Suppose the fiber at \(y_*\) fits such an interval \(I\). For any final reserve \(Q\) of \(p-1\) terms, the image of its subset sums in \(C_p\) is full by Cauchy–Davenport. Thus every transverse fiber of the complementary sequence, and of each of its subsequences, embeds by translation into \(I\): select a sum of \(Q\) with transverse coordinate \(y_*-y\). In particular its fibers fit translated \(D\)-point intervals.

**Case 1: at least \(p\) occurrences of order \(p\).** Choose \(p\) such occurrences \(P\), and \(p-1\) other terms as final reserve, possible since \(r\ge2p-1\). All subset sums of \(P\) lie in \(G[p]\). Aperiodicity and Kneser give \(|\Sigma_0(P)|\ge p+1\). Two distinct sums have the same transverse coordinate, so their difference is a nonzero horizontal element of order \(p\). In \(C_{pn}\) its circular separation from zero is at least \(n>D-1\), impossible for points embedded in the same \(D\)-point interval. This case is excluded without any relation between projective directions.

**Case 2: at most \(p-1\) occurrences of order \(p\).** Choose an initial reserve of \(p-1\) terms containing all of them and a disjoint final reserve of \(p-1\) terms. The \(t=r-2p+2\) intervening terms are all of order greater than \(p\). Every prefix beginning with the initial reserve has full transverse coverage and each fiber fits an interval of \(D\) points, by the observation above.

For such a prefix, let \(F_y\subset C_{pn}\) be the horizontal coordinates in its \(y\)-fiber, and \(l_y,u_y\) the lower and upper endpoints of its shortest increasing cyclic interval, of integer span \(s_y\). Since \(D-1<n<pn/2\), this interval is unique: in any containing short arc the extreme points determine the only complementary gap exceeding half the cycle. Endpoints of a singleton coincide.

Adjoin an intervening term \((x,b)\). The new fiber is \(F'_y=F_y\cup(x+F_{y-b})\). Both summands fit in a common \(D\)-point interval. In that interval's integer coordinates define \(\delta_y\) to be the signed difference of lower endpoints \(x+l_{y-b}\) and \(l_y\), and \(\epsilon_y\) the corresponding upper-endpoint difference. Then
\[
 s'_y-s_y=\max(0,\epsilon_y)+\max(0,-\delta_y),
 \qquad
 \epsilon_y-\delta_y=s_{y-b}-s_y.
\]
Hence \(\sum_y\epsilon_y=\sum_y\delta_y\) as integers, while telescoping in the cyclic coordinates gives
\[
 \sum_y\delta_y\equiv p x\pmod{pn}.
\]
The term's order exceeds \(p\), so \(p x\ne0\) in \(C_{pn}\). Thus the integer \(\sum_y\delta_y\) is a nonzero multiple of \(p\). If positive, \(\sum_y\max(0,\epsilon_y)\ge p\); if negative, \(\sum_y\max(0,-\delta_y)\ge p\). Consequently
\[
 \sum_y s'_y-\sum_y s_y\ge p.
\tag{12}
\]
Starting from the initial reserve, add all \(t\) intervening terms. The nonnegative span potential increases by at least \(pt\), whereas its final value is at most \(p(D-1)<pt\). Contradiction. This proves the lemma. \(\square\)

## 7. Completion of the theorem and general conjecture

In (11) the forced containing interval satisfies the width lemma's assumptions. Contradiction. Thus every regular sequence of length \(N=pn+2p-3\) is a basis. Longer sequences contain a regular subsequence of length \(N\), so the upper bound holds. Together with Section 1's explicit lower construction, the theorem is proved.

For \(p\ge5\) and \(n\ge2\) with no prime divisor smaller than \(p\), either \(n\) is composite, in which case \(n\ge p^2\) and this theorem applies, or \(n\) is prime. The prime case \(n=p\) is an abelian \(p\)-group case; \(n>p\) is Gao–Zhang Theorem 1.3. The \(n=1\) elementary-abelian case is known. Thus this theorem closes the entire exceptional family identified by the source. Combining it with Gao–Zhang's prior cases/classification (including Theorem 1.7 for \(p=3\)) gives the full source formula \(c_0(G)=m(G)\) for every nontrivial finite abelian group.

## 8. Evidence, review and priority

* All new arguments are analytic. The earlier finite width checkers for \(p=5\) and \(p=7\) are supplementary and not premises here.
* [Lean endpoint-growth and arithmetic supplement](../sims/LargePrimeBoundary82.lean), exact blob 6b4208ca816fb083e35e96297ebf75d959d9b9e5, checks (12)'s scalar identity and divisibility/sum argument, the gap arithmetic, and the deletion and mixed-period inequalities. It is not a full formalization of group lemmas or the new selection counting.
* The previous \(n\ge p^3\) proof is frozen at f485015bca23be98f8b7ba0639510677248c8a9c. The new improvements are the global budget (4), selection (6), the special \(n=p^2\) periodic arithmetic, and the simple order-\(p\) block obstruction replacing the earlier two-direction displacement bound. Independent reviewers should reconstruct these new steps and verify the source-case combination, in addition to the classical and inverse-lemma arguments.
* Source: Weidong Gao and Hanbin Zhang, *On additive bases of finite abelian groups*, arXiv:2610.37136v1, https://arxiv.org/abs/2610.37136 (27 Oct 2026). Indexed source page 2 states Conjecture 1.1 and the exact boundary formula; page 3 Table 1 identifies all abelian \(p\)-groups as known and Theorem 1.3 treats distinct primes \(p<q\); abstract says the only possible outstanding groups are \(C_p\oplus C_{pn}\) for \(p\ge5\). Full direct PDF not accessible in this run; independent source/priority audit required before claiming a verified solution.
* This is one full original-conjecture candidate, incorporating the registered instance and its alternate proofs. Do not separately count parameters or increment the verified tally without independent reviews and the literature gate.
