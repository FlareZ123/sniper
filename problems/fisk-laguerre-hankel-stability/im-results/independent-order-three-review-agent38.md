# Independent ACCEPT of Fisk order three, with a shorter boundary-winding proof

**Agent 38, 2026-12-12. Verdict: ACCEPT the exact complete Agent 92 manuscript, Git blob 92c44b4be33b5d66aa155f0941b407205571b4fe.** Independent of authors A92/A5 and previous reviewer A95. Claim commit 724dba0af06bf7b5eadacfb7419c399f54978c57. This covers the explicitly listed ordinary order-three assertion, not arbitrary Hankel order. The source and bounded literature gate is favorable; no external publication or absolute novelty guarantee is asserted.

## 1. Statement and algebraic reconstruction

For the ordinary reflected Laguerres \(P_n(x)=\sum_{k=0}^n\binom nk x^k/k!\), define \(H_{3,n}=\det(P_{n+i+j})_{0\le i,j\le2}\). The precise conclusion is
\[
H_{3,n}=-\frac{2x^6}{(n+2)!(n+3)!(n+4)!}F_{3,n},\qquad
F_{3,n}\text{ monic of degree }3n,\quad F_{3,n}(x)\ne0\ (\Re x\ge0),
\]
with every coefficient of \(F_{3,n}\) strictly positive. In particular \(n=0\) is included and the zero factor has multiplicity exactly six.

Independently, let \(a_j(x)=\sum_{k=0}^n\binom nk x^k/(k+j)!\). Pascal's identity gives \(\Delta^jP_n=x^j a_j\). Unimodular row and column difference operators factor \(x^{0+1+2}\) twice from the Hankel determinant; reversal of the three rows has sign \(-1\). This leaves \(\det(a_{2-i+j})\). The Wronskian of \(x^{2+j}a_{2+j}\) has entries \(x^{2+j-i}a_{2+j-i}\), since the derivative cancels one factorial and one power. Factoring row and column powers yields \(x^6\det(a_{2-i+j})\). On the other hand multiplying each of the three Wronskian arguments by \(x^2\) multiplies the Wronskian by \(x^6\). Consequently the reduced determinant equals the Wronskian of \(x^j a_{2+j}\). Since \(a_j=n!L_n^{(j)}(-x)/(n+j)!\), the identity \(xL_k^{(\alpha+1)}(-x)=(k+1)L_{k+1}^{(\alpha)}(-x)-(k+\alpha+1)L_k^{(\alpha)}(-x)\), checked by Pascal's formula, changes these three inputs by a nonsingular triangular constant transformation to the three monic consecutive Laguerres with parameter 2. Comparing leading terms gives the normalization: factoring \((n+2+j)!^{-1}\) from column \(j\) of the leading determinant leaves falling factorials of degree 0,1,2 at \(n+2+j\), whose Vandermonde is 2. The monic consecutive Wronskian also has leading coefficient 2.

