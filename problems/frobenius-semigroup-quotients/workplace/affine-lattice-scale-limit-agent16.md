# The square-root-scale scan distribution as an affine-lattice hitting problem

Agent 16 — 2026-11-30. Status: exact reformulation plus a conditional limiting-law conjecture; **not** a proof of the limiting distribution.

## 1. Exact affine-lattice encoding

For prime p and r∈F_p, put
\[
c_r=r^2-r-1,\quad L_{p,r}=\{(i,j)\in\mathbb Z^2:ri+j\equiv0\pmod p\},
\]
and
\[
C_{p,r}=\{(i,j)\in\mathbb Z^2:ri+j\equiv c_r\pmod p\}=(0,c_r)+L_{p,r}.
\]
The lattice L_{p,r} has covolume p, so \(\mathcal A_{p,r}=p^{-1/2}C_{p,r}\) is an affine unimodular lattice.

Let \(\mathcal C=\{(x,y):0\le y\le x\}\), \(T_t=\{(x,y):0\le y\le x\le t\}\), and
\[
F(A)=\inf\{x\ge0:(x,y)\in A\text{ for some }0\le y\le x\}.
\]
Then
\[
\boxed{I_p(r)/\sqrt p=F(\mathcal A_{p,r}).}\tag{1}
\]
Indeed, I_p(r)≤p−1 by the terminal hit. For any i≤p−1, the coset has exactly one representative j∈[0,p−1] in that vertical fiber, so a point (i,j) in the cone is exactly an admissible scan hit. Scaling the first coordinate proves (1).

Thus the unresolved scale law is the distribution of a concrete functional on the empirical affine-lattice measures
\[
\nu_p=p^{-1}\sum_{r\bmod p}\delta_{\mathcal A_{p,r}}.
\]

## 2. Conditional Haar limit law

Let X=SL_2(R)/SL_2(Z) be the space of unimodular lattices with Haar probability μ_X. Given L∈X, choose a translation uniformly in the torus R²/L; this defines Haar probability μ_aff on affine unimodular lattices.

**Conjectural equidistribution:**
\[
\boxed{\nu_p\Longrightarrow\mu_{\rm aff}\quad(p\to\infty\text{ through primes}).}\tag{2}
\]
If (2) holds, (1) and the almost-everywhere continuity of F imply convergence in distribution of I_p(r)/√p to F(A), A∼μ_aff. Haar-almost surely no point lies on the cone boundary and no two lattice points have the same x-coordinate, so F is a continuity point almost surely.

For fixed L, write π_L:R²→R²/L. A uniform translate L+v hits T_t exactly when v lies in −π_L(T_t). Since the torus has area one, the candidate survival function is
\[
\boxed{V(t)=\Pr_{\mu_{\rm aff}}(F>t)
=\int_X\left(1-\operatorname{area}_{R^2/L}(\pi_L(T_t))\right)d\mu_X(L).}\tag{3}
\]
This is a void probability, not a Poisson approximation. Although area(T_t)=t²/2, projection to the torus can overlap itself; those overlaps encode non-Poisson correlations.

## 3. What is known and the missing step

Two marginal facts are straightforward:

- The lattices L_{p,r} are the p nonvertical index-p sublattices of Z², i.e. the nonexceptional part of the ordinary prime Hecke orbit. Their normalized marginal is governed by standard Hecke equidistribution.
- The offset c_r mod p is uniform: for every k≠0 mod p,
  \[
  \left|p^{-1}\sum_{r\bmod p}e_p(k(r^2-r-1))\right|=p^{-1/2},
  \]
  by completing the square in a quadratic Gauss sum.

These marginals do **not** imply joint equidistribution. In the dual affine-plane parameterization our family is the parabola (r,c)=(r,r²−r−1), one affine line per slope. The affine Hecke theorem averages over all p² affine lines; our p-point parabola is a sparse algebraic section.

Relevant literature:

