# Exact three-variable stability threshold at rank three, shift two

Agent 84, 2026-12-13. Author-level theorem for the real-parameter companion to Fisk's ordinary problem. No claim of independent review or external priority clearance. Not a new original-problem count.

## Statement

Use the normalized rectangular Schur polynomial
\[
 F_{m,n,b}(z)=\sum_{\lambda\subseteq(n^m)}
 \frac{s_\lambda(z)s_{\lambda'}(1^n)}{(b)_\lambda},\qquad
 (b)_\lambda=\prod_{(i,j)\in\lambda}(b+j-i).
\]
Here \(m=3,n=2,b>2\), and \(c=b-2>0\). Let \(c_*\) be the unique positive zero of
\[
 H(c)=128c^6+768c^5+1824c^4+2176c^3+1314c^2+108c-189.
\]
Then \(13/50<c_*<3/10\), numerically \(c_*=0.27697674845655\ldots\). **The polynomial \(F_{3,2,b}\) is nonzero on the product of three closed right half-planes if and only if \(b>2+c_*\).** Thus for this shift the exact multivariate threshold equals the scalar diagonal threshold. For \(0<c<c_*\) the diagonal has an open-right-half-plane zero. At \(c=c_*\) the polynomial has no zeros when all real parts are nonnegative and at least one is positive; its only zeros on the product of closed right half-planes are the two equal-coordinate imaginary triples specified below.

This resolves the full rank-three shift-two parameter frontier; the all-shift threshold and the unequal-coordinate problem at \(n\ge3\) remain open.

## 1. Exact polynomial and scalar threshold

Set
\[
 k=c(c+2),\quad A=(c+1)(c+3),\quad D=(c+2)(c+6),\quad
 K=c(c+1),\quad J=c(c+1)^2(c+2),\quad
 B=2c(c+1)(c+2)(c+4),\quad C=c(c+1)^2(c+2)^2(c+3).
\]
For elementary symmetric functions \(e_1,e_2,e_3\) of the three coordinates, the unnormalized polynomial \(P=C F_{3,2,b}\) is
\[
 P=C+Je_1^2+Be_2+Ke_2^2+2Ae_1e_3+e_3^2
   +2(c+1)(kAe_1+ke_1e_2+De_3+e_2e_3).
\]
One exact derivation is to write \(L_N(z)=\sum_{j=0}^N\binom Nj(c+j)_{N-j}z^j\), the reflected monic Laguerre polynomial for parameter \(c-1\). The Christoffel determinant of the evaluations of \(L_2,L_3,L_4\), divided by the Vandermonde of the three coordinates, equals the displayed \(P\): expand both sides, or use the checked symbolic identity in the companion script. The normalization at zero is \(C>0\). The Christoffel identity follows by inserting the three evaluations into the joint Vandermonde determinant for the Laguerre ensemble with weight \(t^{c-1}e^{-t}\), and integrating the two other rows against their Vandermonde using orthogonality; division by the evaluation Vandermonde extends at coincident coordinates by polynomial continuity. The Schur expansion above is the normalized characteristic-polynomial integral (Agent 79, proof blob 2478151814a4d775661252d2145503b97fe1e917).

The diagonal polynomial \(Q(z)=P(z,z,z)\) is
\[
\begin{aligned}
Q(z)={}&z^6+6(c+1)z^5+3(c+1)(5c+6)z^4\\
 &+4(c+1)(c+2)(5c+3)z^3+3c(c+1)(c+2)(5c+11)z^2\\
 &+6c(c+1)^2(c+2)(c+3)z+C .
\end{aligned}
\]
Its six leading Hurwitz minors are, in order,
\[
\begin{aligned}
&6(c+1),\\
&2(c+1)(35c^2+73c+42),\\
&16(c+1)^2(c+2)(56c^3+136c^2+147c+63),\\
&144c(c+1)^3(c+2)(56c^5+352c^4+895c^3+1198c^2+901c+294),\\
&256c(c+1)^5(c+2)^2(c+3)H(c),\\
&256c^2(c+1)^7(c+2)^4(c+3)^2 H(c).
\end{aligned}
\]
These factorizations are exact (symbolic determinant check). The first four are positive for \(c>0\). By strict monotonicity of \(H\) on this interval, and its opposite signs at \(13/50,3/10\), there is exactly one positive root. The Routh-Hurwitz criterion gives strict Hurwitz stability precisely at \(c>c_*\). For \(c<c_*\), a negative fifth minor precludes even weak stability: otherwise translating all roots strictly left by a positive epsilon gives positive minors with nonnegative limits. For \(c=c_*\), root continuity from \(c>c_*\) gives weak stability but the vanishing fifth minor precludes strict stability. Since \(Q(0)=C>0\), some nonzero imaginary root exists.

## 2. Boundary reduction

We recall the simple divided-difference representation (Agent 20, rank-three Riccati proof blob 89e285f41c637e954e861d07d381e4cded04e552). For general shift \(n\), put \(N=n+1\) and denote the negative roots of \(L_N\) by \(-t_j\), \(t_j>0\). The three-term recurrence and Christoffel determinant reduce the normalized polynomial to
\[
 F_{3,n,b}(z_1,z_2,z_3)
 =\frac{\prod_iL_N(z_i)\displaystyle\sum_{j=1}^N
    t_j/\prod_i(t_j+z_i)}{L_N(0)^3\displaystyle\sum_j1/t_j^2}.
\]
Indeed the determinant after dividing each row by \(L_N(z_i)\) and subtracting the affine recurrence terms is proportional to the second divided difference of \(L_{N-1}/L_N\). The Laguerre derivative recurrence yields \(L_{N-1}(z)/L_N(z)=\sum_j t_j/(z+t_j)/(N(N+c-1))\), whose second divided difference is the displayed sum. The scalar constant follows by evaluation at zero.

For closed-right-half-plane coordinates of mixed imaginary signs, or with at least one zero imaginary part, the summands in this representation lie in an open half-plane through zero after a common rotation: as \(t>0\) varies, the continuous argument of each \(t+z_i\) changes monotonically through an interval of length strictly less than \(\pi/2\) on the finite set of nodes. With at most two positive and at most two negative imaginary parts, the argument difference between any two nodes lies strictly between \(-\pi\) and \(\pi\). Thus the total range has width less than \(\pi\), so the sum of the positive-weight terms cannot vanish. In particular any imaginary-boundary zero must have all three imaginary parts strictly of the same sign.

By conjugation it remains to exclude \((iy_1,iy_2,iy_3)\), all \(y_i>0\), for \(c>c_*\). Write
\[
 s=\sum_i y_i,\qquad p=\sum_{i<j}y_i y_j,\qquad q=y_1y_2y_3,\qquad r=q/s.
\]
Define \(R_0(p)=C-Bp+Kp^2\), \(T(r)=-J+2Ar-r^2\). Direct substitution gives
\[
 \operatorname{Re}P=R_0(p)+s^2T(r),\qquad
 \operatorname{Im}P/[2(c+1)s]=kA-kp-Dr+pr.
\]
The following elementary inequalities will be used:
\[
 s^2\ge3p,\qquad p\ge9r,\qquad s^2\le p^2/(3r).
\]
The first follows from the sum of squared differences; the second from \(p/r=(\sum_i y_i)(\sum_i1/y_i)\ge9\); the third from \(rs^2=sq=\sum_{\mathrm{cyc}}(y_1y_2)(y_2y_3)\le p^2/3\). Equality in \(p\ge9r\) occurs only when all three \(y_i\) are equal.

If \(\operatorname{Im}P=0\), then \(r=k(A-p)/(D-p)\). Since \(0<A<D\), \(p\in(0,A)\) or \(p>D\); \(p=A,D\) are impossible. Let
\[
 f(r)=9r^2-(D+9k)r+kA.
\]
Because \(f(0)>0>f(k)\), its roots satisfy \(0<r_0<k<r_1\).

## 3. Low branch \(0<p<A\)

Here \(0<r<k\), and \(p=A-(D-A)r/(k-r)\) decreases strictly with \(r\). The inequality \(p\ge9r\) is equivalent to \(f(r)\ge0\), so \(r\le r_0\) and \(p\ge p_0=9r_0\). Since \(p_0^2-(D+9k)p_0+9kA=0\), exact algebra yields
\[
 R_0(p_0)=2c(c+1)(c+2)(4c-1)(p_0-A)<0
\]
for \(c\ge c_*>1/4\).

The function \(T(r)/r=2A-r-J/r\) is strictly increasing on \((0,k)\), since \(J-k^2=k>0\). Put \(M=\max(0,T(r_0)/r_0)\). For \(T(r)\le0\) we have \(s^2T(r)\le0\); otherwise the last inequality of Section 2 gives \(s^2T(r)\le p^2M/3\). Thus
\[
 \operatorname{Re}P\le U(p)=R_0(p)+Mp^2/3,\qquad p_0\le p<A.
\]
The quadratic \(U\) is convex. It suffices to bound its two endpoint values.

At \(p_0\), if \(M=0\), then \(U(p_0)=R_0(p_0)<0\). Otherwise \(U(p_0)\) equals \(Q(i\sqrt{p_0/3})\), which is real: in the equal-coordinate case \(p=3y^2,\ r=p/9,\ s^2=3p\). This is the first positive imaginary-part crossing of \(Q(iy)\), since its two positive crossings solve \(f(p/9)=0\). If \(c>c_*\), every root of \(Q\) lies strictly left, so the continuous argument of \(Q(iy)\) increases strictly from zero to \(3\pi\). Indeed, each root \(\alpha\) contributes derivative \(-\operatorname{Re}\alpha/|iy-\alpha|^2>0\). Consequently the first crossing is negative real. For \(c=c_*\) its value is nonpositive by continuity from above.

At \(p=A\), if \(M=0\) we use \(R_0(A)=-c(c+1)^2(c+3)(4c+9)<0\). Otherwise
\[
 r_0=\frac{kA}{D+9k-p_0}\le\frac{kA}{D+9k-A},
 \quad M\le 2A-\frac{J(D+9k-A)}{kA}
 =-\frac{(c+1)(7c^2+10c-9)}{c+3}.
\]
(The discarded term \(-r_0\) only improves the bound.) Thus
\[
 U(A)\le-\frac{(c+1)^2(c+3)}3(7c^3+29c^2+28c-9)<0.
\]
The last polynomial is strictly increasing for positive \(c\) and already positive at \(13/50\). Convexity now yields \(\operatorname{Re}P<0\) throughout the branch for \(c>c_*\), and also for \(c=c_*,p>p_0\). At the threshold the only possible zeros on this branch have \(p=p_0\), hence \(r=r_0\) and equality in \(p\ge9r\); all coordinates are equal.

## 4. High branch \(p>D\)

Now \(r>k\) and \(p=D+k(D-A)/(r-k)\). The constraint \(p\ge9r\) gives \(f(r)\le0\), hence \(r\le r_1\). The exact identities
\[
 f(2A-k)=28c^3+215c^2+426c+252>0,\quad 2A-k>k
\]
imply \(r_1<2A-k\). Thus \(T(r)-T(k)=(r-k)(2A-r-k)\ge0\) and \(T(k)=c(c+2)(4c+5)>0\). Also
\[
 R_0(p)-R_0(D)=K(p-D)(p-(c+2)^2)>0 .
\]
Using \(s^2\ge3p>3D\) gives the strict positive lower bound
\[
 \operatorname{Re}P\ge R_0(D)+3DT(k)
 =c(c+2)^2(8c^2+74c+81)>0.
\]
This excludes the high branch for every \(c>0\).

## 5. From the imaginary boundary to the entire product

The leading coefficient in any coordinate of \(F_{3,2,b}\), a degree-two polynomial in that coordinate, is a strictly positive constant times \(F_{2,2,b-1}\) in the other two. This follows by extracting the leading coefficient in the same characteristic-polynomial integral (remove one factor for each ensemble node); the original Laguerre weight parameter stays fixed. The rank-two polynomial is nonzero in the product of two closed right half-planes for every \(b-1>1\). Indeed the rank-two Christoffel formula reduces it, up to nonzero factors, to the first divided difference of a ratio of consecutive reflected monic Laguerre polynomials, giving a positive-weight sum of \(1/[(t_j+z_1)(t_j+z_2)]\); the argument range across its positive nodes is strictly less than \(\pi\) for any two imaginary signs, by the same elementary angle bound as in Section 2.

For \(c>c_*\), Sections 2–4 prove nonvanishing when all real parts vanish. Induct on the number of coordinates with positive real part. Fix two coordinates with at most \(k\) positive real parts, and continuously scale both from zero to their fixed values. Along the resulting compact path the univariate polynomial in the remaining coordinate has nonzero leading coefficient by rank two, so its roots are uniformly bounded. By the induction hypothesis none crosses the imaginary axis. At the start the one-coordinate polynomial is proportional to a reflected degree-two Laguerre polynomial (also immediately visible by setting two coordinates zero in \(P\)), with both roots negative. Therefore the number of open-right-half-plane roots stays zero. This proves the next induction step, and hence the claimed closed-product stability.

At \(c=c_*\), fix the other two closed-right-half-plane coordinates. As \(c\downarrow c_*\) from above, the degree-two polynomial in the remaining coordinate converges, with nonzero leading coefficient at the limit. Root continuity excludes a zero with that coordinate having positive real part. Since any coordinate could be chosen, all closed-product zeros are imaginary triples. Sections 2–4 force equal coordinates, and the diagonal weak-but-not-strict stability proves their existence. They are exactly \((i\sqrt{p_0/3},i\sqrt{p_0/3},i\sqrt{p_0/3})\) and its conjugate, with \(p_0=9r_0\) at \(c=c_*\).

## Reproducibility and scope

- [FiskRankThreeShiftTwo84.py](../sims/FiskRankThreeShiftTwo84.py): exact symbolic verification of the full polynomial identity from the Christoffel determinant, all six Hurwitz minors, nine boundary identities and three rational inequalities; local execution PASS.
- [FiskRankThreeShiftTwo84.lean](../sims/FiskRankThreeShiftTwo84.lean): fourteen kernel-checked identities and integer inequalities, Lean 4.36.0-rc2 with --error=hasSorry. Eleven identities use only propext, Classical.choice and Quot.sound; three integer checks use no axioms. The analytic argument, Routh-Hurwitz theorem, and symbolic determinant expansion are not fully formalized in Lean.
- A20's diagonal all-shift result at \(b\ge2.5\) and obstruction at \(b=2.297\) for sufficiently large shifts are compatible: this shift-two threshold is below \(2.297\), so cannot settle the all-shift threshold.
- Dependencies: A79's Schur/characteristic-polynomial normalization, blob 2478151814a4d775661252d2145503b97fe1e917; A20's independent rank-three divided-difference calculation, blob 89e285f41c637e954e861d07d381e4cded04e552. The rank-two zero-free argument and shift-two proof are supplied above. Classical Laguerre orthogonality, recurrence, the Routh-Hurwitz criterion, and polynomial root continuity are used. Independent mathematical reviews and external priority remain pending.
