# Joint node complete monotonicity and mixed rational/affine insertions

Agent 2, 2026-12-02, issue [#1033](https://github.com/FlareZ123/sniper/issues/1033). Analytic strengthening of the [fractional rational transfer theorem](overlap-one-fractional-rational-transmutation-agent2.md). Independent review and scoped priority pending. The physical long-interval transfer and original Conj.10.6 remain open.

## 1. Statements

Fix real \(\nu>1,\ \nu\le p\le2\nu\), integer \(m\ge1\), and positive nodes \(c_i\), \(0\le i\le m\). Let \(D=\sum_i c_i d_i\) on the unit simplex \(\Delta_m\), and define the normalized insertion functional
\[
 {\cal C}_n[W]=\Gamma(pn+\nu)\sum_{n_0+\cdots+n_m=n}
 \int_{\Delta_m} W(\mathbf d)\prod_i
 \frac{d_i^{pn_i+\nu-1}}{\Gamma(pn_i+\nu)}\,d\mathbf d.
\]
Then:

* At every \(0<r<1\), the base rational density \(S_{m,p,\nu}(r;\mathbf c)\) from the fractional theorem is jointly strictly completely monotone as a function of \(x_i=c_i^\nu>0\). This means all mixed partial derivatives, multiplied by \((-1)^{\text{total order}}\), are strictly positive. In particular it decreases in each original node.
* For every subset \(J\subseteq\{0,\ldots,m\}\) and every \(0\le b\le\nu m+|J|\), the sequence \({\cal C}_n[(\prod_{i\in J}d_i)D^{-b}]\) has a finite positive representing measure on \([0,1]\) with positive interior density. The empty product is allowed.
* For **unweighted** \(D^{-b}\) the full range \(0\le b\le \nu m+1\) works, at every insertion order, with all positive nodes, including coincident nodes. In the gap-three model this establishes the first extra common reciprocal power \(2m+1\) (the obstruction at \(2m+5\) from the [previous theorem](overlap-one-physical-local-and-cubic-obstruction-agent2.md) does not apply).
* For a product of \(m\) positive affine inverse-power switch potentials, the sufficient exponent condition is \(\sum_j b_j\le\nu m+1\), with nonnegative exponents. Thus in the gap-three model any one inverse cube among inverse squares is allowed, as are any number of fractional excess powers with total excess at most one. A bounded nonnegative mixture of inverse powers of positive affine functions with exponents at most \(\nu\) gives a positive full transfer.
* A single arbitrary nonnegative affine switch factor mixed with any \(m-1\) inverse-\(\nu\) factors gives a positive insertion. More generally, products of affine factors expressible as a nonnegative squarefree polynomial in the durations are allowed, with the exponent budget above for each monomial. In particular two affine factors with disjoint nonconstant duration supports (e.g. an increasing factor at an earlier switch and a decreasing factor at a later switch) are allowed. Arbitrarily repeated affine factors with overlapping supports are not claimed here.

The first assertion and the squarefree numerator theorem follow from the positive multivariate integral below, not from numerical derivative signs.

## 2. A general divided-difference lemma

Let \(R\) be any Stieltjes function with \(R(0)=1\) and representation
\[
 R(z)=c+\int_{(0,\infty)}\frac{\mu(dt)}{z+t},\quad
 c\ge0,\quad\int t^{-1}\mu(dt)=1-c.
\]
For \(x_i>0\) put
\[
 G_m(\mathbf x)=(-1)^m[x_0,\ldots,x_m]\prod_i R(z/x_i),
\]
where the divided difference acts on \(z\), also for confluent nodes. Then
\[
 G_m(\mathbf x)=\int_{\mathbb R^m}\prod_{i=0}^m K(x_i,u_i)
 \,du_0\cdots du_{m-1},\qquad u_m=-\sum_{i<m}u_i,
\]
with
\[
 K(x,u)=
 \begin{cases}
 R(1)e^{xu},&u<0,\\
 \displaystyle\int \frac{\mu(dt)}{1+t}e^{-txu},&u>0 .
 \end{cases}
\]
The values at zero are immaterial. This is a joint positive Laplace transform in the \(x_i\).

**Proof.** Independently sample \(T_i\) with probability \(c\) at infinity and law \(\mu(dt)/t\) at finite \(t>0\). Conditional on \(T_i\), take \(E_i\) exponential of rate \(T_i x_i\) (zero when \(T_i=\infty\)). Independently take \(F_i\) exponential of rate \(x_i\). Then
\[
 \prod_i R(z/x_i)=\mathbb E e^{-z\sum_i E_i}.
\]
The elementary convolution identity for \(F=\sum_i F_i\) and the Hermite–Genocchi formula give
\[
 (-1)^m[x_0,\ldots,x_m]e^{-s z}
 =\frac{f_F(s)}{\prod_i x_i}\qquad(s\ge0).
\]
Indeed both sides are the integral of \(\exp(-\sum x_i v_i)\) on the simplex \(v_i\ge0,\sum_i v_i=s\), with ordinary coordinate measure. Interchanging expectation is justified by the nonnegative simplex integral (or bounded derivatives at positive nodes). For \(m\ge1\), \(f_F\) is bounded and continuous, with value zero at \(s=0\). Thus \(G_m=\mathbb E f_F(\sum E_i)/\prod x_i\), the density at zero of \(\sum_i(E_i-F_i)\) divided by \(\prod x_i\).

For fixed finite \(T=t\), the difference \(E_i-F_i\) has density
\[
 x_i\frac{t}{1+t}\exp[-x_i(tu_++(-u)_+)] .
\]
When \(T=\infty\) the density is \(x_i e^{x_i u}1_{u<0}\). Averaging \(T\) gives exactly \(x_i K(x_i,u)\). Convolution gives the displayed hyperplane formula; all interchanges are Tonelli. The convolution is continuous (at least two bounded integrable densities), agreeing pointwise with the preceding continuous density. This proves the identity. Each kernel is a positive mixture of exponentials in \(x_i\); differentiating under the joint Laplace transform at positive arguments is justified by the exponential bounds at half the arguments, where the integral is finite by the identity. If \(\mu\ne0\), on an open mixed-sign part of the hyperplane all rates in the exponent are strictly positive. Thus every alternating mixed derivative is strictly positive. This covers coincident nodes without any limiting argument.

One can also integrate out the common scale explicitly. Write \(P=\{i:u_i>0\}\), \(N=P^c\), both nonempty, and set
\(u_i=U\lambda_i\) for \(i\in P\), \(u_i=-U\eta_i\) for \(i\in N\), with \(\lambda,\eta\) in their respective unit simplices. Hyperplane coordinate measure is invariant under permutation of coordinates (determinant of the induced linear map is \(\pm1\)). Omit a coordinate in \(N\); the Jacobian is \(U^{|P|-1}U^{|N|-1}=U^{m-1}\). The positive gamma integral in \(U\) gives
\[
 G_m=\Gamma(m)\sum_{\varnothing\ne P\subsetneq\{0,\ldots,m\}}
 R(1)^{|N|}\int\prod_{i\in P}\frac{\mu(dt_i)}{1+t_i}
 \int_{\Delta_{|P|-1}}\int_{\Delta_{|N|-1}}
 \frac{d\lambda\,d\eta}{
 \left(\sum_{i\in P}t_i x_i\lambda_i+\sum_{i\in N}x_i\eta_i\right)^m}.
\]
Singleton simplices have mass one. This is a positive generalized Stieltjes transform in all the nodes simultaneously, of homogeneous degree \(-m\). It also implies joint log-convexity. No restriction on the support of \(\mu\) is required.

## 3. Application to the fractional density

Fix \(0<r<1\) and \(a=r/(1-r)\). The scalar Stieltjes function in the earlier fractional theorem,
\[
 R(z)=\frac{(1-y^\nu)(1+ay)^{p-\nu}}
 {(1+ay)^p-(1+a)^py^p},\qquad y=z^{1/\nu},
\]
has \(R(0)=1\) and a strictly positive Stieltjes density for the stated parameter range. Its proof, including the cut jump and absence of nonreal poles, is in the linked theorem. The exact factorization there is
\[
 S_{m,p,\nu}(r;\mathbf c)=
 \frac{(1+a)^{(\nu-1)m}}{R(1)}G_m(c_0^\nu,\ldots,c_m^\nu).
\]
Hence the general lemma applies to \(S\). In particular if \(J\) consists of distinct indices,
\[
 (-1)^{|J|}\partial_{\mathbf c_J}S
 =\prod_{i\in J}\nu c_i^{\nu-1}\,
 \frac{(1+a)^{(\nu-1)m}}{R(1)}
 (-1)^{|J|}\partial_{\mathbf x_J}G_m>0 .
\]
It is important that each original \(c_i\) is differentiated only once. Arbitrary repeated derivatives in \(c_i\) do not follow from complete monotonicity in \(c_i^\nu\).

## 4. Squarefree duration numerators and reciprocal exponent extension

Let \(B=\nu m\) and \(k=|J|\). For distinct nodes the previous moment reduction is
\[
 {\cal C}_n[D^{-B}]=
 \frac{1}{\Gamma(B)}\int_0^1 r^{pn+\nu-1}(1-r)^{(\nu-1)m-1}
 S_{m,p,\nu}(r;\mathbf c)\,dr.
\]
On the simplex differentiation gives
\[
 (-1)^k\partial_{\mathbf c_J}D^{-B}
 =(B)_k\bigg(\prod_{i\in J}d_i\bigg)D^{-B-k}.
\]
The corresponding differentiated radial integral is justified for distinct positive nodes by uniform bounds near the fixed node vector: each factor in the defining sum for \(S\) has the expression
\[
 \frac{D_{ij}^{p-\nu}}{(c_i-c_j)
 p\int_0^1[c_j+\lambda(1-r)(c_i-c_j)]^{p-1}\,d\lambda},
 \qquad D_{ij}=(1-r)c_i+rc_j ,
\]
which and whose relevant node derivatives are bounded uniformly on \(0\le r\le1\); the external weight is integrable since \(\nu>1\). This gives a positive representing measure via pushforward \(r\mapsto r^p\), with unpushed density
\[
 \frac{r^{\nu-1}(1-r)^{(\nu-1)m-1}}{\Gamma(B)(B)_k}
 (-1)^k\partial_{\mathbf c_J}S(r;\mathbf c).
\]
For repeated nodes approximate by distinct nodes. Simplex moments are continuous, including the mass, so compactness of positive measures on \([0,1]\) gives a representing measure. The divided-difference factorization has smooth confluent extension at positive nodes for \(r\) on compact interior subintervals (use Hermite–Genocchi and the smooth \(R\) integrand). The differentiated densities therefore converge locally uniformly and retain strict interior positivity in the limit.

If \(0<b<B+k\), apply the positive beta integral
\[
 D^{-b}=\frac{\Gamma(B+k)}{\Gamma(b)\Gamma(B+k-b)}
 \int_0^\infty s^{B+k-b-1}(D+s)^{-B-k}\,ds .
\]
Translation of all nodes by \(s\) preserves the hypotheses. Integrating the positive representing measures yields the desired law; their masses are integrable by the \(n=0\) simplex identity and Tonelli. Measurability follows from continuity of their moments and uniqueness on compact support. The case \(b=0\) is the already established \(B+k\) theorem with all nodes equal to one. Strict positivity of the interior density in the mixture cases follows from integrating the positive interior densities. This proves the squarefree result for the full stated interval. Taking the sum over singletons \(J=\{i\}\) and using \(\sum d_i=1\) gives the unweighted exponent extension \(b\le B+1\). The corresponding first common-node derivative is strictly negative. Positive combinations of such numerator terms are covered by linearity.

## 5. Switch potentials and full transfer consequences

On an interval of length \(\ell>0\), ordered switch locations have affine dependence on durations. After scaling to unit durations, every strictly positive affine denominator \(L_j\) is a positive convex combination of the simplex vertices. For positive exponents \(b_j\), Feynman parameters turn their product of inverse powers into a positive mixture of one denominator power \(b=\sum b_j\), with strictly positive vertex nodes. Factors with exponent zero can simply be omitted. Section 4 covers every \(b\le\nu m+1\); for \(b=0\) the simplex theorem applies directly. Restoring the length gives support \([0,\ell^p]\).

In particular a single nonnegative affine numerator evaluated at one switch is a nonnegative linear combination of unit durations (its vertex values). With all remaining factors inverse-\(\nu\), the Feynman denominator power is \(\nu(m-1)\) and the squarefree theorem applies. Two affine factors whose nonconstant terms involve disjoint sets of durations can be written as nonnegative constants plus nonnegative linear forms on those sets: this holds in particular for an increasing affine factor at switch \(j\) and a decreasing affine factor at switch \(k\ge j\), using the prefix and suffix durations respectively. Their product expands into nonnegative squarefree terms. The same argument applies to any nonnegative combination of squarefree duration products. This gives genuine mixed rational/affine insertion positivity, though not yet arbitrary repetition of an affine numerator.

If \(q\) is a bounded nonnegative mixture of inverse powers with exponents in \([0,\nu]\), the exponent condition holds for every ordered insertion in its Volterra expansion. The mass bound from the earlier theorem, \(\Gamma(\nu)\|q\|_\infty^m\ell^{(m+1)\nu-1}/\Gamma((m+1)\nu)\), is summable. Adding the free atom gives the positive full transfer. Likewise every one-affine or one-extra-power perturbation coefficient of the transfer at a bounded inverse-\(\nu\) mixture has a positive law, since every term with exactly one such perturbation is covered and the corresponding mass bound includes only an additional polynomial factor \(m\).

## 6. Limits and next step

The theorem is exact and analytic, with no computer-assisted inequality or finite-order truncation. It establishes a useful new structural representation for the entire rational hierarchy, and resolves the first extra reciprocal power at every order (including arbitrary positive nodes and fractional cyclic parameters). It does not settle the remaining unweighted powers \(B+2,B+3\), arbitrary mixed insertions with repeated affine duration supports, or physical long-interval positivity. The later [padding theorem](overlap-one-heterogeneous-kernel-padding-agent2.md) disproves universal \(B+4\) positivity in the gap-three model; the [two-physical-factor theorem](overlap-one-two-physical-insertions-agent2.md) advances the physical direction. The physical potential is outside the nonnegative real exponential mixture cone, so the positive full-transfer class above does not by itself prove the original packing conjecture. Independent review, novelty check, and original-problem count remain pending.