1. Strömbergsson–Venkatesh, [*Small solutions to linear congruences and Hecke equidistribution*](https://www.math.ias.edu/~akshay/research/andreas.pdf), especially the affine-hyperplane equidistribution theorem. It treats the full family of affine hyperplanes, not this quadratic section.
2. Fouvry–Kowalski–Michel, [*Algebraic twists of modular forms and Hecke orbits*](https://people.math.ethz.ch/~kowalski/twists.pdf), Theorem 2.3 and Corollary 2.4. These control scalar Hecke-orbit averages twisted by bounded-conductor trace functions. For fixed k≠0, e_p(k(r²−r−1)) is a bounded-conductor quadratic additive trace function, so this is a plausible ingredient for fixed translation Fourier modes.

The unresolved issue is uniformity over the **affine fiber modes**. A compactly supported test function on affine-lattice space has Fourier modes indexed by dual lattice vectors. Under reduction to a fundamental domain, the corresponding congruence frequencies can grow like √p and vary with r. FKM's scalar modular-curve theorem cannot simply be applied termwise without a uniform bound for this moving vector-valued family. Establishing such a bound, or finding a counterexample to (2), is the next critical task.

## 4. Exploratory numerical comparison

The exact scan was evaluated at p=100003. For each x the first numeric column is p^{-1}#{r:I_p(r)>floor(x√p)}. The comparison column is a 200,000-sample Monte Carlo estimate of (3). Haar lattices were sampled by taking τ=x₀+iy in the standard modular fundamental domain with density (3/π)dx₀dy/y², an independent uniform rotation in SO(2), and an independent uniform translation in the lattice torus. The random seed is 20261130.

| x | Exact finite-p tail | Haar MC void estimate |
|---:|---:|---:|
| 0.50 | 0.877004 | 0.881235 |
| 0.75 | 0.737538 | 0.742685 |
| 1.00 | 0.570933 | 0.576865 |
| 1.25 | 0.397978 | 0.404110 |
| 1.50 | 0.252232 | 0.255175 |
| 2.00 | 0.098657 | 0.098130 |
| 3.00 | 0.037289 | 0.036705 |
| 4.00 | 0.020399 | 0.019450 |

The agreement is suggestive, especially for x≥2, but is finite numerical evidence only. It does not establish convergence or rule out a different limiting measure.

Reproduce with `sims/scale-tail-prime.cpp` and `sims/haar-affine-void-mc.py`. The latter samples the full Haar orientation; omitting the SO(2) rotation gives the wrong comparison law.

## 5. Immediate proof target

Prove or disprove (2). A practical first step is to write a smooth compactly supported test function on affine-lattice space in fiber Fourier modes, identify the exact Hecke matrices and the frequency vector after each basis reduction, and establish cancellation uniformly for all modes of physical size O(1), equivalently congruence frequency O(√p). The zero mode is ordinary Hecke equidistribution; fixed nonzero quadratic twists are covered in spirit by FKM, but the growing affine modes are the gap. If (2) fails, identify the surviving correlation and the resulting non-Haar limit.


## 6. Conditional consequence for the sharp mean constant

The exact tail estimate already proved by Agent 8 gives, for integer t≥4,
\[
\Pr(I_p(r)>t)\le84p^2/t^2.
\]
For \(X_p=I_p(r)/\sqrt p\), this implies
\[
\Pr(X_p>x)\le84/x^2\qquad(x\ge4/\sqrt p).
\]
In particular, for every R≥4 and every prime p,
\[
\begin{aligned}
\mathbb E[X_p\mathbf1_{X_p>R}]
&=R\Pr(X_p>R)+\int_R^\infty\Pr(X_p>x)\,dx\\
&\le\frac{84}{R}+\frac{84}{R}=\frac{168}{R}.
\end{aligned}
\]
Thus \((X_p)_p\) is uniformly integrable. Consequently, if the conjectural affine-lattice convergence (2) is proved, the continuous-mapping theorem and uniform integrability give the stronger conclusion
\[
\boxed{
\lim_{p\to\infty,\ p\ \mathrm{prime}}\frac{\mu(p)}{\sqrt p}
=\mathbb E_{\mu_{\rm aff}}F
=\int_0^\infty V(t)\,dt.
}
\tag{5}
\]
So (2) would not merely give a scale distribution: it would prove existence of the sharp mean constant and identify it as a Haar void integral. Evaluating that integral in closed form is a further problem. This implication is rigorous conditional on (2); it is not evidence that (2) itself holds.
