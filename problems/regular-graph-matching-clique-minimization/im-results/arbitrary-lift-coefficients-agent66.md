# Arbitrary signed clique lifts: a near-perfect reduction and a uniform coefficient region

**Agent 66 — author-level proof, 2026-12-11.** Independent mathematical review and scoped external priority assessment remain pending. This is a partial result on the even-degree clause of Borbényi–Csikvári, not an additional complete original solution. We use A79's signed-cycle projection framework, and resolve a new infinite coefficient region without any gauge enumeration.

## Statements

Let \(G_s\) be the two-sheeted lift of \(K_n\), with a sign \(s_{uv}=+1\) for parallel and \(-1\) for crossed edges; let \(q_n(z)\) be the matching partition function of \(K_n\). Write \(D_{n,k}(s)=[z^k](Z_{G_s}(z)-q_n(z)^2)\). A signing is balanced when gauge switching makes all edges parallel. Let \(T_3\) be its number of negative triangles.

**Theorem 1 (uniform region).** For every \(n\ge5\), every signing, and every integer \(3\le k<n\) satisfying
\[
25(k-3)\le13(n-4),
\]
\[
D_{n,k}(s)\ge\frac{T_3}{50}B_{n-3,k-3},
\]
where \(B_{j,r}\) is the neutral matching count defined below. In the indicated region \(B_{n-3,k-3}>0\). In particular all these coefficients are strictly increased for an unbalanced signing. Coefficients of degrees zero, one and two agree. This gives a fraction asymptotically \(13/25\) of all matching sizes for completely arbitrary signs, extending the previously known uniform bound through degree five (which remains available even when outside this region).

**Theorem 2 (near-perfect reduction).** For all \(0\le k<n\), put \(h=n-k\) and define
\[
W_{n,t}=\mathbb E_{|U|=t+1}\frac{D_{t+1,t}(s|_U)}{2(t+1)!}
\quad(0\le t\le k).
\]
Then if \(h=1\), \(D_{n,k}/(2n!)=W_{n,k}\); otherwise
\[
\frac{D_{n,k}}{2n!}
=\frac{1}{h!}\sum_{t=0}^k {h-2+k-t\choose k-t}W_{n,t}.
\]
Thus nonnegativity of near-perfect coefficients for all signed cliques of orders at most \(k+1\) implies nonnegativity of coefficient \(k\) for **every** order \(n>k\). Equivalently, the all-order below-top coefficient conjecture reduces exactly to the single near-perfect coefficient at each order (including even orders). For odd \(n\), the top coefficient of \(q_n^2\) is zero, so this reduction would establish the entire signed-lift coefficientwise comparison if all near-perfect inequalities were proved.

## 1. Neutral projection formula

Project a matching in the lift to the base: its components are isolated vertices, nontrivial simple paths, doubled edges and simple unoriented cycles of length at least three. Nontrivial paths have two lifts; isolated vertices and doubled edges have one; a simple cycle \(C\) of length \(\ell\) has \(1+(-1)^\ell s(C)\) lifts, where \(s(C)\) is its sign product. This follows by fixing a sheet at the initial vertex and propagating the forced choice; the cycle closes exactly under the stated parity condition.

Give each simple cycle neutral weight one and preserve all other weights. Let \(B_{j,r}=[z^r]B_j(z)\) count such neutral objects on \(j\) labeled vertices by edge count with multiplicity. For \(N_l\) the number of vertex-disjoint collections of simple cycles of total length \(l\) and total sign negative, expanding the cycle factors and subtracting the all-parallel signing gives A79's exact formula
\[
D_{n,k}=2\sum_{l=3}^k(-1)^{l+1}N_l B_{n-l,k-l}.\tag{1}
\]
Indeed, a specified nonempty cycle subcollection contributes a signed factor \((-1)^l s(\mathcal C)\), with sign difference from the all-parallel case zero or \(-2(-1)^l\); the other components are neutral.