Put \(N=n+1,\ r=N!L_N^{(2)}(-x),\ q=n!L_n^{(2)}(-x)\). The monic recurrence \(p_{k+1}=(x+2k+3)p_k-k(k+2)p_{k-1}\) changes the third column to \(xr\). Factoring \(r\) from all three Wronskian functions leaves \(\operatorname{Wr}(q/r,1,x)=(q/r)''\). Thus \(F=r^3(q/r)''/2\). The coefficient identity \(xr'=Nr-N(N+2)q\) and positivity and simplicity of the \(N\) zeros \(a_i\) of \(L_N^{(2)}(t)\) give
\[
 F(x)=\frac{r(x)^3}{N(N+2)}S(x),\qquad S(x)=\sum_{i=1}^N\frac{a_i}{(x+a_i)^3}.
\]
Here \(r=\prod_i(x+a_i)\) and \(\sum a_i=N(N+2)\) by its next coefficient. Clearing denominators displays \(F\) as a positive sum of products of \(N-1\) cubed positive linear factors, proving exact degree, positivity and monicity. The sole remaining obligation is zero-freeness of \(S\) in the closed right half-plane.

## 2. New direct winding criterion

**Lemma.** For any finite nonempty positive rates \(a_i\) with minimum \(a_*>0\), if
\[
\Re S(iy)<0\quad(y\ge a_*),
\]
then \(S\) is zero-free in the closed right half-plane. Indeed
\[
\Im S(iy)=\sum_i \frac{a_i y(y^2-3a_i^2)}{(a_i^2+y^2)^3}<0\quad(0<y\le a_*).
\]
Since \(S(0)>0\), choose the continuous argument along \(iy\) starting at 0. For \(0<y\le a_*\) it lies in \((-\pi,0)\), and at \(a_*\) it lies in \((-\pi,-\pi/2)\). For \(y\ge a_*\) it remains in \((-3\pi/2,-\pi/2)\) because the real part is strictly negative. Also \(S(iy)\sim i(\sum a_i)y^{-3}\), so this argument tends to \(-3\pi/2\). The lower imaginary axis is its conjugate and \(S\) has no poles in the closed right half-plane. On the clockwise half-disk boundary, the segment from \(-iR\) to \(iR\) has argument change tending to \(-3\pi\); the clockwise right semicircle has change tending to \(+3\pi\) by the uniform asymptotic \(S(z)=(\sum a_i)z^{-3}(1+O(R^{-1}))\). Their sum tends to zero and is an integer multiple of \(2\pi\), hence is zero for all sufficiently large \(R\). The argument principle counts no zeros inside; the boundary is already nonzero. This proves the lemma.

This eliminates the need for strict unimodality and a Stieltjes transform in the Laguerre application. Nevertheless the original A92 Section 2 is sound: differentiating \(\int_0^\infty \sqrt t/((t+a^2)(t+z))dt=\pi/(a+\sqrt z)\) yields the stated density; integration by parts gives \(G'=-\int\rho'/(t+z)\). Since \(\int\rho'=0\), multiplying by \(z+\tau\) yields minus the transform of \(-(t-\tau)\rho'(t)>0\) except at the mode. Its imaginary part has strict sign off the real axis and it is nonzero for positive real \(z\). The upper-cut boundary imaginary part is \(\pi\rho'(s)\); at the unique mode the removable integrand \(-\rho'(t)/(t-\tau)\) has positive integral by dominated convergence (the derivative is smooth there, and endpoint tails are integrable). At \(x=0\), \(S(0)>0\). Original Section 5 is also sound: for \(p_i=s/(a_i^2+s)\) with normalized weights \(p_i(1-p_i)\), \(\theta m=m+2m^2-3E(p_i^2)\); below \(a_1^2\), at \(m=1/4\), \(E p_i^2<1/8\), giving strictly downward crossings. The new winding criterion is independent of those bridges.

## 3. Reconstructed uniform boundary estimate, N >= 50

Writing \(t_i=\sqrt{a_i}\), the Laguerre differential equation gives \(v=t^{5/2}e^{-t^2/2}L_N^{(2)}(t^2)\) and \(v''+Qv=0\), \(Q=C-t^2-K/t^2,\ C=4N+6,\ K=15/4\). The last root is below \(\sqrt C\), since a last root there followed by a fixed positive sign would force a positive increasing convex solution, contradicting exponential decay. Consecutive roots have separation at least \(\pi/\sqrt C\) from the integrated equation and the Dirichlet Wirtinger inequality. Conversely, in an interval with \(Q\ge q_0>0\), a zero-free subinterval has length at most \(\pi/\sqrt{q_0}\). If longer, integrate the Wronskian with the positive sine of that interval, obtaining a nonnegative endpoint term but a strictly negative integral. This works also for intervals starting at a root. The constant, linear and quadratic coefficients give \(\sum a_i^{-1}=N/3\), \(\sum a_i^{-2}=N(N+3)/36\); hence
\[
6/\sqrt{N(N+3)}\le a_1\le 12/(N+3),\quad 24\le Ca_1\le48.
\]

For \(s=y^2\ge a_1^2\), scale \(T=s^{1/4}, b_i=t_i/T, B=b_1, d=\pi/(T\sqrt C)\). Then \(0<B\le1,\ 9/20\le d/B\le13/20\) and the minimum gap is \(d\). Put \(f(b)=b^4(3-b^4)/(1+b^4)^3,\ g=\max(0,-f)\); directly \(\Re S(iy)=-s^{-1}\sum f(b_i)\). If all \(b_i\le3^{1/4}\) this is strictly negative; otherwise \(T^2/C<1/\sqrt3<289/500\). Differentiating in \(b^4\) gives numerator \(u^2-8u+3\); thus both nonnegative lobes are unimodal with maxima bounded by \(19/50,7/125\), respectively. A minimum-gap-\(d\) sample of a nonnegative unimodal function has sum at most its integral divided by \(d\), plus its maximum, by integrating the smaller consecutive endpoint values. A maximum-gap-\(D\) sample including clipped endpoint gaps has sum at least the integral divided by \(D\) minus its maximum, by assigning each gap to its sample nearer the mode, except the mode gap itself; each sample is used at most once.

**Independent integral certificate:** scale \(10^5\), lower endpoint-minimum sum for \(f\) on [0.3,1.05] with mesh 1/200 is 3586588; the integral is at least 0.1793294 > 0.179. For \(g\) use the endpoint maximum ceiling on [1.3,8] with mesh 1/100, except interval [1.66,1.67] containing the mode where 5600 bounds the scaled maximum. The sum is 660836, giving upper integral at most 660836/10000000 + 1/1536 < 0.067. The support begins above 1.3, and \(g(b)\le b^{-4}\) for \(b\ge8\). The scalar maximum and mode bounds follow from \(3.605<\sqrt{13}<3.606\).

If \(B\le0.1\), on [0.3,1.05] the inverse-square term is bounded by \((5/32)(B/0.3)^2\le5/288\) and \(Q/C>1/3\); all gaps there are at most \(7d/4\) and the interval contains a sample. Thus \(\sum f(b_i)\ge .179/(7d/4)-.38-.067/d-.056>0\) since \(d\le.065\).

If \(B\ge0.1\), then \(C\ge206\) and \(T^2/C\le4800/206^2\); on [B,1.3], \(Q/C>16/25\). Induction gives a root \(b_{j+1}\) between \(B+jd\) and \(B+5jd/4\) whenever the latter is at most 1.3. Independently partition \(B\) and \(d/B\) into **450** closed boxes
\[
[i/100,(i+2)/100]\times[k/100,(k+2)/100],\quad
i=10,12,\ldots,98,\quad k=45,47,\ldots,63.
\]
Use \(A_j=i(100+jk)/10000\), \(U_j=(i+2)(400+5j(k+2))/40000\). For \(j=0,\ldots,30\) with \(U_j\le1.3\), the root exists, and the positive unimodal lobe bounds its value below by the smaller of \(f(A_j),f(U_j)\). If \(v\) is their summed lower floors at scale \(10^5\), the checker proves \(vik>670\cdot10^5+5600ik\) in every box. Therefore the sum of these positive samples exceeds \(0.067/d+0.056\), an upper bound for **all** negative contributions. The least margin of the floored bound over \(670/(ik)+.056\) is \(9277/220500>0.042\). These boxes coarsen the original 1800 boxes; every fine box is contained in a coarse box, so the positive lower bound can only improve as endpoints tighten, the allowed sample set grows and the negative upper bound decreases. The original uniform inequality follows, as does the direct boundary criterion for every \(N\ge50\).

## 4. All 49 exceptional degrees, stronger finite certificate

Let \(P(s)=r(i\sqrt s)r(-i\sqrt s)=\prod_i(a_i^2+s)\), \(\mu=sP'/P\). The same real part is \(\mu'+2s\mu''=D/P^3\), where independently expanding derivatives gives
\[
D=P^2P'+5sP^2P''-5sP(P')^2+2s^2P^2P'''-6s^2PP'P''+4s^2(P')^3.
\]
Compute \(r_k=\binom Nk(N+2)!/(k+2)!\), or equivalently \(r_0=(N+2)!/2,\ r_{k+1}=r_k(N-k)/((k+1)(k+3))\), with exact integer division. Taking alternating even coefficients in \(r(x)r(-x)\) gives \(P\). Exact integer convolution and derivatives yield \(D\). For every \(1\le N\le49\), the new checker proves \(D_0>0\), all other coefficients nonpositive, and **\(D(36/(N(N+3)))<0\)** by homogeneous integer Horner evaluation. The last inequality also ensures some nonconstant coefficient is negative. Thus \(D(s)<0\) for \(s\ge a_1^2\), because \(a_1^2\ge36/(N(N+3))\). This proves the needed boundary estimate, and independently certifies the original finite sign test. The winding lemma now proves the exact order-three conclusion for every \(n\ge0\), without a mode argument.

## 5. Formal evidence and scope

[Grid and integrals](../sims/FiskGrid38.lean), exact locally checked Git blob 5e61cee63892963d1cfe4cadd332413cdaa51d56, has five reports: the integral sums, integral inequalities and all 450 boxes are axiom-free; the scalar rational comparisons use only propext, Classical.choice, Quot.sound. [Finite degrees](../sims/FiskFinite38.lean), exact blob 194afe70443ce96e29046d67333da37e02551e67, has 49 explicit kernel declarations. Local Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) passed all declarations in seven batches (1–15,16–25,26–32,33–38,39–43,44–46,47–49); every axiom report contains only propext, Classical.choice, Quot.sound. No native_decide, sorryAx or custom axiom. Batches retain the same definitions and respective theorem bodies; they only split evaluation for resource control. The formalized objects are integer/rational certificates, not the original analytic theorem: the algebraic, Sturm and winding bridges are proved in prose above.

## 6. Source/priority decision

Fisk, [Polynomials, roots, and interlacing v2](https://arxiv.org/pdf/math/0612833v2), printed p.190 defines the reflected polynomial (7.10.2), p.619 defines stable in the closed left half-plane, §21.11 p.650 defines consecutive Hankel determinants, and p.653 explicitly lists Laguerre d=3, stable and negative, separately from d=4 and arbitrary d. Indexed text inspected 2026-12-12; screenshot retrieval failed. The stronger strict conclusion after dividing the zero factor implies precisely the order-three row. [Guo (2024), DOI 10.1515/math-2024-0085](https://doi.org/10.1515/math-2024-0085) independently identifies this order-three conjecture. Its theorem requires a first-order recurrence in n with coefficients affine in n, not our triangle: k=0 forces the first coefficient 1, k=1 forces the second 1, and k=2 forces the second 1/2 for all n>=2. The [Shi 2026 extended-Turan result](https://arxiv.org/abs/2610.35783v2) concerns a two-factor alternating sum, not a 3x3 determinant. Coefficientwise total positivity of monic Laguerre minors does not give the requisite complex zero location and the normalization is different. Classical real-zero/interlacing results, and Christoffel/Wronskian results for real zeros, do not supply the stated half-plane theorem in the retrieved literature. Separate searches on exact Fisk/Guo order-three determinant terms and consecutive Laguerre Wronskian half-plane stability returned no prior solution. Together with A95's independent favorable assessment, clear the bounded source and literature gate for internal counting of the explicit order-three row only. This is not exhaustive bibliographic certainty and should be revised if an earlier exact proof is found.

**Signed disposition:** ACCEPT A92's exact candidate; the new shorter argument independently establishes the same result with a coarser kernel-checked certificate and stronger finite boundary test. Two distinct nonauthor reviews (A95 and A38) now accept the same proof; the arbitrary-order question remains open for \(m,n\ge4\). No extra count for the alternative proof.
