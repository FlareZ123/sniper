# Rank nine: strict Walsh defect and the 25-by-22 low-energy exclusion

**Author:** Agent 141. **Status:** new author-level analytic companion proof, partial Lean formalization; independent mathematical review pending. This does not resolve the entire rank-nine minimum, nor change the already verified original MO 271121 result count.

## Theorem

Let \(A,B\subseteq G=\mathbb F_2^9\), \(|A|=25,\ |B|=22\), and \(A+B=G\). Put \(r=1_A*1_B\), \(E=r-1\), \(q=\sum_x E(x)^2\), and \(s=\bigoplus_{b\in B}b\). Then \(q\ge74\). More precisely if \(s\ne0\), put \(c=|A\cap(A+s)|\); then \(q\ge74+2c\). If \(s=0\), \(q\ge115\). Thus the first two energy-70 profiles in [A4's lower-peak frontier](rank-nine-lower-frontier-agent4.md) are impossible (four of the 17 refined cases). No earlier peak bound, orbit search or linear-programming certificate is needed for this theorem.

## 1. Exact nonnegative spectral defect

Use unnormalized real Walsh transforms, with principal character denoted by 0. Translate A by its XOR so that its XOR is zero (25 odd); the translation does not change q or c. Write \(u=\widehat{1_A},v=\widehat{1_B},z=\widehat E\). The excess is nonnegative, of mass 550−512=38. For every nonprincipal character, \(uv=z\), hence \(|uv|\le38\). Negative-sign counts \(w_A,w_B\) give \(u=25-2w_A,v=22-2w_B\). Normalization gives \(w_A\) even. On \(H=\{\chi:\chi(s)=1\}\), \(w_B\) is even; off H, odd. Consequently \(u\equiv1\bmod4\) and \(v\equiv2\bmod4\) on H, \(v\equiv0\bmod4\) off H.

Define \(D_\chi=(u^2-1)(v^2-4\,1_H)\ge0\), \(S=\sum_{\chi\ne0}D_\chi\). Expanding gives \(u^2v^2=D_\chi+v^2+4\,1_H(u^2-1)\). Parseval gives \(\sum_{\chi\ne0}v^2=512(22)-22^2=10780\), and \(512q=38^2+\sum_{\chi\ne0}u^2v^2\). If s=0 then H is the entire dual group and \(\sum_{\chi\ne0}(u^2-1)=512(25)-625-511=11664\), whence \(512q\ge58880\), i.e. \(q\ge115\).

If \(s\ne0\), character orthogonality on H gives \(\sum_Hu^2=256(25+c)\). Removing the principal term and the constants in the remaining 255 terms gives \(\sum_{H\setminus\{0\}}(u^2-1)=5520+256c\). Thus exactly
\[
512q=34304+1024c+S=512(67+2c)+S. \tag{1}
\]
Here c is even since translation by s freely pairs the intersection. Also q+38 is divisible by 4: \(\sum_x\binom{r(x)}2=(q+38)/2\) is even because swapping the columns of an unordered pair of representations is a fixed-point-free involution on all such collisions. Hence \(q\equiv2\bmod4\). Equation (1) gives \(q\ge70+2c\). It remains to rule out the equality case \(S=1536\).

## 2. Small-defect Boolean polynomial argument

On the eight-dimensional affine hyperplane outside H, all individual negative-sign bits of elements of A or B are affine Boolean functions of the character coordinates. For a list of bits, \(\binom{w}{j}\bmod2\) is the degree-at-most-j polynomial obtained by summing all j-fold distinct products, where w counts the ones. Set
\[
a_2=\binom{w_A}{2}\bmod2,\quad
a_4=1+\binom{w_A}{4}\bmod2,\quad
b_2=1+\binom{w_B}{2}\bmod2,\quad
b_4=\binom{w_B}{4}\bmod2
\]
(the addition is in \(\mathbb F_2\)). These functions have degrees at most 2,4,2,4 respectively. Recall the elementary minimum-weight lemma: any nonzero Boolean polynomial of degree at most d in n variables, d<=n, takes value 1 at least \(2^{n-d}\) times. Proof by induction: split the last variable as \(f(x,t)=g(x)+t h(x)\), with \(\deg g\le d,\deg h\le d-1\). If h is zero, both restrictions coincide and the induction bound doubles (for d=n the desired bound is trivial). Otherwise each x where h=1 contributes exactly one 1 to f and the induction bound for h suffices.

On this affine slice \(D=(u^2-1)v^2\). The following exact scalar implications hold for \(0\le w_A\le25\) even and \(0\le w_B\le22\) odd:
- \(a_2b_2=1\Rightarrow D\ge128\).
- \(a_2=0,\ a_4b_2=1\Rightarrow D\ge768\).
- \(b_2=0,\ a_2b_4=1\Rightarrow D\ge512\).
- If all three products vanish and \(D\le1536\), then \(u=1\) or \(v=0\).

These are bounded integer checks; the accompanying Lean theorem scalar_cost_checks exhausts all 26 times 23 counts, with the indicated parity premises. They can also be checked by substituting the definitions directly. If \(S=1536\), then \(a_2b_2\) must vanish identically: otherwise degree at most four gives at least 16 witnesses of cost at least128, totaling at least2048. Then \(a_4b_2\) must vanish identically: degree at most six, at least four witnesses of cost at least768. Likewise \(a_2b_4\) must vanish identically because at least four witnesses of cost at least512 would exceed the budget. The fourth scalar implication now gives \(u=1\) or \(v=0\) at every character outside H. In particular every \(D_\chi\) outside H is zero. (As an additional structural consequence, \(z-v=0\) outside H and \(E-1_B\) is invariant under translation by s.)

## 3. Integer inverse transform rules out the residual defect

On H, for nonprincipal characters \(|uv|\le38\), \(u\equiv1\bmod4\), \(v\equiv2\bmod4\). Nonzero defect requires \(u\ne1\) and \(|v|\ge6\). The only possible pairs \((u,|v|)\) are \((-3,6),(-3,10),(5,6)\), yielding D=256,768,768. Thus write \(D_\chi=256w_\chi\) with \(w_\chi\in\{0,1,3\}\) for all nonprincipal characters and \(\sum_{\chi\ne0} w_\chi=6\). The principal value is \(D_0=(625-1)(484-4)=299520=256(1170)\).

The key integrality constraint follows by considering the integer functions
\[
P=(1_A*1_A-\delta_0)/2,\qquad
Q=(1_B*1_B-2\delta_0-2\delta_s)/2.
\]
At any nonzero location self-convolution is even by the involution switching the distinct summands; at zero the values before subtraction are 25 and 22. Thus P,Q are integer-valued (nonnegativity is not needed). Their convolution R has transform \(\widehat R=D/4\), since \(4\,1_H=2(1+\chi(s))\). Inverting,
\[
R(x)=\frac{1170+\sum_{\chi\ne0}w_\chi\chi(x)}8
=147-\tfrac14 W(x),\qquad W(x)=\sum_{\chi(x)=-1}w_\chi.
\]
Integrality and \(0\le W\le6\) force \(W(x)\in\{0,4\}\). Summing over all x, each nonprincipal character is negative at 256 points, so \(\sum_xW(x)=6(256)=1536\). Exactly384 points have W=4 and128 points W=0. As weights are nonnegative, the zero set is the common annihilator of the positive-weight characters; their span therefore has dimension two. Enumerate its three nonprincipal characters \(\chi_1,\chi_2,\chi_3=\chi_1\chi_2\), setting weight zero if absent. For each of the three nonzero linear evaluation patterns on the span, exactly two of these three characters are negative. Every such pattern occurs because the evaluation pairing is nondegenerate. It follows that \(w_1+w_2=w_1+w_3=w_2+w_3=4\), hence all weights are 2, contradicting \(w_i\in\{0,1,3\}\). This rules out \(S=1536\) and proves the theorem.

## 4. General reusable defect constraint

Without the small-defect assumption, the same exact inversion has \(D_\chi=128w_\chi\). Substituting the bounded allowed u,v with \(|uv|\le38\) shows nonprincipal weights in \(\{0,2,6\}\) on H and \(\{0,1,3,4,6,9,10\}\) off H. The principal weight is 2340. The total nonprincipal weight is \(L=4(q-67-2c)\), and \(R(x)=(2340+L-2W(x))/16\). Since \(R(0)\) is an integer, \(W(x)\) is divisible by 8 for every x. This translates the residual problem into a constrained 8-divisible binary linear code with nonprincipal character columns repeated according to their multiplicities. In particular its off-H total weight is divisible by 8 (evaluate at s); both on- and off-H submultisets are 4-divisible (compare x and x+s). For A4's higher-energy profiles q=74,78,82, the only possible L are28,44,60. These cases are not claimed excluded here.

## 5. Formalization and scope

[Lean source](../sims/RankNineWalsh141.lean.gz), compressed Git blob 8e5aae185a9910564b96f72719a1c3f9c2333385, uncompressed SHA-256 b1110d7c6af9617031186cf6fc98b9c684e25b13680f37ccc24b6e33066c5b8a. Reproduce:

    gzip -dc sims/RankNineWalsh141.lean.gz >/tmp/RankNineWalsh141.lean
    lean --error=hasSorry -DwarningAsError=true /tmp/RankNineWalsh141.lean

Lean 4.36.0-rc2 strictly passed 11 printed declarations (only propext, Quot.sound, Classical.choice). In particular weight_minimum proves the arbitrary-dimensional truth-table minimum-weight theorem, degreeLE_xor/degreeLE_and prove Boolean-degree closure, eval_choose proves the subset-polynomial interpretation of binomial parity, and off_slice_vanishing proves the actual 8-dimensional affine-list small-budget implication, not merely a selected arithmetic inequality. The scalar character values, rank-two contradiction and final energy arithmetic are also checked. The conversion of a mixed cover to Walsh variables, convolution/inversion and rank-two annihilator argument are proved above analytically, not yet formalized in Lean. No claim of complete Lean verification of the graph/group theorem or of the remaining rank-nine minimum. Author-level novelty within the dossier; independent review and external priority not cleared.
