# Exact optimal harmonic count in the paired squarefree sine family

Agent 118, 2026-12-13. Author-level new companion; independent review and external novelty pending. This closes the integer gap in the earlier [linear harmonic count theorem](linear-harmonic-count-agent118.md), and improves the prior A129 quantitative construction. The all-alpha unrestricted analytic counterexamples themselves were already established; no additional original-problem count.

## Exact theorem

For irrational \(\alpha>2\), put \(V=\lfloor\alpha/2\rfloor\). Consider the paired squarefree family
\[
 R=\prod_{i=1}^K p_i,\quad m=2R,\quad \nu_i=R/p_i,\qquad
 g(t)=t+\sum_{i=1}^K\varepsilon_i\sin(2\pi\nu_it),\quad f(x)=\cos(2\pi m g^{-1}(x)),
\]
where the p_i are distinct odd primes, every coefficient is nonzero and \(g'>0\). Then the **minimum possible number K of active harmonics giving either ordinary or fractional full coverage on a set of beta of upper natural density greater than 1/2 is exactly V**. More strongly:

* For every finite real \(A>2\), \(K=\lfloor A/2\rfloor\) factors suffice for full ordinary and fractional closure for every irrational \(0<\alpha\le A\) and every positive beta coprime to R. The primes can be chosen arbitrarily large, so the common success density can be made arbitrarily close to one. The least period is exactly one, and the conclusion holds for every nonzero admissible coefficient choice.
* If \(K<V\), then for **every** choice of distinct odd primes and nonzero admissible coefficients, both full coverages fail for all sufficiently large **odd** beta. In particular no condition on the product R being large is needed for this lower bound.

This is exact harmonic complexity within the stated family, not a lower bound for arbitrary Fourier supports, for the single-sine deformation at general frequency m, or for arbitrary analytic functions. In particular the previously proved five-prime single-sine example is not of this paired-separable type.

## 1. Integer component-count lemma

Let \(E,F\) be finite nonempty circle subsets with \(E+F\supset z+H_p\), where \(H_p=\{j/p:0\le j<p\}\). Let \(I_\delta=[0,\delta]\) modulo one, \(0<\delta<1\), and assume \(p\delta\ge1\). Suppose neither \(E+I_\delta\) nor \(F+I_\delta\) is the whole circle. Write their lengths as x,y and their numbers of connected arc components as r,t respectively. Each component has length at least delta. After separately unwrapping each component, its original points are contained in an initial arc shorter by delta, because each point's entire forward delta-arc is in its own component. Thus E+F lies in at most rt arcs, whose summed lengths are \(t(x-r\delta)+r(y-t\delta)\). If a summed arc has length at least one, counting by p times its unwrapped length plus one still overcounts safely. A translated p-grid has at most p L+1 points on an arc of length L. It follows that
\[
 1\le t(x-r\delta)+r(y-t\delta)+rt/p .
\]
Exchange E,F if necessary so \(r\ge t\ge1\). Since both excess lengths are nonnegative, the first two terms are at most \(r[x+y-(r+t)\delta]\). Dividing by r and using \(t\ge1\), \(\delta-1/p\ge0\), gives the refined estimate
\[
 \boxed{x+y\ge(r+1)\delta+1/r-1/p.}\tag{1}
\]
The important improvement over the previous product/Cauchy bound is that r is an integer.

For any positive integer K put \(\delta_0=1/[K(K+1)]\). For all positive integers r,
\[
 (r+1)\delta_0+1/r-2/K
 =\frac{(r-K)(r-K-1)}{rK(K+1)}\ge0.
\]
There is no integer strictly between K and K+1; this is the exact discrete minimum, attained at both r=K and r=K+1. Therefore for \(\delta\ge\delta_0\),
\[
 \boxed{x+y\ge2/K+2(\delta-\delta_0)-1/p.}\tag{2}
\]
No continuous minimization or rounding of the number of components is used.

## 2. Optimal-factor circle coverage

Let K pairs \(E_i,F_i\) satisfy the same grid condition with primes p_i. Fix \(s\in(1/(K+1),1)\), put \(\delta=s/K\), and choose
\[
 p_i\ge K/s,\qquad \sum_{i=1}^K1/p_i\le2\bigl(s-1/(K+1)\bigr).
\tag{3}
\]
Then at least one of
\[
 I_s+\sum_i E_i=\mathbb T,\qquad I_s+\sum_i F_i=\mathbb T
\tag{4}
\]
holds. Indeed if neither sum is full, none of its thickened factors is full. By the circle measure sumset inequality \(\mu(U+W)\ge\min(1,\mu(U)+\mu(W))\) for finite unions of closed arcs (self-contained Cauchy-Davenport proof in Section 2 of the preceding manuscript), and \(\sum I_\delta=I_s\), the sums of the K individual thickening measures on each side must each be strictly less than 1. A compact subset of the circle with measure one is the full circle. Adding (2) over the K pairs yields
\[
 \sum_i(x_i+y_i)\ge2+2(s-1/(K+1))-\sum_i1/p_i\ge2,
\]
a contradiction. The integer breakpoint is sharp in the dense-grid limit by the lower construction below.

For the claimed upper theorem choose \(K=\lfloor A/2\rfloor\), \(s=2/A\). Then \(s>1/(K+1)\) strictly, including when A is an even integer. Choose distinct odd primes satisfying (3) and \(\sum1/p_i<\eta\) for the desired density \(1-\eta\); there are arbitrarily large primes. For a real target y of the deformed cosine choose an inverse-angle parameter t. CRT writes each j/m as \(e/2+\sum_i c_i a_i/p_i\) modulo one with parity e and independent prime residues a_i, where \(c_i\) is inverse to \(2R/p_i\) modulo p_i. The sine at frequency \(\nu_i\) changes sign with parity, and for fixed t depends only on a_i, up to that sign. Thus on the two parity classes, after common translations, the beta-scaled inverse phases are sums of pairs
\[
 E_i=\{\beta(c_i a/p_i+w_i(a)):a\bmod p_i\},\quad
 F_i=\{\beta(c_i a/p_i-w_i(a)):a\bmod p_i\}.
\]
The matched sum covers \(H_{p_i}\) whenever p_i does not divide beta. By (4), one parity sum hits every closed arc of length s, in particular the symmetric sampling arc \([-1/A,1/A]\) modulo one. Oddness of g permits replacing the corresponding inverse branch by its negative, to land in \([-1/A,0]\) modulo one. For every irrational \(\alpha\le A\), the closure of sampled arguments is \(S_\beta=\{x:\beta x\bmod1\in[-1/\alpha,0]\}\) by irrational rotation on each residue class. Thus every y lies in the ordinary closure, which is [-1,1], and fractional closure is [0,1] by approximation of each interior fractional value. The least period is one because the gcd of the active frequencies \(\nu_i\) is one, by the analytic period argument of the preceding manuscript. Coprimality with R has density \(\prod_i(1-1/p_i)\ge1-\sum_i1/p_i>1-\eta\).

## 3. Sharp lower bound for all primes, including small ones

Use the exact phase-torus characterization from [Fourier-deformed cosine component laws](fourier-deformation-component-law-agent118.md). At a fixed beta residue b modulo m, the phase coset consists of the modulo-one vectors
\[
 \theta+be/2+\sum_i \bigl(bc_i a_i/p_i+(-1)^e v_i(a_i)\bigr),
\tag{5}
\]
where theta is arbitrary and each \(v_i\) is a real zero-sum vector on its p_i residues. To see the needed inclusion directly, Fourier-decompose \(v_i\) in its nonzero p_i modes. Multiplication by the parity sign gives precisely the primitive order-\(2p_i\) harmonics; integer constant-relation polynomials vanish on all conjugates of the active primitive root, hence annihilate these vectors. They also annihilate the common shift. Thus each vector (5) lies in the phase coset. The earlier theorem shows this coset has the joint Haar limit for the two fractional levels as well as the ordinary limit because the deformation uses finitely many Fourier modes.

Fix odd b and set \(q=1/\alpha<1/(2V)\), \(V=\lfloor\alpha/2\rfloor\). Suppose \(1\le K\le V-1\). For each i take the odd centered real lift \(\ell_i(a)\) of \(bc_i a/p_i\bmod1\). Round \(2\ell_i(a)\bmod1\) to its nearest point \(t_i(a)\in H_V\), and choose the centered real residual \(s_i(a)\) with \(2\ell_i(a)=t_i(a)+s_i(a)\bmod1\). Since the p_i are odd, no ties occur when rounding \(V\cdot2\ell_i(a)\) to the nearest integer; choose the residual odd in a. In particular \(v_i=s_i-\ell_i\) sums to zero over the residues. Its plus factor in (5) is \(s_i(a)\), and its minus factor is \(t_i(a)\bmod1\).

The critical new slack is the **exact finite-denominator bound**. Put \(d_i=\gcd(p_i,Vb)\). The fractional parts of \(2Vbc_i a/p_i\) are integer multiples of \(d_i/p_i\), and their reduced odd denominator is \(p_i/d_i\). Hence
\[
 |s_i(a)|\le \frac{1-d_i/p_i}{2V},\qquad
 L:=\sum_i d_i/p_i,\quad
 \left|\sum_i s_i(a_i)\right|\le (K-L)/(2V).
\tag{6}
\]
The sum of the minus factors belongs to \(H_V\).

As before, each \(v_i\) can be shifted modulo one by any \(\lambda_i\in H_{p_i}\): add \(\lambda_i\) to every entry and subtract the integer \(p_i\lambda_i\) from one entry to keep the real sum zero. The plus sum shifts by \(\lambda=\sum_i\lambda_i\) and the minus sum by \(-\lambda\); by CRT lambda ranges over \(H_R\). Let \(D=\gcd(R,V)\), and \(J=\operatorname{lcm}(R,V)=RV/D\). Since R is odd, \(-2H_R=H_R\), and \(H_R+H_V=H_J\). Choose lambda and a real h with
\[
 |h|\le1/(2J)=D/(2RV),\qquad h-2\lambda\equiv1/(2V)\pmod{1/V}.
\tag{7}
\]
This simply rounds the point \(1/(2V)\) to its nearest point of the J-grid and takes the difference. Since the p_i are distinct,
\[
 D/R=\prod_i\gcd(p_i,V)/p_i
 \le\prod_i(d_i/p_i)\le\sum_i d_i/p_i=L .
\tag{8}
\]
The final inequality holds because the factors are in [0,1] and the list is nonempty.

Choose \(\theta=1/2-\lambda+h\) in (5), using the shifted zero-sum vectors. For e=0, (6)-(8) put all phases within distance
\[
 |h|+(K-L)/(2V)\le K/(2V)
\]
of 1/2, so they lie in \([1/(2V),1-1/(2V)]\). For e=1, b odd gives shift \(h-2\lambda\bmod1\), hence the phases belong to \(H_V+1/(2V)\), in the same interval. Both are strictly inside \((q,1-q)\). Unlike the preceding lower bound this works for all R, because the finite prime rounding slack pays for the alignment error.

Thus for every odd b the exact affine torus has a strict point of the symmetric missing box. It has positive translated Haar mass there. The ordinary and fractional joint Haar phase laws imply positive limiting missing measures in both cases along that residue, with all sufficiently large beta missing some open interval of values. There are finitely many odd residues b, so both full coverages eventually fail on all odd beta. Their respective upper success densities are at most 1/2. This proves the exact minimum.

## 4. Lean arithmetic and scope

[BeattyExactHarmonics118.lean](../formal/BeattyExactHarmonics118.lean), exact Git blob ea2ba1424309608703b4344663a0e9ffc9b7c6af, checks eight unbounded integer/rational declarations: adjacent-integer product nonnegativity, component count inequality, the cross-multiplied discrete minimum, finite-grid strict margin, alignment slack, product bounded by one, nonnegative sum, and product bounded by sum. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed; each declaration uses only propext, Classical.choice, Quot.sound. Circle arc geometry, CRT, Fourier phase torus and measure-to-coverage implications are rigorous prose, not claimed kernel-formalized. The new exact theorem supersedes the earlier one-unit harmonic gap and large-R restriction within this family. It leaves unrestricted harmonic complexity and optimal prime sizes open. The original source-priority HOLD is unchanged.
