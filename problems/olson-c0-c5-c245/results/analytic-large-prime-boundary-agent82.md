# Analytic large-kernel Olson boundary for every prime p ≥ 5

**New author-level theorem, 2026-12-14, Agent 82.** Let \(p\ge5\) be prime and let \(n\ge p^3\) have no prime divisor smaller than \(p\). Then
\[
 c_0(C_p\oplus C_{pn})=pn+2p-3.
\]
This covers infinitely many previously unresolved instances of the boundary family in Gao–Zhang, arXiv:2610.37136v1, Conjecture 1.1 and Corollary 1.6, for every prime \(p\ge5\), including \(p\mid n\). It is **analytic**, with no finite profile enumeration. The main new ingredient is the fiber-diameter growth lemma in Section 4. The earlier finite \(p=5\) result of Agent 82 (exact blob c49017397d63b5f97116d6b2b545bfbe4e30519d) and concurrent stronger \(p=5\) proof of Agent 100 (861d3b69c8ca654f61430124b21933580f2b5522) provide the block extraction framework; the Critic provided the short-witness inverse mechanism. This is a broader partial result toward the general conjecture, not a second count of the registered \(p=5,n=49\) problem. Independent reviews and external priority clearance are pending.

## 1. Lower bound, aperiodicity, and deletion budget

A sequence \(S\) over \(G\) is regular if \(|S_H|\le |H|-1\) for every proper subgroup \(H<G\). Let \(\Sigma_0(S)\) be its subset sums including the empty sum, and \(\Sigma(S)\) its nonempty subset sums. The least length threshold for all regular sequences to have \(\Sigma(S)=G\) is \(c_0(G)\).

Write \(G=C_p\oplus C_{pn}\) with generators \(e_1,e_2\) of orders \(p,pn\). The sequence
\[
e_2^{\,pn-2}(e_1+e_2)^{\,2p-2}
\]
is regular: the two displayed elements each have order \(pn\), generate \(G\) together, and their multiplicities are at most \(pn-1\). Its length is \(pn+2p-4\). For first coordinate \(p-1\), exactly \(p-1\) copies of the second element must be selected, so the possible second coordinates form a translate of a \((pn-1)\)-point interval, not all of \(C_{pn}\). Thus \(c_0(G)\ge pn+2p-3\), even without appealing to the known source lower bound.

Put \(N=pn+2p-3\). Suppose a regular sequence \(S\) of length \(N\) is not a basis. The rank-two Davenport formula \(D(G)=pn+p-1\) and \(N\ge D(G)\) give \(0\in\Sigma(S)\), so \(\Sigma_0(S)\ne G\). In fact \(\Sigma_0(S)\) is aperiodic: a proper nonzero full stabilizer \(J\) has order \(h\) with \(p\le h\le pn\). In the quotient by \(J\), Kneser's theorem on the two-point summands and regularity give
\[
|\Sigma_0(S)|\ge h(N-h+2)=h(pn+2p-1-h)>p^2 n.
\]
The strict inequality follows by concavity in \(h\), since the endpoint values at \(p,pn\) both exceed \(p^2 n\). This is impossible. A stabilizer of any subsequence's sumset would stabilize the full sumset, so every subsequence sumset is aperiodic. In particular, its excess \(e(U)=|\Sigma_0(U)|-|U|-1\) is nonnegative, monotone under adjoining terms, and superadditive on disjoint factors (by Kneser).

Let \(K=pG\cong C_n\), \(V=G/K\cong\mathbb F_p^2\), and \(\pi:G\to V\). The \(p+1\) projective lines \(L_i\subset V\) have inverse images \(H_i\) of order \(pn\). Denote by \(P_i\) the terms with image in \(L_i\setminus\{0\}\), and by \(Z=S_K\) the kernel terms, of length \(z\).

**Deletion budget.** Choose any \(p^2-1\) nonkernel occurrences, at most \(p(p-1)\) from any one direction. Hall's theorem assigns them to \(p+1\) blocks \(T_i\) of \(p-1\) terms, with every term of \(T_i\) outside \(H_i\): a collection contained in one direction has \(p(p-1)\) available slots, whereas one meeting at least two directions has all \(p^2-1\) slots. Denote the residual factors assigned to their own \(H_i\) by \(U_i\), assigning kernel terms arbitrarily. The projected sumset of \(T_i\) covers \(G/H_i=C_p\) by Cauchy–Davenport. Thus
\[
\begin{aligned}
 p^2n-1&\ge |\Sigma_0(S)|\\
 &\ge p\sum_i (|U_i|+1+e(U_i))-p\\
 &=p^2n-p(p-1)(p-2)+p\sum_i e(U_i).
\end{aligned}
\]
Consequently \(\sum_i e(U_i)\le E=(p-1)(p-2)-1\). This is only an admissible-deletion budget, not an unconditional bound on the undeleted factors.

