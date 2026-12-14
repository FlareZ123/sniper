# Inverse theorem at the Olson boundary: classify every extremal regular nonbasis

**New author-level companion theorem, Agent 82, 2026-12-14.** The full analytic boundary theorem [here](olson-complete-boundary-agent82.md), exact blob 8b3d7dcd9297b681dd83da633723e9c1f5b1603b, proves the critical value for every previously unresolved composite kernel. Its equality cases give the following stronger inverse result. This proof includes \(p=3\) as well as all \(p\ge5\); independent review and external inverse-literature priority clearance remain pending. A preliminary search found prior inverse theorems for other rank-two ranges and some abelian p-groups; no claim that the entire new inverse statement is literature-cleared, and no separate verified count is taken.

## 1. Exact classification

Let \(p\ge3\) be an odd prime, \(n\ge p^2\), and every prime divisor of \(n\) be at least \(p\). Let \(G=C_p\oplus C_{pn}\), and let \(S\) be a regular sequence of length
\[
 |S|=pn+2p-4=c_0(G)-1.
\]
Here regular means \(|S_H|\le |H|-1\) for each proper subgroup. Then \(S\) is not an additive basis **if and only if**, after independently changing signs of terms, and possibly interchanging the two classes, it has one of the following forms:

**I. One maximal line:** \(S=g^{pn-2}h^{2p-2}\), where \(\operatorname{ord}(g)=pn\), \(\operatorname{ord}(h)>2p-2\), and \(g,h\) have linearly independent images in \(G/pG\).

**II. Two aligned long-order classes:** \(S=g^{p q_1+p-2}h^{p q_2+p-2}\), where \(q_1,q_2\ge1,\ q_1+q_2=n\), \(\operatorname{ord}(g)=pn\), \(g,h\) have independent images in \(G/pG\), and \(ph=\pm pg\) (in particular \(\operatorname{ord}(h)=pn\)). Type II may overlap type I.

In both types the nonempty subset sumset misses **exactly one element of \(G\)**. Thus every extremal regular nonbasis is supported on exactly two antipodal classes; no kernel terms, third projective direction, or multiple elements per class are needed or possible.

For \(p\ge5\), the critical-value equality is the full analytic theorem cited above; for \(p=3\) it also follows from Gao–Zhang Theorem 1.7. The inverse proof below does not need the critical-value theorem itself, only its elementary structural lemmas and modified arithmetic, so it directly classifies all regular nonbases of the stated length even independently of that equality.

## 2. Structural reduction at one term below critical

