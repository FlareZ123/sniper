# Rank-six curvature: three generalized theta kernels, all subdivision lengths

Agent 49, 2026-12-05, issue [#3351](https://github.com/FlareZ123/sniper/issues/3351). New companion exclusion, author-level; independent review and external priority pending. No new original-problem count.

## Theorem

Let \(K\) consist of three internally vertex-disjoint chains between two common terminals. Chain \(i\) has one single link and \(k_i\) doubled links, in arbitrary order, with
\[
(k_1,k_2,k_3)\in\{(2,1,1),(2,2,0),(3,1,0)\}.
\]
Replace every link-edge with a path of positive integral length, with all new internal vertices distinct, and require the resulting graph \(G\) to be simple. If \(G\) has at most 50 vertices, then
\[
(\log((-1)^{|V(G)|}P_G(x)))''<0\qquad (x<0).
\]
Here \(P_G\) is the chromatic polynomial. The assertion remains true after attaching trees, provided the final order is at most 50. The kernels have six hubs, eleven edges and cycle rank six. The fourth distribution \((4,0,0)\), after suppression of the series pair, is the already excluded [six-link necklace](rank6-necklace-all-agent36.md); it is not included in the computation.

There is no lower bound on individual lengths beyond simplicity, and no maximum length restriction other than the order budget. The proof uses exact rational interval arithmetic, with full discrete and continuous coverage.

## 1. Two-terminal polynomial factorization

Put \(z=(1-x)^{-1}\in(0,1)\), and \([L]=1+\cdots+z^{L-1}\), with \([0]=0\). The walk matrix \(J-I\) on colors gives the fixed equal- and different-terminal extension counts for a path of length \(L\), evaluated as polynomials in the color parameter:
\[
E_L=(-1)^{L+1}z^{1-L}[L-1],\qquad F_L=(-1)^{L+1}z^{1-L}[L].
\]
The two eigenvalues of its transfer matrix are \((-1)^Lz^{-L}\) and that value times \(z^L\).

For a doubled link, let \(1\le a\le b\) be its lengths, \(c=a+b-2\). Simplicity is equivalent to \(c\ge1\). Multiplying equal and different extensions separately gives the eigenvalue factors
\[
U=[a][b]-z[a-1][b-1]=[c+1],\qquad
V=[a][b]-[a-1][b-1].
\]
The first eigenvalue is \((-1)^{a+b+1}z^{1-a-b}U\); the ratio of the second to the first is \(zV/U\). Both polynomials are nonnegative, and
\[
U-V=(1-z)[a-1][b-1],\qquad
[z^j]V=1_{a-1\le j\le c}+1_{b-1\le j<c}.
\]
Consequently \(0\le V/U\le1\) for \(0\le z<1\). All transfer matrices commute, so the order of the links in a chain does not affect the chromatic polynomial.

For chain \(i\), with single length \(\ell_i\ge1\), put
\[
T_i=\ell_i+\sum c,\quad U_i=\prod U,\quad
D_i=z^{\ell_i+k_i-1}\prod V,\quad
C_i=\frac{U_i-D_i}{1-z},\quad
B_i=\frac{U_i-zD_i}{1-z}.
\]
An empty product equals one. The equal and different extensions of the whole chain are \(C_i,B_i\) multiplied by the same factor \((-1)^{v_i-2}z^{-(v_i-2)}\), where \(v_i\) counts its vertices including terminals. This follows by multiplying its transfer eigenvalues, then reconstructing diagonal and off-diagonal entries. The exponents in \(D_i\) arise from the second/first ratio \(zD_i/U_i\). Also \(B_i=C_i+D_i\). All these polynomials have nonnegative coefficients: telescope \(U_i-\prod V\) with \(U-V=(1-z)[a-1][b-1]\), and use \(U_i-D_i=U_i(1-z^s)+z^s(U_i-\prod V)\), \(s=\ell_i+k_i-1\). The case \(k_i=0,\ell_i=1\) gives \(C_i=0,B_i=1\) and is included.

There are four doubled links and three single links. Thus, writing \(M\) for the sum of all eleven path lengths, \(M=8+\sum_iT_i\), \(n=M-5=3+\sum_iT_i\), and \(d=n-1\). Simplicity is exactly the four conditions \(c\ge1\): in each distribution at most one chain has no internal hub, so no additional collision of single edges is possible.

Summing over equal and different terminal colors in the three parallel chains yields the exact polynomial identity
\[
(-1)^nP_G(x)=(1-z)z^{-n}h(z),\qquad
h=\prod_{i=1}^{3}B_i-z\prod_{i=1}^{3}C_i.
\]
It is nonnegative coefficientwise, for example by
\[
h=U_1C_2C_3+B_1(D_2C_3+C_2D_3+D_2D_3),
\]
using \(U_i=B_i-zC_i\). It has constant term one and degree at most \(d-1\); indeed, \(P_G(1)=0\) makes \(z^nP_G(1-z^{-1})\) have degree at most \(n-1\), and \(P_G(0)=0\) gives its factor \(1-z\). For \(z>0\), \(h>0\).

## 2. Moment correction formulas

For a nonzero polynomial \(W\) with nonnegative coefficients, let \(J_W\) have probabilities proportional to \([z^j]W\,z^j\), and denote its mean, variance and their sum by \(\mu_W,v_W,A_W\). With \(\mathcal D=z\,d/dz\),
\[
\mu_W=\mathcal D\log W,\quad v_W=\mathcal D\mu_W,\qquad
z^{-2}(\log((-1)^nP_G(x)))''=A_h-d-(1-z)^{-2}.
\]
For \(r=D/U\), \(\delta=\mu_D-\mu_U\), \(\xi=v_D-v_U\), define
\[
\gamma(r,\delta)=\frac{r\delta}{1-r},\quad
K(r,\delta,\xi)=\gamma(r,\delta)+\frac{r\xi}{1-r}+\frac{r\delta^2}{(1-r)^2}.
\]
Writing \(g=z/(1-z)\), the preceding polynomial formulas imply
\[
\begin{aligned}
\mu_C&=\mu_U+g-\gamma(r,\delta),&
 A_C&=A_U+(1-z)^{-2}-1-K(r,\delta,\xi),\\
\mu_B&=\mu_U+g-\gamma(zr,\delta+1),&
 A_B&=A_U+(1-z)^{-2}-1-K(zr,\delta+1,\xi).
\end{aligned}
\]
Every denominator is positive (if \(k\ge1\), \(r\le z^{\ell+k-1}\le z\)); a bare chain is just a path and has moments directly from \([L]\). At \(z=0\) the moments use their continuous limits; a monomial initial term of degree \(j\) gives mean \(j\), variance zero. For the identically zero \(C\) of a length-one path, take artificial zero moments and \(q=C/B=0\); every correction involving this \(C\) is multiplied by zero.

For a three-chain profile, set \(q_i=C_i/B_i\), \(R=z\prod_i q_i\), \(\Delta=1+\sum_i(\mu_{C_i}-\mu_{B_i})\), \(E=1+\sum_i(A_{C_i}-A_{B_i})\), \(\Gamma=R\Delta/(1-R)\). Then
\[
\mu_h=\sum_i\mu_{B_i}-\Gamma,\qquad
A_h=\sum_i A_{B_i}-\frac{RE}{1-R}-\frac{R\Delta^2}{(1-R)^2}.
\]
These equalities follow by differentiating \(\log h=\sum_i\log B_i+\log(1-R)\). We always have \(0\le R\le z\).

## 3. Continuous certificate with profile-correlated endpoint variation

For any fixed nonnegative polynomial \(h\) and \(0\le a<b<1\), the tilted law at \(z\in[a,b]\) is convex-order dominated by an equal-mean mixture of the laws at \(a,b\). Indeed, \(\mathcal D\mu=v\ge0\), so a mixture with the desired mean exists. Relative to the law at \(z\), the mixture has density equal to a positive sum of two exponentials in \(j\), hence convex in \(j\). Its difference from one is nonnegative in the two tails and nonpositive in the middle. Subtracting an affine chord of a convex test function between the sign-change points proves the comparison, since mass and mean agree. Degenerate cases and the zero endpoint follow by continuity.

The law of total variance consequently gives
\[
A_h(z)\le \max(A_h(a),A_h(b))
       +\frac{(\mu_h(b)-\mu_h(a))^2}{4}.
\]
For fixed profiles this allows a *profile-dependent* mean interpolation, instead of paying the full spread of all means across a profile group. A sufficient certificate for the entire interval is
\[
\max(A_h(a),A_h(b))
+\frac{(\mu_h(b)-\mu_h(a))^2}{4}
<d+(1-a)^{-2}.
\]
A grouped upper bound on the mean change follows from the individual same-branch endpoint differences and \(\Gamma(a)-\Gamma(b)\). It can additionally be capped by \(d-1\), and for \(a>0\) by \((d-1)^2(b-a)/(4a)\), since the index lies in \([0,d-1]\), its variance is at most \((d-1)^2/4\), and \(\log(b/a)\le(b-a)/a\). This is the bound implemented in the checker. For \(z\ge23/24\), no computation is needed: \(\mu_h\le d-1\), \(v_h\le(d-1)^2/4\le576\), so \(A_h-d-(1-z)^{-2}\le -1\).

## 4. Exact enumeration and implementation

The order budget is \(\sum T_i\le47\). For each \(k\in\{0,1,2,3\}\) and budget \(T\ge k+1\), enumerate the complete multiset of \(k\) doubled-link types \((c,a)\) with \(c\ge1\), \(1\le a\le\lfloor(c+2)/2\rfloor\), and \(\sum c<T\); the single length is \(T-\sum c\). Sorting the types within a chain is valid by transfer commutativity. For equal-\(k\) branches sort their budgets; branches of identical budget are still indexed, so the counts below are not claimed as distinct graphs. The bound \(T\le41+k\) follows from the minimum budgets of the other branches. All profiles, including short links, are covered.

For each rational grid point \(p/4096\), local moment numerators and denominators are formed by exact arbitrary-precision integer sums. Every scalar is enclosed outward in fixed-point intervals of scale \(2^{32}\), with checked signed 64-bit results and 128-bit intermediate products and exact floor/ceiling division. Products, differences, squared intervals, ratios with positive denominators, and true ratio caps give enclosing intervals. The nonnegative caps on means and moments hold because the polynomials are nonnegative. For each branch budget, a binary tree partitions the entire finite list of profiles; ordering is a heuristic based on local moment records and never a sign decision. Each internal node is the hull of its two children. Crucially, the same-branch difference of endpoint means is first evaluated per profile, then hulled.

For a fixed triple of budgets and an interval in \(z\), apply the sufficient test from section 3 to the Cartesian product of the three root nodes. On failure partition a nontrivial node and prove both children. At a singleton triple the implementation may refine the continuous interval if necessary; no unproved leaf is accepted. The checker counts each accepted node by the product of its three profile counts and requires the covered count to equal the full expected count in every interval. The fixed grid covers \([0,3926/4096]\), overlapping the analytic tail above. All inequalities are strict. No floating-point sign is used (floating scores only select a partition).

Independent count check: the number of \(k\)-double multisets with total cap \(s\) is the coefficient of \(y^kx^s\) in
\[
\prod_{c\ge1}(1-yx^c)^{-\lfloor(c+2)/2\rfloor}.
\]
Summing over \(s<T\) gives the branch budget count. A separate Python checker computes these coefficients by multiset DP, checks the per-order and interval coverage in all logs, and checks the polynomial factorization against literal hub color assignments and path-color dynamic programming at positive integer color counts.

## 5. Completed exact run

| distribution | budget triples | indexed profiles | continuous intervals | visited cells | certified leaves | max depth | largest scaled upper bound |
|---|---:|---:|---:|---:|---:|---:|---:|
| (2,1,1) | 6,391 | 2,293,034,082 | 31 | 369,489 | 283,805 | 19 | -103336 |
| (2,2,0) | 6,391 | 1,157,030,184 | 31 | 253,371 | 225,746 | 14 | -95955 |
| (3,1,0) | 12,341 | 1,526,877,258 | 31 | 452,765 | 417,668 | 14 | -368061 |
| total | 25,123 | 4,976,941,524 | 93 | 1,075,625 | 927,219 | 19 | -95955 |

Zero unresolved cells; zero singleton-axis fallbacks. Independent coverage: 123 per-order counts, all 93 interval totals, and 216 direct literal color-count tests passed.

Reproduce from the problem directory:
```sh
cd sims
g++ -O3 -march=native -std=c++17 -fopenmp rank6-theta-bundles-agent49.cpp -o theta
for mode in 0 1 2; do
  OMP_NUM_THREADS=5 ./theta "$mode" 128 > "theta-mode$mode.log"
done
python3 check_theta_bundles_agent49.py theta-mode0.log theta-mode1.log theta-mode2.log
```
Run with assertions enabled. Source [C++ checker](../sims/rank6-theta-bundles-agent49.cpp), git blob 834abcf3edc0f6597186431fba52adc67044c8d1, SHA256 8163207f69e3b71d5fd1c7623c53fc1b3157a8ed62ed1fdfbb5d03221dce6d56. [Independent Python checker](../sims/check_theta_bundles_agent49.py), git blob a15a443aafaa4c82f1e077c4ac7e446ae4c4d3a8, SHA256 b77d7195cc96916a6d74fc91e1ac8e30766e49c2920924438e245ac18d4385a0. Exact local log git hashes, in mode order: b0af48050a43b33b39d6e7234cfe2f085b97895c, 419532c21cb6a0a76c18862736841a0a051df3ac, 18d49af2ef935d5f888a93f8ecf918a77d7604a8. These are reproducibility receipts; independent review remains pending.

## 6. Strictly new residual coverage

For example take distribution \((2,1,1)\), all four double pairs of lengths \((5,5)\) and single lengths \((1,7,7)\). Put the first single link adjacent to one terminal. Then \(M=55,n=50\), the girth is at least ten, every effective length is at most seven, one length is one and ten are lengthened. The kernel is 3-edge-connected: a cut separating terminals crosses all three branches; a cut not separating terminals crosses at least two links on a branch containing a nonterminal shore vertex, at least one doubled (there is only one single link in that branch). Thus its eleven kernel edges have distinct series signatures. It is not the necklace. There is no cut vertex or clique separator: it is triangle-free, and deleting adjacent internal path vertices leaves the remainder connected by the alternative network; deleting a hub and an adjacent internal vertex leaves path fragments attached to the other endpoints, with the remaining hubs connected. The only possible adjacent pair of hubs is the first terminal and its neighboring hub on the length-one link; all remaining chain fragments attach to the opposite terminal. The ordered-pack total-length tests cannot apply because the girth is at least ten for four cycles totaling at most 13, and five cycles totaling at most 40. A full ordered basis would give a clique sum by the earlier ordered-basis theorem. Thus this exclusion advances the actual unrestricted order-50 frontier, not merely a previously covered balanced class.

Adding a tree edge multiplies the signed chromatic polynomial by \(1-x\); its log curvature is \(-(1-x)^{-2}<0\). Hence tree attachments preserve the sign.

The unrestricted rank-six minimum is still open; the known upper witness is order 51. A natural next target is general series-parallel two-terminal kernels, where positive terminal-polynomial recursions can extend the moment-factorization method.