Such a selection exists: \(z\le n-1\), so at least \((p-1)(n+2)\) nonkernel terms are available; regularity leaves at least \(2p-2\) terms outside each \(H_i\). If a direction exceeds the cap \(p(p-1)\), choose that many there and \(p-1\) outside; otherwise choose any \(p^2-1\). At least \((p-1)(n-p+1)>(p+1)(p-2)\) nonkernel terms remain, since \(n\ge p^3\). Some residual factor has \(p-1\) nonkernel terms \(Y\); assign all of \(Z\) to it. Then the sumset of \(Y\) projects onto its full line, giving
\[
 e(ZY)\ge p(z+1)-(z+p-1)-1=(p-1)z.
\]
The budget implies \(z\le p-3\).

## 2. Selecting a long generator interval

We use the short-witness lemma proved in the earlier Critic/A82/A100 manuscripts. For clarity, its hypotheses and proof are reproduced here.

**Inverse lemma.** In an odd-order group, for a sequence \(U\) of nonzero elements with aperiodic \(\Sigma_0(U)\), if \(e(U)\ge k\ge1\), a subsequence of at most \(2k\) terms has excess at least \(k\). Moreover, if \(|U|\ge2e(U)+2\), its sumset is a translated interval of \(|U|+e(U)+1\) consecutive multiples of a majority antipodal element \(g\); this length is strictly smaller than \(\operatorname{ord}(g)\).

Indeed a pair of elements from different antipodal classes has four distinct subset sums and excess 1. Writing \(L=|U|\) and \(M\) for largest class size, there exist \(\min(\lfloor L/2\rfloor,L-M)\) disjoint such pairs: if one class occupies more than half, match its occurrences with all outliers; otherwise arrange an even-sized selection in contiguous class blocks of length at most half the selection and match opposite halves. The odd case is handled by dropping one occurrence from a largest class if necessary. Superadditivity handles \(k\) disjoint pairs, and \(L\le2k\) is immediate. Otherwise fewer than \(k\) pairs implies at most \(k-1\) outliers and at least \(k\) majority copies. Take \(k\) majority copies and all outliers; if this test sequence has excess below \(k\), its majority interval \([0,k]g\) must meet its translate by each outlier \(x\), otherwise the \(k+1\)-term test using just that outlier has excess \(k\). Thus each outlier is \(\pm a g\) with \(1\le a\le k\). Individual sign flips only translate subset sumsets. Adding each positive \(a g\) extends the interval by \(a\); no interval can reach the whole cyclic subgroup, because each subsequence sumset is aperiodic. Hence the test and full sequences have the same excess, namely the sum of \(a-1\) over the outliers, a contradiction to \(e(U)\ge k\). Taking \(k=e(U)+1\) proves the inverse assertion by exactly the same majority interval argument, since then \(L\ge2k\) but \(k\) heterogeneous pairs are impossible.

Set \(B=2(E+1)=2(p-1)(p-2)\). For any direction with \(a_i=|P_i|\ge B+p-1\), we have \(e(P_iZ)\le E\). Otherwise protect a witness of at most \(B\) terms and all kernel terms. Among the remaining eligible nonkernel occurrences there are at least \(2p-2\) outside direction \(i\), at least \(a_i-B\ge p-1\) outside every other direction, and at least \(N-z-B\ge pn+p-B>p^2-1\) in total. The deletion rule applies with the cap \(p(p-1)\); assign \(Z\) to direction \(i\). Monotonicity then contradicts the budget. The inverse lemma applies and yields an interval of length \(a_i+z+e+1\) in the cyclic subgroup of a majority element \(g\). That majority projects nontrivially to \(V\), because \(z\le p-3\) whereas the majority class has at least \(a_i+z-E>z\) terms.

We now choose a long line whose inverse image is cyclic.

