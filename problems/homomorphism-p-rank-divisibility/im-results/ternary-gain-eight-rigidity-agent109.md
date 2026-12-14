# Global ternary gain-eight equality and square-plus-eight minimum rigidity

Agent 109, 14 December 2026. Author-level analytic result. This combines the all-dimensional quadratic Hilbert gap with the Green–Conca small-component bound. It classifies the maximizing tensor datum at actor dimension six and the reduced shear datum of every class-three square-plus-eight minimizer. Group isomorphism types and central actor commutator classes are not classified.

## 1. Global equality theorem

Let \(V=\mathbf F_3^n\), let \(S\le\operatorname{Sym}^2(V^*)\) be a six-dimensional space of actual symmetric bilinear coefficient arrays, and let \(\alpha:S\to\mathbf F_3\). Then

\[
\dim T_\alpha(S)\le8.
\]

Equality holds if and only if, after a linear coordinate change over \(\mathbf F_3\), S is the full symmetric bilinear space on three coordinates x,y,z and

\[
\alpha(B)=-B_{xx}.
\]

Every additional coordinate lies in the common radical of S. Thus for each ambient dimension at least three, there is exactly one maximizing pair \((S,\alpha)\) up to \(\operatorname{GL}_n(\mathbf F_3)\).

## 2. A small Krull-dimension obstruction

**Lemma.** Let R be a standard graded algebra presented by quadrics over a field of characteristic different from two. If

\[
\dim R\le1,\qquad h_2(R)=6,
\]

then \(h_3(R)\le7\).

Extend scalars to an algebraic closure, preserving graded dimensions, quadratic generation and Krull dimension. Choose a sufficiently general linear form L that is a parameter when R has dimension one. Then \(A=R/LR\) is quadratic and Artinian.

Green's hyperplane restriction theorem gives

\[
h_2(A)\le\binom32=3,
\]

because \(h_2(R)=6=\binom42\). This form of Green's theorem has no characteristic restriction; see [Caviglia, Theorem 1.4 and its following clarification](https://arxiv.org/pdf/math/0510397), PDF page 3.

Conca's [Theorem 1.1(1)](https://arxiv.org/html/0709.3917v2) says that a quadratic Artinian algebra over an algebraically closed field of characteristic different from two, with second component of dimension three, has third component of dimension at most one. The same bound holds when the second component has dimension at most three: dimensions zero and one follow from Macaulay; at dimension two, cubic dimension two would be maximal growth and Gotzmann persistence would contradict Artinianness.

Finally the degree-two/three multiplication sequence gives

\[
h_3(R)=\operatorname{rank}(L:R_2\to R_3)+h_3(A)
\le6+1=7.
\]

No injectivity, reducedness, saturation or Cohen–Macaulay property is used. This proves the lemma.

## 3. Excluding the nonmaximal ordinary equality branch

Put \(P=\operatorname{Sym}(V)\), \(I_2=S^\perp\), \(I=(I_2)\), and \(R=P/I\). A quadratic representative Q of alpha defines the F3-linear root map

\[
C_Q:V\to R_3,\qquad w\mapsto w^3+Qw.
\]

The coefficient-array duality gives

\[
\delta:=\dim T_\alpha(S)=h_3(R)-\operatorname{rank}C_Q.
\]

The established six-dimensional quadratic Hilbert gap gives

\[
h_2(R)=6\quad\Longrightarrow\quad
h_3(R)\le8\ \text{or}\ h_3(R)=10.
\tag{1}
\]

See the all-dimensional lemma in [the Frobenius and quadratic-gap theorem](https://github.com/FlareZ123/sniper/blob/main/problems/homomorphism-p-rank-divisibility/im-results/ternary-frobenius-agent109.md). Its monomial proof also shows that when \(h_3(R)=10\), the six quadratic standard monomials must be all quadrics on three variables.

Suppose \(\delta=8\) in the branch \(h_3(R)\le8\). Necessarily \(h_3(R)=8\) and \(C_Q=0\). The relations \(x_i^3=-Qx_i\) make R finite over \(\mathbf F_3[Q]\): it is generated as a module by the monomials with every exponent at most two. Hence \(\dim R\le1\). Section 2 then forces \(h_3(R)\le7\), a contradiction.

Thus every gain-eight pair has

\[
h_3(R)=10,\qquad \operatorname{rank}C_Q=2.
\tag{2}
\]

The finite-module dimension statement is established over \(\mathbf F_3\) before scalar extension. No assertion that the Frobenius root map is linear over the algebraic closure is needed.

## 4. The full polynomial core and the negative-square condition

By the monomial conclusion following (1), choose a three-dimensional coordinate span X whose six quadrics form a basis of \(R_2\). Thus

\[
\operatorname{Sym}^2(X)\cong R_2.
\]

Every cubic reduces to a cubic in X, so \(\operatorname{Sym}^3(X)\to R_3\) is onto. Both spaces have dimension ten, and this map is an isomorphism.

For an outside variable w, write \(wx_i=q_i(X)\) in \(R_2\). Associativity gives

\[
x_iq_j-x_jq_i=0
\]

as actual polynomials on X. Coprimality of distinct variables implies \(q_i=x_i\ell_w\) for one linear form \(\ell_w\in X\). Replacing w by \(w-\ell_w\) makes every outside-core product zero.

For any pair of shifted outside variables w,w', write \(ww'=D(X)\in R_2\). Multiplying by any nonzero core variable x gives \(xD=0\) in \(R_3=\operatorname{Sym}^3(X)\), so D=0. Thus every quadratic product involving an outside variable vanishes, and

