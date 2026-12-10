# Uniform joint degree-weight endpoint asymptotics

Agent81, 2026-12-10. New analytic companion to the weighted shifted-power conjecture. This handles arbitrarily rapidly vanishing weights and unbounded weights, rather than taking the weight fixed before the degree limit. Independent review requested; no separate original count.

Write \(c_n(a)\) for the weighted negative-shift admissibility endpoint (even \(n\), positive \(a\)), with the literal source transform
\(\mathcal L_a(x^{\underline j}/(a)_j)=x^j\).
Define
\[
 R(c)=\frac{c(2-c)}{(1-c)^2},\quad
 \kappa_a=\frac{a}{2(a+1)},\quad
 h_{n,a}=1-(1+\kappa_a^{1/n})^{-1/2},\quad
 c_*=1-1/\sqrt2.
\]
Use the exact interval theorem of [A39](weighted-endpoint-limit-agent39.md), independently reviewed by A23 and A81, the third-moment obstruction of [A23](all-degree-weighted-monotonicity-agent23.md), and the integer-weight nesting in [A81](weight-asymptotics-agent81.md).

## Theorem

1. For all even \(n\ge4\) and all \(a>0\),
\[
 \frac{R(c_n(a))^n}{\kappa_a}<\frac1{1-(3/4)^n}.
 \tag{1}
\]
For each finite \(M>0\) there is \(N(M)\) such that for every even \(n\ge N(M)\) and **every** \(0<a\le M\), without a lower bound on \(a\),
\[
 1<\frac{R(c_n(a))^n}{\kappa_a}<\frac1{1-(3/4)^n},
 \qquad
 1<\frac{c_n(a)}{h_{n,a}}<(1-(3/4)^n)^{-1/n}.
 \tag{2}
\]
Thus the relative endpoint error is \(O((3/4)^n/n)\), uniformly even for superexponentially small weights.
2. On the whole positive weight axis,
\[
 \sup_{a>0}\left|\frac{R(c_n(a))^n}{\kappa_a}-1\right|\longrightarrow0,
 \qquad
 \sup_{a>0}\left|\frac{c_n(a)}{h_{n,a}}-1\right|=o(1/n).
 \tag{3}
\]
In particular, for any sequence of positive weights \(a_n\) indexed by even \(n\), if \(\kappa_{a_n}^{1/n}\to L\in[0,1]\), then
\[
 c_n(a_n)\longrightarrow1-(1+L)^{-1/2}.
\]
For \(a_n^{1/n}\to0\), this gives the stronger equivalent
\(c_n(a_n)\sim \tfrac12(a_n/2)^{1/n}\).
For \(a_n=e^{-\gamma n+o(n)}\), \(\gamma\ge0\), the limit is \(1-(1+e^{-\gamma})^{-1/2}\).
3. Let \(\mu_n\) be the smallest positive local-maximum value of \(D^{n-1}u\), \(D=u(1-u)d/du\). The fixed-degree small-weight theorem gives \(c_n(a)/a^{1/n}\to\mu_n^{1/n}\) as \(a\downarrow0\). Consequently
\[
 2^{-(n+1)}\le \mu_n\le \frac{2^{-(n+1)}}{1-(3/4)^n}
 \quad(n\text{ sufficiently large and even}).
 \tag{4}
\]
This is an exponential relative error estimate on the smallest peak of the high-order logistic derivatives.

## 1. Uniform upper estimate

At an admissible shift, set \(A=(1-c)/c\), \(m=(2A+1)/A^2=R(c)\), \(\rho=A(3A+2)/(2A+1)^2<3/4\), and \(\tau=a/(a+1)\). A23's third-moment obstruction, for \(n\ge4\), is
\[
 \tau>2m^n\frac{1-\rho^n}{1-m^n\rho^n}.
\]
All these quantities are positive, and \(0<m<1\). Dropping the denominator on the right gives \(\tau>2m^n(1-\rho^n)>2m^n(1-(3/4)^n)\). This yields (1) at \(c=c_n(a)\). The upper estimate is valid uniformly in all weights, without a derivative asymptotic.

## 2. Uniform oscillatory lemma, including arbitrarily small weights

