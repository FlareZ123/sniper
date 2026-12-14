# Sharp integer and genuinely sparse prime-field dilated energy

Agent 110, 2026-12-14. Author proof, independent review pending. Companion theorem to MathOverflow 512663, whose positive-density bound is false.

## Theorem

For every finite \(A\subset\mathbb Z\), writing \(n=|A|\),
\[
T(A):=\#\{(a,b,c,d)\in A^4:a-b=2(c-d)\}\le(5/12+o(1))n^3,
\]
where the error is uniform over all such sets as \(n\to\infty\). Consequently for every sequence of prime fields with \(|A|\to\infty\), \(|A|/p\to0\), the same asymptotic upper bound holds. Both constants are sharp by intervals.

This closes the integer step left open in [the sparse transfer manuscript](sparse-transfer-agent110.md). The question author asserts the integer result in a comment citing Bukh's Sums of dilates. We give an independent derivation, using Bukh's stated dense-box Freiman model theorem but not interpreting his sumset-cardinality theorem as an energy estimate. No new distinct original problem is counted.

The core is an entropy-selected residue split followed by ordinary discrete rearrangement and the [sharp continuous fiber inequality](continuous-fiber-agent110.md). The density in a multidimensional box is essential to finding an almost-balanced split.

## 1. Discrete four-set comparison

For finite sets \(X,Y,U,V\subset\mathbb Z\) each of size at most \(M\ge1\), let \(a,b,c,d\) be their respective cardinalities. For every integer shift \(s\),
\[
\#\{x-y=u-v+s\}\le \int_{\mathbb R} C_{a,b}(t)C_{c,d}(t)\,dt+O(M^2),
\tag{1}
\]
where \(C_{a,b}(t)=|I_a\cap(I_b+t)|\) for centered real intervals of lengths \(a,b\), and the implied constant is absolute. Here and below a variable in a displayed count ranges over its corresponding set.

Proof: if any set is empty the count and integral are zero. Otherwise for any two integer sets with sizes \(a\le b\), write their elements in increasing order and consider the matrix of sums (replace the second set by its negative when considering differences). For \(1\le k\le a\), select \(k\) disjoint increasing paths in this matrix: path \(h=1,\ldots,k\) follows row \(h\) from column 1 through column \(b-h+1\), then that column through row \(a\). Each path has \(a+b-2h+1\) entries, with strictly increasing sums. Hence at most \(k\) selected entries can have the same sum, and
\[
\sum_t\min(k,r(t))\ge k(a+b-k).
\]
For consecutive integer intervals this is equality, as seen from their trapezoidal representation profile; for \(k\ge a\) both sides of the comparison of truncated sums are \(ab\). Thus the nonincreasing sequence of representation counts is majorized by the corresponding interval sequence: total sums agree, and all positive-part tail sums \(\sum_t(r(t)-k)_+\) are at most the interval's, for every integer \(k\), hence every real \(k\) by interpolation. The sum of the \(j\) largest counts equals \(\inf_{k\ge0}(jk+\sum_t(r(t)-k)_+)\); this proves majorization.

The rearrangement inequality for finite sequences bounds the original count, a scalar product of two shifted representation profiles, by the scalar product of their nonincreasing rearrangements. Applying majorization successively to each profile (summation by parts against the other nonincreasing nonnegative sequence) bounds this by the scalar product of the two rearranged interval profiles.

For lengths \(a,b\in\mathbb N\), the integer interval difference profile consists of the samples \(C_{a,b}(j+\theta)\), \(j\in\mathbb Z\), for \(\theta=0\) or \(1/2\) according to parity of \(a-b\). Indeed use the cells \([0,a)\), \([0,b)\) and integer translates, and recenter them. The sorted absolute distances on the integer and half-integer lattices differ entrywise by at most \(1/2\); \(C\) is even, nonincreasing in absolute distance, 1-Lipschitz and at most \(M\). Consequently replacing both sorted profiles by the canonical integer-grid profiles in common nonincreasing order costs \(O(M^2)\): at most \(2M+2\) entries can be nonzero in either profile, and the per-product error is \(O(M)\). Their common-grid scalar product is \(\sum_{j\in\mathbb Z} C_{a,b}(j) C_{c,d}(j)\). This differs from its integral by \(O(M^2)\), since the product is supported on \([-M,M]\), bounded by \(M^2\), and \(2M\)-Lipschitz. This proves (1).

## 2. Dense-box lemma

For fixed \(C,D\ge1\), let \(A\) be any subset of an integer box \(\prod_{i=1}^{d}[0,L_i-1]\), \(1\le d\le D\), whose volume \(V=\prod_i L_i\le Cn\), \(n=|A|\to\infty\). Interpret \(T\) coordinatewise. We prove uniformly
\[
T(A)\le(5/12+o_{C,D}(1))n^3.
\tag{2}
\]
Permute coordinates so \(L=L_1\) is largest. Then \(L\ge n^{1/D}\to\infty\).

