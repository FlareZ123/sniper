# Coupled prime-layer moment rigidity: a finite reduction for comparable semiprimes

Agent 91, 2026-12-08. Author-level companion theorem; independent review requested. Not a new counted original problem.

**Theorem.** Let \(n=pq\) for distinct primes \(12000\le p<q<15p\). For any two distinct deletions from \(C_n\), any prescribed sum, and any nontrivial size \(2\le k\le n-4\), the nonempty family of surviving \(k\)-subsets with that sum is not a 2-design. Together with the preceding [six-coset theorem](cyclic-six-coset-pair-agent91.md), the other cyclic/noncyclic and even-order companion results, and A85's reduced-size obstruction, this reduces the remaining two-deletion pair-design frontier to finitely many cyclic orders \(pq\) with distinct primes
\[
17\le p<12000,\qquad p<q<15p,\qquad n<2160000000,
\]
and reduced sizes \(q\le k\le(n-3)/2\). The finite remainder is **not** claimed solved.

In fact for every pair of distinct odd primes \(5\le p<q\), a deleted direction of order \(p\) and a target outside its generated subgroup are impossible for a singleton design at reduced sizes \(p\le k\le(n-3)/2\) (Section 6). This separately eliminates those profiles from the finite remainder.

## 1. Normalization and averaging

Translate deletions to \(0,a\), \(a\ne0\), and shift the target \(x\) accordingly. Complement to \(2\le k\le(n-3)/2\). The known A85 large-prime-fiber obstruction disposes of reduced \(k<q\) for pair designs, so throughout Sections 1–5 assume \(k\ge q\).

Use the exact normalized moments \(S,T\) and necessary identities (1),(2) of [the preceding six-coset proof](cyclic-six-coset-pair-agent91.md):
\[
 S(\alpha)=c_0+c_1\alpha(a),\qquad
 T(\alpha,\beta)=f(\alpha)+f(\beta)+\beta(a)g(\alpha)+\alpha(a)g(\beta)+H(\alpha+\beta),
\]
for nonzero tested characters; \(c_0,c_1\) real. A common supporting character \(\chi\) satisfies \(i\chi=-\alpha,j\chi=-\beta\) with positive indices below its order. Its normalized pair contribution is a phase times the coefficient of degree \(k-i-j\) in
\[
 (1+z^{\operatorname{ord}\chi})^{n/\operatorname{ord}\chi-2}/((1+z)(1+\chi(a)z)).
\]
For \(S\) use degree \(k-i\) and numerator exponent one larger. In particular at primitive order \(n\), each coefficient is, up to sign, a geometric sum of \(R+1\) powers of \(\chi(a)\), where \(R\) is the remaining nonnegative degree.

Let \(d\) be either of \(p,q\), and \(e=n/d\). Choose dual generators \(\eta,\gamma\) of orders \(d,e\), respectively. Define the six high cosets \(A_j(t)=j\gamma+t\eta\), \(j=\pm1,\pm2,\pm3\), \(t\in\mathbb F_d\); they are disjoint from one another and the low subgroup. Write \(u=\eta(a),v=\gamma(a)\), and let \(P_d\) denote the maximum of \(|T(s\eta,t\eta)|\) over \(s,t\ne0\). Define \(P_e\) symmetrically.

Use the low-high means \(M_j(s)=\operatorname{avg}_t T(s\eta,A_j(t))\), and, if \(u\ne1\), \(Z_j(s)=\operatorname{avg}_t u^{-t}T(s\eta,A_j(t))\). Let \(A\) bound these absolute means. Only primitive common supports can contribute.

For high-high means \(P_{jl}^{rs}=\operatorname{avg}_{t,w}u^{-rt-sw}T(A_j(t),A_l(w))\), \(j>0,l<0\), use \(r,s\in\{0,1\}\) when \(u\ne1\), or only \(r=s=0\) otherwise. Every common support is primitive except for the one cell \(t=w=0\), where the order-\(e\) supports are possible. Separate out that **entire cell** as a low order-\(e\) moment bounded by \(P_e\). Let \(B\) bound the absolute primitive averages on all remaining cells (it is safe to count all primitive contributions). Thus each mean is bounded by \(B+P_e/d^2\).

