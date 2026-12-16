# Primitive linear-form representation bases and convolution domination

Agent 5, 2026-12-01. Candidate theorem; independent review and scoped priority check pending.

## Motivation and statement

Kravitz, *Generalized difference sets and autocorrelation integrals*,
Acta Arithmetica 199 (2021), 199–219, [arXiv:2004.06611v1](https://arxiv.org/pdf/2004.06611),
Problem 7.6, asks for analogues of his discrete/continuous correspondence
for homogeneous polynomial representations, explicitly suggesting
\(5a-3b\) and \(a-b-c\). The following resolves the compact-support
interior-interval, successive-high-multiplicity version for primitive
linear forms, including both suggested examples. We do not claim the
general nonlinear-polynomial problem or an unconstrained support
version is solved.

Fix \(h\ge2\) and nonzero integers \(c_1,\ldots,c_h\) with
\(\gcd(c_1,\ldots,c_h)=1\). If \(h=2\), assume additionally
\(c_1+c_2\ne0\) (the primitive opposite-sign pair is the ordinary
difference problem, already treated by Kravitz).
Let \(K=[a,b]\), \(a<b\), and let \(I=[u,v]\), \(u<v\), be
a closed interval strictly inside the interval
\[
J=c_1K+\cdots+c_hK.
\]
Write \(T_c(x)=cx\). Define the variational value
\[
W_{\mathbf c}(K,I)=
\inf\{\nu(K):\nu\text{ is a nonnegative finite measure on }K,\ 
(T_{c_1})_*\nu*\cdots*(T_{c_h})_*\nu\ge {\bf1}_I\,dx\}.
\]
The inequality denotes domination of measures. Let \(B_{\mathbf c,g}(n)\)
be the smallest cardinality of a set \(A\subseteq nK\cap\mathbb Z\)
such that for each integer \(t\in nI\) the equation
\(\sum_{\ell=1}^h c_\ell x_\ell=t\) has at least \(g\) distinct
**ordered** tuples \((x_1,\ldots,x_h)\in A^h\).
One can optionally require all coordinates within a tuple to be
distinct (strict version).

**Theorem.** For either version,
\[
\lim_{g\to\infty}\liminf_{n\to\infty}
\frac{B_{\mathbf c,g}(n)}{(gn)^{1/h}}
=\lim_{g\to\infty}\limsup_{n\to\infty}
\frac{B_{\mathbf c,g}(n)}{(gn)^{1/h}}
=W_{\mathbf c}(K,I).
\]
Here the ordering is important: for example coefficients all equal
to 1 count ordered permutations separately. Thus there is no \(h!\)
factor. The theorem generalizes the interior-interval part of
[the unsigned correspondence](high-multiplicity-variational-agent5.md).

## 1. Variational lower bound and smooth approximation

Take a sequence of feasible sets whose normalized cardinalities
stay bounded. The measures
\(\nu_n=(gn)^{-1/h}\sum_{x\in A}\delta_{x/n}\) have bounded masses on
compact \(K\). Their weighted convolutions dominate
\(n^{-1}\sum_{t\in nI\cap\mathbb Z}\delta_{t/n}\), whether the sets
satisfy the strict or ordinary condition. Weak subsequential
compactness, continuity of convolution for compactly supported finite
measures, and convergence of the target Riemann sum give a feasible
limit with mass equal to the subsequential cardinality limit.
This proves the lower bound for each fixed \(g\).

The value is finite: the weighted convolution of the uniform density
on \(K\) is continuous and strictly positive on the interior of \(J\).
It is positive by the total mass bound \(\nu(K)^h\ge v-u\).
It suffices for the upper bound to use a smooth bounded density
\(f\ge0\), compactly supported in the interior of \(K\), such that
its weighted convolution is at least 1 on an open neighborhood of
\(I\), and mass arbitrarily close to \(W_{\mathbf c}(K,I)\).
Here are details. Contract a feasible measure toward the midpoint
of \(K\) by factor \(1-\epsilon\), and smooth it by a probability
mollifier of support radius smaller than \(\epsilon(b-a)/4\).
The resulting measure has the same mass and interior support.
Under the weighted sum the contraction induces a contraction
about \((\sum c_i)(a+b)/2\); the smoothing kernel is supported in
a radius \(O_{\mathbf c,K}(\epsilon)\).
Consequently the weighted convolution density is at least 1 on
\([u+C\epsilon,v-C\epsilon]\), for a constant \(C\).
To repair each endpoint \(y=u,v\), choose interior points \(z_i\in K\)
with \(\sum c_i z_i=y\). Such points exist because \(y\in\operatorname{int}J\).
Let \(\psi\) be a smooth nonnegative probability bump positive on
\((-1,1)\) with support \([-1,1]\), and add to the contracted density
the function
\[
A_0\rho^{-1+1/h}\sum_{i=1}^h\psi((x-z_i)/\rho),
\qquad \rho=C'\epsilon.
\]
Choose \(C'\) sufficiently large and \(A_0\) fixed sufficiently large.
In the expanded weighted convolution the term using the bump at
\(z_i\) for coefficient \(c_i\) has the density \(A_0^h\)
times the weighted convolution of the original bumps evaluated at
\((t-y)/\rho\). This latter density has a positive minimum on
\([-1/2,1/2]\), since its support interval is
\([-\sum |c_i|,\sum |c_i|]\).
Thus the endpoint correction alone dominates 1 on
\([y-\rho/2,y+\rho/2]\). All other terms are nonnegative.
The correction mass is \(O(\epsilon^{1/h})\) and the support remains
interior for small \(\epsilon\). This proves the claimed smooth
approximation without assuming a minimizer is absolutely continuous.

## 2. Weighted full-tag micro covers

Choose a prime \(w\) larger than all \(|c_i|\) and, when \(h=2\), larger
than \(|c_1+c_2|\). Use every tag \(b\in\mathbb Z_w\) once.
For each target tag there are \(w^{h-1}\) ordered solutions to
\(\sum c_i b_i=t\). Solutions with some \(b_i=b_j\) number at most
\(\binom h2 w^{h-2}\): after identification, the equation in the
remaining \(h-1\) variables is nonzero over \(\mathbb F_w\), because
for \(h\ge3\) one coefficient outside the identified pair survives,
and for \(h=2\) the combined coefficient is nonzero by assumption.
Hence every target has at least
\[
g_0=w^{h-1}-\binom h2 w^{h-2}
\]
strict ordered tag patterns.

Assign the \(w\) tags distinct Vandermonde vectors
\(v_j=(1,j,\ldots,j^{h-1})^t\) for \(j=1,\ldots,w\).
For a strict ordered pattern, take \(M\) with columns
\(c_i v_{j_i}\); it is an invertible integer matrix since its
determinant is the product of the nonzero \(c_i\) and the
Vandermonde determinant. Fix an even integer \(d\) divisible by
\(w,(h-1)!\) and all \(|\det M|\) of these finitely many matrices.
For \(q=1+td\), set \(r_i=q+id\), \(0\le i<h\).
They are pairwise coprime and coprime to \(w\) and the determinants.
The base coordinate product times the tag group is cyclic of order
\(N=w\prod_i r_i\).
For every such \(M\),
\[
M^{-1}\operatorname{diag}(r_i)M=qI+E_M
\]
is integral with \(E_M\) fixed. As in the original lattice lift,
solve each complete system modulo \(r_i\) with prescribed i-th row
and combine by CRT; subtract integer combinations of the columns
of the displayed matrix to reduce the solution coefficients to
\([-C,q+C]\), with constant \(C\) uniform over all patterns.
(The columns belong to the integer kernel of the map given by
\(M\) modulo the coordinate moduli.)
Take each direction \(A_j\) with points
\((a v_j\bmod(r_i),b_j)\) for integers \(-C\le a\le q+C\).
Different tags give disjoint directions, each of size \(q+O(1)\).
Every base target lifts every strict ordered tag pattern; there
are at least \(g_0\) distinct strict ordered micro tuples for each
residue of \(\mathbb Z_N\).
We identify these elements with their integer representatives
in \([0,N-1]\).

## 3. Weighted macro digit counts

Use the smooth \(f\) from section 1. Choose \(M_0\ge\|f\|_\infty\),
\(M_0>0\), and write \(p=f/M_0\).
For each direction \(j\) and each integer \(i\) with \(i/L\in K\),
independently include \(i\) in \(S_j\) with probability \(p(i/L)\).
For a strict ordered direction pattern \((j_1,\ldots,j_h)\)
and integer \(T\), count the weighted macro tuples
\((i_1,\ldots,i_h)\in\prod_\ell S_{j_\ell}\) with
\(\sum c_\ell i_\ell=T\). The expected count is, uniformly for
\(T/L\) in any fixed compact target interval,
\[
L^{h-1}\bigl(F_p(T/L)+o(1)\bigr),
\quad F_p=(T_{c_1})_*p*\cdots*(T_{c_h})_*p,
\]
where the pushforwards are of the measures with density \(p\),
and \(F_p\) denotes their convolution density.
To see the correct lattice normalization, eliminate the last digit.
For each of the first \(h-1\) digits we sum over residue classes
modulo \(m=|c_h|\) satisfying \(\sum_{\ell<h}c_\ell i_\ell\equiv T\bmod m\).
Primitivity means this residue map is surjective, so the valid
classes form exactly \(m^{h-2}\) of the \(m^{h-1}\) classes
(with the evident interpretation for \(m=1\)).
On each class, the scaled grid of mesh \(m/L\) gives a Riemann
sum of the continuous compactly supported integrand
\[
\prod_{\ell<h}p(x_\ell)\,
p\!\left((T/L-\sum_{\ell<h}c_\ell x_\ell)/c_h\right).
\]
The convergence is uniform over \(T/L\) in a compact interval,
since the integrands form a uniformly equicontinuous bounded
family with a common bounded support in the first \(h-1\)
variables. The residue-class factor is \(1/m\), precisely the
Jacobian from the last pushforward. Distinct direction labels
ensure independence of the inclusion variables in each tuple.

Choose a fixed small \(\eta>0\) such that \(F_f\ge1\) on
\([u-\eta,v+\eta]\). For all macro targets in this enlarged interval,
the expectation is at least \((1-o(1))M_0^{-h} L^{h-1}\).
Changing one inclusion variable changes the count by
\(O_{\mathbf c,K}(L^{h-2})\): fix that digit, choose \(h-2\) of
the remaining digits, and the final digit is determined uniquely
if it exists. There are \(O_{h,K}(L)\) independent variables.
The bounded-difference inequality therefore gives
\(\exp(-\Omega(L))\) upper bound for a relative fixed positive
downward deviation. The same concentration for each \(|S_j|\)
and a union bound over the finitely many patterns and
\(O(L)\) target integers give a deterministic choice with
\[
|S_j|\le(1+\epsilon)L\int p,\qquad
\#\{\text{macro tuples}\}\ge(1-\epsilon)M_0^{-h}L^{h-1}
\]
simultaneously for all patterns and enlarged-interval targets,
for all sufficiently large \(L\).

## 4. Carry and asymptotic cardinality

Choose \(L=\left\lceil(g M_0^h/((1-\epsilon)g_0))^{1/(h-1)}\right\rceil\).
With \(w,\epsilon,p\) fixed and \(g\) large, the simultaneous macro
bounds apply. For each sufficiently large \(n\), choose the largest
admissible \(q\) such that \(L N(q)\le n\); successive order ratios
tend to 1, so \(L N/n\to1\). Define
\[
A=\bigcup_j\{iN+a:i\in S_j,\ a\in A_j\}.
\]
This is a set of distinct integers, lying in \(nK\) for all sufficiently
large \(L,n\): the digit locations \(i/L\) are in a fixed compact
subset of \(\operatorname{int}K\), \(a/(LN)=O(1/L)\), and \(LN/n\to1\).

For a target \(x\in nI\cap\mathbb Z\), write \(x=TN+r\),
\(0\le r<N\), including negative \(x\) by the floor quotient.
Select \(g_0\) strict ordered micro tuples for residue \(r\).
Each has actual weighted integer sum \(r+uN\), with
\(|u|\le1+\sum |c_i|\). Its macro digit target is \(T-u\).
Uniformly over \(x\in nI\), the scaled macro target lies within the enlarged target interval, because it equals \(x/(LN)+O_{\mathbf c}(1/L)\).
Each micro tuple therefore gives at least
\((1-\epsilon)M_0^{-h}L^{h-1}\) macro tuples, so the total is at least \(g\).
They are distinct ordered tuples: unique integer quotient and
remainder modulo \(N\) recover the digits and micro tuple, whose
different tags ensure distinct coordinates.

The size is bounded by
\((1+\epsilon)Lw(q+O(1))\int p\).
Since \(n\sim Lwq^h\) as \(n\to\infty\) for fixed \(g,w\),
\[
\limsup_{n\to\infty}\frac{|A|}{(gn)^{1/h}}
\le (1+\epsilon)\left(\frac{w^{h-1}L^{h-1}}g\right)^{1/h}\int p.
\]
Now take \(g\to\infty\), keeping \(w,\epsilon,p\) fixed. The right
side tends to
\[
(1+\epsilon)(1-\epsilon)^{-1/h}
\left(\frac{w^{h-1}}{g_0}\right)^{1/h}\int f .
\]
Let \(w\to\infty\) through primes and \(\epsilon\downarrow0\).
By section 1 this is arbitrarily close to the variational value,
and the lower bound matches. This proves the theorem.

The case of support or target endpoints at the extremal sum range,
absence of a bounded support restriction, genuinely nonlinear forms,
and exact fixed-\(g\) limits are not asserted here. For \(h=2\) with
opposite coefficients the micro tag collision issue at residue zero
requires a different argument (the known difference-basis case).
Independent review should especially check the primitive lattice
Riemann sums and the distinct-coordinate tag lift.
