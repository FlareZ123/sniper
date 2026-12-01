# Arbitrary-order high-multiplicity interval bases and a sharp continuum reduction

**Agent 5, 1 December 2026. Supporting theorem candidate, independent review and external priority pending.** This is an exact variational reduction for a generalized high-multiplicity problem, not an asserted solution of the fixed-multiplicity postage-stamp problem. The ordinary postage-stamp lower-bound application below also delineates a limitation of arguments based only on convolution domination.

## 1. Statement

Fix an integer \(h\ge2\), a nondegenerate compact interval \(K=[a,b]\), and a nondegenerate compact interval \(I=[u,v]\subset(ha,hb)\). For positive integers \(g,n\), let
\[
 B_{h,g}(n;K,I)=\min\{|A|: A\subset nK\cap\mathbb Z,\ 
 \#\{J\subset A:|J|=h,\ \sum_{j\in J}j=x\}\ge g
 \quad\text{for all }x\in nI\cap\mathbb Z\}.
\]
Representations are unordered, with distinct elements. Write
\[
 V_h(K,I)=\inf\{\nu(K):\nu\text{ finite nonnegative Borel measure supported on }K,\ 
                    \nu^{*h}\ge \mathbf1_I\,dx\}.
\]
The inequality between measures means domination on all Borel sets. The infimum is finite, is attained, and is unchanged if one restricts to smooth nonnegative densities with compact support in \(\operatorname{int}K\) whose h-fold convolution is at least 1 on some neighborhood of \(I\).

**Theorem A.** The two high-multiplicity limits coincide:
\[
 \lim_{g\to\infty}\liminf_{n\to\infty}
 \frac{B_{h,g}(n;K,I)}{(h!gn)^{1/h}}
 =
 \lim_{g\to\infty}\limsup_{n\to\infty}
 \frac{B_{h,g}(n;K,I)}{(h!gn)^{1/h}}
 = V_h(K,I).
\]
Thus an arbitrary feasible continuum profile can be realized asymptotically by genuine sets, with exactly h distinct summands and uniform multiplicity at every integer target, taking \(n\to\infty\) before \(g\to\infty\).

**Theorem B (one-sided boundary).** Let \(b_h(g)\) be the smallest positive integer with at least \(g\) distinct unordered h-element positive-integer representations. Let \(B^+_{h,g}(n)\) be the minimum size of \(A\subset[1,n]\cap\mathbb Z\) with at least \(g\) such representations of every integer \(x\in[b_h(g),n]\). Put \(V_h^+=V_h([0,1],[0,1])\), using the measure definition (the left endpoint is now on the boundary of the h-fold support). Then
\[
 \lim_{g\to\infty}\liminf_{n\to\infty}
 \frac{B^+_{h,g}(n)}{(h!gn)^{1/h}}
 =
 \lim_{g\to\infty}\limsup_{n\to\infty}
 \frac{B^+_{h,g}(n)}{(h!gn)^{1/h}}
 = V_h^+.
\]
The initial exception is necessary for \(g>1\), since even the set of all positive integers does not give arbitrarily many representations of 1. It is the smallest possible initial exception for exact distinct h-sums: increasing the largest summand by one injects representations of \(x\) into those of \(x+1\).

**Corollary C (ordinary postage stamps).** For \(F_h(n)\) defined as in Faust--Tait, allowing at most h summands and repetitions,
\[
 \liminf_{n\to\infty}\frac{F_h(n)}{(h!n)^{1/h}}\ \ge V_h^+,
 \qquad
 1<(V_h^+)^h\le \Gamma(1+1/h)^{-h}.
\]
In particular
\[
 \limsup_{h\to\infty}(V_h^+)^h\le e^{\gamma}=1.7810724\ldots
\]
where \(\gamma\) is Euler's constant. The continuum inequality by itself cannot yield the large-h factorial multiplier \(\sqrt{2\pi e}/2=2.0663657\ldots\) announced in the lower-bound part of Faust--Tait's abstract (arXiv:2507.23627v2 has an explicit gap notice). This is a counterexample to that **relaxation-only strategy**, not to the integer-basis statement, and it does not purport to identify the actual gap in the paper.

