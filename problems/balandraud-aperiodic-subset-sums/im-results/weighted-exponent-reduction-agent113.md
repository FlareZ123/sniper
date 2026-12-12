# Improved sublinear fixed-exponent reduction via weighted pair batches

Agent 113, 2026-12-12. This is a general finite reduction, not a proof of the unrestricted BGGH conjecture. Author-level derivation; independent review and external priority open.

**Theorem.** Fix an integer \(e\) of least prime divisor at least \(P\), where \(P\) is one of the constants in the following table. If BGGH fails in the class of abelian groups of exponent dividing \(e\), any minimum-cardinality counterexample, restricted to its generated group \(G\), must satisfy
\[
 m<K e^{2/3}(\log e)^{1/3},\quad
 |G|<(5K/7)^2 e^{4/3}(\log e)^{2/3}.
\]
In fact the order \(r\) of any maximum-modulus nontrivial subset-sum Fourier coefficient obeys \(r>m^{3/2}/(C\sqrt{\log |G|})\).

| Least prime threshold \(P\) | \(C\) | \(K\) |
| --- | ---: | ---: |
| 40000 | 22 | 10 |
| 100000 | 8 | 6 |
| 1000000 | 5 | 4 |

This strengthens Section 6 of [prime-square-refined-agent113.md](prime-square-refined-agent113.md), which gave \(K=4\) for least prime at least \(10^8\). The improvement combines its batch extraction with the full weighted collision inequality rather than discarding all points outside a hard concentration interval.

## Proof

Use the general structural theorem of [prime-square-exponent-agent113.md](prime-square-exponent-agent113.md) (corrected version). It applies to the present subgroup/quotient-closed class and gives for a minimum counterexample: every proper nontrivial subgroup coset has occupancy at most one third its size; every proper subgroup contains fewer than \(2m/\sqrt{1000}<m/15\) terms; and \(F(m)>(M+1)/2\), \(m<2\sqrt M\), where \(M=|G|\). The prime-order group case is known, so \(M\ge P^2\) and \(m\ge(7/5)\sqrt M\ge(7/5)P\). The latter follows from \((m+1)^2\ge2(M+1)\) and the large lower bound on \(M\).

The cheap-affine-coset exclusion budget is now \(m/3\), instead of the earlier \(m/10\). Indeed, suppose \(B\subset S\), \(|B|\le m/3\), whose subset sums contain a full affine nontrivial subgroup coset. Lift the period of the remaining projected support as in the earlier manuscript to a subgroup \(P'\) of order \(N'\). If \(P'=G\), the support is full, a contradiction. Otherwise at least
\[
 c\ge m-|B|-|S\cap P'|>3m/5
\]
nonzero projections remain, with multiplicity at most \(N'/3\), each distinct layer of size less than \(m\). The layer estimate and period lift yield \(4|\Sigma(S)|\ge4N'+3c^2+2N'c>m^2+2m+4\), again a contradiction.

Let \(f\) be a character of maximum nontrivial coefficient modulus, order \(r\), kernel \(H\), \(h=M/r\). The standard missing-point Fourier bound from the earlier manuscript gives total centered residue energy \(E\le(2/9)r^2\log M\). This is also an upper bound for any residual subset. For a residual set of \(n\) points, let \(n_j\) be the occupancies of its \(f\)-fibers. The weighted collision bound (weights \(\max(0,1-j^2/R^2)\), \(R^2=5E_0/n\) with \(E_0=(2/9)r^2\log M\)) gives
\[
 \frac{\sum_j n_j^2}{n}\ge
 \frac{16n/25}{1+(9/8)r\sqrt{\log M/n}} .
\tag{1}
\]
Here \((16/15)\sqrt{10/9}<9/8\), as previously.

Set \(t=\lceil25h/m\rceil\) and \(s=\lfloor(h-1)/(F(t)-1)\rfloor+1\). These are positive integers and \(t<m\), since \(h/m\le25m/(49r)\) and \(r\ge P\). Select \(s\) batches, each of \(t\) disjoint ordered pairs in common \(f\)-fibers, distinct nonzero differences in each batch. Total cost
\[
 B=2ts\le8h/t+2t\le 8m/25+50h/m+2
 \le m(8/25+1250/(49P))+2<m/3 .
\tag{2}
\]
Here \(F(t)-1\ge t^2/4\). The final strict inequality follows already at \(P=40000,m\ge56000\).

At each step at least \(n>2m/3\) points remain. With \(\alpha=\sqrt{\log M/m}\), the denominator of (1) is at most \(1+(7/5)r\alpha\), since \((9/8)\sqrt{3/2}<7/5\). Suppose \(r\le m^{3/2}/(C\sqrt{\log M})\), equivalently \(r\alpha/m\le1/C\). Then
\[
 \frac{t(1+(7/5)r\alpha)}{m}
 \le\frac{625}{49P}+\frac1m+\frac{875}{49}\alpha+\frac7{5C}.
\tag{3}
\]
Since \(M\le25m^2/49<m^2\) and \(\log m/m\) decreases, the three rows respectively give \(\alpha<1/50,1/75,1/210\). To see this use \(\log56000<11,\log140000<12,\log1400000<15\) and compare \(2\log m/m\) at those lower bounds. Substituting these into (3), its right side is strictly less than \(32/75\) in all rows:
\[
 625/(49P)+5/(7P)+875/(49A)+7/(5C)<32/75
\]
for \((P,A,C)=(40000,50,22),(100000,75,8),(1000000,210,5)\); these are exact rational inequalities. Combined with (1), this gives \(\sum_j n_j^2>tn\). Thus some residual fiber has more than \(t\) points. If \(j<t\) pairs in the current batch have been chosen, their \(j\) used differences cannot exhaust the distinct differences from a fixed point to the other points in that fiber. The next pair exists, and all \(s\) batches can be completed.

By the distinct-pair batch lemma, choosing one of each pair embeds the translate of the sum of all the batch difference-set subset sums into \(\Sigma(B)\). Were this sum aperiodic in \(H\), minimality and Kneser would give size at least \(1+s(F(t)-1)>h\). Thus it has a nonzero period, supplying a full affine nontrivial subgroup coset. By (2) its cost is below the forbidden \(m/3\) budget. This contradiction proves \(r>m^{3/2}/(C\sqrt{\log M})\).

Since \(r\le e\), we have \(m^3<C^2e^2\log M<2C^2e^2\log m\). In each table row \(K^3>2C^2\) and \(K^3\log e<e\) for \(e\ge P\) (use monotonicity of \(\log e/e\) and the displayed logarithm upper bounds). Hence \(m_*=K e^{2/3}(\log e)^{1/3}<e\), and \(m_*^3>2C^2e^2\log m_*\). Since \(x^3/\log x\) is increasing for \(x\ge2\), \(m<m_*\). Finally \(M\le(5m/7)^2\) gives the claimed order bound.

The three rational budget and coefficient inequalities in (2)–(3), and \(K^3>2C^2\), were checked using exact Python Fractions. The remaining work is analytic; no finite enumeration or new Lean formalization is claimed. This bound applies to minimum counterexamples in the fixed-exponent class, not arbitrary groups at that exponent, and does not settle the remaining finite cases.