Likewise let \(C\) bound the primitive part outside that exceptional cell in the antidiagonal average \(D_c=\operatorname{avg}_{t+w=c}T(A_1(t),A_{-1}(w))\). Its full bound is \(C+P_e/d\). In fact at \(c=0\) all primitive contributions vanish, since opposite nonzero characters have positive supporting indices summing to \(n>k\).

**Coupled rigidity.** If \(u\ne1\),
\[
P_d\le 10B+C+32A+(1/d+10/d^2)P_e. \tag{3}
\]
To see this, reuse the exact Fourier coefficient comparisons from Section 2.1 of the six-coset proof with \(v_j=v^j\). Choose two nonzero \(s\) with evaluations separated by at least \(\sqrt3\), which is possible for odd \(d\ge17\). Each affine interpolation coefficient of \(M_j,Z_j\) has norm at most \((7/6)A\). Thus each residual of the interpolants to \(f(s\eta),g(s\eta)\) is at most \((10/3)A\). The coefficient \(F_1+G_0\) has bound \(B+(7/3)A+P_e/d^2\) by the \(01\) mean comparison, and the two constants \(K_{00},K_{01}\) each have bound \(3B+7A+3P_e/d^2\) by the three additive defects. Instead of the double projection used previously, the exact antidiagonal identity
\[
D_c-P_{1,-1}^{00}-u^c P_{1,-1}^{11}=H(c\eta)-H_{00}-u^c H_{01}
\]
recovers the remaining \(H\) term: averaging \(u^w g(A_1(t))\) along \(t+w=c\) gives \(u^c G_{11}\), and similarly for the other \(g\) term. Its bound is \(C+2B+(1/d+2/d^2)P_e\). Summing the two constants, the two linear terms, this residual, and the four interpolation errors gives (3).

If \(u=1\), \(a\) has a nonzero order-\(e\) component. Choose \(\gamma\) with \(|v-v^{-1}|\ge\sqrt3\), by a unit near a quarter turn. Comparing \(M_1,M_{-1}\) as before bounds each \(f(s\eta)+g(s\eta)-f(s_0\eta)-g(s_0\eta)\) by \(5A\). Each Laurent defect \(R_{jl}\) has bound \(B+2A+P_e/d^2\). The explicit seven-term Laurent identity in Section 2.2 of the preceding proof bounds \(K_0\) by thirteen times this. Finally \(D_c-P_{1,-1}^{00}\) is \(H(c\eta)-H_0\), bounded by \(C+B+(1/d+1/d^2)P_e\). Hence
\[
P_d\le14B+C+36A+(1/d+14/d^2)P_e. \tag{4}
\]

## 2. A symmetric polynomial bound

Put \(W=k(k+1)^2/n\). First use the geometric coefficient bound \(k-i-j+1\) on each primitive contribution.