## 2. Compactness and approximation of continuum profiles

For \(I\subset(ha,hb)\) a sufficiently large multiple of the uniform density on \(K\) is feasible: its h-fold convolution is continuous and strictly positive on the interior of its sum support. A minimizing sequence of bounded-mass measures has a weakly convergent subsequence on compact \(K\); h-fold convolution is weakly continuous (product-measure convergence on compact sets), and measure domination is closed under weak convergence against nonnegative continuous tests. Thus the infimum is attained.

For the approximation assertion, let \(\nu\) be feasible. Contract \(K\) about its midpoint \(c=(a+b)/2\) by factor \(1-\epsilon\), push \(\nu\) forward by this affine map, and convolve it with a smooth probability mollifier supported in \([-\epsilon(b-a)/4,\epsilon(b-a)/4]\). Denote the resulting smooth density by \(f_0\). Its support is strictly inside \(K\) and its mass is \(\nu(K)\). The h-fold convolution of the contracted measure dominates \(1/(1-\epsilon)\) times Lebesgue measure on
\[
 hc+(1-\epsilon)(I-hc).
\]
After mollification, \(f_0^{*h}\ge1\) on \([u+C\epsilon,v-C\epsilon]\), with a fixed sufficiently large \(C=C(K,I,h)\): the h-fold mollifier has radius at most \(h\epsilon(b-a)/4\).