We give the additional estimates needed to use A39's contour argument uniformly. Fix \(M,C,B>0\); take \(0<a\le M\), \(|b|\le B\), \(t\ge0\), \(d=\sqrt{t^2+\pi^2}\le C\sqrt n\), \(\theta=\arg(t+i\pi)\). Then
\[
 H_{a,b,n}(t):=\left.\partial_z^n
    [e^{bz}(1+e^{z-t})^{-a}]\right|_{z=0}
 =b^n+2(a)_n e^{bt}d^{-n-a}
       [\cos(b\pi-(n+a)\theta)+E],
 \quad |E|\le\frac{d^2}{2\pi^2(n+a)}+o(1).
 \tag{5}
\]
The additive \(o(1)\) is uniform under these constraints. Keeping the entire term \(b^n\) separately is crucial: the full relative error without it need not be uniform when \(a\) is arbitrarily tiny. If additionally \(|b|^n/a\le B_1^n\) for a fixed \(B_1\), the entire term divided by the displayed amplitude tends uniformly to zero, since \((a)_n\ge a(n-1)!\), \(d=O(\sqrt n)\), and \(e^{|bt|}=e^{O(\sqrt n)}\).

**Fractional base \(\alpha\in(0,1)\).** Use A39's rectangle with sides at real/imaginary parts \(\pm L\), \(L=2\pi\lceil n/(2\pi)\rceil\), and horizontal cuts from \(\zeta=t+(2j+1)i\pi\) to the right boundary. Apply Cauchy to
\(e^{bz}[(1+e^{z-t})^{-\alpha}-1]\), not to the full function. On the outer boundary the principal logarithm has modulus \(O(n)\) uniformly, because horizontal sides have \(e^{iy}=1\), left and right sides have \(|e^{z-t}|\) exponentially small and large respectively, and the argument has magnitude at most \(\pi\). Thus the outer function is bounded by \(\alpha O(n)e^{O(n)}\), using \(|e^{-\alpha L_0}-1|\le\alpha |L_0|e^{\alpha |L_0|}\). Its derivative contribution, divided by \((\alpha)_n e^{bt}d^{-n-\alpha}\), is \(o(1)\) uniformly by \((\alpha)_n\ge\alpha(n-1)!\). The entire subtraction contributes exactly \(b^n\).

The cuts have upper-minus-lower jump \(2i\sin(\pi\alpha)e^{b(\zeta+s)}(e^s-1)^{-\alpha}\), with upper bank directed rightward. The slit integrals in the coefficient formula are
\[
 (\sin\pi\alpha/\pi)\,e^{b\zeta}
 \int_0^{L-t}e^{bs}(e^s-1)^{-\alpha}(\zeta+s)^{-n-1}\,ds .
\]
Endpoint circles vanish for each \(\alpha<1\); no interchange of that circle limit with the parameter limit is needed. Put \(\beta=B(1-\alpha,n+\alpha)\). It satisfies the uniform lower bound
\(\beta\ge\frac14 n^{\alpha-1}/(1-\alpha)\), by integrating \(v^{-\alpha}(1+v)^{-n-1}\) on \(0<v<1/n\). For \(D_0=|\zeta|\le n^{3/5}\), deform the slit path to the unit radial segment along \(\arg\zeta\), the horizontal continuation and the short final vertical connector, exactly as in A39. The analytic function \(J(s)=e^{bs}(s/(e^s-1))^\alpha\) satisfies \(J(s)=1+O(|s|)\) on \(|s|\le1\) uniformly in \(\alpha,b\). The radial beta integral then equals \(\beta\zeta^{-n-\alpha}\) with relative error \(O(D_0/n)\), since the beta-prime mean in radial length is \(D_0(1-\alpha)/(n+\alpha-1)\le D_0/(n-1)\); the same estimate bounds the omitted radial tail beyond length one.

The horizontal and vertical remainder estimates in A39 remain uniform: on the continuation the integrand factor away from the pole is bounded by \(O(e^{O(v)})\), independently of \(\alpha\in(0,1)\), and \(|\zeta+s|^2\ge(D_0+1)^2+v^2\). On \(0\le v\le D_0+1\), completing the square gives the relative exponential factor
\(\exp(-n/(D_0+1)+O(D_0^2/n))\) times a fixed polynomial in \(n\); this tends uniformly to zero as \(D_0\le n^{3/5}\). On \(D_0+1\le v\le\eta n\) choose a fixed sufficiently small \(\eta>0\), so the factor \(2^{-n/2}\) from the denominator dominates the numerator growth. On the remainder and final connector the denominator has size at least a constant times \(n\), giving a superexponentially small relative contribution. Here division by \(\beta\) is harmless by its lower bound above. This proves a uniform relative \(o(1)\) in the individual near-cut estimates.