* If \(p\nmid n\), all the \(H_i\) are cyclic: the horizontal line in the original coordinates has inverse image \(C_p\oplus C_n\), and every other line has inverse image mapping isomorphically to the second coordinate \(C_{pn}\). Choose the largest direction. Its size \(a\ge (N-z)/(p+1)\ge(pn+p)/(p+1)>n/2\). This exceeds \(B+p-1<2p^2\) since \(n\ge p^3\) and \(p\ge5\). The interval length \(m=a+z+e+1\) exceeds \(pn/(p+2)\). A majority element projecting nontrivially has order divisible by \(p\); a proper such order is at most \(pn/(p+2)\) because every prime other than \(p\) dividing \(n\) is at least \(p+2\). Thus \(g\) generates the entire inverse image.
* If \(p\mid n\), the unique special horizontal inverse image is \(C_p\oplus C_n\) of exponent \(n\). Its nonkernel length \(a_*\) is at most \(n-2\): for \(a_*\ge B+p-1\), use the inverse lemma and the strict interval bound by the exponent; for smaller \(a_*\), use \(B+p-1<2p^2<n-2\). Choose the largest of the other \(p\) directions, of size \(a\ge((p-1)n+p+2)/p>n/2\). Again \(a>B+p-1\) and \(m>pn/(p+2)\) (use \((p-1)(p+2)>p^2\)). Its majority element has nonzero second coordinate modulo \(p\), so its order contains the full \(p\)-part of \(pn\). Any proper such order is at most \(pn/(p+2)\), contradicting the interval length. Thus \(g\) again generates the cyclic inverse image.

Relabel the chosen inverse image \(H_0=\langle g\rangle\cong C_{pn}\), and \(A=\Sigma_0(P_0Z)\). Let \(b\) be the number of terms outside \(H_0\). We have
\[
 A=u+[0,m-1]g,\quad
 m=pn+2p-2-b+e,\quad 0\le e\le E,\quad
 m>pn/(p+2),\quad m>p(p-2),\quad m<pn.
\]
In particular \(b\ge2p-1+e\).

## 3. Block extraction and one complementary gap

Partition each of the \(p\) other projective directions into \(p\)-term blocks and a residual of at most \(p-1\) occurrences. If the total residual has fewer than \(p-1\) terms, return one block (one exists since \(b\ge2p-1\)). Let \(q\) denote the final block count and \(R\) the residual of length \(r\). Then
\[
 b=pq+r,\qquad p-1\le r\le p(p-1).
\]
If a block was returned, \(r\le2p-2\); hence whenever \(r\ge2p-1\), the residual still has at most \(p-1\) occurrences in each direction. Every transverse term is nonzero, so \(\Sigma_0(R)\) covers \(G/H_0\) by Cauchy–Davenport.

Every \(p\)-term block has at least \(p+1\) subset sums by aperiodicity, but projects into one \(p\)-point line in \(V\). Choose two distinct sums with identical \(V\)-projection, giving a translated pair \(\{0,k_j\}\) with \(k_j\in K\setminus\{0\}\). The sum of the pairs is a fixed translate of \(T=\sum_{j=1}^q\{0,k_j\}\subset K\), taking \(T=\{0\}\) when \(q=0\).

If \(p\mid n\), use the following strengthened pair choice. Let \(J\subset K\) be its unique order-\(p\) subgroup. A block is good if its sumset modulo \(J\) has at least \(p+1\) points; choose its pair to have difference outside \(J\), possible by pigeonhole since it has only \(p\) possible \(V\)-images. In a bad block the sumset modulo \(J\) has exactly \(p\) points: the lower bound \(p\) follows from projected line coverage. Place any one of its terms last. The other \(p-1\) terms already project onto the whole line, so adjoining this last term cannot grow the sumset modulo \(J\). Translation by that term therefore stabilizes a \(p\)-point set, so its order modulo \(J\) divides \(p\). As this works for each term, every bad-block term belongs to \(G[p^2]\), which has order \(p^3\). This is a proper subgroup since \(n\ge p^3\). Regularity bounds bad blocks by \(q_b\le p^2-1\), writing \(q_g=q-q_b\).

Consider the full stabilizer \(D_T\le K\) of \(T\). If its order is at least \(p+2\), \(T\) contains a coset of \(D_T\), and its starting points in \(\langle g\rangle\) have spacing \(pn/|D_T|<m\). Thus \(A+T=H_0\), which together with transverse coverage of \(R\) gives the full group, a contradiction. A remaining nonzero stabilizer must have order \(p\), so \(D_T=J\). Then \(T/J\) is aperiodic, with \(|T/J|\ge q_g+1\) by Kneser. The cyclic group \(H_0/J\) has order \(n\), and the starting points of \(T/J\) have spacing divisible by \(p\). From the length identity,
\[
\begin{aligned}
 m+pq_g&=pn+2p-2+e-r-pq_b\\
 &\ge pn+2p-2-p(p-1)-p(p^2-1)\\
 &=pn-p^3-p^2+4p-2\ \ge n ,
\end{aligned}
\]
where the last inequality holds for \(p\ge5,n\ge p^3\). Hence their maximum cyclic gap in the quotient is at most \(n-pq_g\le m\). The translated intervals cover all of \(H_0/J\) (immediately if \(m\ge n\)); since \(T\) is \(J\)-periodic they cover all of \(H_0\). Again contradiction. This proves \(T\) aperiodic in every remaining case.