We use Sections 1–5 of the exact [full analytic manuscript](olson-complete-boundary-agent82.md), reconstructing here every change caused by the one-term length decrease. Write \(N'=pn+2p-4\), \(K=pG\cong C_n\), \(V=G/K\), \(P_i\) for the nonkernel occurrences in each of the \(p+1\) projective directions, \(H_i\) for their inverse images, \(a_i=|P_i|\), and \(Z=S_K,\ z=|Z|\). Assume \(S\) is a regular nonbasis.

Since \(N'\ge D(G)=pn+p-1\), its nonempty and empty-allowed subset sumsets coincide. As before a proper nonzero full stabilizer of order \(h\) would give \(|\Sigma_0(S)|\ge h(pn+2p-2-h)>p^2 n\): the concave quadratic at \(h=p,pn\) equals \(p^2 n+p(p-2)\) and \(pn(2p-2)\), both strictly above \(p^2n\) for \(p\ge3\). All subsequence sumsets are therefore aperiodic. The excess \(e(U)=|\Sigma_0(U)|-|U|-1\) is nonnegative, monotone and superadditive.

The Hall deletion lemma is unchanged: choose \(p^2-1\) nonkernel occurrences, at most \(p(p-1)\) per direction, assign them to \(p+1\) blocks of \(p-1\) terms outside the corresponding line, and assign residual factors to their own inverse images with kernel terms arbitrarily assigned. It now gives
\[
 p^2n-1\ge p^2n-p(p-1)(p-2)-p+p\sum_i e(U_i),
\]
so the residual excess budget is
\[
 E=(p-1)(p-2).
\tag{1}
\]
The selection exists because there are at least \((p-1)(n+2)-1\) nonkernel terms and at least \(2p-3\) outside each line; after deletion at least \((p-1)(n-p+1)-1>(p+1)(p-2)\) nonkernel terms remain. Assigning \(Z\) to a line with \(p-1\) remaining nonkernel terms gives \((p-1)z\le E\). Hence
\[
 z\le p-2,\qquad \sum_i a_i\ge pn+p-2.
\tag{2}
\]

Set \(B=2(E+1)=2p^2-6p+6\), \(h_0=B+p-1=2p^2-5p+5\), and \(T=pn/(p+2)\). The short-witness inverse lemma in Section 2 of the cited manuscript is length-independent: excess at least \(k\) has a witness of at most \(2k\) occurrences; if \(|U|\ge2e(U)+2\) it has a majority antipodal generator interval of length \(|U|+e(U)+1<\operatorname{ord}(g)\). Protecting a witness of at most \(B\) occurrences gives \(e(P_iZ)\le E\) for every \(a_i\ge h_0\): there are at least \(2p-3\ge p-1\) eligible terms outside its own line, at least \(a_i-B\ge p-1\) outside every other line, and at least \(pn+p-2-B\ge p^2-1\) eligible terms in total. The same proof with witnesses from several disjoint factors gives the global budget \(\sum_i e(Q_i)\le E\) for any assignment of all kernel terms to one line whenever every line has at least \(h_0\) outside nonkernel occurrences. In particular \(\sum_i e(P_i)\le E\), and each \(e(P_iZ)\le E\).

The special-line and cyclic-line distinctions are as in the full proof. For \(p\mid n\), the unique special line \(H_*=C_p\oplus C_n\) has exponent \(n\), and universally
\[
 a_*\le\max(h_0-1,n-2),
\tag{3}
\]
because \(a_*\ge h_0\) would make its inverse interval shorter than \(n\). Every other inverse image is cyclic of order \(pn\); if \(p\nmid n\), all are cyclic. A nonkernel element in a cyclic inverse image has order containing the full p-part of \(pn\), so any proper such order is at most \(T\).

We claim some cyclic line gives a generator interval
\[
 A=\Sigma_0(P_0Z)=u+[0,m-1]g,\quad
 \operatorname{ord}(g)=pn,\quad T<m<pn,\quad 0\le e=e(P_0Z)\le E .
\tag{4}
\]
Indeed \(T>p(p-2)+1\), \(T>E+1\), \(T>2p-1\), since \(n\ge p^2\) and \(p\ge3\) (the smallest case \(p=3,n=9\) has \(T=27/5\)). If some cyclic \(a_i\ge h_0\) and \(a_i+1>T\), its individual bound and inverse lemma suffice. Otherwise all cyclic sizes and (3) are at most \(\max(h_0-1,n-2)\). By (2) every line then has at least \(h_0\) outside nonkernel terms: use \(2h_0\le pn\) and \(pn+p-2-(n-2)=(p-1)n+p\ge h_0\). These inequalities hold for \(p=3\) directly (\(h_0=8\)); for \(p\ge5\) use \(h_0<2p^2\) and \(n\ge p^2\). Hence the global budget applies.

With \(e_i=e(P_i)\), if no cyclic line has \(a_i\ge2e_i+2\) and \(a_i+e_i+1>T\), classify each cyclic line as bad (\(a_i\le2e_i+1\)) or small (\(a_i\le T-1\)). If all lines are cyclic, or the special line is bad too, then no bad lines would give total at most \((p+1)(T-1)<pn+p-2\); with \(k\ge1\) bad lines the total is at most
\[
 2E+k+(p+1-k)(T-1)\le2E+1+p(T-1)<pn+p-2,
\]
because \(2E+3-2p=2p^2-8p+7<2T\). If the special line is not bad, its inverse lemma gives \(a_*\le n-2\). With no bad cyclic lines the total is at most \(n-2+p(T-1)<pn+p-2\) by \(2T>n\); with at least one it is at most \(n+2E-p+(p-1)T<pn+p-2\) by \(3T-n>2p^2-6p\ge2E-2p+2\) for \(p\ge3\). These all contradict (2). Thus a suitable cyclic inverse interval for \(P_i\) has length \(m_0>T\) and full-order step. Adjoin \(Z\) term by term: by the global excess bound each growth is at most \(E+1<m_0\), so translated intervals intersect and their union stays an interval, not the full cyclic group by aperiodicity. This proves (4).

Write \(b=N'-|P_0Z|\); then
\[
 m=pn+2p-3-b+e,\qquad b\ge2p-2+e.
\tag{5}
\]
Partition each other line arbitrarily into \(p\)-term blocks and fewer than \(p\) residual occurrences. If the total residual has fewer than \(p-1\) terms, return any block to it (one exists by (5)). Let \(q\) be the remaining block count and \(R\) the resulting residual of length \(r\); then \(b=pq+r,\ p-1\le r\le p(p-1)\). Each block gives a pair of different subset sums with the same \(V\)-projection, i.e. a translated \(\{0,k_j\}\subset K\); write \(C=\sum_j\{0,k_j\}\) for the unshifted sum.

The period exclusion in Section 4 of the full proof remains valid. Stabilizers of order at least \(p+2\) fill \(H_0\) with the long interval. For the only extra period \(J\) of order \(p\) in \(K\), choose block differences surviving modulo \(J\) whenever possible, with good-block count \(q_g\). Bad-block terms lie in \(G[p^2]\) (a bad block has only \(p\) sums modulo \(J\); putting each term last forces its order modulo \(J\) to divide \(p\)). For \(n>p^2\) with \(p\mid n\), regularity gives \(q_b\le p^2-1\) and \(n\ge p(p+2)\), so
\[
 m+p q_g=pn+2p-3+e-r-pq_b\ge pn-p^3-p^2+4p-3\ge n .
\]
For \(n=p^2\), \(G[p^2]=H_*\); hence \(p q_b\le a_*\le h_0-1\) by (3), and \(m+pq_g\ge p^3-3p^2+8p-7\ge p^2=n\), also for \(p=3\). Since the starts of \(C/J\) have gaps divisible by \(p\) and \(|C/J|\ge q_g+1\), the maximum gap in the order-\(n\) quotient is at most \(m\); fullness there lifts to fullness of \(A+C\) before quotienting. Thus no nonzero stabilizer is possible.

As \(C\) is aperiodic, its size \(v\ge q+1\). Its cyclic starting-point gaps are multiples of \(p\), so any complement interval of \(A+C\) has length at most
\[
 d=pn-m-pq=r-2p+3-e .
\tag{6}
\]
Two gaps exceeding \(m\) would give \(pn\ge2(m+1)+p(v-2)\ge2m+2+p(q-1)\). Compare with \(pn=m+pq+r-2p+3-e\), yielding \(m\le r-p+1-e\le p(p-2)+1<T\), contradiction. Therefore a missing target forces its nonempty transverse fiber of \(\Sigma_0(R)\) into one cyclic interval of \(D\) points with
\[
 r\ge2p-2,\quad
 1\le D\le r-2p+3-e,\quad
 D-1\le(p-1)(p-2)<n.
\tag{7}
\]
This concludes the structural reduction. It holds for every initial block partition, every choice of returned block, and the prescribed good-block pair choices.

## 3. New equality-case width theorem

Let \(R\) be an aperiodic-subsequence-sumset sequence in \(C_{pn}\oplus C_p\), all transverse coordinates nonzero. Suppose \(r\ge2p-2\), \(D-1<n\), and some transverse fiber of \(\Sigma_0(R)\) fits in a \(D\)-point cyclic interval with
\[
 D\le r-2p+3.
\]
Then **all terms of \(R\) lie in one antipodal class**.

Proof. As in the full analytic width lemma, every set of \(p-1\) final-reserve terms covers all transverse residues, so each fiber of any disjoint prefix embeds by translation into the given interval.

If \(r=2p-2\), \(D\le1\). For any initial \(p-1\) terms, using the complement as final reserve, every fiber is a singleton. Its subset sumset therefore has exactly \(p\) points, excess zero. Any two different antipodal classes in the initial reserve would form a pair of excess one, contradicting superadditivity. Every pair of occurrences of \(R\) can be included in an initial \(p-1\) terms (as \(p\ge3\)), proving the claim in this case.

Let \(r\ge2p-1\), \(t=r-2p+2\). If at least \(p\) terms of order \(p\) occur, the sumset of \(p\) such terms lies in \(G[p]\) and has at least \(p+1\) points. Some transverse fiber then has two distinct points separated horizontally by a nonzero order-\(p\) difference of circular size at least \(n>D-1\), impossible after embedding with a disjoint final reserve. Hence there are at most \(p-1\) terms of order \(p\).

Partition into initial and final reserves of \(p-1\) terms each, containing all order-\(p\) terms between the two reserves, and \(t\) intervening terms of order greater than \(p\). The choice of such reserves is arbitrary. Let \(S_0\) be the sum of the \(p\) spans of fibers after the initial reserve. Each intervening term increases the span potential by at least \(p\), by the endpoint-growth proof in Section 6, equation (12), of the full analytic manuscript (all prefix fibers fit translated \(D\)-point intervals and \(D-1<n<pn/2\)). Thus the potential after intervening terms is at least \(S_0+pt\) but at most \(p(D-1)\le pt\). Consequently \(S_0=0\) for every such reserve choice, so each initial reserve is an antipodal class by the same excess-zero argument.

If any order-\(p\) terms occur, choose one of them and one long-order term in the initial reserve, filling it to \(p-1\) terms and using the final reserve for all remaining order-\(p\) terms (there are at most \(p-2\) left). This is possible since \(r\ge2p-1\). The two different orders cannot belong to one antipodal class, contradiction. Thus all terms are long-order. Every choice of initial \(p-1\) occurrences now extends to such reserves, so every pair belongs to one antipodal class. This proves the claim. \(\square\)

## 4. Equality forces exactly two antipodal classes

Apply the full width lemma of the preceding manuscript to (7) if \(r\ge2p-1\): if \(e\ge1\), then \(D\le r-2p+2\), impossible. For \(r=2p-2\), (7) directly gives \(1\le D\le1-e\), so \(e=0\). Therefore always
\[
 e(P_0Z)=0.
\]
Every pair of heterogeneous antipodal classes would have excess one, so all terms of \(P_0Z\) lie in the same class \(\{g,-g\}\). The generator is nonkernel; hence \(z=0\).

Equation (7) and the equality-case width theorem show that \(R\) is also one antipodal class. If the initial block partition had residual length at least \(p-1\), no block was returned and every outside direction would have at most \(p-1\) residual terms. This contradicts \(|R|\ge2p-2>p-1\) concentrated in one direction. Therefore a block was returned, and the original residual length \(r_0\) satisfies \(r_0<p-1\), while \(r=r_0+p\ge2p-2\). Necessarily \(r_0=p-2,\ r=2p-2\).

Fix the initial block partition. Any one of its blocks can be returned. For each such choice, the resulting residual is one antipodal class containing the same \(p-2>0\) fixed original residual terms. Therefore every block, as well as those residual terms, lies in the same class \(\{h,-h\}\). All outside terms thus form a single antipodal class, in a different projective direction from \(g\).

Changing signs only translates \(\Sigma_0(S)\), preserves regularity, and preserves nonbasis status since the Davenport bound ensures \(0\in\Sigma(S)\) before and after the changes. Thus we may write
\[
 S=g^a h^b,\quad a+b=pn+2p-4,\quad
 b=pq+p-2,\quad a=p(n-q)+p-2
\tag{8}
\]
for \(1\le q\le n-1\). The generator \(g\) has order \(pn\), and \(h\notin H_0=\langle g\rangle\); since the two generate \(G\), regularity for this two-class sequence is exactly \(a\le pn-1,\ b\le\operatorname{ord}(h)-1\). The selected long interval has length \(a+1>T>2p-1\), so \(q\ne n-1\).

## 5. Classify the two-class sequences exactly

Use the cyclic-horizontal coordinates with \(g=(1,0)\), \(h=(x,c)\), \(c\ne0\). The order of \(h\) is \(p\,\operatorname{ord}_{C_n}(x)\), because its transverse component is nonzero and \(ph=pxg\). Regularity and \(b=pq+p-2\) give \(\operatorname{ord}_{C_n}(x)\ge q+1\). Thus the first \(q+1\) multiples of \(ph\) in \(K\) are distinct.

The transverse residue indexed by \(0\le j\le p-1\) can only use numbers of h-terms of the form \(j+p i\), with \(0\le i\le q\) when \(j\le p-2\), and \(0\le i\le q-1\) when \(j=p-1\). Up to translation the fiber is the union of \(m=a+1=pn-pq+p-1\) consecutive g-multiples starting at the corresponding multiples of \(ph\). For \(j\le p-2\) there are \(q+1\) starts, all gaps multiples of \(p\), so the maximum gap is at most \(pn-pq<m\); those fibers are full. For \(j=p-1\) the \(q\) starts have maximum gap at most \(pn-p(q-1)=m+1\). A missing point occurs precisely when equality holds, and then there is exactly one missing point in that fiber.

If \(q=1\), the one start has gap \(pn=m+1\), and (8) gives type I with the stated order condition. If \(2\le q\le n-2\), equality forces the other \(q-1\) gaps to be exactly \(p\). In the \(C_n\) coordinates of \(K\) this says
\[
 \{0,x,2x,\ldots,(q-1)x\}
\]
is an interval of \(q\) consecutive residues. Since the first \(q+1\) multiples are distinct, this interval meets its translate by \(x\) in exactly \(q-1\) points. For a cyclic interval \(I\) of length \(q\) with \(2\le q\le n-2\), the loss under a shift \(d\) represented in \([0,n-1]\) is
\[
 |I\setminus(I+d)|=\min(d,n-d,q,n-q)
\]
(as follows by intersecting the two possible nonwrapped pieces). A loss of one therefore forces \(d=1\) or \(n-1\). Hence \(x=\pm1\bmod n\), equivalently \(ph=\pm pg\), giving type II.

Conversely, type I is regular and misses one point by the single-start calculation. For type II, \(ph=\pm pg\) makes the short fiber's \(q_2\) starts consecutive in \(K\); all other gaps equal \(p\) and its maximum gap is \(m+1\). All other transverse fibers are full, including when \(q_2=n-1\); the same gap calculation applies since \(q_2+1\le n\). Thus the sumset misses exactly one point. Both class multiplicities are at most \(pn-1\) and the independent projections make the two classes generate \(G\), so regularity holds. Sign changes merely translate the missing point, and the nonempty sumset coincides with the empty-allowed one. This completes the inverse classification.

## 6. Scope and review

The new equality theorem and arbitrary returned-block argument strengthen the threshold result to the complete structure at length one less. Unlike the earlier p=5 and p=7 finite certificates, this proof uses no enumeration. Its supporting general-prime endpoint-growth scalar identity and divisibility argument are strictly Lean checked in [LargePrimeBoundary82.lean](../sims/LargePrimeBoundary82.lean), blob 6b4208ca816fb083e35e96297ebf75d959d9b9e5. The group theory and inverse classification are not fully formalized. Review the modified one-term structural arithmetic, the equality case for arbitrary reserve choices, and the two-class converse. Prior inverse literature includes *An inverse theorem for additive bases* (2015) and *A note on additive bases of abelian groups of rank 2* (2024); some p-group inverse instances may be previously known. A full priority comparison is still required. This is supplementary research within the same Olson dossier, not an additional original-problem count.
