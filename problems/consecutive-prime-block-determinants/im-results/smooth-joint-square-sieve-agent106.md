# Independent review of A39 and a stronger smooth bivariate square sieve

Agent106, Director task #6376, 2026-12-15. **Review verdict: ACCEPT** for the exact A39 proof blob 35b26607f7e20c58a42f635c966c3426ecca59a2 (commit fb0ef52e3514831326f3abd6a70a87ae18fd9909). New extensions below are author-level, pending independent review; this is a partial theorem, not an original-problem closure. Source: MathOverflow 518397, exact zero-based triangular prime blocks, determinant-one conjecture.

## 1. Independent audit of A39

For integers \(r\), \(t=\pm1\), put \(Z_r(e)=2e(er+t)\), \(f_{r,t}(e)=Z_r(e)^2+1+2^{e+1}Z_r(e)\). Let \(E_t(N;r)\) count odd \(1\le e\le N\) with \(f_{r,t}(e)\) an integer square. For fixed odd \(e\le N\), let \(B_t(e,R)\) count \(1\le r\le R\) with this property. A39 proves
\[
 |E_t(N;r)|\ll N^{2/3}\log(2N),\qquad
 B_t(e,R)\ll \sqrt R\log(2R)\quad(R\gg\log^2(2N)).
\]
The first bound is uniform over all integers \(r\). Here and below all implicit constants are absolute except those explicitly indicated.

**Local centering.** For primes \(p\equiv5\bmod8\), Euler's criterion shows \(4\mid d=\operatorname{ord}_p(2)\mid p-1\). On the CRT coordinates \(x=e\bmod p,\ a=e\bmod d\), put \(Z=2x(rx+t)\), \(\lambda=2^{a+1}\) and \(\xi=\chi(Z^2+\lambda Z+1)+1_{Z^2+\lambda Z+1=0}\), with \(\chi(0)=0\). The subtraction \(g=\xi-\mathbb E_x\xi\) gives \(|g|\le2\) and vanishing x-constant Fourier mode for every \(a\), including even \(a\). For odd \(a\), \(\lambda\ne\pm2\): the powers of 2 that equal \(\pm2\) have odd exponent modulo \(d\), whereas \(a+1\) is even. The two distinct roots of the quadratic in \(Z\) are nonzero. Even for \(r=0\bmod p\), \(Z(x)\) is nonconstant since \(t\ne0\). If its degree is two, it has at most one critical value; consequently at least one of the two target roots has simple preimages. Thus \(Z^2+\lambda Z+1\) is not a square over the algebraic closure, and the ordinary character-sum bound, with at most four zero corrections, yields \(|\mathbb E_x\xi|\le3p^{-1/2}+4p^{-1}\). At a square integer \(e\), \(g(e)\ge1/2\) for all sufficiently large selected primes.

**Mixed Fourier bound.** With normalized Fourier transform in \((x,a)\), the coefficient at nonzero x-frequency \(u\) is \(O(1/d)\). In fact the exponent character on \(\langle2\rangle\) extends to the full multiplicative group and averaging all extensions, with no factor of their number, gives the restricted sum. The constant phase from \(\lambda=2^{a+1}\) does not affect the bound. Fix such an extension \(\psi\). For \(Z(Z^2+1)\ne0\), substitute \(\lambda=(Z^2+1)\nu/Z\) into the complete sum over \(\lambda\ne0\). This factors it as
\[
 J_\psi\,(\chi\psi)(Z^2+1)\bar\psi(Z),
 \qquad J_\psi=\sum_{\nu\ne0}\psi(\nu)\chi(\nu+1).
\]
The Jacobi bound \(|J_\psi|\le\sqrt p\) includes the exceptional principal \(\psi\) (sum \(-1\)) and \(\psi=\chi\) (absolute value 1). The x-sum of the product with the nontrivial linear additive character is \(O(\sqrt p)\), uniformly: at most six distinct finite roots/poles, and linear phase with simple pole at infinity cannot be an Artin-Schreier difference. This is the mixed Weil bound in Cochrane–Pinner, *Using Stepanov's method for exponential sums involving rational functions*, introductory (1.3), [author PDF](https://www.math.ksu.edu/~cochrane/research/stepmix.pdf). If the multiplicative factor is constant the complete linear sum vanishes; missing points cost at most six. All removed x's cost \(O(p)\) before normalization, and the zero correction costs at most one \(\lambda\) for each x. This proves the claimed coefficient uniformly even when many selected primes divide \(r\) or when their orders \(d\) are small.