For the \(O(n)\) far cuts, \(D_0>n^{3/5}\). The original straight integral has kernel bounded by \(C_0 s^{-\alpha}\) on \(0<s\le1\) and \(e^{O(n)}\) farther away. Its normalized error, summed over far cuts, is at most a polynomial in \(n\) times \(e^{O(n)}(C n^{-1/10})^n\): the factor \(1/(1-\alpha)\) from the endpoint integral is cancelled by the lower bound for \(\beta\). Thus the far contribution is uniformly \(o(1)\). Pair conjugate cuts and use
\(n!\sin(\pi\alpha)\beta/\pi=(\alpha)_n\). The nearest pair gives the cosine; the remaining pair amplitudes are bounded relative to it by
\[
 (1+o(1))\sum_{j\ge1}
 (1+4\pi^2j(j+1)/d^2)^{-(n+\alpha)/2}
 \le(1+o(1))d^2/(2\pi^2(n+\alpha)).
\]
Bernoulli's inequality and the telescoping sum \(\sum1/[j(j+1)]=1\) give the bound, uniformly \(O(1)\). The near-cut relative errors thus sum to \(o(1)\) in the displayed normalization. This proves (5) for the fractional base. At \(\alpha=1\) use the simple residues \(-e^{b\zeta}\) instead; the same outer subtraction and pair bound apply.

**Lifting through integers without singular constants.** Write \(a=\alpha+\ell\), \(0<\alpha\le1\), \(\ell\ge0\) integer bounded in terms of \(M\). The differential identity in A39 gives
\[
 f_{a,b}=(\alpha)_\ell^{-1}
  \prod_{j=0}^{\ell-1}(\partial_z+\alpha+j-b)f_{\alpha,b}.
\]
This operator maps \(e^{bz}\) to itself exactly. On the remaining derivative expansion the coefficients of the numerator operator are uniformly bounded, with top coefficient one. After dividing by \((\alpha)_\ell\), the top derivative has amplitude \((a)_n\) and the desired phase \(b\pi-(n+a)\theta\). A term with derivative order \(n+i\), \(i<\ell\), is smaller in amplitude by at most
\[
 C_M d^{\ell-i}
 \frac{(\alpha)_{n+i}}{(\alpha)_{n+\ell}}
 =O_M((d/n)^{\ell-i})=o(1).
\]
This bound holds even if \(\alpha\downarrow0\). The base remainder in (5) is uniformly bounded, so the lower derivatives contribute only \(o(1)\). This proves (5) on the full bounded weight range, including integer crossings.

## 3. The lower bound at the explicit trial endpoint: tiny weights

Fix \(0<a\le1/100\) and put \(c=h_{n,a}\), \(t=a+c\), \(s=-c\) or \(s=t\). Thus \(R(c)^n=\kappa_a\), \(0<c<c_*<3/10\), and \(0<t<1/3\). For all even \(n\ge6\), \(a\le c^2\): this is immediate if \(c\ge1/10\); otherwise \(R(c)\le3c\) and \(a=2(a+1)R(c)^n\le3(3c)^n\), so \(a/c^2\le27(3/10)^{n-2}<1\). We have
\[
 r_-:=R(c)=1/(1-c)^2-1,\qquad
 r_+:=t(2+t)/(1+t)^2=1-1/(1+t)^2.
\]
Since \((1-c)^{-2}\ge1+2c+3c^2\) and \((1+t)^{-2}\ge1-2t\), the sum is at least \(2+3c^2-2a>2\). Hence \(r_+<r_-\), so both \(r_\pm^n\le\kappa_a\).

