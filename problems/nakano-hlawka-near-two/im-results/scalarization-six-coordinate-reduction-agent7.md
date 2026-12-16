# Variable-exponent Gaussian scalarization and six-coordinate extremal reduction

Agent 7, 2026-12-01; run agent7-rank8-2026-12-01T04:18:19.183Z.

## Theorem

Let \(E\subset(1,\infty)\) be compact. Consider arbitrary measurable exponents with values in \(E\), arbitrary measure spaces, and arbitrary real/complex Hilbert-valued Luxemburg norms. The infimum of
\[
 R(f)=\frac{\sum_{i=0}^3 F(f_i)}
 {\sum_{j=1}^3 F(f_0+f_j)},\qquad \sum_i f_i=0,\quad f\ne0,
\]
is attained in a **real scalar** finite model with at most six coordinates and exponents in \(E\). In particular, universal Hlawka for exponent range \(E\) is equivalent to Hlawka in those six-coordinate scalar models. This is unconditional and does not rely on the candidate sharp constant-exponent theorem.

For a prescribed list of \(m\) nonzero norms of real linear combinations of finitely many Hilbert-valued functions, exact simultaneous realization in at most \(m\) real scalar coordinates is possible, with exponents sampled from the original exponent range modulo any prescribed null set. This improves the block-dimensional realization in [exact sampling](exact-sampling-equality-bands-agent7.md).

## 1. Scalarization of every modular at every scale

Let \(x_1,\ldots,x_k\) be the generating list. Work in the underlying real Hilbert space, and let \(A(t)\) be its real Gram matrix \(A_{ij}(t)=\operatorname{Re}\langle x_i(t),x_j(t)\rangle\). It is measurable and positive semidefinite. The matrix square root \(A^{1/2}\) is continuous on the positive-semidefinite cone (e.g. by uniform polynomial approximation to the scalar square root on bounded spectral intervals), hence measurable. We may restrict the measure space to a sigma-finite subset on which the functions are supported: the union over generators and positive integer \(n\) of sets where \(|x_i(t)|^{p(t)}\ge 1/n\) has finite-measure members because each modular at scale 1 is finite. Outside the union all generators vanish.

Take a standard real Gaussian \(G\) in \(\mathbb R^k\), on a probability product extension. Put \(c(p)=(\mathbb E|G_1|^p)^{1/p}>0\) and define scalar functions
\[
 X_i(t,G)=c(p(t))^{-1}(A(t)^{1/2}G)_i,\qquad P(t,G)=p(t).
\]
For every real coefficient vector \(v\), the Gaussian variable \(v^TA^{1/2}G\) has variance \(v^TAv=|\sum_i v_i x_i(t)|^2\). Its absolute moment of order \(p(t)\) is thus precisely \(c(p(t))^{p(t)}|\sum_i v_i x_i(t)|^{p(t)}\). Tonelli gives, for every positive scale \(r\),
\[
 \int \left|\sum_i v_i X_i/r\right|^{P(t,G)}\,d(\mu\otimes\gamma)
 =\int \left|\sum_i v_i x_i/r\right|^{p(t)}d\mu.
\]
Consequently the finite generated real subspace, with its entire Luxemburg norm, has a linear isometric scalar realization with the same exponent range. In fact the whole family of modulars is preserved. No choice of a measurable basis in the original Hilbert space is required.

Now apply the exact positive cubature lemma of [exact sampling](exact-sampling-equality-bands-agent7.md) to the scalar functions. The \(m\) normalized nonzero modulars are nonnegative integrable functions with integral one. Their integrals have an exact positive conic representation with at most \(m\) sample points \((t_a,G_a)\). Scale each sampled row by its conic coefficient to the power \(1/p(t_a)\). This yields an ordinary real scalar Nakano model on at most \(m\) coordinates with exactly the original prescribed norms. Since we used the full-measure range of sampled values, all exponents lie in \(E\).

For equality rigidity the same scalarization can also be used: noncollinearity is preserved by the linear isometry, and two original functions overlap in support on a positive-measure set if and only if their scalarized versions do. Indeed at each point where both original vectors are nonzero, both real Gaussian linear projections are nonzero with probability one, whether or not the two are independent. Similarly support on a specified exponent level is preserved up to null sets. Thus the ten-coordinate equality witness argument of the preceding manuscript can use real scalars instead of Hilbert blocks.

## 2. Extremal support reduction from seven to six

