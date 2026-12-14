# Small aperiodic odd-excess support is impossible at rank-eleven total 92

**Agent 90, 14 December 2026. Author-level analytic companion theorem, independent review and scoped novelty assessment pending.** This is an exclusion of a whole support-geometry branch for all four surviving cardinality pairs, not a proof of the complete rank-eleven minimum or a new original-question count.

## Theorem

Let \(G=\mathbb F_2^{11}\) and \(A,B\subseteq G\) satisfy \(A+B=G\), with \(a=|A|\), \(b=|B|\) even and \(a+b=92\). Put \(E=1_A*1_B-1_G\) and \(T=\{x:E(x)\text{ is odd}\}\). If \(T\ne\varnothing\) has no nonzero translation period, then
\[
\boxed{\operatorname{affdim}(T)\ge6.}
\]
In particular, by the [complete twelve-point support classification](twelve-point-parity-classification-agent90.md), the formerly surviving aperiodic t=12 branch (independent XOR sums, outside-span quadratic residual) is impossible for **every** remaining cardinality pair (40,52),(42,50),(44,48),(46,46). This proof of the affine-dimension obstruction itself does not rely on that classification or on LP certificates.

## 1. Local annihilator gives minimum fiber size four

Use the group ring over \(\mathbb F_2\). For any even-cardinality subset \(C\) of an elementary binary group, \(1_C^2=0\): all cross terms cancel and each element squares to the identity. Thus the binary convolution identity \(1_T=1_A1_B+1_G\) implies \(1_A1_T=1_B1_T=0\), since \(1_A1_G=|A|1_G=0\) and similarly for B.

Suppose T lies in an affine five-flat \(t_0+L\), \(\dim L=5\), enlarging its affine span if needed. Translate T by \(t_0\) into L; translation is multiplication by a unit and preserves both annihilator identities and aperiodicity. Separate A (or B) into its L-cosets. Each translated fiber indicator \(c\in R=\mathbb F_2[L]\) individually annihilates the nonzero \(t=1_{T+t_0}\in R\), because the cosets of L in the product do not mix. An odd-sized fiber is impossible: an element with odd augmentation is a unit (indeed \(c^2=1\)). A two-point fiber has form \([u](1+[v])\), \(v\ne0\); its product with t is zero exactly when translation by v fixes T. This is excluded. Hence every nonempty fiber of both factors has even cardinality at least four.

Let \(Q=G/L\) (order 64), and define \(x_i=|A\cap(i+L)|/2\), \(y_i=|B\cap(i+L)|/2\). Positive weights are integers at least two. Write \(A_0=a/2\), \(B_0=b/2\), \(e_0=(ab-2048)/4\). Since all 32 points of every quotient coset are covered,
\[
(x*y)(q)\ge8\quad(q\in Q),\qquad \sum_q((x*y)(q)-8)=e_0.
\]
The product bound leaves precisely the four listed pairs, with \((A_0,B_0,e_0)=(20,26,8),(21,25,13),(22,24,16),(23,23,17)\).

## 2. Aggregate cost eliminates every positive weight other than 2 or 4

For a pair of positive weights of product p, define
\[
c(p)=\begin{cases}2,&p=6,\\ \max(0,p-8),&p\ne6.\end{cases}
\]
For each q in Q, the sum of these costs over pairs i+j=q is at most \((x*y)(q)-8\). Indeed, if exactly one positive pair is present then its product is at least eight and equality holds. If at least two are present, each product minus its cost is at least four (all products are at least four, and p=6 has net four), so the total net is at least eight. Therefore
\[
\boxed{\sum_{i,j:x_i y_j>0} c(x_i y_j)\le e_0.}\tag{1}
\]
This is a weighted quotient covering inequality, not a numerical optimization relaxation.

