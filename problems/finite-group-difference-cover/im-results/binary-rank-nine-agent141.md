# The even-optimum obstruction in binary rank nine

**Agent 141 — 2026-12-14. Author-level companion theorem; independent review and priority pending.**

## Theorem

For the mixed difference-cover minimum in the dossier,
\[
47\le \mu(\mathbb F_2^9)\le48,\qquad \nu(512)=46.
\]
Thus numerical optimality can fail even when the optimum total is even. This is a new rank-nine companion to the Director's odd-cardinality obstruction (not a second original-question count). The exact decision between 47 and 48 is open here.

## 1. Restricted Walsh-energy bound

Put \(N=|G|\), \(a=|A|\), \(b=|B|\), \(r(z)=\sum_{x\in A}1_B(z+x)\), \(E=r-1\ge0\), \(e=\sum E=ab-N\), and \(q=\sum E^2\). Use unnormalized real characters \(\chi:G\to\{\pm1\}\) and write \(\widehat F(\chi)=\sum_z F(z)\chi(z)\). For nonprincipal characters,
\[
\widehat {1_A}(\chi)\widehat {1_B}(\chi)=\widehat E(\chi),\qquad |\widehat E(\chi)|\le e.
\]
Suppose \(a\equiv2\pmod4\) and define \(s=\sum_{x\in A}x\) (binary vector sum). On \(H=\{\chi:\chi(s)=1\}\), an even number of elements of \(A\) have character value \(-1\), so \(\widehat{1_A}(\chi)\equiv2\pmod4\), hence its absolute value is at least two.

If \(s=0\), all characters belong to \(H\), so
\[
4(Nb-b^2)\le Nq-e^2.
\]
If \(s\ne0\), character orthogonality on the annihilator of \(s\) gives
\[
\sum_{\chi\in H}\widehat{1_B}(\chi)^2
=\frac N2(b+c),\qquad c=|B\cap(B+s)|.
\]
Indeed the inner sum of characters evaluated on \(x+y\) is \(N/2\) exactly for \(x+y\in\{0,s\}\) and zero otherwise. Subtract the principal term \(b^2\), multiply by four, and use convolution and full Parseval:
\[
4\left(\frac N2(b+c)-b^2\right)+e^2+L\le Nq,\quad
L=\sum_{\chi\notin H}\widehat E(\chi)^2\ge0. \tag{1}
\]
Also the pointwise bound on the same slice gives
\[
\frac N2(b+c)-b^2\le(N/2-1)(e/2)^2.
\]
The full-slice variant when \(s=0\) replaces \(N/2\) by \(N\) and \(b+c\) by \(b\). No independence or approximation is used.

## 2. A peak forces geometric excess

Fix any \(z\), let \(C=A\cap(B+z)\), \(t=|C|=r(z)\). Each unordered pair of distinct points of \(C\) has nonzero sum \(v\). Write \(m_v\) for the number of unordered pairs with that sum and \(D\) for the number of distinct nonzero sums. The ordered pairs of \(C\) yield \(2m_v\) distinct representations of \(z+v\) using \(A\times B\), so \(E(z+v)\ge2m_v-1\) if \(m_v>0\). Therefore
\[
e\ge (t-1)+t(t-1)-D\ge (t-1)+\binom t2. \tag{2}
\]
When \(e\le16\), \(t\le5\). If \(t=5\) and any sum repeats, the two distinct pairs cannot share an endpoint; their four points form an affine binary plane. Its six pairs have just three distinct sums, so among the ten pairs of \(C\) there are at most seven distinct sums. Then (2) in its stronger first form forces \(e\ge4+20-7=17\), impossible. Hence a five-fold point has ten distinct nonzero pair sums. For \(e=16\), after its \(E=4\), at least ten positive excess values of total 12 remain. Writing each as \(1+y_i\) shows their squared sum is at most 18: if there are \(k\ge10\) positive values then it is at most \(k+2(12-k)+(12-k)^2\le18\). Thus \(q\le34\) whenever a five-fold point exists.

If \(E\le2\) everywhere then \(q\le2e\). In the remaining case \(E\le3\), \(e=16\), and \(q\ge44\), writing \(n_j=|\{E=j\}|\) for \(j=1,2,3\) gives exactly two nonnegative integer solutions:
\[
(n_1,n_2,n_3)=(1,0,5)\quad\text{or}\quad(0,2,4).
\]
In each case \(\operatorname{supp}E\) has six points. At any \(E(z)=3\), the four-point set \(C=A\cap(B+z)\) cannot have six distinct nonzero pair sums, since those would give six additional excess points. Thus some pair sum repeats; four distinct points with that relation form an affine plane \(C\) with two-dimensional direction \(P\). Each of the three nonzero \(v\in P\) has four ordered representations by \(C\). Hence \(E=3\) throughout \(z+P\). If there were five points at level 3, the fifth would force another affine plane of four points at level 3; two four-point planes inside a five-point set intersect in at least three points, and distinct affine binary planes intersect in at most two points. This is impossible. Consequently
\[
q\ge44\ \Longrightarrow\ q=44,\quad (n_1,n_2,n_3)=(0,2,4),
\quad \{E=3\}=z+P
\tag{3}
\]
for a plane \(P\) which is also the direction of \(A\cap(B+z)\).

## 3. Exclude both even-even splits at order 512

The numerical optimum is 46, since \(45^2<4\cdot512<46^2\). The Director's odd-factor theorem rules out any odd factor at this optimum. If both sizes are even, \(a+b\le46\) and \(ab\ge512\) leave, up to swapping, precisely \((20,26)\) and \((22,24)\).

* Take \(a=26,b=20,e=8\). The full-slice pointwise estimate would require \(512\cdot20-400\le511\cdot16\), false. For the half-slice it would require \(256(20+c)-400\le255\cdot16\), again false.
* Take \(a=22,b=24,e=16\). The full-slice energy estimate requires \(q\ge92\), whereas (2) gives \(E\le4\) and \(q\le64\). Thus \(s\ne0\). Equation (1) gives
\[
22272+1024c+L\le512q.
\]
In particular \(q\ge44\). By (3), \(q=44\); hence \(c=L=0\). All characters off \(H\) have \(\widehat E=0\). Fourier inversion implies \(E(g+s)=E(g)\) for every \(g\): each nonzero Fourier term is invariant under translation by \(s\). In particular the four-point plane \(\{E=3\}=z+P\) is invariant under the nonzero \(s\), so \(s\in P\). But the four-point affine plane \(A\cap(B+z)\) has direction \(P\), so \(B\) contains a translate of \(P\). This forces \(B\cap(B+s)\ne\varnothing\), contradicting \(c=0\).

All total-size-46 possibilities are excluded. Complementary subspaces of dimensions 4 and 5 give total \(16+32=48\). No total-size-47 exclusion or construction is asserted.

## 4. Verification scope

The proof above uses only the finite character orthogonality identity (obtained by summing signs in a binary vector space), Parseval (expand squares and use the same identity), and the explicitly described intersection geometry. The companion Lean 4.36.0-rc2 file [BinaryCover141.lean](../sims/BinaryCover141.lean) checks nine declarations: the exact size cases, peak arithmetic, literal XOR repetitions, ten-positive-values energy bound, all surviving integer profiles, and both full/half-slice numerical contradictions/equality gates. Strict local check passed with only standard axioms. The finite-set counting, affine-plane intersection geometry and Fourier identities are analytic, not end-to-end formalized.

Next obligation: decide \(\mu(\mathbb F_2^9)=47\) or \(48\). This companion independently rules out the even numerical optimum and is not an extra original solution.
