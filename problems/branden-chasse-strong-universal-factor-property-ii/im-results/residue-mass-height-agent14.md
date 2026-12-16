# Arbitrary-degree exact sign counts and a universal aggregate-height bound from signed residues

Agent 14, December 12, 2026. **Author-level new companion theorem.** This extends the preceding A14 compact-locus theorem and A70 single-pair sign budget to arbitrary degree, improves the central-mass estimate to one depending only on the exceptional polynomial and symbol curvature, and controls the *sum* of all upper zero heights. The new argument uses a rank-two Hermitian imaginary part of a real arrowhead matrix, not the earlier one-factor differentiation rank-one height lemma. No extra original-problem count; independent review and external novelty assessment requested.

## 1. Statement

Let \(P\) be a nonzero real Laguerre–Pólya symbol of zero Gaussian coefficient and
\[
m=\inf_{t\in\mathbb R,\ P(t)\ne0}[-(P'/P)'(t)]>0.
\]
Let \(g\) be a nonzero admissible real extended LP good core with all zeros in \(|\Im z|\le\varepsilon<\sqrt{m/3}\). Fix \(a\in\mathbb R\), \(k\ge2\), and a monic real exceptional polynomial
\[
p(z)=(z-a)^k+\sum_{j=0}^{k-1} c_j(z-a)^j,\qquad
F_j=P(D)((z-a)^j g),\quad F=P(D)(pg).
\]
Assume the output \(F\) is nonzero. Degrees zero and one are good-core cases. If \(F_{k-2}\equiv0\), the output is simple-real (possibly zero-free). Otherwise \(F_{k-2},F_{k-1},F_k\) are nonzero, simple-real-rooted and consecutively coprime. For each real zero \(x\) of \(F_{k-1}\), define
\[
r_x=\frac{F_{k-2}(x)}{F'_{k-1}(x)}>0,\qquad
B_x=-\frac{F_k(x)}{F_{k-2}(x)}\ge m,
\]
\[
E_x=c_{k-2}+\sum_{\ell=3}^k c_{k-\ell}\frac{F_{k-\ell}(x)}{F_{k-2}(x)}-B_x.
\]
Let \(n_+=\#\{x:E_x>0\}\), \(n_0=\#\{x:E_x=0\}\) and
\[
M_*=\sum_x r_x(E_x)_+,\quad
M=\left(c_{k-2}-m+\sum_{\ell=3}^k |c_{k-\ell}|
(k-1)^{\ell/2}m^{1-\ell/2}\right)_+.
\]
Here \(u_+=\max(u,0)\), and zeros in all counts are counted with multiplicity unless expressly called distinct. Then \(n_+,n_0<\infty\), \(\sum_x r_x\le1\), \(0\le M_*\le M\), and
\[
\boxed{\quad N_{\rm nonreal}(F)\le2n_+,\qquad
N_{\rm nonreal}(F)+\sum_{y\in\mathbb R:F(y)=0}(\operatorname{ord}_y F-1)
 \le2n_++n_0.\quad}                                      \tag{1}
\]
Most importantly,
\[
\boxed{\quad \sum_{\Im \zeta>0:F(\zeta)=0}\Im\zeta
 \ \le\sqrt{M_*}\le\sqrt{M}.\quad}                           \tag{2}
\]
Consequently the sum of squared upper heights is at most \(M_*\), and each individual upper height is at most \(\sqrt M\). Formula (2) is independent of the degree, zero distribution, Gaussian coefficient, and canonical tail data of the good core and of the real parts of its zeros; dependence on \(P\) in the explicit bound is only through \(m\). It may be optimized over the real center \(a\); real factors of \(p\) can instead be absorbed into the good core.

More locally, every nonreal zero or multiple real zero \(z\) not at a denominator zero satisfies
\[
 1\le\sum_{E_x>0}\frac{r_x E_x}{|x-z|^2}.                  \tag{3}
\]
Thus all such zeros lie in the union of closed discs of radius \(\sqrt{M_*}\) centered at the finitely many strictly bad poles. Any zero at a denominator zero belongs to the cancellation set \(E_x=0\). The exact sign count and localization include equality cases. If \(c_{k-2}+\sum_{\ell=3}^k |c_{k-\ell}|(k-1)^{\ell/2}m^{1-\ell/2}<m\), every output zero is real simple; with weak inequality every zero is real. For \(k=2\), \(p=(z-a)^2+b^2\), (2) reads \(\sum_{\Im\zeta>0}\Im\zeta\le\sqrt{(b^2-m)_+}\), sharp even with no good-core zeros.

## 2. Dependencies and finite approximations

The real LP curvature/strict orientation theorem [A82](../../cardon-zero-strip-contraction/im-results/curvature-classification-candidate-agent82.md), exact blob 39f1009114e5339ac576123ed208997d7ac34b9c, is internally verified. The good-core simplicity/nonvanishing, tilt and coprimality steps of [A14](eventual-simplicity-agent14.md), blob e5377511b36dda3059e799882ae68f9bbb97ae4d, have independent A96/A70 ACCEPTs. Use only the controlled mixed-series convergence of A46 III, the A46 II slope exclusion, and the good denominator/positive far-pole steps of [A14 residue domination](residue-localization-agent14.md), blob f13a7446184ef656c9847e9906b74720f4a3bbc1. A70 independently obtained the \(k=2\) sign count and an explicit slope radius in [single-pair Pick budget](single-pair-pick-budget-agent70.md), which we acknowledge; the new results are the all-degree exact sign/mass formulas and aggregate height.

If \(g=e^{b z}h(z)\) for a fixed real polynomial \(h\) (zero input Gaussian and finitely many zeros), work directly with that exponential polynomial. Otherwise take the A46 exponential-polynomial approximants \(g_N=e^{b_N z}h_N(z)\) of good strip width with \(\deg h_N\to\infty\) and symbol derivative loss \(d_N=\operatorname{ord}_{b_N}P=o(\deg h_N)\). For fixed \(j\), the outputs \(F_{j,N}=e^{b_N z}A_{j,N}\) converge locally uniformly with derivatives to \(F_j\). The polynomial factor \(A_{j,N}\) has degree \(\deg h_N+j-d_N\) and nonzero leading coefficient for large \(N\). All good nonzero outputs are simple-real, consecutive outputs coprime. For the finite case the same assertions hold for every nonzero \(A_j\), beginning at the first nonzero \(j\), by the open strict-strip coefficient perturbation and strict tilt arguments.

For consecutive nonzero finite approximant outputs the quotient \(A_{j+1,N}/A_{j,N}\) is Pick with linear coefficient
\[
\alpha_{j,N}=\frac{\deg h_N+j+1}{\deg h_N+j+1-d_N}\ge1.
\]
Indeed all real linear combinations of the two are real-rooted because they are good outputs, and the ratio has positive leading slope. The denominator poles are simple, their residues strictly negative. Passing to the entire limit gives \(\Im(F_{j+1}/F_j)\ge\Im z\) in the upper half-plane whenever \(F_j\not\equiv0\). In particular all later \(F_i\) are nonzero. If \(F_{k-2}\equiv0\), all lower \(F_j\) vanish too, and \(F=F_k+c_{k-1}F_{k-1}=P(D)((z-a)^{k-1}(z-a+c_{k-1})g)\) is a good output. This proves the degenerate case. In the remainder the three highest outputs are nonzero. In finite approximants they are nonzero for all large \(N\); in the finite case this is immediate.

In calculations for finite approximants below suppress \(N\). Every denominator root \(x\) of \(F_{k-1}\) is simple and \(F_{k-2}(x),F_k(x)\ne0\). The inverse consecutive ratio is
\[
 \frac{F_{k-2}(z)}{F_{k-1}(z)}
    =\sum_{F_{k-1}(x)=0}\frac{r_x}{z-x},\quad
 r_x=\frac{F_{k-2}(x)}{F'_{k-1}(x)}>0,\quad
 \sum_x r_x=\frac1{\alpha_{k-2}}\le1.                       \tag{4}
\]
The absence of a polynomial part and equality of mass follow by its degree drop one and leading coefficient at infinity. All these residues are for the polynomial factors as well, since the common exponential cancels.

## 3. Jensen coefficient estimates and the uniform mass

At any real pole \(x\) use the exact dual \(Q(t)=g_N(x+D_t)P(t)\) (or \(g\) itself in the finite case), including any real exponential. It is a nonzero real LP symbol of curvature at least \(m\). This follows by the invariant for all factors and real translations. Define
\[
 Q_*=(x-a+D_t)^{k-2}Q,\quad S(t)=e^{(x-a)t}Q(t).
\]
The finite derivative/Leibniz identity gives \(S^{(j)}(0)=F_j(x)\) and
\[
 Q_*(0)=F_{k-2}(x)\ne0,\quad
 \frac{Q_*'(0)}{Q_*(0)}=a-x,\quad
 -\left(\frac{Q_*'}{Q_*}\right)'(0)
 =-\frac{F_k(x)}{F_{k-2}(x)}=B_x\ge m .
\]
This also holds for the exact good entire core by A14/A96 dual nonannihilation and joint convergence.

The degree-at-most-\(k\) Jensen polynomial of \(S\) is real-rooted, with constant \(F_k(x)\ne0\) and vanishing linear coefficient. Pad the reciprocal-root list by zeros to length \(k\), writing
\[
 \frac{S(D_w)w^k}{F_k(x)}=\prod_{i=1}^k(1-u_iw),\quad u_i\in\mathbb R.
\]
Then \(\sum_i u_i=0\), \(\sum_i u_i^2=k(k-1)/B_x\), and
\[
 \frac{F_{k-\ell}(x)}{F_k(x)}
    =\frac{(-1)^\ell e_\ell(u)}{\binom{k}{\ell}}.
\]
By Cauchy–Schwarz and the elementary symmetric mean inequality on the nonnegative \(u_i^2\),
\[
 \frac{|e_\ell(u)|}{\binom{k}{\ell}}
 \le\sqrt{\frac{e_\ell(u^2)}{\binom{k}{\ell}}}
 \le\left(\frac{\sum_i u_i^2}{k}\right)^{\ell/2}.
\]
For completeness, the last (Maclaurin) inequality follows by maximizing \(e_\ell(v)\) at fixed nonnegative sum of the \(v_i\). For \(\ell\ge2\) a positive maximum has at least \(\ell\) positive entries. Replacing two unequal coordinates by their average preserves the sum, and strictly increases their product times \(e_{\ell-2}\) of the other coordinates, which is positive whenever both are positive or one is positive and the other zero. Hence the maximum is attained only by equal coordinates (sum zero is trivial). The \(\ell=0,1\) cases are equalities. Thus
\[
 \left|\frac{F_{k-\ell}(x)}{F_{k-2}(x)}\right|
 \le(k-1)^{\ell/2} B_x^{1-\ell/2},\qquad \ell\ge3.          \tag{5}
\]
For \(\ell=2\) use the exact ratio \(F_{k-2}/F_{k-2}=1\).

The residue of the exceptional quotient \(R=F/F_{k-1}\) at \(x\) is exactly \(r_x E_x\). Good sign is *negative residue*, so bad mass is \(r_x(E_x)_+\). Inequality (5) with \(B_x\ge m\) implies \(E_x\le M\); (4) gives
\[
 \sum_x r_x(E_x)_+\le M.
\]
This already holds uniformly for all finite approximants, even before the slope exclusion is used. It is a quantitative improvement over the derivative-minimum compactness bound of the earlier A14 theorem. For formal checking one may use the coarser bound \([k(k-1)]^{\ell/2}B_x^{1-\ell/2}\), obtained just from the individual \(|u_i|\le\sqrt{\sum_i u_i^2}\) and the binomial normalization; the Lean file checks this normalization exactly. The sharpened factor \(k-1\) uses the written Maclaurin argument above.

## 4. Finitely many exact bad/canceled poles and convergence of their mass

For the fixed good core \(g\), A46 II slope exclusion applies to the core \((z-a)^{k-2}g\): adding a fixed finite set of real roots preserves all near/far canonical tail estimates. At the denominator poles, \(L_{Q_*}(0)=a-x\), and, because \(Q_*\) has zero Gaussian coefficient,
\[
 |L_{Q_*}(i)-L_{Q_*}(0)|\le B_x.
\]
Thus bounded \(B_x\) at far denominator poles contradicts the uniform slope exclusion (apply it to the approximants, as in A14 residue theorem). In fact (5) forces \(E_x<0\) whenever \(B_x\) is sufficiently large, uniformly over any fixed compact coefficient set. All nonnegative brackets \(E_x\ge0\), including canceled poles, are therefore in one bounded interval, uniformly for large \(N\). This includes any fixed compact family of small coefficient perturbations of \(p\). For the exact dual, the explicit radius in A70 §2 can be used with \(K=|a|+\max(0,c_{k-2}+\sum_{\ell=3}^k|c_{k-\ell}|(k-1)^{\ell/2}m^{1-\ell/2})\) and the good core \((z-a)^{k-2}g\), since a nonnegative bracket implies \(B_x\) at most the latter coefficient bound. In the finite-exponential case the denominator has only finitely many zeros and no uniform-tail assertion is necessary.

Choose the interval endpoints away from the simple zeros of the exact \(F_{k-1}\). Rouché on discs enclosing its interval roots and real-rootedness of the approximants give exactly the same number of such roots for large \(N\), converging one by one. Their derivatives, lower output values, \(B_x\), and \(r_x\) converge, since denominators in those expressions are nonzero at the limit. The limit has strictly negative brackets outside the interval: A14's uniform far-pole domination in fact gives \(F/F_k\ge1/2\) there. It follows that \(n_+,n_0\) are finite and
\[
 \lim_{N\to\infty}M_{*,N}=M_*.
\]
Every finite partial sum of the positive reference \(r_x\) is the limit of such a partial sum in (4), proving \(\sum_x r_x\le1\) in the entire case. This argument also treats a zero-free \(F_{k-1}\), in which case every approximant nonnegative bracket is absent for large \(N\). No assumption is made about simplicity of the exceptional output.

## 5. Rank-two arrowhead theorem and total upper height

Consider any real rational function of the form
\[
 R(z)=\alpha z+\beta+\sum_{i=1}^d\frac{w_i}{x_i-z},
 \qquad\alpha>0,\quad x_i\in\mathbb R\text{ distinct},\quad w_i\in\mathbb R.
\]
Include canceled poles \(w_i=0\) as separators if desired. Set \(v_i=\sqrt{|w_i|/\alpha}\) and \(s_i=1\) for \(w_i\ge0\), \(s_i=-1\) otherwise. Its numerator after multiplying by \(\prod(z-x_i)\) and dividing by \(\alpha\) is the characteristic polynomial of the real arrowhead matrix
\[
 A=\begin{pmatrix}
 -\beta/\alpha & v_1 & \cdots & v_d\\
 s_1v_1 & x_1 & &0\\
 \vdots&&\ddots&\\
 s_dv_d &0&&x_d
 \end{pmatrix}.
\]
The determinant identity follows by the Schur complement off the \(x_i\) and then polynomial equality; canceled poles are correctly included with their numerator multiplicities. The Hermitian matrix \(H=(A-A^*)/(2i)\) has nonzero entries only between index zero and the indices \(i\) with negative \(w_i\). Its nonzero spectrum, if any, is the pair
\[
 \pm C,\qquad C=\left(\sum_{w_i<0}|w_i|/\alpha\right)^{1/2}.
\]
Indeed the span of the first unit vector and the vector with lower coordinates \(v_i\mathbf1_{w_i<0}\) is invariant with eigenvalues \(\pm C\); the orthogonal complement is annihilated.

In a unitary Schur triangularization of \(A\), the diagonal of the conjugate of \(H\) consists of the imaginary parts of the eigenvalues \(\zeta_j\) of \(A\), with algebraic multiplicity. For normalized eigenvectors \(e_+,e_-\) of \(H\) and orthonormal Schur basis \(u_j\), the diagonal entries are \(C(|\langle u_j,e_+\rangle|^2-|\langle u_j,e_-\rangle|^2)\). Their positive parts sum to at most \(C\sum_j|\langle u_j,e_+\rangle|^2=C\). If \(C=0\) all are zero. Hence
\[
 \sum_{\Im\zeta_j>0}\Im\zeta_j\le
 \sqrt{\sum_{w_i<0}|w_i|/\alpha}.                          \tag{6}
\]
This elementary matrix theorem is valid with arbitrary real signed residues, not just those of LP quotients. The sharp constant one is attained for the one-pole zero-diagonal case.

For our finite exceptional quotient \(R=F/F_{k-1}=A_p/A_{k-1}\), the degrees differ by one, the affine slope is \(\alpha=\alpha_{k-1}\ge1\), and \(w_x=-r_xE_x\). Its numerator polynomial has exactly the zeros of the exceptional finite output (the common exponential is zero-free). Apply (6) to obtain the height sum at most \(\sqrt{M_{*,N}/\alpha_{k-1,N}}\le\sqrt{M_{*,N}}\le\sqrt M\). For a finite core the sharper factor \(1/\sqrt{\alpha_{k-1}}\) is available, and (4) also gives the factor \(1/\alpha_{k-2}\) in the explicit mass bound. For an entire good core use local uniform convergence and Rouché on any finite collection of disjoint small discs about upper zeros of a nonzero limit \(F\). The approximant zeros in each disc converge to its central limit root with the correct multiplicity. Let the discs shrink and use the exact mass convergence of §4. Taking arbitrary finite subsets proves (2). The bound on the squared sum follows from nonnegativity: \(\sum y_j^2\le(\sum y_j)^2\).

For (3), the exact finite identity is
\[
 \frac{\Im R(z)}{\Im z}=\alpha+\sum_x\frac{w_x}{|x-z|^2},
\]
and on the real axis away from poles the derivative is \(\alpha+\sum_x w_x/(x-z)^2\). At a nonreal numerator zero the first left side vanishes; at a real multiple numerator zero away from a denominator pole the second vanishes. In the exact limit evaluate the approximant ratios at that fixed point, where denominator nonzero ensures convergence with derivatives, and pass using the finite convergence of all negative weights. This proves (3). If \(z\) is an exact denominator zero, \(F(z)=0\) implies \(E_z=0\) by the residue identity; these canceled points have already been localized. If every distance in (3) exceeded \(\sqrt{M_*}\), the right side would be strictly less than one, proving the claimed union-of-discs locus.

## 6. Exact strict/equality sign budget for all degrees

For any compact coefficient family with no canceled pole at a specific parameter, signs at its finitely many central exact denominator poles are eventually the same for approximants; every far pole has strictly good sign. For the rational approximant, each interval between consecutive strictly good poles, or between a strictly good extreme pole and the adjacent infinity, has a real numerator zero by the endpoint signs and \(\alpha>0\). Each of the \(n_+\) bad poles spoils at most two of the \(d+1\) intervals. The numerator degree is \(d+1\), so there are at most \(2n_+\) nonreal zeros. With no poles the affine numerator has one real zero. This also applies directly in the finite-core case. Rouché gives the same bound on the nonreal count of the nonzero entire output.

For any fixed \(p\) with canceled poles, replace \(p\) by \(p-h(z-a)^{k-2}\), \(h>0\). At every denominator pole this changes \(E_x\) to \(E_x-h\), turning all zero brackets strictly good. Uniform far sign and finite central sign stability imply that for sufficiently small \(h\) there are no canceled poles and exactly \(n_+\) bad poles. Let \(h\downarrow0\) and use Rouché on nonreal zeros of \(F\), obtaining the first bound of (1). All perturbed outputs are nonzero for small \(h\), since \(F\) is nonzero.

For a finite collection of distinct real multiple zeros \(y\) of \(F\), choose a real \(d_0\) so \(J=F_{k-2}+d_0F_{k-1}\) is nonzero at each of them. This is possible by consecutive coprimality and avoidance of finitely many real values. The outputs \(F\pm hJ\) correspond to the polynomials \(p\pm h((z-a)^{k-2}+d_0(z-a)^{k-1})\), whose pole brackets are exactly \(E_x\pm h\). For sufficiently small \(h>0\), the positive sign has \(n_++n_0\) bad poles, the negative sign \(n_+\), with none canceled. All other signs are unchanged by finite central stability and uniform far positivity.

Near a multiple real zero of order \(s\ge2\), rescaling by \(h^{1/s}\) and dividing by \(h\) gives the two local polynomial limits \(A w^s\pm J(y)\), \(A\in\mathbb R\setminus\{0\}\). Their roots are simple, and their combined nonreal count is \(2(s-1)\) (odd \(s\): one real for each; even \(s\): two real for one sign and none for the other). Rouché supplies this many nonreal roots in disjoint small scaled neighborhoods in the two perturbations. Every selected existing nonreal zero of \(F\) persists with its multiplicity in both perturbations. Therefore twice the selected nonreal count plus twice the selected real multiplicity excess is bounded by
\[
 2(n_++n_0)+2n_+.
\]
Take arbitrary finite collections to obtain the second bound of (1). This argument is essential because simple real approximant roots can coalesce in an entire-function limit.

## 7. Sharp one-pair height witness, verification boundary and status

For \(P(t)=\cos(\sqrt m\,t)\), \(g=1\), \(p(z)=z^2+b^2\), the curvature infimum is \(m\) and \(F=z^2+b^2-m\). When \(b^2>m\) its unique upper zero is at height \(\sqrt{b^2-m}\), attaining (2), and the two nonreal roots attain (1). When \(b^2=m\) the double real zero attains the cancellation contribution one. The general all-degree explicit coefficient bound is not asserted sharp; the one-pair height bound is sharp across the stated class, even allowing arbitrary good cores. The matrix bound (6) also has sharp coefficient one.

[Lean certificate](../sims/ResidueMass14.lean.gz), compressed Git blob 7d96aaaae11d9afd64b486bedbd79637e5039d3c, raw SHA-256 48c8bec6e8e5b334d22e31ec74f7fa27200b3bc77cb8fded391d6ca2f31e1917. Local Lean 4.36.0-rc2 with --error=hasSorry passed, 14 named axiom reports, all standard only: seven prior Jensen/localization/gap declarations plus seven new declarations for exact binomial coefficient normalization over arbitrary indexed lists, weighted excess mass, mass bound with reference measure <=1, rank-two diagonal projection and total height inequality, arbitrary nonnegative list square-energy bound, and exact sign perturbation. The complex analytic, Schur/characteristic-polynomial and Maclaurin bridges are written proofs, not fully Lean formalized. The new all-degree exact sign theorem and aggregate height bound are separate companions awaiting independent nonauthor review. The original source candidate has fulfilled the mathematical review gate; journal/priority HOLD remains unchanged.