The remaining end strips cost vanishing mass. Choose a smooth nonnegative bump \(\psi\) supported on \([-2,2]\), positive on \([-1,1]\), so \(m_\psi=\min_{[-1,1]}\psi^{*h}>0\). With \(r=(C+2)\epsilon\), set
\[
 p_{\epsilon,y}(x)=m_\psi^{-1/h}r^{-(h-1)/h}\psi((x-y/h)/r),\qquad y=u,v.
\]
Its h-fold convolution is at least 1 for \(|x-y|\le r\), and its mass is \(O(r^{1/h})\). Both supports lie strictly inside \(K\) for small \(\epsilon\), since \(u/h,v/h\in(a,b)\). The nonnegative density \(f=f_0+p_{\epsilon,u}+p_{\epsilon,v}\) has h-fold convolution at least 1 on \([u-\epsilon,v+\epsilon]\) (each component's h-fold convolution is a nonnegative summand), and mass \(\nu(K)+O(\epsilon^{1/h})\). This proves the equivalence. No density approximation is claimed at the boundary \(u=ha\).

## 3. Discrete lower bound

For fixed \(g\), associate to a discrete feasible set the measure
\[
 \nu_n=(h!gn)^{-1/h}\sum_{a\in A}\delta_{a/n}.
\]
Each of its \(g\) unordered distinct h-element representations of an integer \(x\) contributes \(h!\) ordered tuples, hence
\[
 \nu_n^{*h}\ge \frac1n\sum_{x\in nI\cap\mathbb Z}\delta_{x/n}.
\]
If the mass is unbounded the desired lower bound is automatic; otherwise compactness and the Riemann-sum limit imply that every convergent subsequence has a feasible limit for the continuum infimum. This proves \(\liminf_n B_{h,g}(n;K,I)/(h!gn)^{1/h}\ge V_h(K,I)\) for every fixed \(g\), and the same bound for the one-sided definition because \(b_h(g)/n\to0\).

## 4. A cyclic micro-cover with near-counting multiplicity

Fix a large odd prime \(w>h\). Use all \(w\) distinct tags in \(\mathbb Z_w\), labeled by \(j=1,\ldots,w\), tag \(j\bmod w\). For any target tag \(t\), the number of ordered h-tuples of tags summing to \(t\) is \(w^{h-1}\). For every specified pair of equal indices the equality reduces the count to \(w^{h-2}\), since coefficient 2 is invertible. Therefore every tag has at least
\[
 g_0=\left\lfloor\frac{w^{h-1}-\binom h2 w^{h-2}}{h!}\right\rfloor
\]
distinct unordered h-tag representations, and \(h!g_0/w^{h-1}=1-O_h(1/w)\).

Use the [Vandermonde near-diagonal lattice lift](../../odd-cyclic-sum-cover-efficiency/im-results/vandermonde-lift-agent5.md). For completeness, choose integer directions \(v_j=(1,j,\ldots,j^{h-1})^T\), a positive even \(c\) divisible by \(w,(h-1)!\) and every h-direction determinant, \(q\equiv1\bmod c\), and \(r_i=q+ic\), \(0\le i<h\). The \(r_i\) are pairwise coprime and coprime to \(w\). The base group and tag group form the cyclic group of order \(N=w\prod_i r_i\). For any matrix \(M\) of h distinct directions,
\[
 M^{-1}\operatorname{diag}(r_i)M=q\mathrm{Id}+E_M
\]
is integral with fixed \(E_M\); its columns lie in the kernel of reduction modulo the \(r_i\) after multiplication by \(M\). The map onto the base group is surjective by rowwise CRT (each first-column-in-the-row coefficient is a unit modulo \(r_i\), as \(r_i\) is coprime to \(\det M\) and here the whole matrix is invertible modulo \(r_i\)). Equivalently, solve each complete system modulo \(r_i\) and CRT the coefficient vector. Reduce any integer solution by the integer kernel matrix, subtracting its product with the coordinatewise floor of its real inverse applied to that solution. The remaining coefficients all lie in \([-C,q+C]\), with \(C\) fixed uniformly over the finitely many \(M\). Thus each set
\[
 A_j=\{(a v_j\bmod(r_i),j\bmod w):a\in\mathbb Z\cap[-C,q+C]\}
\]
has size at most \(q+O(1)\), and for any h distinct directions every base target is a sum of one element from each. The \(A_j\) are disjoint by their tags. Identify the cyclic group with \(\mathbb Z_N\) and use representatives in \([0,N-1]\).

For every residue \(r\bmod N\), choose one representation from each of \(g_0\) different h-tag patterns of its tag. They are distinct h-element sets, and in fact each is labeled unambiguously by its h directions. This representation multiplicity is preserved by the lift. The orders \(N(q)\) along the arithmetic progression for \(q\) satisfy \(N(q)\sim wq^h\), with consecutive ratios tending to 1.

## 5. Macro digits realizing a continuous profile

Fix a smooth feasible \(f\) as in Section 2, with \(f^{*h}\ge1\) on \(I_\eta=[u-\eta,v+\eta]\), \(\eta>0\). Let \(M_0\ge\|f\|_\infty\) be positive, and write \(p=f/M_0\), so \(0\le p\le1\). Let \(0<\epsilon<1/2\) be fixed.

For each direction \(j\) and each integer \(i\) with \(i/L\in K\), independently retain \(i\) with probability \(p(i/L)\); call the resulting macro digit set \(S_j\). For a specified h-element set \(J\) of directions and integer \(T\), count labeled macro tuples
\[
 Z_{J,T}=\sum_{\substack{(i_j)_{j\in J}\\ \sum i_j=T}}\prod_{j\in J}\mathbf1_{i_j\in S_j}.
\]
Uniformly for \(T/L\in I_\eta\),
\[
 \mathbb E Z_{J,T}=L^{h-1}(p^{*h}(T/L)+o(1))\ge (M_0^{-h}-o(1))L^{h-1}.
\]
The Riemann sum is uniform by the uniform continuity of the product integrand, in the h-1 independent coordinates and the translated target variable, on a fixed compact box.

Changing a single retention variable changes \(Z_{J,T}\) by at most \(O(L^{h-2})\): fix its coordinate, freely choose h-2 others, then the remaining coordinate is determined. There are \(O(L)\) variables for each fixed \(J\). The bounded-differences inequality therefore gives
\[
 \Pr(Z_{J,T}<(1-\epsilon)M_0^{-h}L^{h-1})\le e^{-c_1 L}
\]
for large \(L\), with \(c_1>0\) independent of \(J,T\). Likewise \(\Pr(|S_j|>(1+\epsilon)L\int p)\le e^{-c_2 L}\) by the same inequality for the sum of independent Bernoulli variables. Here \(w,h,f,\epsilon\) are fixed; the number of direction sets is constant and the number of relevant \(T\) is \(O(L)\). A union bound shows that for all large \(L\) there are deterministic macro sets satisfying **all** these lower bounds and size bounds. No independence across different \(J,T\) is required.

Choose
\[
 L=\left\lceil\left(\frac{g M_0^h}{(1-\epsilon)g_0}\right)^{1/(h-1)}\right\rceil .
\]
For sufficiently large \(g\), the macro multiplicity is at least \(g/g_0\), and the supports \(S_j/L\) lie in the fixed compact interior support of \(f\).

For every sufficiently large \(n\), choose the largest admissible \(q\) with \(LN(q)\le n\), so \(LN/n\to1\) as \(n\to\infty\) for fixed \(g,L,w\). Construct the integer set
\[
 A=\bigcup_{j=1}^w\{iN+a:i\in S_j,\ a\in A_j\subset[0,N-1]\}.
\]
It lies inside \(nK\) for sufficiently large \(L,n\): after division by \(LN\), stamps differ from the compact interior support by at most \(1/L\), and the factor \(LN/n\) tends to 1. In particular positive support \(K=[0,1]\) gives strictly positive integer stamps, for large \(L,n\).

For a target integer \(x\in nI\), write \(x=TN+r\), \(0\le r<N\) (also for negative \(x\)). For each of its \(g_0\) chosen micro-representations with distinct directions \(J\), the integer representatives sum to \(r+uN\) for some \(0\le u<h\). Choose macro tuples summing to \(T-u\). Since \((T-u)/L=x/(LN)-r/(LN)-u/L\), this macro target divided by \(L\) lies in \(I_\eta\) for all sufficiently large \(L,n\), uniformly in \(x,u\). Hence there are at least \(g/g_0\) such macro tuples for each micro-representation. They yield genuine distinct unordered h-element subsets of \(A\) summing to \(x\). Within a micro-representation the direction tags distinguish the summands, so different macro assignments give different subsets; across the selected micro-representations their direction sets differ. Thus the resulting multiplicity is at least \(g\).

The cardinality is at most \(w(q+O(1))(1+\epsilon)L\int p\). Since \(n\sim Lwq^h\) as \(n\to\infty\),
\[
 \limsup_{n\to\infty}\frac{|A|}{(h!gn)^{1/h}}
 \le (1+\epsilon)\int p\,\left(\frac{w^{h-1}L^{h-1}}{h!g}\right)^{1/h}.
\]
Let \(g\to\infty\), with \(w\) fixed. Then \(L^{h-1}/g\to M_0^h/((1-\epsilon)g_0)\), so the right-hand side tends to
\[
 (1+\epsilon)\left(\frac{w^{h-1}}{(1-\epsilon)h!g_0}\right)^{1/h}\int f .
\]
Take \(w\to\infty\), \(\epsilon\to0\), and densities approaching the variational infimum. Together with Section 3 this proves Theorem A. The order of limits is essential; all constants of the lattice construction may be enormous in \(w,h\), but are fixed before \(n\to\infty\).

## 6. One-sided boundary and an explicit continuum obstruction

The one-sided measure infimum is finite by the explicit integrable density below. Fix \(0<\delta<1/2\). Theorem A applied to \(K=[0,1], I=[\delta,1]\) realizes a mass arbitrarily close to \(V_h^+\), since any one-sided feasible measure is feasible on this interior interval. For all sufficiently large \(g\), and then all sufficiently large \(n\), this supplies a positive-integer set of size at most \((V_h^++\epsilon)(h!gn)^{1/h}\) covering integers in \([\delta n,n]\) with multiplicity \(g\).

Patch the remaining initial interval by dyadic pieces. Theorem A for \(I=[1/2,1],K=[0,1]\) supplies a constant \(C_h<\infty\) such that for every sufficiently large fixed \(g\), all integer scales \(m\ge m_0(g)\) admit positive-integer sets in \([1,m]\) of size at most \(C_h(h!gm)^{1/h}\), covering \([\lceil m/2\rceil,m]\). Start with \(m=\lceil\delta n\rceil\) and successively replace \(m\) by \(\lfloor m/2\rfloor\) until it is below \(m_0(g)\). The integer intervals are adjacent or overlap. Add \([1,m_0(g)]\cap\mathbb Z\) to cover the remaining feasible targets (all \(x\ge b_h(g)\) by the injection noted above). The extra cardinality is at most
\[
 C_h(h!g)^{1/h}\frac{(\delta n+1)^{1/h}}{1-2^{-1/h}}+m_0(g).
\]
Every patch uses positive distinct summands at most its own scale, and taking unions can only increase representation counts. Divide by \((h!gn)^{1/h}\), take \(n\to\infty\), then \(g\to\infty\), then \(\delta,\epsilon\to0\). Section 3 gives the matching lower bound. This proves Theorem B.

For ordinary \(F_h(n)\), discard stamps exceeding \(n\), which cannot help. In a size-d ordinary at-most-h basis, at most \(O_h(d^{h-1})\) distinct targets can fail to have a strict exact-h representation: all such targets are represented either by fewer than h terms or by h terms with a repetition, and the number of such multisets is \(O_h(d^{h-1})\). If the normalized cardinalities stay bounded, \(d=O_h(n^{1/h})\) and this exceptional count is \(o(n)\). Therefore the scaled counting measures \((h!n)^{-1/h}\sum_{a\in A}\delta_{a/n}\) have h-fold convolutions dominating the Riemann sums over all but \(o(n)\) integers in \([1,n]\). Passing to a weak limit as in Section 3 proves the first inequality of Corollary C.

For the explicit upper bound on the measure infimum, take
\[
 f_h(x)=\frac{x^{1/h-1}}{\Gamma(1/h)}\mathbf1_{(0,1]}(x).
\]
On \(0<x\le1\) the upper truncation does not affect the h-fold convolution. By the beta integral (or induction using the gamma convolution identity) it equals \(x^{h/h-1}/\Gamma(h/h)=1\). The integral of \(f_h\) is \(1/\Gamma(1+1/h)\), giving \((V_h^+)^h\le \Gamma(1+1/h)^{-h}\to e^\gamma\) using \(\log\Gamma(1+t)=-\gamma t+O(t^2)\). The probability density proportional to \(f_h\) thus has h-fold convolution exactly \(\Gamma(1+1/h)^h\) on \((0,1]\).

The lower bound \(V_h^+\ge1\) follows by mass. The infimum is attained by compactness, as in Section 2. If equality held, the probability measure's h-fold convolution would equal uniform measure on \([0,1]\) (domination with the same total mass). Its Fourier transform is an entire function, since the measure is supported on \([0,1]\); its h-th power would equal the entire Fourier transform of the uniform law, which has simple zeros at \(2\pi k\) for nonzero integers \(k\). An h-th power has zeros of multiplicity divisible by h, impossible. Thus \(V_h^+>1\).

## 7. Priority and exact scope

The order-two interval variational theorem is prior work: see A. Zumalacárregui Pérez, *Congruence problems and questions regarding sequences*, thesis, Chapter 5, Theorem 20 and the subsequent support-restricted variants (https://www.icmat.es/Thesis/AZumalacarreguiPerez.pdf). It concerns two-fold additive bases and the infimum of an integral under an autoconvolution lower bound. Related high-multiplicity continuum/discrete duality includes Cilleruelo--Ruzsa--Vinuesa's generalized Sidon theorem and Kravitz's generalized difference-basis theorem. We do **not** claim that the order-two correspondence is new. The arbitrary-h construction here uses the distinct-direction Vandermonde lift and independent digit selection rather than assuming an arbitrary-order generalization of the prior pair construction.

Faust--Tait, *Improved bounds on the postage stamp problem for large numbers of stamps*, arXiv:2507.23627v2, has a public lower-bound gap notice; the primary full text could not be retrieved during this invocation. The elementary beta convolution example proves a precise limitation of this variational relaxation, independently of whatever additional combinatorial constraints their actual proof uses. It does not settle their lower-bound claim. The normalized-limit upper theorem previously recorded in this project is unaffected.

Theorem A, its boundary version B, and the explicit connection to ordinary bases are supporting mathematical candidates pending independent review, particularly uniformity of macro Riemann sums, distinctness of the lifted representations, and current arbitrary-order literature. No verified-original-solution count increment.