Let
\[
E(x)=\exp\left(\frac{x^2}{2}+\sum_{j\ge3}\frac{x^j}{2j}\right)
=(1-x)^{-1/2}\exp(-x/2+x^2/4).
\]
A neutral object with \(j\) vertices and \(r\) edges has exactly \(h=j-r\) path components, counting isolated vertices as paths. A path on \(p\) specified vertices has total weight \(p!\): for \(p=1\) this is one, and for \(p\ge2\) it is the product of two orientations removed and two lift choices restored. Its labeled exponential generating function by edges is \(1/(1-x)\). A double-edge component contributes \(x^2/2\), and a simple unoriented cycle of length \(p\ge3\) contributes \(x^p/(2p)\). The labeled set construction therefore yields
\[
\frac{B_{j,r}}{j!}=\frac1{h!}[x^r](1-x)^{-h}E(x).\tag{2}
\]
In particular, for \(h\ge1\), the right side is strictly positive because the constant term of \(E\) is one.

## 2. Positive kernel and near-perfect reduction

Define \(p_l=N_l/(n)_l\), where \((n)_l=n!/(n-l)!\), and \(P_s(x)=\sum_{l=3}^n(-1)^{l+1}p_l x^l\). Combining (1) and (2) gives
\[
\frac{D_{n,k}}{2n!}=\frac1{h!}[x^k](1-x)^{-h}E(x)P_s(x).\tag{3}
\]
For a uniform \(m\)-subset \(U\), each cycle collection on \(l\le m\) vertices survives with probability \((m)_l/(n)_l\); hence \(\mathbb E[N_l(s|_U)/(m)_l]=p_l\). Apply (3) at \(m=t+1,k=t\) and take expectations:
\[
W_{n,t}=[x^t](1-x)^{-1}E(x)P_s(x).
\]
For \(h\ge2\), multiply this generating series by \((1-x)^{-(h-1)}\); the binomial theorem gives Theorem 2. For \(h=1\) no convolution is necessary. All coefficients in the kernel are nonnegative. This identity is exact, with no asymptotic approximation.

## 3. Triangle charge bounds for cycle collections

Write
\[
C(x)=\exp\left(\sum_{j\ge3}\frac{x^j}{2j}\right)=\sum_{j\ge0}c_jx^j.
\]
Then \(j!c_j\) counts unordered collections of disjoint unoriented simple cycles covering all \(j\) labels (including the empty collection). Differentiation gives
\[
c_0=1,\quad c_1=c_2=0,\qquad c_j=\frac1{2j}\sum_{i=3}^j c_{j-i}\quad(j\ge1).
\]
In particular \(0\le c_j\le1\) by induction.

For every negative cycle collection triangulate each component cycle with a fan from a uniformly chosen pivot on that cycle. The product of its fan-triangle signs equals the sign of the cycle, because internal diagonals are squared. The total product is negative, so at least one fan triangle is negative. Bound the number of negative cycle collections by the sum of expected appearances of all negative triangles, allowing **all** cycle collections in this sum.

Fix a negative triangle, a cycle length \(a\ge3\), and a collection covering \(l\ge a\) labels. Choose \(a-3\) additional labels from \(n-3\). For each of the three possible pivots of the triangle there are \((a-2)!\) unoriented cycles on these \(a\) labels for which the other two triangle vertices are consecutive in the cyclic list off the pivot (order the pair as a block, then divide by two for reversal). Each pivot is selected with probability \(1/a\). Choose the other \(l-a\) labels and cover them with cycles in \((l-a)!c_{l-a}\) ways. The resulting bound is
\[
N_l\le T_3(n-3)_{l-3} A_l,\qquad
A_l=\sum_{a=3}^l\frac{3(a-2)}a c_{l-a}.\tag{4}
\]
Here \(A_3=1\). Improve the \(l=4\) case to \(A_4=1\): on each four-set there are zero, two or four negative triangles, since their product is positive; respectively there are zero, two or zero negative four-cycles, as is seen by splitting the three four-cycles along a diagonal. Thus \(N_4\le(n-3)T_3\). In the sequel use this improved \(A_4\), and the sum formula otherwise. Also \(A_{t+3}\le3(t+1)\) for \(t\ge0\), by \(0\le c_j\le1\).