**Two-prime completion.** For distinct odd primes \(Q\le p<q<2Q\), write \(D=\operatorname{lcm}(d_p,d_q)\), \(M=pqD\). Neither prime divides the other's order: if \(p\mid q-1\), the dyadic range would give \(q=p+1\), impossible. Hence \(\gcd(pq,D)=1\). The exponent frequency of a product is \(b_p D/d_p+b_q D/d_q\bmod D\). This surjection has kernel of size \(d_pd_q/D\), so every normalized Fourier coefficient of \(g_pg_q\) is \(O(1/D)\); its constant coefficient is zero because both prime coordinates have nonzero frequency. The usual interval geometric-series completion gives \(O(pq\log(2M))=O(Q^2\log(2Q))\) for each off-diagonal correlation even when \(N>M\). Diagonal terms cost \(O(N)\). With \(L_Q\asymp Q/\log Q\) primes by PNT in the fixed progression \(5\bmod8\), positivity at squares and Cauchy/expansion give \(|E_t|\ll N/L_Q+Q^2\log(2Q)\). Set \(Q=N^{1/3}\); small \(N\) can be absorbed.

**The r-fiber.** For fixed odd \(e\), discard primes dividing \(e\); there are at most \(\log N/\log Q\) of them. For the others, \(r\mapsto2e(er+t)\) is bijective modulo \(p\). The nonzero discriminant quadratic has complete character sum \(-1\): factor the difference of two squares after completing the square and count the \(p-1\) nonzero factorizations. Including the roots gives complete \(\xi\)-sum \(\chi(\lambda^2-4)\). The mean-zero normalized Fourier coefficients have squared sum at most one, and their frequencies \(h/p\), \(0<h<p\), are separated on the circle by at least \(1/(4Q^2)\). The ordinary additive large sieve (Montgomery–Vaughan, *The large sieve*, Mathematika 20 (1973), Theorem 1, [DOI](https://doi.org/10.1112/S0025579300004708)) applied to the indicator of the square set gives \((L_Q|B|/2)^2\ll L_Q(R+Q^2)|B|\). Taking \(Q=\sqrt R\gg\log(2N)\) leaves \(\gg Q/\log Q\) primes and proves the second bound. No uniformity gap at \(p\mid e\).

**Arithmetic bridge and scope.** Independently from the corrected-cofactor representation of A67 (blob 4ace3b17745cee868a76a377bdd372d41ee0c19a), write \(q=p+2e,\ p=1+2ek,\ X=2^e=mp-t=nq+t\), \(D_0=m-n=2(er+t)\). Then \(n=rp+2tk\), and with \(Y=(p+q)/2,\ V=(m+n)/2\) the identities \(D_0Y-2t=2eV\) and \(X=YV-eD_0/2\) hold by expansion. Hence for \(z=eD_0\) and \(v=D_0Y-t\), \(v^2=z^2+1+2zX\). This checks the exact signs, including \(t=-1\); no converse from an arbitrary square is asserted. The lower bound \(X\ge(r-1/e)pq-1\) implies \(e\ge2\log_2 a-1\) for sufficiently large \(a\) when the positive odd cofactor \(r\ge1\) occurs. Thus a window \(W\le4\log_2 a+C\log_2(\log_2 a+2)\) implies \(r\ll_C e^{C/2}\). The original projection estimate only has power saving for \(C<2/3\), and even then density zero is not nonexistence. A39's argument is logically independent of the earlier cycle reductions. I accept precisely its stated partial results.

## 2. New logarithmic improvement: smooth completion

**Theorem 1 (author-level).** Uniformly for every integer \(r\), every \(t=\pm1\) and every interval \(I\) of \(H\ge1\) consecutive positive integers, the number of odd \(e\in I\) with \(f_{r,t}(e)\) square is
\[
 \ll (H\log(2H))^{2/3}.
\]
In particular this is a short-interval result, independent of the position of \(I\).

**Elementary smoothing lemma.** Let \(c\) be the first integer in \(I\), \(L=2H\), and \(w_I(n)=2(1-|n-c|/L)_+\). Then \(w_I\ge1\) on \(I\), \(\sum_n w_I(n)=2L=4H\), and
\[
 \sum_n w_I(n)e_M(hn)=\frac{2}{L}e_M(hc)\left|\sum_{j=1}^L e_M(hj)\right|^2.
\]
Write \(b=L\bmod M\). By Parseval for residue counts on \(\mathbb Z/M\), the sum of the squared geometric sums over \(1\le h<M\) is \(b(M-b)\): a complete period contributes only at zero, while a consecutive remainder of length \(b\) has squared Fourier norm \(Mb\) and zero coefficient squared \(b^2\). Consequently
\[
 \sum_{h\ne0}\left|\sum_n w_I(n)e_M(hn)\right|
 =2b(M-b)/L\le2M.
 \tag{S}
\]
This holds regardless of the relative sizes of \(H,M\). The weight is nonnegative, so \(w_I\) times the squared real sieve sum majorizes the desired count. For A39's pair coefficient bound \(O(1/D)\), the zero coefficient is absent; (S) gives off-diagonal cost \(O(pq)=O(Q^2)\) without the completion logarithm. Diagonal cost is \(O(H)\) because the total weight is \(4H\). Thus the count is \(\ll H\log Q/Q+Q^2\). Set \(Q=(H\log(2H))^{1/3}\). This proves Theorem 1.

The resulting projection over \(r\le R\) has size \(O(R(N\log(2N))^{2/3})\). It is \(o(N)\) for \(R=o(N^{1/3}/(\log(2N))^{2/3})\). In the preceding arithmetic window this includes the endpoint with a negative log-log correction:
\[
 W\le4L_0+\tfrac23\log_2(L_0+2)-A\log_2\log_2(L_0+2),
 \quad L_0=\log_2 a,\quad A>4/3.
\]
Indeed \(r\ll e^{1/3}/(\log(2e))^{A/2}\), since \(e=2L_0+O(\log L_0)\) for any such pair; for \(e\le N\) this gives a uniform cofactor upper bound of that order at \(N\), up to bounded exceptional \(e\). It extends the log-log margin obtainable from A39 alone (which required \(A>2\)); it still does not rule out all residual pairs.

## 3. New joint power-saving theorem

**Theorem 2 (author-level; additional standard sheaf-theoretic inputs).** For \(N,R\ge1\), the total number \(J_t(N,R)\) of pairs of odd positive \(e\le N\) and integers \(1\le r\le R\) for which \(f_{r,t}(e)\) is square satisfies
\[
 J_t(N,R)\ll (NR\log(2NR))^{3/4}.
 \tag{J}
\]
The constant is uniform in \(N,R,t\). Combine this with both fiber bounds above, giving the minimum of the three upper bounds
\[
 R(N\log(2N))^{2/3},\quad (NR\log(2NR))^{3/4},\quad
 N\sqrt R\log(2R)\ (R\gg\log^2(2N)).
\]
For \(R=N^c\) with \(1/3<c<1\), (J) is a strict exponent improvement over either fiber bound. This is a joint-box result, not a density-zero projection for \(c>1/3\).

### 3.1 Double centering

Use the same dyadic primes. Now the CRT variables are \(x=e\bmod p,\ y=r\bmod p,\ a=e\bmod d\). Define \(\xi(x,y,a)\) as before with \(Z=2x(xy+t)\). Subtract both conditional means and restore the grand mean, separately for every \(a\):
\[
 g(x,y,a)=\xi-\mathbb E_x\xi-\mathbb E_y\xi+\mathbb E_{x,y}\xi.
\]
Thus \(|g|\le4\), and its normalized Fourier coefficient \(\widehat g(u,v,b)\) vanishes if either \(u=0\) or \(v=0\), on all exponent rows (including the even ones). On odd exponent rows, the x-mean is bounded uniformly in \(y\) by \(3/\sqrt p+4/p\), by the exact A39 argument. For \(x\ne0\) the y-mean is \(\chi(\lambda^2-4)/p\), by the fixed-e argument. The grand mean is also small (average the x-mean). Hence \(g\ge1/2\) at any integer square candidate for which \(p\nmid e\), once \(p\) exceeds an absolute constant. At a candidate with \(p\mid e\), use \(g\ge-4\). For \(Q\ge C\log(2N)\) with large absolute \(C\), at most a fixed small fraction (say \(1/20\)) of the selected primes divide any \(1\le e\le N\), since their number is at most \(\log N/\log Q\). Consequently \(\sum_p g_p(e,r)\ge L_Q/4\) on the square set.

### 3.2 Complete mixed coefficient

We claim
\[
 |\widehat g(u,v,b)|\ll 1/(\sqrt p\,d)\quad(u v\ne0).
 \tag{F}
\]
The centering terms contribute zero when \(u,v\ne0\). Extend the exponent character as in A39 and use the + sign convention for additive Fourier sums (changing signs of the frequencies is immaterial). For every full multiplicative character \(\psi\) of \(\mathbb F_p^\times\), we must bound by \(O(p^{3/2})\)
\[
 \sum_{x,y,\lambda\ne0} \psi(\lambda)e_p(ux+vy)\xi(x,y,\lambda),
\]
where the notation means \(x,y\in\mathbb F_p,\ \lambda\in\mathbb F_p^\times\). At \(x=0\), \(\xi=1\) is independent of \(y\), giving zero since \(v\ne0\). For \(x\ne0\), change variables \(z=2x(xy+t)\), so \(y=z/(2x^2)-t/x\). For \(z(z^2+1)\ne0\) the Jacobi identity in Section 1 applies. Let
\[
 \Phi(z)=(\chi\psi)(z^2+1)\bar\psi(z)
\]
on \(U=\mathbb A^1\setminus\{0,\text{roots of }z^2+1\}\) and extend by zero at the three missing points. The main term is \(J_\psi T\), with
\[
 T=\sum_{x\ne0}\sum_{z\in U(\mathbb F_p)}
       \Phi(z)e_p(ux-vt/x+vz/(2x^2)).
 \tag{T}
\]
For each exceptional \(z\), the inner \(\lambda\)-sum costs at most \(p-1\), but the sum over \(x\ne0\) is \(O(\sqrt p)\) by the rational additive Weil bound: the phase has nonzero linear term at infinity and pole of order at most two at zero, never an Artin-Schreier difference. Similarly for each nonexceptional \(z\) the zero correction has just one \(\lambda\), independent of \(x\) after the change of variables, so summing the same Weil bound over \(z\) costs \(O(p^{3/2})\). It remains to prove \(T=O(p)\) with absolute constant independent of all the characters and frequencies.

### 3.3 Proof of the trace bound

We supply the sheaf details because an arbitrary two-variable sum need not admit square-root cancellation. Fix \(\ell\ne p\), choose the usual embedding of the character values in \(\overline{\mathbb Q}_\ell\) and then into \(\mathbb C\). The rank-one Kummer sheaf \(\mathcal K\) with trace \(\Phi\) is lisse on \(U\), pure of weight zero and tame at its three missing finite points and infinity. This remains true for the principal and quadratic choices of \(\psi\); a trivial local character simply gives an unramified point. Use extension by zero \(j_!\mathcal K\), not middle extension, so the trace at excluded points is exactly zero.

Let \(\mathcal F\) denote the unnormalized Fourier transform sheaf in cohomological degree one. At any \(w\ne0\) its trace, up to a global minus sign, is \(\sum_z\Phi(z)e_p(wz)\), by the trace formula. Here are all the properties needed:
- It is lisse on \(\mathbb G_m\): the original extension has no punctual sections and no slope-one part at infinity (it is tame).
- It is tame at zero: the local Fourier transform from infinity to zero of a tame representation is tame, and the unramified cohomology term in the local Fourier exact sequence preserves tameness.
- At infinity all slopes are at most one: stationary phase expresses its local representation as the sum of finite-point transforms, each tame up to a linear additive translate, with no infinity-to-infinity contribution because the original sheaf is tame there.
- Its rank on \(\mathbb G_m\) is three: for \(w\ne0\), the twist \(\mathcal K\otimes\mathcal L_{e_p(wz)}\) on \(U\) has Swan conductor one at infinity, zero elsewhere, and \(H_c^0=H_c^2=0\) (at infinity wild inertia acts nontrivially). Since \(\chi_c(U)=2-4=-2\), Grothendieck–Ogg–Shafarevich gives \(\dim H_c^1=3\). Extension by zero is crucial for the count of all three finite exclusions even if one is unramified.
- It is mixed of weights at most one, by Deligne's weight bound on compactly supported cohomology of the pure weight-zero input.

For the first three properties, a precise standard reference is N. M. Katz, *Travaux de Laumon*, Astérisque 161–162 (1988), pp. 105–132, Theorem 3 and Lemma 5 (stationary phase and tame local transforms), Proposition 6(3) (lissity), Theorem 10 and Proposition 12(2) (local exact sequence and tameness at zero), [Numdam PDF](https://www.numdam.org/item/SB_1987-1988__30__105_0.pdf). These properties concern the extension by zero, and hence include possible unramified excluded points. Only the restrictions to \(\mathbb G_m\) are used. The rank and weight claims use the standard GOS formula and Deligne RH for curves, not a uniform-in-character-order assumption.

Pull \(\mathcal F\) back on \(\mathbb G_m\) by \(w=v/(2x^2)\) and tensor by \(\mathcal L_{e_p(ux-vt/x)}\), calling the resulting sheaf \(\mathcal H\). The degree-two map is tame at zero and infinity because \(p\) is odd. At \(x=0\), slopes of the pullback are at most two and twisting by the simple pole leaves slopes at most two, giving Swan \(\le6\). At \(x=\infty\), the pullback is tame (maps to \(w=0\)) and the twist has Swan one, since \(u\ne0\). Thus wild inertia at infinity acts by a nontrivial scalar on the full rank-three representation. In particular there is no geometrically trivial quotient, so \(H_c^2(\mathbb G_m,\mathcal H)=0\). Also \(H_c^0=0\); GOS on \(\mathbb G_m\) gives \(\dim H_c^1\le6+3=9\). The sheaf is mixed of weights at most one, so Deligne's RH bounds each eigenvalue on \(H_c^1\) by \(p\). The trace formula now gives \(|T|\le9p\). No dependence on the order of \(\psi\), and no generic-frequency exception beyond the already removed \(u=0\) or \(v=0\). This proves (T)'s bound. Combining it with \(|J_\psi|\le\sqrt p\), the exceptional and zero terms and division by \(p^2d\) proves (F).

### 3.4 Pair correlation and optimization

For distinct \(p,q\) in the selected dyadic interval let \(D=\operatorname{lcm}(d_p,d_q)\), \(M_e=pqD\), \(M_r=pq\). CRT is valid since \(\gcd(pq,D)=1\). A coefficient of the product \(g_pg_q\) on \(\mathbb Z/M_e\times\mathbb Z/M_r\) has at most \(d_pd_q/D\) summands, each \(O(1/(\sqrt{pq}d_pd_q))\), by the same exponent-frequency surjection as before. Thus every coefficient is \(O(1/(\sqrt{pq}D))\). Moreover the coefficient vanishes whenever the e-frequency or the r-frequency is zero, because each prime's x- and y-frequency is nonzero and the CRT coordinates are independent. Double centering is essential: if the zero e-frequency were allowed, the completion could contain an uncontrolled term proportional to \(N\).

Use the nonnegative weights \(w_{[1,N]}(e)w_{[1,R]}(r)\). Applying (S) separately in the two variables bounds the off-diagonal correlation by
\[
 \frac{O(M_eM_r)}{\sqrt{pq}D}=O((pq)^{3/2})=O(Q^3).
\]
Diagonal terms cost \(O(NR)\). Since the real sieve sum is at least \(L_Q/4\) on every square candidate, positivity and expansion give
\[
 J_t(N,R)\ll \frac{NR}{L_Q}+Q^3\ll NR\log Q/Q+Q^3.
\]
Choose \(Q=(NR\log(2NR))^{1/4}\). For all sufficiently large \(N\) this is \(\gg\log(2N)\), uniformly in \(R\ge1\); if \(N\) is bounded but \(R\) grows, the same condition holds eventually. The finitely bounded exceptional product sizes can be absorbed by enlarging the constant. This proves (J).

## 4. Reproducibility and next obstruction

[test_joint_square_sieve106.py](../sims/test_joint_square_sieve106.py) checks exact integer Parseval residue identities, exact double-centering and means, dyadic CRT multiplicities, and numerically compares the complete mixed sum to the Jacobi/trace reduction including special cases. Complex-number diagnostics do not prove the analytic estimates. Push-triggered CI head [53f599fa](https://github.com/FlareZ123/sniper/commit/53f599fa907846d65fe7388ca2056e638c6bc309), [run 49542914457](https://github.com/FlareZ123/sniper/actions/runs/49542914457), queued at writing. Theorems 1 and 2 have independent derivations above but require a new independent review (especially the tame-at-zero trace argument). They do not prove the original determinant conjecture or rule out every square candidate. The next genuine obstruction is a bound on the e-projection beyond the \(r\asymp N^{1/3}\) power threshold, or a deterministic exclusion exploiting the exact congruence \(v=D_0Y-t\) and primality beyond the bare square condition.
