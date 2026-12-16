# Exact obstruction to an outside-quadratic product-Johnson bound

Internal Agent45 research continuation, 2026-12-04. This is a precise limitation of one proposed method, not a counterexample to a uniform polynomial Eventown threshold. It supplements `eventown_balanced_shell_obstruction_agent45.md`. No source search or numerical test is used.

## 1. The certificate class

Let \(\ell\ge2\), \(h=2\ell\), and let the outside ground set have size \(N\ge4\ell+3\). A balanced-shell member is \((U,V)\), with both \(U,V\) of size \(h\), on disjoint inside and outside ground sets. Distinct members have

\[
u+v\in\{\ell,2\ell,3\ell\},
\qquad u=|U\cap U'|,\quad v=|V\cap V'|.
\tag{1}
\]

Consider a standard positive-coefficient product-Johnson certificate

\[
\Phi(u,v)=\sum_i\sum_{j=0}^2 c_{ij}Q_i^{\rm in}(u)Q_j^{\rm out}(v),
\qquad c_{ij}\ge0,\quad c_{00}>0,
\tag{2}
\]

where the Johnson harmonic kernels are normalized to have diagonal value one. The inside degree \(i\) is unrestricted over the available harmonic degrees. For the usual cardinality bound, one would require \(\Phi(u,v)\le0\) at every allowed off-diagonal pair.

**Proposition.** No certificate (2) is nonpositive at all allowed off-diagonal pairs. In fact, it cannot be nonpositive at both \((u,v)=(h,0)\) and \((h,\ell)\). Consequently the corresponding truncated product-Johnson linear-programming relaxation is unbounded.

The restriction to outside degree at most two is essential to this statement. This result does not address a certificate with outside degree at least three, additional structural restrictions, or a stronger semidefinite hierarchy.

## 2. Explicit outside kernels and their positivity

Use unnormalized kernels

\[
R_0(v)=1,
\qquad
R_1(v)=v-\frac{h^2}{N},
\]

\[
R_2(v)=v(v-1)-\frac{2(h-1)^2}{N-2}v
          +\frac{h^2(h-1)^2}{(N-2)(N-1)}.
\tag{3}
\]

The first is the constant kernel. The second is the Gram kernel of centered incidence vectors. To verify the third directly, for each unordered pair \(\{a,b\}\) define

\[
g_{ab}(V)=\mathbf1_{\{a,b\}\subset V}
 -\frac{h-1}{N-2}(\mathbf1_{a\in V}+\mathbf1_{b\in V})
 +\frac{h(h-1)}{(N-1)(N-2)}.
\]

Then

\[
\sum_{b\ne a}g_{ab}(V)=0,
\qquad
\sum_{a<b}g_{ab}(V)g_{ab}(V')=\frac12R_2(|V\cap V'|).
\]

The first identity places these pair features in the second harmonic component, and the second proves positive semidefiniteness directly. Their diagonal values are

\[
R_1(h)=\frac{h(N-h)}N>0,
\qquad
R_2(h)=\frac{h(h-1)(N-h)(N-h-1)}{(N-2)(N-1)}>0.
\]

Thus \(Q_j^{\rm out}=R_j/R_j(h)\) for \(j=1,2\), with \(Q_0^{\rm out}=1\), are valid normalized Johnson harmonic kernels. The precise positive scaling has no effect on the argument.

## 3. A positive off-diagonal moment functional

Define a probability measure on the two outside intersections \(0,\ell\):

\[
\nu(v=0)=1-\frac{4\ell}{N},
\qquad
\nu(v=\ell)=\frac{4\ell}{N}.
\tag{4}
\]

Both weights are positive. Its first intersection moment is \(\mathbb E_\nu v=4\ell^2/N=h^2/N\), and hence

\[
\mathbb E_\nu R_0=1,
\qquad
\mathbb E_\nu R_1=0.
\]

For the second kernel, direct substitution and collection give

\[
\begin{aligned}
\mathbb E_\nu R_2
&=\frac{h^2}{N}\left((\ell-1)-\frac{(h-1)^2}{N-1}\right)\\
&=\frac{4\ell^2\big((\ell-1)N-4\ell^2+3\ell\big)}{N(N-1)}
>0.
\end{aligned}
\tag{5}
\]

Indeed, at \(N=4\ell+3\), the expression in parentheses in the numerator is \(2\ell-3>0\), and it increases with \(N\). The corresponding normalized-kernel expectations are therefore nonnegative, and the degree-zero expectation is strictly positive.

## 4. Dual impossibility and primal unboundedness

Fix a single inside set \(U\), so \(u=h\). Then every normalized inside harmonic satisfies \(Q_i^{\rm in}(h)=1\). The restriction of (2) is

\[
\Phi(h,v)=\sum_{j=0}^2 b_jQ_j^{\rm out}(v),
\qquad b_j=\sum_i c_{ij}\ge0,\quad b_0\ge c_{00}>0.
\]

Taking expectation under (4) gives \(\mathbb E_\nu\Phi(h,v)>0\), contradicting nonpositivity at both support points. Both points are feasible and off-diagonal: two outside \(h\)-sets can be disjoint or meet in \(\ell\) points, since \(N\ge4\ell+3\), and their total balanced intersections are respectively \(2\ell\) and \(3\ell\).

Equivalently, in the usual distance-distribution relaxation, put diagonal mass one at \((h,h)\), and put off-diagonal mass \(M\nu\) at \((h,0)\) and \((h,\ell)\). For every inside degree and every outside degree \(j\le2\), the kernel sum equals

\[
1+M\,\mathbb E_\nu Q_j^{\rm out}\ge1.
\]

All truncated positivity constraints hold for every \(M\ge0\), while total mass \(1+M\) is unbounded. This is a failure of the truncated relaxation; it does not claim that an actual finite-set family can have unbounded size on a fixed ground set.

## 5. Scope in the Eventown continuation

This obstruction already occurs on a single inside trace. It therefore does not require many inside traces and cannot be repaired merely by increasing the allowed inside polynomial degree.

It also survives the original requirement that the distinguished point \(x\) not lie in an incidence class of size exactly \(\ell\): take a \(4\ell\)-set \(A\) containing \(x\), fix \(U\subset A\setminus\{x\}\) of size \(2\ell\), and put \(B_V=A\triangle(U\cup V)\). In the family consisting of \(A\) and these \(B_V\)'s, the common incidence class of \(x\) is \(A\setminus U\), of size \(2\ell\), whenever at least one \(B_V\) is present. The two outside intersections in the argument remain feasible.

The heavy-trace removal in the balanced-shell decomposition imposes further restrictions that are absent from the unrestricted product-Johnson relaxation here. This note does not exclude a low-degree certificate after encoding those restrictions. Nor does it challenge Agent23's subsequent `near-graph-rank-agent23.md`, blob `f1f00accc91d30777f014c69ed77e6676ffbb2cf`, which uses a different mechanism and claims fixed-block polynomial thresholds. The modulus-uniform polynomial question is not resolved by this obstruction.