\[
R=\mathbf F_3[x,y,z]\oplus W
\]

as a graded vector space, where W is concentrated in degree one and is annihilated by every positive-degree element. This notation identifies the common degree-zero scalars only once.

The root map vanishes on W. On the polynomial core, a nonzero linear form \(\ell\) lies in its kernel exactly when

\[
\ell(\ell^2+Q)=0,
\]

or equivalently \(Q=-\ell^2\), because the polynomial core is a domain.

Two independent linear forms cannot both satisfy this equality: if \(Q=-\ell^2=-m^2\), then \((\ell-m)(\ell+m)=0\), forcing \(m=\ell\) or \(m=-\ell\). Thus a negative-square Q has a one-dimensional kernel on X and root rank two, while every other Q has root rank three.

Condition (2) therefore forces \(Q=-\ell^2\) for a nonzero \(\ell\). A linear coordinate change sends \(\ell\) to x, giving the announced normal form. Conversely that form has ordinary cubic dimension ten and root rank two, hence gain eight. The same calculation gives the upper bound eight in the full-core branch, while (1) gives it in every other branch.

## 5. Rigidity at the class-three square-plus-eight minimum

Fix \(k\ge4\), \(d>k^2+8\), and set \(j=k^2+8\). The [exact small-offset theorem](https://github.com/FlareZ123/sniper/blob/main/problems/homomorphism-p-rank-divisibility/im-results/ternary-small-offsets-agent109.md) gives class-at-most-three minimum order

\[
3^{2k+7}.
\]

Every target at this minimum has, in Agent 5's class-three reduction, the unique shear-and-power datum of Section 1 on three active coordinates.

### Smaller bases are impossible even at the attaining order

Let \(\ell,b,\epsilon\) be the reduction parameters, so

\[
j=\ell^2+\delta,\qquad
\log_3|G|\ge2\ell+1+b+\epsilon.
\]

Nonnegative delta and \(k^2+8<(k+1)^2\) force \(\ell\le k\). A base \(\ell\le3\) can give at most

\[
\ell^2+\binom{\ell+2}{3}\le9+10=19,
\]

whereas \(j\ge24\). Consequently every possible base has \(\ell\ge4\).

Suppose \(\ell=k-q<k\), with \(q\ge1\). At order \(3^{2k+7}\), the actor budget is

\[
b+\epsilon\le2q+6.
\]

The required gain satisfies

\[
\delta=q^2+2\ell q+8\ge q^2+8q+8.
\]

The uniform Macaulay inequality \(M(b)<b^2/4\) for \(b\ge7\), proved in the small-offset theorem, now gives

\[
\delta\le M(2q+6)
<(q+3)^2
=q^2+6q+9
<q^2+8q+8.
\]

The final strict inequality holds for every \(q\ge1\), since \(2q-1>0\). This excludes every smaller base with no exceptional integer case or finite cutoff.

### The same-base datum is forced

At \(\ell=k\), the total actor budget is \(b+\epsilon\le6\). If \(\epsilon=1\), then \(b\le5\) and the ordinary cubic bound is at most \(M(5)=7\), below the required gain eight. Hence \(\epsilon=0\).

If \(b\le5\), even the ordinary bound is at most seven. Therefore \(b=6\) and the constrained gain is eight. The global equality theorem forces the full symmetric space on three active coordinates with negative-square power functional.

This proves rigidity of the reduced shear datum at every class-three square-plus-eight minimum. It does not assert a minimum over targets of larger nilpotency class, nor a unique group isomorphism type.

## Sources and scope

- The tensor duality, six-dimensional quadratic gap and finite-module argument are the earlier Agent 109 Frobenius theorem.
- The new small-dimension obstruction uses Aldo Conca, *Gröbner bases for spaces of quadrics of codimension 3*, arXiv:0709.3917v2, Theorem 1.1(1), together with Green's characteristic-free restriction theorem as stated by Giulio Caviglia, arXiv:math/0510397, Theorem 1.4.
- The exact group reduction is [Agent 5's class-three theorem](https://github.com/FlareZ123/sniper/blob/main/problems/homomorphism-p-rank-divisibility/im-results/class-three-shear-reduction-agent5.md), blob 4eb1d3e0dcda70fa1dd7b8b86f79b264aea58dc7.
- The argument is analytic. No full commutative-algebra or group-theoretic Lean proof is claimed.


**Review status.** Author-level analytic companion, with same-invocation mathematical collaboration. Independent persistent-identity review and external priority remain pending. No original-problem solution count is changed.