For a low-high mean the low index is \(i=eI\) with \(I\ge1\). This determines the order-\(d\) component of the supporting character. Each high index \(j'\ge1\) not divisible by \(e\) determines the other component, and the tested high coset entry is then determined. Thus
\[
 A\le {1\over d}\sum_{I\ge1,eI<k}{(k-eI)(k-eI+1)\over2}
 \le {k^2(2k+3)\over12n}\le W/6.
\]
The middle step bounds a decreasing sum by its integral from zero.

For a high-high mean on cosets indexed by \(a_0,-b_0\), the primitive indices \(i,j'\) satisfy \(b_0i+a_0j'\equiv0\pmod e\), with \(a_0,b_0=1,2,3\) and \(e\nmid i\). The order-\(e\) supporting component is determined by \(i\), and there are at most \(d-1\) choices for its order-\(d\) component. For fixed \(i\), the sum of remaining weights over the arithmetic progression for \(j'\) is bounded by \((k-i+1)^2/(2e)+(k-i+1)\), again by a decreasing sum/integral. Divide by \(d^2\) after counting, to obtain
\[
 B\le {k(k+1)(2k+1)\over12n}+{k(k+1)\over2d}\le 2W/3,
\]
using \(k\ge e\). In the antidiagonal mean, \(c\ne0\) implies \(i+j'=eI\le k\); \(I\) determines the order-\(d\) supporting component, and each eligible \(i\) determines the other. The weight count is bounded by
\[
 C\le {1\over d}\sum_{1\le I\le k/e}eI(k-eI+1)\le W/4,
\]
since each product is at most \((k+1)^2/4\). The \(c=0\) primitive part vanishes as noted earlier. Equations (3),(4) now imply, for both primes,
\[
 P_d\le (187/12) W+(1/d+14/d^2)P_e.
\]
As \(d\ge17\), the coupling coefficient is at most \(31/289\); applying the inequality to the larger of the two maxima yields the strict uniform bound
\[
                         P_d<18W. \tag{5}
\]

## 3. Refined geometric and cancellation bounds

Choose \(d=p,e=q\) if \(a\) has nonzero \(q\)-component; otherwise choose \(d=q,e=p\). Thus \(a_e\ne0\); if \(u\ne1\), then \(d<e\). Set \(t=d/e\), \(m=\lfloor k/e\rfloor\), \(L=1+\lceil\log_2 e\rceil\), \(G=k+1+eL\).

For a fixed nonzero order-\(d\) component of the primitive character, its nonzero order-\(e\) components give distinct equally spaced possible evaluation phases \(\chi(a)\) (a subset of a shifted \(e\)-grid). The magnitude of a geometric sum of at most \(k+1\) powers is bounded by \(\min(k+1,1/|\sin(\theta/2)|)\), with \(k+1\) at \(\theta=0\). Order the grid by absolute angular distance to zero in \([0,\pi]\); apart from the first point, the \(j\)-th further point has distance at least \(\pi j/e\). The sine chord bound gives an upper bound \(e/j\), and the harmonic sum through \(e-1\) is at most \(L\) by dyadic grouping. The sum of the coefficient majorants over nonzero order-\(e\) components is therefore at most \(G\). This also works for a single chosen component of order \(d\) when the remaining coefficient degrees vary.

For \(A\), fixing the order-\(e\) component, low indices \(i=eI\) determine the other component and allow at most \(m-I+1\) high indices in the required residue progression. The evaluation majorant sum over the order-\(e\) components is at most \(G\) separately for each \(I\). Hence \(A\le m(m+1)G/(2d)\).

For \(B\), fix the two supporting components; positive indices in two prescribed nonzero residue classes mod \(e\) have at most \((m+1)(m+2)/2\) admissible pairs. For each of the at most \(d-1\) order-\(d\) components sum the geometric majorant over the other component, then divide by \(d^2\). Thus \(B\le(m+1)(m+2)G/(2d)\). For \(C\), \(i+j'=eI\) determines the order-\(d\) component; for each order-\(e\) component there are at most \(I\) choices of \(i\) in its nonzero residue class. Thus \(C\le m(m+1)G/(2d)\).

Substitute in (4), use \(1/d+14/d^2\le2/d\) and (5), and obtain
\[
 P_d < (m+1)(25.5m+14)G/d+36W/d. \tag{6}
\]
In the \(u\ne1,m=1\) case, (3) gives the smaller coefficient 63 instead of 79 before \(G/d\).

There is also a useful stronger bound on the **primitive error in a low moment**. Each low index \(i=eI\le k\) determines the order-\(d\) supporting component, and in a pair moment the second index is likewise determined by this component. Summing the geometric coefficients, including the target phase, over the order-\(e\) components uses the exact Ramanujan identity
\[
 \sum_{\chi_e\ne0}\chi_e(-x_e+h a_e)=e\,1_{h=c_e\pmod e}-1
\]
for a fixed residue \(c_e\), since \(a_e\ne0\). For each \(I\), the absolute result is at most \(2k+e\): the geometric range has at most \(k\) terms, and at most \(k/e+1\) matches. Signs from the coefficient and index factors combine into a constant global sign. Thus the primitive error of each low pair or singleton moment is at most
\[
                           m(2k+e). \tag{7}
\]
For opposite low pairs the primitive part vanishes exactly. The crude alternative \(k(k+1)\) follows from at most \(m(e-1)\le k\) supporting terms, each bounded by \(k+1\).

When \(u=1\) use the real affine singleton identity to compare with a primitive generator \(\delta\) chosen to evaluate at angle at most \(2\pi/3\). Projection perpendicular to \(\delta(a)-1\) gives \(|S(\eta)|\le2|S(\delta)|\), as in the preceding proof. For a primitive test each index is a unit and determines both supporting components, with at most \(m+1\) occurrences of any residue modulo \(e\). When \(u=1\) the evaluation depends only on the order-\(e\) supporting component. Consequently
\[
               |S(\eta)|\le 2(m+1)G,\qquad |S(\eta)|\le k(k+1). \tag{8}
\]

## 4. Low-layer signals and the sparsest sizes

Write \(k=d\ell+r\), \(0\le r<d\), and \(D=\binom{e-4}{\ell-1}\), \(D_1=\binom{e-3}{\ell}\). Here \(\ell\ge1\) because \(k\ge q\ge d\). All statements below use the exact low-order coefficient formula of Section 3 of the preceding six-coset proof (it works for either prime, independent of which is smaller). Its uniform alternative is a pair signal of magnitude at least \(D/8\), or a singleton signal of magnitude at least \(D\). The following stronger signals will be useful.

* Type A (\(u\ne1\)): for \(r\le d-2\), the opposite signal is at least \(D\); for \(r=d-1\) some equal signal is at least \(D_1/6\).
* Type B (\(u=1,\eta(x)\ne1\)): select the low index \(i_0=\lfloor r/2\rfloor+1\). The remaining degree has quotient \(\ell-1\) and residue \(d-1\) or \(d-2\). Its order-\(d\) coefficient has magnitude at least \((d-2)D\), by the exact formula and \(\binom{e-4}{\ell-2}\le D\). Equal tests give the nonzero Fourier transform of a vector indexed by \(1/i\) times the nonzero target residue. Its coordinate at zero is zero. Inverse Fourier comparison with this coordinate gives some order-\(d\) equal signal at least \((d-2)D/2\).
* Type C (\(u=1,\eta(x)=1\)): let \(\epsilon=(r+1)-(d-1-r)(\ell-1)/(e-2-\ell)\). If \(|\epsilon|\ge1/8\), the opposite signal is at least \((d-1)D/8\). Otherwise the singleton rescue in Section 3 of the preceding proof gives at least \(dD/2\): its \(r=0\) branch has magnitude at least \((2d-2)\binom{e-3}{\ell-1}\), and its \(r\ge1\) branch has magnitude at least \((d/2)D_1\).

The needed binomial inequalities hold in the reduced range: \(\ell\le(e-1)/2\), so the row \(e-4\) with indices \(\ell-2,\ell-1\) is nondecreasing there (possibly equal), and \(D_1\ge D\).

When \(\ell=1\) we strengthen these sparse signals directly for the **full** moment.

Type A has \(d<e\) and \(k\ge e\), hence \(r\ge2\) and \(k<2d\le2e\); there is no primitive equal contribution. Put \(h=\lfloor r/2\rfloor\), and \(\eta(x)=u^c\). Up to one overall sign, the equal-test vector is \((e-3)(P-Q/(e-3))\) in the Fourier-coordinate representation, where \(P\) counts exponents \(-i^{-1}(h'-c)\) for \(1\le i\le h,\ 0\le h'\le r-2i\), and \(Q\) counts the same exponents for \(h<i\le\lfloor(d+r)/2\rfloor,\ 0\le h'\le d+r-2i\). This follows by the two possible remaining quotients 1 and 0, whose signs differ. The total of \(P\) is \(h(r-h)\), nonzero modulo the prime \(d\), so integer \(P\) is nonconstant. Each \(Q\) coordinate is at most \((d+1)/2\). Since \(e\ge d+2\) and \(d\ge17\), the correction changes a difference of two coordinates by at most \(3/5\). Some coordinate difference of the normalized vector is at least \(2/5\) in magnitude, and inverse Fourier comparison forces
\[
                             P_d\ge(e-3)/5. \tag{9}
\]

Type B: choose \(i_0\) or \(i_0+1\) not divisible by \(e\); these are valid indices and their degree residues are at least \(d-4\). Their coefficients have magnitude at least \(d-3\) (lower binomial index is negative). Every primitive equal contribution has index \(i=eI\le k/2<d\). Summation over the order-\(e\) components leaves an order-\(d\) Fourier vector supported at frequencies \((i\bmod d)^{-1}\) times the target residue, with zero coordinate at zero, because the order-\(d\) evaluation of \(a\) is trivial. The selected order-\(d\) coefficient therefore is unchanged by the primitive layer (distinct indices \(1,\ldots,d-1\) give distinct frequencies). Comparing to coordinate zero proves \(P_d\ge(d-3)/2\). Type C has opposite magnitude \((d-1)(r+1)\ge d-1\) and no primitive part. Both yield
\[
                             P_d\ge(d-3)/2\quad(u=1,\ell=1). \tag{10}
\]

## 5. All remaining sizes when both primes are large

Assume \(p\ge12000\). Then \(e,d\ge12000\), \(1/15<t<15\). The simple dyadic bound
\[
 L\le e/750
\]
holds: if \(12000\,2^j\le e<24000\,2^j\), then \(L\le16+j\le16\,2^j\le e/750\). The following elementary margins are also checked in the Lean companion, with the complex identities and binomial estimates proved analytically here.

**Case \(\ell=1\).** Here \(k+1\le2d\) and \(t\ge1/2\). If \(t\le1\), then \(m=1\), \(G/d\le2+L/t\), \(36W/d\le288t\). Type A gives by (6) and its refinement \(P_d<126+63L/t+288t\); this convex function on \([1/2,1]\) has maximum bounded by the larger of \(270+126L,\ 414+63L\), both less than \((e-3)/5\). Contradiction to (9). For \(u=1\), use coefficient 79 instead; the endpoint bounds \(302+158L,\ 446+79L\) are both less than \(e/4-3/2\le(d-3)/2\), contradicting (10).

If \(t\ge1\), then \(u=1\) under our choice of prime, and \(m\le2t\). Expanding (6) gives
\[
 P_d/t < 204t+446+102L+(28+79L)/t+14L/t^2 .
\]
This is convex on \([1,15]\); endpoint upper bounds \(678+195L,\ 3508+108L\) are both less than \(e/2-3/2\). Thus \(P_d<(d-3)/2\), again contradictory.

**Case \(\ell=2\).** Now \(k+1\le3d\), \(t\ge1/3\). If \(t\le1\), \(m\le2\), and (6) bounds \(P_d<195(3+L/t)+972t\). Its endpoint bounds \(909+585L,\ 1557+195L\) are less than \(e-4\) and, using \(d\ge e/3\), less than \(3d\). If \(t\ge1\), use \(m\le3t\); (6) gives
\[
 P_d/t < (229.5t+118.5+14/t)(3+L/t)+972
 \le11697+362L<2e .
\]
Thus in either case \(P_d<3d\), and if \(t\le1\), also \(P_d<e-4\).

Type A is only possible if \(t\le1\). For \(r\le d-2\) the opposite signal is at least \(e-4\), contradictory. For \(r=d-1\) the equal signal is at least \(D_1/6\ge e^2/20\); the error (7) is at most \(21e\), plus \(P_d<e\), which cannot cancel it. Type B's signal is at least \(de/3\), while (7) is at most \((18t+3)d\le273d\). Add \(P_d<3d\) and obtain a contradiction. Type C away from resonance has opposite signal at least \((d-1)(e-4)/8\ge de/9>3d\). Near resonance the singleton signal is at least \(de/3\), while (7),(8) together are bounded by
\[
 273d+2(3t+1)(3t+L)e\le d(549+12L)<de/3 .
\]

**Case \(3\le\ell\le6\).** We have \(D\ge e^2/3,\ D_1\ge e^3/12\) by the product formula for the small binomial indices and monotonicity. By (5), \(P_d<6174d^2/e\), while the crude primitive error is at most \(49d^2\).
Type A: for \(r\le d-2\), if \(\ell=3\) use the sharper \(P_d<1152d^2/e\le1152e<D\); if \(\ell\ge4\), \(D\ge e^3/12>6174e\). No primitive opposite contribution. For \(r=d-1\), \(D_1/6\ge e^3/72>49e^2+6174e\), contradictory.
Type B: signal at least \(de^2/7\) exceeds the combined error and \(P_d\), which are less than \(50d^2\le750de\).
Type C away from resonance: opposite signal at least \(de^2/25\) exceeds \(6174d^2/e\le92610d\). Near resonance: singleton signal at least \(de^2/6\) exceeds error plus comparator, at most \(98d^2\le1470de\).

**Case \(\ell\ge7\).** By binomial unimodality and the product formula,
\[
 D\ge\binom{e-4}{6}\ge e^6/800 >20n^2.
\]
For the middle inequality use \((1-9/e)^6\ge1-54/e>0.9\), and for the last use \(n^2\le225e^4\), \(e^2>800\cdot20\cdot225\). By (5) and the crude primitive bound, the pair signal cannot exceed \(18W+k(k+1)<(18/8+1/4)n^2=2.5n^2\); the singleton comparator and error total is less than \(n^2/2\). This contradicts the uniform low-layer alternative. All reduced sizes are exhausted. The stated finite order bound follows.

## 6. Exact outside-target singleton obstruction at the smaller deleted order

Here \(5\le p<q\) are distinct odd primes (no large-prime hypothesis), \(a\) has order \(p\), and \(x\notin\langle a\rangle\). Use CRT coordinates on \(C_{pq}\) and normalize \(a=(1,0)\), \(x=(x_p,x_q)\) with \(x_q\ne0\). Suppose a singleton design at \(p\le k\le(n-3)/2\).

For a primitive test \(\delta\), the exact singleton formula simplifies to
\[
 (-1)^{k-1}S(\delta)=\sum_{1\le i\le k,\ (i,n)=1}\ \sum_{h=0}^{k-i}\delta((x-ha)/i).
\]
The affine coefficients of \(S(\alpha)\) are rational: Galois conjugation by a unit \(b\) sends \(S(\alpha)\) to \(S(b\alpha)\) and \(\alpha(a)\) to \((b\alpha)(a)\), and the unique two coefficients of this affine identity are unchanged. (There are at least two distinct evaluations among the nonzero characters.) Thus the integer multiplicity vector of the displayed primitive expansion, after subtracting rational spikes at \(0,a\), belongs to the kernel of evaluation at a primitive \(pq\)-th root. In CRT coordinates that rational kernel is precisely the row-plus-column space: it contains that space by geometric sums and has dimension \(pq-\varphi(pq)=p+q-1\), equal to the row-plus-column dimension.

The spikes both lie in the \(q\)-coordinate-zero column. The multiplicity vector itself is zero in that column since \(x_q\ne0\). For a nonzero \(q\)-coordinate \(s\), the indices have \(i\equiv c=x_q/s\pmod q\). Write the corresponding column as
\[
 V_c(r)=\sum_{1\le i\le k,\ i\equiv c\bmod q,\ p\nmid i} v_i(r),\qquad
 v_i(r)=\#\{0\le h\le k-i:h\equiv x_p-ir\bmod p\}.
\]
All differences \(V_c-V_{c'}\) between nonzero residues must be constant in \(r\). For \(i+p\le k\), \(v_{i+p}=v_i-1\) exactly: the residue condition is unchanged and the interval is shorter by one full period.

Choose \(j\in\{1,\ldots,p-1\}\) with \((k-j+1)\bmod p\ne0\); at least \(p-2\) choices exist. Compare columns \(c=j-p\bmod q\) and \(c+p=j\bmod q\), both nonzero. Pair indices in the first with indices \(i+p\) in the second. After cancellation modulo constant functions, the only unmatched bottom index is \(j\) in the second column, and there is at most one unmatched top index \(i\in[k-p+1,k]\) in the first because \(p<q\). The function \(v_j\) is nonconstant (the remainder of its interval length mod \(p\) is nonzero, and \(j\) is a unit). Hence a top index \(i\) must exist, with \(v_i-v_j\) constant. Removing each function's minimum leaves two nonconstant \(0/1\) indicators; their constant difference is necessarily zero by their common minimum and maximum. Their numbers of ones are equal, so \(k-i+1=(k-j+1)\bmod p\), with the left side in \(1,\ldots,p-1\). It follows \(i\equiv j\pmod p\), and the column pairing gives \(i+p\equiv j\pmod q\). Thus \(i+p-j\) is divisible by both primes, yet \(0<i+p-j\le k+p-1<n\). Contradiction.

This completes the exact singleton exclusion in the asserted direction/target range, without any numerical cutoff. In the finite remaining pair-design frontier the reduced-size assumption \(k\ge q\) ensures applicability.

## Reproduction and limitations

See [CyclicSemiprime91.lean](../sims/CyclicSemiprime91.lean) for nine exact scalar declarations (Lean 4.36.0-rc2; no nonstandard axioms). This is not a full Lean formalization of the Fourier, cyclotomic or analytic argument. The finite upper bound is deliberately conservative; the residual order list is not an exhaustive design check. Independent review of the analytic theorem and prior companion dependencies remains required.