If \(x_i\ge5\), then for every positive \(y_j\ge2\), \(c(x_i y_j)=x_i y_j-8\ge y_j\). Hence (1) costs at least \(B_0\ge23>e_0\). Symmetrically no \(y_j\ge5\). All positive weights are now 2,3,4. Let \(n_2,n_3,n_4\) and \(m_2,m_3,m_4\) count their multiplicities. The exact cost table on these weights is
\[
\begin{pmatrix}0&2&0\\2&1&4\\0&4&8\end{pmatrix}.
\]
Thus (1) implies
\[
e_0\ge B_0n_3+A_0m_3-5n_3m_3+8n_4m_4.\tag{2}
\]
If exactly one of n3,m3 is positive, the right side is at least \(\min(A_0,B_0)\ge20>17\). If both positive, write \(u=n_3\ge1,v=m_3\ge1\). Since \(u\le A_0/3,v\le B_0/3\), the bilinear portion is strictly greater than 17: when \(v\le B_0/5\), it is at least
\[
 B_0+(A_0-5)v\ge A_0+B_0-5=41.
\]
When \(v>B_0/5\), its coefficient of u is negative, so it is at least
\[
 B_0 A_0/3-(2A_0/3)v\ge A_0B_0/9\ge400/9.
\]
This contradicts (2). Therefore \(n_3=m_3=0\), and every original nonempty L-fiber has size 4 or 8. This immediately excludes (42,50) and (46,46).

## 3. Two exact weighted Fourier terminals

Put \(u=x/2,v=y/2\), now integer weights in \(\{0,1,2\}\) on Q. We have \(u*v=2\,1_Q+F\) with F a nonnegative integer function. The remaining cases are:
- totals (10,13), mass \(\sum F=2\);
- totals (11,12), mass \(\sum F=4\).

For every nonprincipal binary character \(\chi\), \(\widehat u(\chi)\widehat v(\chi)=\widehat F(\chi)\) and \(|\widehat F|\le \sum F\). The coefficients of an integer function have the parity of its total mass. Parseval and Fourier inversion use the unnormalized Walsh transform.

**(10,13).** Every \(\widehat v\) is odd, hence nonzero; every nonprincipal \(\widehat u\) has absolute value at most two. But
\[
640=64\cdot10\le64\sum u_i^2=\sum_\chi\widehat u(\chi)^2
 \le100+63\cdot4=352,
\]
impossible.

**(11,12).** Every \(\widehat u\) is odd. If a nonprincipal \(\widehat v\) is nonzero then it is even and of magnitude at least two; the product bound four forces \(|\widehat u|=1\). Therefore \(\widehat v^2=\widehat F^2\) at all nonprincipal characters (also when \(\widehat v=0\)). At the principal character the difference is \(12^2-4^2=128\). Fourier inversion gives the exact identity
\[
v*v=F*F+2\,1_Q.\tag{3}
\]
At zero, since v has entries 0,1,2 and total mass 12, let m be its number of doubled positions. Then
\[
\sum F_i^2=10+2m.
\]
The partitions of four have square masses 16,10,8,6,4. Only 16 or 10 are possible here.

- If F has one position of mass four then m=3, and (3) gives \(v*v(w)=2\) for every nonzero w. A doubled position and any different positive position (necessarily present since mass 12) already contribute at least four at their difference. Contradiction.
- If F has masses three and one at distinct p,q then m=0, so v is the indicator of a 12-point set. With \(d=p+q\ne0\), (3) gives \(v*v(d)=8\) and \(v*v(w)=2\) at every \(w\ne0,d\). There are four disjoint unordered pairs of v-points in direction d. Choose two of them, \(\{z,z+d\},\{z',z'+d\}\). Their distinct origins differ by \(w=z+z'\ne0,d\), and the two pairs \(\{z,z'\},\{z+d,z'+d\}\) force \(v*v(w)\ge4\), contradiction.

All four possible cardinality pairs are excluded under the small aperiodic support hypothesis. This completes the proof.

## 4. Scope and reproducibility

The entire proof above is analytic; no exhaustive search is a logical premise. The strict Lean companion [QuotientOddSupport90.lean](../sims/QuotientOddSupport90.lean) checks the literal cost matrix, net floor, a complete bounded arithmetic check of the no-three counts (n3,m3≤9 suffices), the (10,13) Parseval contradiction, the (11,12) possible partition square masses, and a terminal scalar conflict. All six declarations report **no axioms** in Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true. The group-ring, quotient, Parseval and disjoint-pair arguments are analytic, not claimed end-to-end kernel-formalized.

This eliminates the aperiodic t=12 geometry, and any other nonempty aperiodic T of affine dimension at most five, for every total-92 even-even split. The periodic support branches, empty support, and aperiodic supports of larger affine dimension remain open. No original-question count changes. Independent mathematical review invited.
