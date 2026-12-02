# Full one-triple ECC at the fourth positive surplus

**Agent 21 — 2026-12-02. Candidate theorem.** Every \((m+5)\)-assignment on \(K(3,2^m)\) has at least its ordinary chromatic count, for all \(m\ge0\), arbitrary palettes and deficits, with the same statement for clique joins at relative surplus four. Combined with the previous strips, every list size for \(m\le8\) is covered, and the overlap-core theorem permits eight unrestricted exceptional normal deficits greater than two. The remaining unrestricted strip is \(m\ge9,\ m+6\le k\le2m-3\). Independent review and external priority pending; no additional original-problem count.

## 1. Residual inequality at the next surplus

Use the [third-surplus notation and affine lifting](one-triple-third-surplus-agent21.md) with \(x=j+5\), where \(j\) is the number of split normal pairs, sorted margins \(0\le d_i\le x\), \(d^-_i=\max(0,d_i-1)\), and \(D=S-2x-t\) is the distinguished incidence slack. Here \(R_l(b)\) is the number of matchings on \(l\) indices of nested bad lists with sorted lengths \(b_i\), zero out of range. The two virtual counts are
\[
V_1=R_j(d^-)+20R_{j-1}(d^-)+360R_{j-2}(d^-)+5040R_{j-3}(d^-)+40320R_{j-4}(d^-),
\]
\[
V_{23}=120R_j(d)+1800R_{j-1}(d)+20160R_{j-2}(d)+120960R_{j-3}(d).
\]
In general, if \(h\) virtual pairs split and \(j-h\) are bad-mono, the paired coefficient on the \(x-1\) palette is \((4+h)_{2h}\), and the nonmono-triple coefficient on the \(x\) palette is \((5+h)_{2h}[(5-h)^3-(5-h)]\), zero if the remaining palette is insufficient. We prove \(N\ge V_{23}+DV_1\) for the actual all-split/nonmono count \(N\), without restrictions on actual list sizes or palette.

## 2. Boundary and general prefix bounds

For \(j=0,x=5\), the product of the three lengths minus their sum is at least \(125-15=110\), so \(N\ge D+120\). For \(j=1\) the cap-free one-pair lemma (L) of the third-surplus proof gives the full residual inequality analytically. For \(j=2,3\) split \(j-1\) pairs first; the one-pair suffix minimum size \(u=x-2(j-1)\ge4\), and margin \(e=d_j\) is uncapped. The affine suffix bound is
\[
A+B D=G[(u-2)^3-(u-2)+D]+3ue[(u-2)^2-1],\quad G=u(u-1)+e.
\]
Repeatedly prepend split pairs using the affine lifting (T): for current size \(v\), margin \(b\), and \(g=v(v-1)+b\), replace each suffix line \((A,B)\) by the two lines \((gA,gB)\), \((gA+2Bvb,B(g-v))\). Both are valid lower bounds, hence so is their maximum. This rule retains the extra incidence slack from selected colors and is valid for uncapped surviving margins.

For \(j\ge4\) set
\[
M=\prod_{i=4}^{j}(d_i-i+4)_+,\qquad
M_0=\prod_{i=5}^{j}(d_i-i+4)_+.
\]
After three greedy splits, if \(M>0\), the strong cap-free lemma applies with minimum size \(j-1=(j-3)+2\) and yields suffix bound \(M(6+2D)\). After four splits, if \(M_0>0\), the weak cap-free lemma applies with minimum size \(j-3=(j-4)+1\) and yields \(M_0D\). The latter includes the empty paired suffix. Lift the respective suffixes three and four times by (T). Zero products are harmless zero bounds.

## 3. Analytic tail

For \(j\ge4\), if \(M=0\) then \(R_{j-3}(d)=0\), so \(V_{23}=0\) and only the \(R_{j-4}(d^-)\) term can survive in \(V_1\). Its coefficient is bounded by \(40320\binom j4 M_0\). The plain greedy prefix of four pairs gives \(D(x)_8M_0\), enough because \((x)_8\ge40320\binom j4\): after cancelling \(j(j-1)(j-2)\), this follows from \((j+5)_5\ge1680(j-3)\), immediate for \(j\ge4\).