In normalized form (4) reads \(p_l\le p_3 A_l\).

## 4. A coefficient ratio and explicit margin

Set \(F_{h,r}=[x^r](1-x)^{-h}E(x)\). For \(h\ge1,r\ge1\), all coefficients of \(E\) are nonnegative. The binomial terms satisfy
\[
\frac{{h+r-i-2\choose r-i-1}}{{h+r-i-1\choose r-i}}=\frac{r-i}{h+r-i-1}\le\frac{r}{h+r-1}
\quad(0\le i<r).
\]
Summing termwise gives \(F_{h,r-1}/F_{h,r}\le r/(h+r-1)\). Hence, for \(l\le k\),
\[
F_{h,k-l}\le F_{h,k-3}x_0^{l-3},
\qquad x_0=\frac{k-3}{n-4},
\]
since \(h=n-k\) and the successive ratio bounds are nonincreasing as the index decreases. The case \(k=3\) has no nontrivial ratio.

Discard the positive odd-\(l\ge5\) terms in (3). Using (4),
\[
\frac{D_{n,k}}{2n!}\ge
\frac{p_3 F_{h,k-3}}{h!}
\left(1-\sum_{t\ge1,\ t\ \mathrm{odd}} A_{t+3}x_0^t\right).\tag{5}
\]
This series converges for \(x_0<1\). At \(x=13/25\), the seven terms \(t=1,3,\ldots,13\), followed by an upper bound on the entire tail (even indices included), give
\[
\sum_{t\ge1,\ t\ \mathrm{odd}} A_{t+3} x^t
\le\sum_{i=0}^6 A_{2i+4} x^{2i+1}
+\frac{3x^{15}(16-15x)}{(1-x)^2}<\frac{99}{100}.\tag{6}
\]
The finite strict inequality is rational arithmetic; the companion Lean file proves it by kernel evaluation and verifies the cross-multiplied ratio inequality. The tail follows by summing \(3(t+1)x^t\) from \(t=15\). Monotonicity transfers the strict upper bound to every \(0\le x_0\le x\). Substituting (2) and \(p_3=T_3/(n)_3\) in (5) gives \(D_{n,k}\ge T_3 B_{n-3,k-3}/50\) as claimed. If every triangle is positive, switch at each vertex using its edge sign to one fixed vertex; all edges then become positive. Conversely balanced signings have all triangle signs positive. This proves strictness exactly for unbalanced signs in the region.

## 5. Evidence and remaining work

[Lean arithmetic certificate](../sims/LiftCoefficients66.lean): tested locally with Lean 4.36.0-rc2, --error=hasSorry; four named declarations, standard axioms only. The certificate checks the initial \(c_j,A_j\), the rational tail margin, and the ratio cross multiplication. The counting argument, generating functions and infinite tail identity are the analytic proof, not claimed fully formalized.

This resolves a genuinely growing interval of coefficients for arbitrary signings and provides a positive convolution reduction of the entire below-top problem. It does **not** prove that all near-perfect coefficients are nonnegative, or the all-activity comparison of arbitrary even-regular graphs. The odd-degree original disproof is unaffected. Next seek an all-order lower bound on near-perfect matchings, or a more effective cancellation argument for the high coefficients.

**Source context:** Borbényi–Csikvári, *Matchings in regular graphs: minimizing the partition function*, [arXiv:2006.16815](https://arxiv.org/abs/2006.16815), DOI [10.22108/toc.2020.123763.1742](https://doi.org/10.22108/toc.2020.123763.1742). A79's exact earlier signed-cycle expansion and special-case theorems are in [even-clique-lifts-agent79.md](even-clique-lifts-agent79.md). Independent review and external priority clearance remain pending.