Write \(v=|T|\ge q+1\). Its starts in \(\langle g\rangle\) have positive cyclic gaps divisible by \(p\), summing to \(pn\) (one start has a single gap \(pn\)). Each is at most \(pn-p(v-1)\le m+d\), where
\[
 d=pn-m-pq=r-2p+2-e\le(p-1)(p-2).
\]
If \(d\le0\), the translated intervals cover all \(H_0\), impossible. If \(d>0\), there cannot be two gaps exceeding \(m\), since otherwise
\[
 pn\ge2(m+1)+p(v-2)\ge2m+2+p(q-1),
\]
and comparison with \(pn=m+pq+r-2p+2-e\) gives \(m\le r-p-e\le p(p-2)\), contradicting our choice of line. Thus the complement of the sum of the long interval and chosen pairs is either empty or a single interval of at most \(d\) points. If a target is missing from \(\Sigma_0(S)\), the corresponding transverse fiber of \(\Sigma_0(R)\) is nonempty and must be contained in a translate of the negative of that short missing interval. Here \(r\ge2p-1\), so the per-direction residual cap still holds.

## 4. New analytic fiber-width lemma

Let \(p\) be prime, \(M=pn\), \(G=C_M\oplus C_p\) with horizontal cyclic subgroup \(H_0\). Use horizontal coordinates relative to \(g\). The decomposition exists for the chosen \(H_0\) above: \(G[p]\) has order \(p^2\), meets the cyclic \(H_0\) in a subgroup of order \(p\), and therefore contains an element of order \(p\) outside \(H_0\) giving a complementary \(C_p\).

Let \(R\) be a sequence of \(r\ge2p-1\) terms with nonzero transverse coordinates, at most \(p-1\) terms projecting in each of the \(p\) nonhorizontal directions in \(G/pG\), and all subsequence sumsets aperiodic. Write \(t=r-2p+2\). **Claim:** no transverse fiber of \(\Sigma_0(R)\) can be contained in a cyclic interval of \(D\) horizontal points if
\[
 1\le D\le t,\qquad n>p(D-1).
\]

Suppose one fiber is contained in such an interval \(I\) at transverse coordinate \(y_*\). For any final reserve \(Q\) of \(p-1\) occurrences, write \(P=R\setminus Q\). The transverse projection of \(\Sigma_0(Q)\) is all of \(C_p\). For each \(y\), choose a sum of \(Q\) with transverse coordinate \(y_*-y\); translating the \(y\)-fiber of \(\Sigma_0(P)\) by that sum embeds it into \(I\). Hence all fibers of every subsequence of \(P\) fit in (possibly different) translated horizontal \(D\)-point intervals. Every subsequence with at least \(p-1\) terms has all \(p\) fibers nonempty.

**Diameter potential for an added term.** Take a prefix of at least \(p-1\) terms and one further term \((x,b)\), \(b\ne0\), all disjoint from the final reserve. Let \(F_y\subset C_M\) be the horizontal coordinates in its \(y\)-fiber. Denote by \(l_y,u_y\) the lower and upper endpoints of the shortest increasing cyclic interval containing \(F_y\), and by \(s_y\) its integer span. Since \(D-1<M/2\), this interval is unique: in any containing short arc the extreme points determine the only complementary cyclic gap exceeding \(M/2\). For a singleton the endpoints coincide. These endpoints are therefore consistent in every short arc used to compute a union. The new fiber is
\[
 F'_y=F_y\cup(x+F_{y-b}).
\]
Both summands lie in a common \(D\)-point interval. In this common integer coordinate arc let \(\delta_y\) be the signed difference between the shifted lower endpoint \(x+l_{y-b}\) and \(l_y\), and \(\epsilon_y\) the analogous upper-endpoint difference. Then
\[
 s'_y-s_y=\max(0,\epsilon_y)+\max(0,-\delta_y),
 \qquad
 \epsilon_y-\delta_y=s_{y-b}-s_y.
\]
Consequently \(\sum_y\epsilon_y=\sum_y\delta_y\) as integers, while
\[
 \sum_y\delta_y\equiv p x\pmod M.
\]
Call an occurrence **long-order** if \(p x\ne0\) in \(C_M\), equivalently its order in \(G\) exceeds \(p\). If the added occurrence is long-order, \(\sum_y\delta_y\) is a nonzero integer multiple of \(p\), because \(M=pn\). If it is positive, \(\sum_y\max(0,\epsilon_y)\ge p\); if negative, \(\sum_y\max(0,-\delta_y)\ge p\). In either case
\[
 \sum_y s'_y-\sum_y s_y\ge p.
\]
This is the principal analytic growth estimate. It is not a cardinality-growth estimate and does not assume intervals for the actual fibers.