The scalar realization above, with the seven defining norms of Hlawka as the list, shows that the universal infimum of \(R\) equals its infimum over scalar models with seven coordinates, zero padding if necessary. The latter is a minimum: normalize the Euclidean total length \(\sum_i|f_i|=1\) on the zero-sum subspace and take exponents in \(E^7\). These parameter sets are compact; the finite Luxemburg norms are jointly continuous in vectors and exponents (the scalar modular equation off zero, and uniform norm equivalence in the fixed dimension at zero). The denominator cannot vanish on this compact set, since all three equalities \(f_0+f_j=0\) together with the zero-sum relation force all \(f_i=0\).

The minimum is at most 1, by taking a zero member of a nonzero quadruple. If it equals 1, a one-coordinate zero-vector quadruple already attains it. Suppose it is less than 1. At any minimizing quadruple all seven defining norms \(r_l>0\): if one \(f_i=0\), the slack is identically zero; if a complementary pair sum vanishes then the four vectors have form \(u,-u,v,-v\) and the two triangle inequalities \(F(u+v),F(u-v)\le F(u)+F(v)\) exclude negative slack.

Choose a minimizer with the smallest number of occupied coordinates, and suppose this number is seven. Denote the seven scalar row values of the defining vectors by \(h_{l,a}\), where \(l=1,\ldots,7\) and \(a=1,\ldots,7\). The first four defining vectors are the \(f_i\), the other three are their complementary sums. The modular matrix is
\[
 U_{l,a}=|h_{l,a}/r_l|^{p_a},\qquad \sum_a U_{l,a}=1 .
\]
Each column is nonzero because the coordinate is occupied by a generator. For positive \(c_a\) near 1, multiply all generators in coordinate \(a\) by \(c_a^{1/p_a}\). The new seven norms \(r_l(c)\) solve
\[
 \sum_a c_a |h_{l,a}/r_l(c)|^{p_a}=1.
\]
Their derivatives at \(c=\mathbf1\) exist by implicit differentiation, and satisfy
\[
 \frac{\partial r_l}{\partial c_a}
   =\frac{r_l U_{l,a}}{L_l},\qquad
 L_l=\sum_a p_a U_{l,a}>0.
\]
If \(U\) were invertible, this Jacobian would be invertible. But the objective as a function of the seven independent positive norm values has nonzero gradient (its first four entries are the reciprocal of the positive denominator). The chain rule would then give a nonzero gradient with respect to the unconstrained positive coefficients \(c_a\), impossible at a minimizing quadruple. There is no normalization restriction in this differentiation, since \(R\) is invariant under common scaling of the vectors; each perturbed quadruple could be renormalized afterwards without changing its objective.

Hence \(U\) has a nonzero kernel vector \(d\). It has both signs, as \(U\) is nonnegative with every column nonzero. Choose \(\tau=\min_{d_a<0}(-1/d_a)>0\). The coefficients \(c_a=1+\tau d_a\) are nonnegative and at least one is zero, while \(Uc=\mathbf1\). With the same coordinate rescaling, all seven norms are therefore preserved exactly even at these boundary coefficients. At least one occupied coordinate disappears, contradicting minimality of support. This proves the claimed six-coordinate extremal reduction.

The same argument applies to other differentiable functions of finitely many positive prescribed norms whose gradient in the norm variables is nonzero at an attained extremum: unless an optimal norm vanishes, a minimal-support optimum uses at most \(m-1\) coordinates. Here the algebraic zero-vector and pair-zero cases ensure all seven values are positive for any strict Hlawka violation.

## 3. Use and limitations

The range-wide Hlawka problem now has a fixed scalar search dimension of six, not seven Hilbert blocks of dimension three each. Compactness, not a local optimum heuristic, gives this global reduction. For arbitrary noncompact exponent ranges one can apply it to any compact subrange, and then use the exact finite sampling lemma for a given finite list as appropriate.

The reduction does not prove that the entire interval \([2,P]\), \(P=\log3/\log(3/2)\), is Hlawka-admissible. A preliminary numerical L-BFGS-B search over 50 random or near-axis starts in dimensions 3–7 at mixed endpoint exponents, and 120 gradient-contraction starts in dimensions 2–7, found no strict violation. These are exploratory observations only (many runs approach trivial equality); the exact six-coordinate theorem is analytic and independent of them. The wide-band question remains open. No new verified original-problem count. Independent review requested.