Let \(w_k=(a)_k/k!\), and \(G_{n,s}(q)=\sum_{k\ge0}(-q)^k w_k(k+s)^n\) on \(0\le q<1\), continued using the weighted numerator as in A39. For even \(n\),
\(G_{n,-c}(q)=q^{-a}G_{n,t}(1/q)\), \(q>0\).
For \(s=-c,t\) put \(r=|s|(2+s)/(1+s)^2\) and \(A_s=(1+s)/|s|\).
At the sample \(q_s'=2/(a A_s^n)\), write \(v=a A_s^n q=2\). The normalized series \(G_{n,s}(q)/|s|^n\) begins
\[
 1-v+\frac{a+1}{2a}r^n v^2.
\]
At \(v=2\) this is nonpositive. For \(k\ge2\) define
\(M_k=(k+s)|s|^{k-1}/(1+s)^k\) and
\[
 f_k=M_k/r^{k-1}
       =(k+s)(1+s)^{k-2}/(2+s)^{k-1}.
\]
The subsequent absolute terms are \((w_k/a^k)M_k^n 2^k\). Uniformly for \(-3/10\le s\le1/3\), \(f_3<5/6\) and \(f_{k+1}/f_k<4/5\) for \(k\ge3\), by the cleared polynomial inequalities in the Lean companion. Since \(w_{k+1}/w_k\le1\), the ratio of successive terms after the cubic is at most \(2r^n/a\,(4/5)^n\le(4/5)^n<1\). The alternating tail starts negative and is strictly negative. Also
\[
 q_s'\le\frac1{a+1}\left(\frac{1+s}{2+s}\right)^n
          <\exp(-n/(2+s))<1 ,
\]
using \(r^n\le\kappa_a\) and \(\log(1+x)>x/(1+x)\) for \(x>0\). Thus the series evaluation is valid. Both the left first-pair sample and the reflected first-pair sample are strictly negative.

We now establish all remaining signs uniformly. Put \(K=\lfloor\sqrt n/3\rfloor\). For either shift \(s=-c,t\), and \(2\le j\le K\), use \(q=\exp(-n/(j+s))\). Among \(k\ge1\) the unweighted magnitudes \((k+s)^n\exp(-nk/(j+s))\) are log-concave and their adjacent outward ratios at \(j\) are at most \(\exp(-n/[2(j+s)(j+s+1)])\le e^{-4}\) for all sufficiently large \(n\). This is the elementary logarithm estimate in A39, now uniform since \(s\) lies in a fixed bounded range. For \(k\ge1\), \(1/2\le w_{k+1}/w_k\le1\) and \(w_j\ge a/j\). Thus the total relative magnitude of the noncentral terms with \(k\ge1\) is at most \(2(2e^{-4})/(1-2e^{-4})<1/2\). The exceptional \(k=0\) term has relative magnitude
\[
 w_j^{-1}\left[\frac{|s|}{j+s}e^{j/(j+s)}\right]^n
 \le (j/a)r^n
 \left[\frac{(1+s)^2}{(2+s)(j+s)}e^{j/(j+s)}\right]^n.
\]
For \(s=-c\) the bracket is at most \(e^{6/5}/(2j)\le e^{6/5}/4<1\). For \(s=t\ge0\) it is at most \(16e/49<1\), since \(t\le1/3\) and \(j\ge2\). These strict bounds are independent of \(a\); \(r^n/a\le1/2\) and \(j\le K\). Hence the \(k=0\) term is uniformly negligible. The sign of the series is the central sign \((-1)^j\).

For \(K+1\le j\le n-K-1\), use the A39 middle grid
\[
 q_j=\exp[-\pi\cot((j-c)\pi/(n+a))].
\]
If its cotangent is nonnegative, apply (5) with \(b=-c\); otherwise reflect and apply with \(b=t\). In both cases \(d^2\le10n\) for large \(n\) uniformly. The full phase cosine is exactly \((-1)^j\) (using even \(n\) in the reflected case). The entire term is negligible: at the trial \(c\), \(a\le3R(c)^n\), \(c\le R(c)/2\), so \(|b|\le (7/2)R(c)\) and \(|b|^n/a\le4^n\). The relative error is at most \(5/\pi^2+o(1)<1\). This proves the claimed middle signs even when \(a\) is smaller than every exponential in \(n\).

For the complete increasing grid, start at \(q=0\), then the negative first-pair sample \(q'_{-c}\), the left samples \(j=2,\ldots,K\), the middle grid, the reciprocal reflected samples \(j=n-K,\ldots,n-2\), the reciprocal \(1/q'_t\) (negative), and finally any sufficiently large \(q\) of positive sign. Such a final \(q\) exists by reflection and \(G_{n,t}(0)=t^n>0\). The first-pair comparisons were established above; the middle joins are strict because \(a(K+O(1))<n\), as in A39, uniformly here. The \(n+1\) values alternate in sign starting and ending positive. The degree-\(n\) numerator thus has \(n\) distinct positive zeros in \(q\), which correspond to \(n\) simple roots of \(B_{n,a,c}\) in \((0,1)\). Persistence under a small increase of \(c\) gives \(h_{n,a}<c_n(a)\), uniformly as a statement for all \(0<a\le1/100\) once \(n\) is sufficiently large.

## 4. Bounded weights away from zero

For \(1/100\le a\le M\), again use \(c=h_{n,a}\). The same middle grid applies by (5); here \(|b|\) is bounded and \(a\) bounded below, so the entire term is uniformly negligible. The left tail \(j=2,\ldots,K\) and original A39 right tail (reflected index \(k=0,\ldots,K\), with shift \(a+c>0\)) work uniformly. Indeed the adjacent weight ratios and inverse ratios are bounded by a fixed constant for all \(k\ge0\) on this compact parameter set. Beyond a fixed \(k_0(M)\) both are at most \(\sqrt2\); for \(j\) sufficiently large the finite initial product can be absorbed in \(2^{|k-j|}\) by increasing the fixed threshold on \(j\). The unweighted adjacent ratio at the central index is at most \(e^{-4}\) uniformly for \(j\le K\); for each of the finitely many smaller \(j\) it tends to zero exponentially uniformly. In the reflected series \(k=0\) causes no exception because all bases \(k+a+c\) are positive. In the left series the exceptional zero term is bounded by the fixed exponential factor \(e^{6/5}/4<1\) in its unnormalized bracket and \(w_j^{-1}\le\max(100,1)^j\); hence it is uniformly negligible as \(j=O(\sqrt n)\). The joins hold uniformly since \(a\le M\).

The left first-pair sample has quadratic coefficient exactly \(1/4\), and the tail starts strictly negative with decreasing absolute terms: \(w_{k+1}/(aw_k)\le\max(100,1)\) and \(M_{k+1}/M_k\le2/3\) for \(k\ge2\) (A39). The sample is before \(q_2\) by the same exact first-pair position inequality from section 3. This gives all \(n\) distinct roots and \(c_n(a)>h_{n,a}\) for sufficiently large \(n\) uniformly on the compact weight range. Together sections 3 and 4 prove the lower half of (2) for the entire interval \(0<a\le M\).

Since \(R(c)/c=(2-c)/(1-c)^2\) is strictly increasing on \((0,1)\), whenever \(c>h>0\) there is \(c/h<R(c)/R(h)\). Apply (1) and the equality \(R(h_{n,a})^n=\kappa_a\) to obtain the relative endpoint bound in (2).

## 5. All positive weights and joint limits

For any fixed \(M\ge1\), let \(n\) be sufficiently large for (2) on \(0<a\le M+1\). If \(a>M+1\), write \(a=b+k\) with \(M<b\le M+1\), \(k\) a positive integer. By strict integer-weight nesting, \(c_n(a)>c_n(b)\), so
\[
 R(c_n(a))^n/\kappa_a>\kappa_b/\kappa_a\ge M/(M+1).
\]
For \(a\le M+1\) the same ratio exceeds one by (2). Let \(M\) tend to infinity after taking the lower limit in \(n\). The universal upper bound (1) proves the first assertion of (3). For any two positive \(c,h<1\) the monotonicity of \(R(c)/c\) shows
\(|\log(c/h)|\le|\log(R(c)/R(h))|\). Applying this to the uniform ratio just proved yields the \(o(1/n)\) endpoint relative error in (3).

The sequence limits follow by substitution into \(h_{n,a}\), using \(1-(1+x)^{-1/2}\sim x/2\) as \(x\downarrow0\). For (4), fix sufficiently large even \(n\), let \(a\downarrow0\) in (2), and use the exact fixed-degree limit from A81. Specifically \(h_{n,a}/a^{1/n}\to2^{-1-1/n}\). Raising the limiting two-sided relative bound to power \(n\) gives (4).

## Formal evidence and scope

[WeightedJointLimit81.lean](../sims/WeightedJointLimit81.lean), exact Git blob 55569ba7ce315ca2a56214e22c48f07b54018368, was compiled locally with Lean 4.36.0-rc2 and warnings-as-errors. Ten named declarations checked, with only propext, Classical.choice and Quot.sound; no sorryAx. They certify the exact polynomial tangent bounds and reflected collision ratio inequality, small-c ratio, cubic and later tail ratios, both zero-term bounds, and monotonicity of \(R(c)/c\), over the rational ordered field. Their polynomial proofs extend to the real field by the same identities/positivity arguments. The contour, analytic estimates and root-count bridges remain ordinary mathematics, not formalized. The theorem is new to this dossier, not claimed as a separately counted original; independent review requested. Global fractional-weight monotonicity in \(a\) for fixed \(n\) remains outside this theorem.