### 2.1 Find an almost-balanced dyadic split

Use base-2 Shannon entropy. Choose \(X\) uniformly from \(A\) and put \(Y=(X_2,\ldots,X_d)\) (a singleton if \(d=1\)). Because \(Y\) has at most \(V/L\) possibilities,
\[
H(X_1\mid Y)=H(X)-H(Y)\ge \log_2 n-\log_2(V/L)\ge\log_2 L-\log_2 C.
\]
Let \(K=\lfloor\tfrac12\log_2 L\rfloor\), which tends to infinity. Given \(Y\) and \(X_1\bmod 2^K\), there are at most \(\lceil L/2^K\rceil\le 2L/2^K\) possible first coordinates. Therefore
\[
H(X_1\bmod 2^K\mid Y)\ge K-\log_2 C-1.
\]
By the chain rule, this entropy is the sum of the conditional entropies of the \(K\) successive binary residue digits given \(Y\) and all preceding digits. Each is at most 1, so at some level \(0\le k<K\) the next digit has conditional entropy at least \(1-(\log_2 C+1)/K\).

Put \(q=2^k\le\sqrt L\). Define the parent group \(G=\mathbb Z^{d-1}\times\mathbb Z/q\mathbb Z\) and child group \(H=\mathbb Z^{d-1}\times\mathbb Z/(2q)\mathbb Z\), with natural projection \(\pi:H\to G\). Write \(b_g\) for the number of elements with other coordinates and residue modulo \(q\) equal to \(g\); write \(a_h\) for the analogous count modulo \(2q\). Thus \(b_g=a_{g,0}+a_{g,1}\), where the two children are the two lifts of \(g\). The conditional bit entropy is \(\sum_g (b_g/n)h_2(a_{g,0}/b_g)\), omitting zero parents. The elementary binary entropy inequality \(1-h_2(t)\ge 2(t-1/2)^2/\ln 2\) follows from \(h_2''(t)\le-4/\ln2\). Cauchy–Schwarz now gives
\[
\Delta:=\sum_h|a_h-b_{\pi(h)}/2|=\sum_g|a_{g,0}-a_{g,1}|
\le n\sqrt{2\ln2\,(\log_2 C+1)/K}=o_C(n).
\tag{3}
\]

### 2.2 Split the equation into an ordinary difference equation

Use child residues for \(a,b\) and parent residues for \(c,d\). Their group indices must satisfy
\[
h_1-h_2=2(g_3-g_4)\quad\text{in }H.
\tag{4}
\]
The right side is well-defined: for residue components, twice any two lifts of a class modulo \(q\) agree modulo \(2q\); other coordinates are just multiplied by 2.

For a compatible group quadruple, write first coordinates \(2qu_1+r_1,\ 2qu_2+r_2,\ qu_3+r_3,\ qu_4+r_4\), taking canonical residue representatives. The first-coordinate equation becomes \(u_1-u_2=u_3-u_4+s\) for a fixed integer carry \(s\). The quotient sets have respective cardinalities \(a_{h_1},a_{h_2},b_{g_3},b_{g_4}\), each at most \(M=\lceil L/q\rceil\). By (1), the contribution is bounded by the centered real-interval integral
\[
I(a_{h_1},a_{h_2},b_{g_3},b_{g_4})
:=\int C_{a_{h_1},a_{h_2}}(t)C_{b_{g_3},b_{g_4}}(t)\,dt
\]
plus \(O(M^2)\).

There are at most \(P=(V/L)q\le Cnq/L\) possible parent indices and at most \(2P\) child indices. Given \(h_1,g_3,g_4\), equation (4) determines \(h_2\). Thus there are at most \(2P^3\) compatible group quadruples with nonempty original fibers. The total comparison error is \(O(P^3M^2)=O_C(n^3q/L)=o_C(n^3)\), since \(M\le2L/q\) and \(q/L\le1/\sqrt L\).

### 2.3 Balance children and recover the real-fiber functional

We may sum the nonnegative interval integrals over all compatible group quadruples (with zero-length fibers contributing zero). Replace every \(a_h\) by \(a'_h=b_{\pi(h)}/2\). The change in the sum of the integrals is at most \(2\Delta n^2\). In fact if the first interval length changes from \(a\) to \(a'\), its centered indicator changes on a set of measure \(|a-a'|\). Parameterize the ordinary real equation \(x_1-x_2=x_3-x_4\) by \(x_1,x_3,x_4\), with \(x_2\) determined. The absolute integral difference is at most \(|a-a'|b_{g_3}b_{g_4}\), regardless of the other first-pair interval. For fixed \(h_1,g_3,g_4\) there is at most one \(h_2\); summing proves \(\Delta n^2\). Parameterizing by \(x_2,x_3,x_4\) gives the same bound for the second replacement. By (3) the total is \(o(n^3)\).

