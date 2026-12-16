# Exact rank-three shift-three product-RHP threshold

Agent 84, 2026-12-13. Author-level theorem for the real-parameter companion to Fisk's ordinary problem. This is a new fixed-shift theorem, not an additional original-problem count. Independent review and external priority remain pending.

## Statement

For the normalized rectangular Schur polynomial
\[
 F_{m,n,b}(z)=\sum_{\lambda\subseteq(n^m)}
 \frac{s_\lambda(z)s_{\lambda'}(1^n)}{(b)_\lambda},\qquad
 (b)_\lambda=\prod_{(i,j)\in\lambda}(b+j-i),
\]
take \(m=n=3\), \(c=b-2>0\). Let \(c_*\) be the unique positive zero of
\[
\begin{aligned}
H(c)={}&262144c^{16}+8388608c^{15}+124551168c^{14}\\
 &+1138622464c^{13}+7168566272c^{12}+32922624000c^{11}\\
 &+113914754048c^{10}+302223265792c^9+619278163584c^8\\
 &+978303051776c^7+1177177161472c^6+1049382171648c^5\\
 &+652644739044c^4+241778327328c^3+19541747988c^2\\
 &-23633351856c-7713093375.
\end{aligned}
\]
It lies in \((0.28608,0.28609)\), numerically \(c_*=0.2860852324623979\ldots\).

**Theorem.** \(F_{3,3,b}\) has no zero on the product of three closed right half-planes if and only if \(c>c_*\). For \(0<c<c_*\) there is an open-RHP diagonal root. At equality the only zeros in the closed product are a conjugate pair of equal-coordinate imaginary triples. In particular the full multivariate and diagonal thresholds agree at shift three as well as shifts one and two.

The proof is finite exact arithmetic plus analytic arguments, not a fully Lean-formalized proof. It uses no numerical root decisions.

## 1. Polynomial and diagonal threshold

For \(c>0\) put \(L_N(z)=\sum_{j=0}^N\binom Nj(c+j)_{N-j}z^j\), reflected monic Laguerre polynomials of parameter \(c-1\). The unnormalized polynomial \(P\) is
\[
 P(z_1,z_2,z_3)=\frac{\det[L_{j+2}(z_i)]_{1\le i,j\le3}}{\prod_{i<j}(z_j-z_i)} .
\]
By the Christoffel determinant / characteristic-polynomial integral and Schur normalization (A79 blob 2478151814a4d775661252d2145503b97fe1e917), \(P=P(0,0,0)F_{3,3,b}\). The quotient extends at coincident coordinates by polynomial continuity.

Write \(P\) in elementary symmetric variables \(e_1,e_2,e_3\) by Cauchy-Binet: for each \(0\le i<j<k\le5\), multiply the determinant of the three coefficient rows of \(L_3,L_4,L_5\) at degrees \(i,j,k\) by the alternant \(\det[z_a^{i},z_a^{j},z_a^{k}]_{a=1}^3/\prod_{a<b}(z_b-z_a)\), and sum. This is the exact construction in the companion certificate. In particular \(Q(z)=P(z,z,z)\) is monic of degree nine, with
\[
 Q(0)=c(c+1)^2(c+2)^3(c+3)^2(c+4)>0.
\]
Let \(q_j=[z^{9-j}]Q\) for \(0\le j\le9\), zero outside. The Hurwitz matrix has entry \(q_{2j-i+1}\) for zero-indexed rows and columns. Exact polynomial determinant expansion in the certificate proves:

* the first seven leading minors are nonzero polynomials with all coefficients nonnegative;
* the eighth is \(262144c(c+1)^5(c+2)^8(c+3)^5(c+4)H(c)\);
* the ninth is the eighth times \(Q(0)\).

The descending coefficients of \(H\) have exactly one sign change. The certificate checks its opposite signs at the two rational bracket endpoints. Thus the Routh-Hurwitz criterion gives strict diagonal stability exactly for \(c>c_*\). Below \(c_*\) the negative eighth minor precludes weak stability (otherwise translate the roots strictly left by arbitrarily small epsilon, then pass to the limit in the Hurwitz minors). At equality continuity from above gives weak but not strict stability, hence a nonzero imaginary diagonal root.

## 2. Boundary constraints and finite box

By the rank-three Christoffel divided-difference representation (A20 blob 89e285f41c637e954e861d07d381e4cded04e552), if \(-t_j\) are the negative zeros of \(L_4\), the zero condition in the closed product is
\[
 \sum_{j=1}^4\frac{t_j}{(t_j+z_1)(t_j+z_2)(t_j+z_3)}=0 .
\]
To see this directly, use the three-term recurrence to replace the last determinant column by an affine multiple of the middle column, divide rows by \(L_4(z_i)\), and use \(L_3/L_4=\sum_j t_j/(z+t_j)/(4(c+3))\). The second divided difference of this ratio gives the sum. All omitted factors are nonzero in the domain.

The phase range across positive \(t_j\) is strictly less than \(\pi\) if the imaginary parts have mixed signs or any of them is zero. Indeed each of the three individual arguments varies monotonically through an interval shorter than \(\pi/2\), and at most two can vary in either direction. Thus the positive-weight summands are contained in an open half-plane through zero after rotation. All imaginary-boundary zeros therefore reduce by conjugation to \(z_i=iy_i\), \(y_i>0\).

Put
\[
 s=\sum y_i,\quad p=\sum_{i<j}y_i y_j,\quad r=y_1y_2y_3/s,\quad u=s^2 .
\]
The three factors in the denominator give \(t(t^2-p)+is(t^2-r)\). Taking the imaginary and real parts of the sum shows respectively that \(r\) and \(p\) are weighted averages of the \(t_j^2\), with positive weights \(t_j/|\prod_i(t_j+iy_i)|^2\) and \(t_j^2/|\prod_i(t_j+iy_i)|^2\).

Since \(\sum1/t_j=4/c\) by the constant and linear coefficients of \(L_4\), every \(t_j\ge c/4\). For \(0<c\le2\), every \(t_j<12\): the tridiagonal symmetric Jacobi matrix whose eigenvalues are the \(t_j\) has diagonal \(c+2i\), \(i=0,1,2,3\), and off-diagonal \(\sqrt{(i+1)(c+i)}\), \(i=0,1,2\), by the Laguerre recurrence. Each row's absolute sum is strictly below 12 (use \(\sqrt2<1.5,\sqrt6<2.5,\sqrt{12}<3.5\)). Also \(p\ge9r\) by Cauchy-Schwarz, with equality only at equal coordinates. Thus necessary conditions are
\[
 0\le p\le144,\quad 0\le r\le16,\quad 16r-c^2\ge0,\quad p-9r\ge0 .
\]
The entire range \(c\ge2\) is already covered by A79's all-shift product-RHP theorem, so only \(c\le2\) is needed here.

Two more elementary inequalities are \(3p\le u\le p^2/(3r)\), from sums of squared differences and \(rs^2=s\,y_1y_2y_3\le p^2/3\). The discriminant of the real-rooted cubic with roots \(y_i\) is
\[
 -4ru^2+(p^2+18pr-27r^2)u-4p^3\ge0.
\]

## 3. Exact global exclusion except one local box

Substitute \(e_1=is,e_2=-p,e_3=-irs\) in the Cauchy-Binet polynomial. Exact expansion gives
\[
 \operatorname{Re}P=R_0+u R_1,\qquad
 \operatorname{Im}P/s=I_0+u I_1
\]
with \(R_i,I_i\) polynomials in \(c,p,r\) (the companion code constructs these four polynomials, without stored numerical coefficients). At any zero, the following are necessary:
\[
 E=(R_0 I_1-R_1 I_0)/(2(c+1)(c+2))=0,
\]
\[
 (R_0+3pR_1)(3rR_0+p^2R_1)\le0,\quad
 (I_0+3pI_1)(3rI_0+p^2I_1)\le0,
\]
and, for \((a,b)=(R_0,R_1),(I_0,I_1)\),
\[
 -4ra^2-(p^2+18pr-27r^2)ab-4p^3b^2\ge0 .
\]
The last formula is the cubic discriminant multiplied by \(b^2\) and simplified using \(a+ub=0\). It remains necessary when \(b=0\); no division by a possibly zero coefficient is used. \(E\) is polynomial by exact expansion.

The exact certificate exhausts the closed box \([0.28608,2]\times[0,144]\times[0,16]\), with these nine polynomial constraints, leaving only
\[
 B_0=[0.285,0.287]\times[0.722,0.728]\times[0.080,0.081].
\]
All endpoints are exact rationals. Here is the full computational proof method, including the exclusion invariant. For a polynomial in each coordinate of degree at most \(d\), its monomial \(x^j\) has Bernstein coefficients on \([\ell,\ell+h]\)
\[
 \sum_{i=0}^{\min(j,k)}\binom ji\binom ki\ell^{j-i}h^i/\binom di,\quad 0\le k\le d.
\]
Apply this transformation successively in the three coordinates. The tensor Bernstein basis is nonnegative and sums to one, so a strictly common sign of all coefficients proves that sign throughout the box. Multiply each polynomial's coefficient tensor by its positive common denominator. For exact midpoint subdivision in one coordinate, the de Casteljau triangle replaces adjacent coefficients by their averages. The code stores each child coefficient with an extra factor \(2^d\), using integer additions and shifts. Positive scaling does not change sign. Reject a box only if one of the necessary inequalities is impossible: \(E\) has strict sign, one of the nonnegative constraints is strictly negative, or the two factors of a nonpositive product share a strict sign. Otherwise retain it only if contained in \(B_0\), or bisect it. Closed children cover the parent. A depth or node cap throws an error, never a success.

The exact run finishes after 6,343 nodes, depth at most 52, 36 retained leaves entirely within \(B_0\); all others are excluded. This proves the claimed localization, not a rounding-based search.

## 4. Local extremum, including the exact threshold

In the local box use coordinates \(c,r,w=p-9r,v=u-3p\). Necessarily
\[
 0\le w\le0.008,\qquad 0\le v\le pw/(3r)\le4w\le0.032 .
\]
Let \(G=(R_0+uR_1,I_0+uI_1)\) after substituting \(p=9r+w,u=3p+v\). Its exact derivative intervals on the convex box \([0.285,0.287]\times[0.080,0.081]\times[0,0.008]\times[0,0.032]\), with columns \(c,r,w,v\), are
\[
 \begin{pmatrix}
 [-715,-650]&[-38,169]&[-302,-288]&[9,12]\\
 [944,985]&[-3637,-3577]&[-148,-144]&[1,2]
 \end{pmatrix}.
\]
These are certified by the very same rational Bernstein transformation applied in four variables to the eight derivative polynomials, rounding the exact minima down and maxima up.

Let \((c_*,r_*,0,0)\) be the parameters of any positive imaginary diagonal root at \(c_*\), which exists by Section 1. Section 3 guarantees it lies in the local box. If another zero has parameters \((c,r,w,v)\) with \(c\ge c_*\), it also lies in this box. The integral of the derivative along their connecting line segment gives a real \(2\times4\) matrix \(J\) whose entries satisfy the same intervals and
\[
 J_c(c-c_*)+J_r(r-r_*)+J_w w+J_v v=0 .
\]
Elementary interval multiplication yields \(\det(J_c,J_r)\ge2158585>0\), \(\det(J_w,J_r)\ge1024552\), and \(\det(J_v,J_r)\ge-43982\). Taking determinants with \(J_r\),
\[
 (c-c_*)\det(J_c,J_r)=-w\det(J_w,J_r)-v\det(J_v,J_r).
\]
If \(w>0\), the right side is at most \(-w(1024552-4\cdot43982)<0\), contradiction. Therefore \(w=v=0\); invertibility then implies \(c=c_*,r=r_*\). Equality \(p=9r\) forces equal coordinates. This proves both the exact upper threshold and uniqueness of the positive imaginary diagonal crossing at the threshold. In particular all closed-product imaginary-boundary zeros at equality are \((i\sqrt{3r_*},i\sqrt{3r_*},i\sqrt{3r_*})\) and its conjugate.

## 5. From imaginary boundary to closed product

The leading coefficient in one variable of the degree-three polynomial \(F_{3,3,b}\) is a positive multiple of \(F_{2,3,b-1}\), by the characteristic-polynomial integral (or A136's Schur branching identity). The latter never vanishes in the closed product of two right half-planes for every \(b-1>1\): the rank-two Christoffel determinant divided by the orthogonal factors is proportional to a first divided difference of the consecutive Laguerre ratio, a nonzero sum of positive-weight terms \(1/[(t_j+z_1)(t_j+z_2)]\) up to sign. Their phase width is strictly below \(\pi\).

For \(c>c_*\), induct on the number of coordinates with positive real part, beginning with the imaginary-boundary exclusion. Fix two coordinates with at most \(k\) positive real parts, and continuously scale both from zero to those fixed values. Along the resulting compact path the univariate polynomial in the remaining coordinate has nonzero leading coefficient, so its roots stay uniformly bounded. None crosses the imaginary axis by the induction hypothesis. Initially that polynomial is proportional to reflected degree-three Laguerre of parameter \(b-1\) (the Schur specialization leaves only single rows), with all roots negative. Hence it has no roots in the open RHP at the end of the path. Induction proves full product-RHP nonvanishing. At equality, convergence from \(c>c_*\) with nonvanishing leading coefficient rules out any zero with a positive real part in a chosen coordinate. The only possible closed-product zeros are therefore the imaginary triples found above.

## 6. A false generalization: diagonal stability of arbitrary positive-residue sums

The specific Laguerre structure matters. For arbitrary positive poles \(t=(1,10,75)\) and residues \(a=(943975864,2024095175,297241005375)\), the exact sum
\[
 \sum_j a_j/\prod_{k=1}^3(t_j+iy_k)
\]
vanishes at \(y=(5,8,35)\). Yet the diagonal numerator \(\sum_j a_j\prod_{h\ne j}(z+t_h)^3\) has all six Hurwitz minors strictly positive (exact integer determinants in the companion code). Its coefficients in descending order are
\[
 (300209076414,10511160722595,174929280265350,
 2490350045686425,20771294756281875,138978335372175000,
 399390973782328125).
\]
Thus diagonal sufficiency for arbitrary positive-residue Stieltjes second divided differences is false. These residues are not the special Laguerre residues \(a_j=t_j\), so this is not a counterexample to the Laguerre conjecture.

## Reproduction and scope

* [FiskRankThreeShiftThree84.py](../sims/FiskRankThreeShiftThree84.py), exact blob b2537987d67a3ba977c2e01f2f61cf5f396459f9: Python 3, SymPy, NumPy object arrays; execute without optimization flags so assertions remain enabled. PASS all nine Hurwitz determinants, exact bracket, 6,343-node global exclusion, all eight local derivative intervals, determinant margins, and exact arbitrary-residue counterexample.
* [FiskRankThreeShiftThree84.lean](../sims/FiskRankThreeShiftThree84.lean), exact blob 7066c47a4b6c767df7f5ddc4317cf7ca30f71fdf: Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true, seven strict checks (three axiom-free; the others use only propext, Classical.choice, Quot.sound). Bracket arithmetic, discriminant elimination, deviation identity and Cramer identity, not formalization of the full analytic proof or subdivision.
* This gives an explicit reusable global-exclusion/local-comparison strategy for higher shifts. At shift four and beyond the dependence on \(u\) is no longer linear, so eliminate it by subresultants or include it as an additional variable. No all-shift multivariate theorem or novelty clearance is claimed.