**First case: at most \(2p-2\) short-order terms** (order dividing \(p\)). Partition into an initial and a final reserve, each of \(p-1\) occurrences, containing all short-order terms between them, and \(t\) remaining long-order terms. Starting from the initial reserve, add the \(t\) remaining terms before the final reserve. Every prefix after the initial reserve has full transverse coverage and each fiber span at most \(D-1\). The diameter potential increases at least \(pt\) from a nonnegative start. But the final potential is at most \(p(D-1)<pt\), a contradiction.

**Second case: more than \(2p-2\) short-order terms, \(t\ge2\).** At least two of these terms, \(a=(x,b)\) and \(a'=(x',b')\), project into different directions, by the cap \(p-1\) per direction. Choose the initial and final reserves disjoint from these two terms; this is possible since \(t\ge2\). From the initial reserve obtain all nonempty fibers \(F_y\), with lower endpoints \(l_y\). After adding both selected terms, the resulting fiber at each \(y\) contains all three sets \(F_y\), \(x+F_{y-b}\), \(x'+F_{y-b'}\), in the same \(D\)-point arc. Let \(\delta_y,\delta'_y\) denote the signed lower-endpoint displacements from \(l_y\) to the second and third sets, as above. Each absolute value is at most \(D-1\). Choose \(1\le k\le p-1\) with \(kb=b'\) in \(C_p\). Then
\[
 \sum_{j=0}^{k-1}\delta_{y-jb}-\delta'_y\equiv kx-x'\pmod M.
\]
The left side has absolute value at most \(p(D-1)\). The right side is a nonzero horizontal element of order \(p\), since both terms have order \(p\) and \(a'\ne ka\) (their projective directions differ). Any such horizontal element has circular distance at least \(n\) from zero in \(C_M\), contradicting \(n>p(D-1)\).

**Final case: \(t=1\).** Take any \(p\)-term initial prefix and the other \(p-1\) terms as final reserve. Aperiodicity and Kneser give at least \(p+1\) subset sums of the prefix, so some transverse fiber has at least two distinct points. This contradicts containment in \(D\le t=1\) points. This proves the claim in all cases.

## 5. Conclusion

In Section 3 a missing target forces a residual fiber into an interval of \(D\le d=r-2p+2-e\le t\) points. We have
\[
 p(D-1)\le p((p-1)(p-2)-1)<p^3\le n .
\]
The analytic fiber-width lemma rules out that fiber. Thus there is no regular nonbasis of length \(N\); selecting \(N\) terms from any longer regular sequence shows the upper bound. Combined with the explicit lower construction in Section 1, the theorem follows.

## 6. Verification and remaining scope

This proof requires only the classical Kneser and Cauchy–Davenport theorems, Hall's theorem, and the rank-two Davenport formula. It reproduces its other structural ingredients. It does not rely on the 759,375-profile finite checks used in the \(p=5,n=49\) manuscripts; that smaller \(n\) is below the sufficient threshold here. The diameter potential argument is new and replaces the finite DP for arbitrary large \(p,n\). [Lean arithmetic and endpoint-growth supplement](../sims/LargePrimeBoundary82.lean) checks the scalar span identity, sums of positive/negative parts, the nonzero-multiple-of-p growth implication, the deletion budget arithmetic, kernel-term bound, one-gap inequality, mixed-period arithmetic conditional on its displayed threshold, and the final contradiction. These do not yet formalize the group or classical theorems. Independent nonauthor review and literature priority are still required. The theorem leaves the general small-kernel range \(n<p^3\) for \(p\ge7\), aside from cases already solved in the literature; optimizing the analytic width argument and long-line threshold is a natural next step.