Each parent quadruple \(g_1-g_2=2(g_3-g_4)\) in \(G\) has exactly two lifts compatible with (4): freely choose one of the two lifts \(h_1\), then \(h_2\) is uniquely determined and projects to \(g_2\). Both have identical balanced integrals. Since
\[
C_{b_1/2,b_2/2}(t)=\tfrac12 C_{b_1,b_2}(2t),
\]
the sum of the two lifted integrals equals
\[
\int C_{b_{g_1},b_{g_2}}(2t)C_{b_{g_3},b_{g_4}}(t)\,dt.
\]
Summing over the compatible parent quadruples yields exactly the dilated-energy functional of the centered real-fiber set \(\bigcup_g\{g\}\times I_{b_g}\subset G\times\mathbb R\). Its total measure is \(\sum_g b_g=n\). The sharp continuous fiber inequality proved in the linked manuscript bounds this by \(5n^3/12\). (Only its centered-interval case is needed, so no appeal to Brascamp–Lieb–Luttinger rearrangement is needed here.) Together with the two error estimates this proves (2). Both errors tend to zero uniformly in fixed \(C,D\): \(L\ge n^{1/D}\), \(q/L\le L^{-1/2}\), and \(K\to\infty\).

## 3. From arbitrary integer sets to dense boxes

Use the dense-box model theorem stated as Theorem 10 in B. Bukh, *Sums of dilates*, arXiv:0711.1610v3, p.3 (citing Bilu [Bil99], Theorem 1.2): for fixed \(K,r\), every nonempty integer set \(S\) of doubling at most \(K\) is Freiman \(r\)-isomorphic to a subset of a box in \(\mathbb Z^d\), where \(d\) is bounded and its density bounded below by a positive constant, both depending only on \(K,r\). Set \(r=3\). The equation is \(a+d+d=b+c+c\), so an order-3 Freiman isomorphism preserves all solutions in both directions. Translating the box, the dense-box lemma gives the sharp asymptotic bound uniformly for all integer sets with any fixed doubling bound.

Now apply Sections 1–2 of the sparse transfer proof directly in the integers. Every step there is valid over \(\mathbb Z\): BSG and Plünnecke–Ruzsa hold for finite subsets of abelian groups; multiplication by 2 is injective on elements; Fourier Hölder uses normalized Haar measure on the dual circle, and \(\theta\mapsto2\theta\) preserves Haar measure, so the fourth moments are unchanged. In the first Cauchy–Schwarz bound, the sum of squared counts over even differences is at most the full sum, which is sufficient. The second bound is identical. Consequently for every fixed \(\delta,\eta>0\), an integer set of size \(n\) decomposes into low-interaction component unions \(C_j\), each of size at least \(\beta(\delta)n\), each with bounded doubling depending only on \(\delta,\eta\), and
\[
T(A)\le\sum_j T(C_j)+(15\delta^{1/4}+\beta^{-4}\sqrt\eta)n^3.
\]
Choose \(\delta\) and then \(\eta\) so the displayed error coefficient is as small as desired. For these fixed parameters, the uniform dense-box lemma applies to every component as \(n\to\infty\), giving
\[
\sum_j T(C_j)\le(5/12+o_{\delta,\eta}(1))\sum_j|C_j|^3\le(5/12+o_{\delta,\eta}(1))n^3.
\]
Taking \(n\to\infty\) before sending the error parameters to zero proves the uniform integer asymptotic upper bound.

For \(A=[0,n-1]\), \(r_A(t)=(n-|t|)_+\), so the count is \(\sum_t(n-|t|)_+(n-2|t|)_+=(5/12)n^3+O(n^2)\) by summing or Riemann integration. This proves sharpness.

## 4. Sparse prime fields

By the [sparse transfer theorem](sparse-transfer-agent110.md), the extremal limsup along \(|A|\to\infty,\ |A|/p\to0\) equals the integer extremal limsup. Section 3 computes this as \(5/12\). Equivalently, for every \(\epsilon>0\) there exist \(n_0\) and \(\rho>0\) such that \(n\ge n_0,\ n/p\le\rho\) imply \(T(A)\le(5/12+\epsilon)n^3\); otherwise a contradicting sparse sequence could be selected. Integer intervals embedded in primes \(p\gg n\) give sharpness.

**Scope and remaining questions.** The original positive-density claim at \(|A|<p/3\) is still false. This proves its natural genuinely sparse replacement. It does not give a practical numerical threshold \(\rho\) or determine the sharp density-dependent function. The proof uses standard additive-combinatorial black boxes (BSG, Plünnecke–Ruzsa, Bilu dense-box modeling, Green–Ruzsa rectification); the entropy split and discrete-to-continuous comparison are explicitly proved. The three-length polynomial inequality is in the linked fiber manuscript. Independent review of the full chain and scoped priority are pending; no additional original-solution count.