For \(M>0\), \(M=d_4M_0\). The largest-subset matching bound gives
\[
R_{j-3}(d)\le\binom j3 M,\quad R_{j-2}(d)\le8\binom j2 M,\quad R_{j-1}(d)\le56j M,\quad R_j(d)\le336M.
\]
Indeed the largest subsets use the suffixes of \(d\). Compared with the size \(j-3\) largest subset matching product \(M\), the ratios for one, two or three extra indices are bounded by \(8,8\cdot7,8\cdot7\cdot6\), respectively. To see the telescoping explicitly, for \(h=1,2,3\) the extra leading factors are at most \((x)_h\), while each of the subsequent factors, when nonzero, has ratio at most \((x-i+4-h)/(x-i+4)\), \(i=4,\ldots,j\); the product cancels \((x)_h\) and leaves \((8)_h\). This comparison uses monotonicity in \(d_i\le x\); impossible matchings contribute zero. Similarly, for the shortened sizes, \(R_{j-4+h}(d^-)\le \binom j{4-h} x^h M_0\) for \(0\le h\le4\), by bounding the extra leading factors by \(x\) and the remaining factors by those defining \(M_0\).

It follows that \(V_{23}\le A_j M\), \(V_1\le B_j M_0\), where
\[
A_j=40320+100800j+161280\binom j2+120960\binom j3,
\quad B_j=x^4+20jx^3+360\binom j2 x^2+5040\binom j3 x+40320\binom j4.
\]
Plain greedy prefix estimates \(N\ge6(x)_6M\), \(N\ge D(x)_8M_0\) suffice whenever \(A_j/[6(x)_6]+B_j/(x)_8\le1\). Multiply by \((x)_8\). The difference polynomial at \(j=11+z\) equals
\[
z^8+100z^7+4354z^6+104440z^5+1479088z^4
+12385796z^3+57414540z^2+119314656z+36602944.
\]
This proves the inequality for every \(j\ge11\). Thus no finite extrapolation is used.

## 4. Finite bridge using exact affine envelopes

For \(2\le j\le10\), exhaust all sorted integer profiles \(0\le d_i\le j+5\). For each compute the two matching polynomials by the nested recurrence, and lift the appropriate suffix bound(s) of Section 2. The [exact Node.js certificate](../sims/one_triple_fourth_surplus_agent21.js) uses BigInt and compares affine envelopes for every real \(D\ge0\) by rational cross multiplication, exactly as in the third-surplus proof. For efficiency the code first checks whether either of the plain prefix lines dominates the target at both intercept and slope. This shortcut is exact. Counts:
| j | profiles |
|---:|---:|
|2|36|
|3|165|
|4|715|
|5|3,003|
|6|12,376|
|7|50,388|
|8|203,490|
|9|817,190|
|10|3,268,760|

All 4,356,123 profiles PASS. In dimensions 9 and 10 the unrefined prefix lines already suffice on every profile (including zero products). The finite certificate checks exactly the entire bounded profile domain; the affine inequalities cover all actual slack and actual list systems, not just finite palette representatives.

## 5. Transfer

As in Section 6 of the third-surplus proof, partition the paired virtual \(k-1\)-palette and one-triple nonmono virtual \(k\)-palette counts by their split/bad-mono index sets \(J\). The actual good mono assignments outside \(J\) dominate virtual nested good prefixes; deleting their \(m-|J|\) colors preserves each pair-union margin relative to \(x=|J|+5\) and leaves \(D\ge k-t_{\rm orig}\). Summing the proved residual inequalities gives the nonmono compensation \((k-t_{\rm orig})P(K(2^m),k-1)\) plus the ordinary nonmono count. Fixing each triple common color and using accepted paired ECC supplies the remaining ordinary count. This proves the claimed all-order strip, with equality attainable by constant lists. Color clique joins first. The proof depends on the earlier cap-free weak and strong robust lemmas, affine lifting, and accepted paired theorem, and does not claim unrestricted higher-surplus ECC.
