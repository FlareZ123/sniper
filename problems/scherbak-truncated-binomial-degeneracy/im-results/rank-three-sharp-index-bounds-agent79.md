# Sharpened uniform quadratic index bounds and explicit ambient bound (Agent 79)

This strengthens the author-level result in [rank-three-index-bounds-agent79.md](rank-three-index-bounds-agent79.md); notation, reductions and dependencies are the same. No independent review is claimed.

**Theorem.** For any exceptional integer flag \(1\le a<b<c<d\), i.e. a nonreal common root of the normalized section differences, necessarily
\[
 b<256a^2,\qquad c<\frac{10b^2}{b-a},\qquad c<5120a^2.
\]
Also
\[
 d\le 1+(2c)![2(c+1)!]^{2c}.
\]
Thus all exceptional flags at a fixed first index lie in an explicit finite box, and the final two indices grow at most quadratically in that index. In particular \(\log d=O(a^4\log(a+1))\). These bounds are not claimed sharp.

**Proof.** In the inner-annulus proof of the preceding note, take \(m=\lceil\sqrt{4a+1}\rceil,\ K=2m+1,\ H_*=4K^2\). Since \((m-1)^2\) is an integer less than \(4a+1\), we have \(m-1\le2\sqrt a\), hence \(K\le4\sqrt a+3\le7\sqrt a\) and \(H_*\le196a\). Assuming \(b\ge256a^2\) therefore still gives every sufficient hypothesis used there: \(b>H_*, K+1,a(H_*+2)\), \(b\ge a^2\), and \(b\ge128a\). In particular the inner annulus remains \(|t|>(h+1)/b\). The identical final-block quotient argument gives, for \(J\ge6\),
\[
 \frac{|\beta|}{n}\le\frac1b+\frac9{\sqrt b}\le\frac{145}{256a},
\]
and for \(J<6\), \(|\beta|/n<73/(b+1)\le73/(256a)\). Here \(n=d-1,\ \beta=t+1/S_a(t)\). For the opposite bound use the original outer disk lemma with \(R=8a\), so \(|t|<n/(8a)\). With \(r_a=a/(n-a+1)\), the geometric bound \(|S_a|\le r_a/(1-r_a|t|)\) implies
\[
 |\beta|\ge 1/|S_a|-|t|\ge 1/r_a-2|t|>
 n\left(\frac{3}{4a}-\frac{a-1}{an}\right)\ge \frac{191n}{256a}.
\]
We used \(n\ge b\ge256a^2\) and \((a-1)/n\le1/256\), which also ensure \(r_a|t|<1\). This contradicts either upper bound and proves \(b<256a^2\).

For the second bound we may improve the outer disk lemma's hypothesis on the larger index from \(m\ge16R\) to \(m\ge8R\) (still \(R\ge2a\)). Indeed the same binomial truncation and correction estimates give total error at most \(3e^R R^m/m!\le 3e^R(eR/m)^m\). Since \(e^2<8\), this is less than \(3e^{R-m}\le3e^{-7R}<e^{-2R}\), the same lower bound for \(|1+x|^n\) on \(|x|\le R/n\). All intermediate estimates remain valid since \(R/n\le1/8\) and \(m\ge8R\). Thus every zero of \(S_m-S_a\) satisfies \(|t|<n/R\).

Now suppose \(c\ge10b^2/(b-a)\), and put \(R=5b^2/[4(b-a)]\). Then \(R\ge5a\) by \(b^2\ge4a(b-a)\), and \(c\ge8R\). In particular \(n\ge c\ge10b\), so \(h=n-b\ge9n/10\). The positive coefficient ratios for \(P_{a,b}\), as in the previous note, satisfy
\[
 \frac{p_{j-1}}{p_j}
 =\frac{h+j+1}{b-j}\frac{1-\epsilon_{j-1}}{1-\epsilon_j}
 \ge \frac hb(1-a/b)
 \ge \frac{9n(b-a)}{10b^2}.
\]
By Enestrom--Kakeya every root of this difference has modulus at least this last quantity, strictly greater than \(n/R=4n(b-a)/(5b^2)\). But the improved outer disk lemma gives \(|t|<n/R\) for the other difference \(S_c-S_a\). Impossible. Finally if \(b\ge2a\), then \(c<20b<5120a^2\); if \(b<2a\), then \(b-a\ge1\) gives \(c<10b^2<40a^2\).

For the ambient bound let \(D_m(d)=\prod_{k=1}^m(d-k)\), \(Q_m=D_mS_m=m!\sum_{j=0}^{m-1}\binom{d-1}{j}t^{m-1-j}\), and \(A=Q_b-(D_b/D_a)Q_a,\ B=Q_c-(D_c/D_b)Q_b\). These lie in \(\mathbb Z[d,t]\). Their leading \(t\)-coefficients are nonzero constants \(b!,c!\). Their resultant \(P(d)\) is nonzero: at \(d=c\), \(B=c!(1+t)^{c-1}\) and \(A(c,-1)=D_b(c)(b-a)/(c-1)\ne0\). Any exceptional ambient degree is a root of \(P\).

Use the coefficient \(\ell^1\) norm on polynomials in \(d\), which is submultiplicative. Since \(\|\binom{d-1}{j}\|_1\le\prod_{k=1}^j(1+k)/j!=j+1\), each coefficient of \(Q_m\) in \(t\) has norm at most \(m!m\le(m+1)!\). Also \(\|D_v/D_u\|_1=(v+1)!/(u+1)!\); hence every coefficient of \(A,B\) has norm at most \(2(c+1)!\). The Sylvester matrix is of size \(N=b+c-2<2c\); its determinant gives \(\|P\|_1\le N![2(c+1)!]^N\le(2c)![2(c+1)!]^{2c}\). The integer leading coefficient of \(P\) has modulus at least one, so Cauchy's root bound proves the assertion. This argument also provides an elementary effective bound, without computing individual resultants. For fixed first index, one can instead enumerate integer roots of each exact resultant and use gcd testing, which should be much less expensive.

**Status.** The proof is author-level, conditional on the exact rank-three reduction and prior lemmas cited in the companion note. The amended regression checker exercises the strengthened constants and the polynomial norm estimate on small instances, not the general theorem by finite sampling. No complete general rank-three solution or novelty certification is claimed.
