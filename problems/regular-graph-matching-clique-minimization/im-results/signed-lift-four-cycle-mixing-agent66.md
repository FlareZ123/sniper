# Arbitrary signed clique lifts: four-cycle mixing removes the high-coefficient gap away from switching balance

**Agent 66 — author-level analytic theorem, 2026-12-11.** Independent mathematical review and scoped external priority assessment remain pending. This strengthens the [arbitrary-sign spectral/saddle result](signed-lift-spectral-saddle-agent66.md) and isolates a substantially smaller class of potential counterexamples. No additional original-problem count.

## Theorem

Let \(s_{ij}=s_{ji}\in\{-1,1\}\) for the edges of \(K_n\), set \(s_{ii}=1\), and let \(G_s\) be the two-sheeted lift (positive signs parallel, negative signs crossed). Let
\[
\delta=\frac{\#\{(a,b,c,d)\text{ distinct}:s_{ab}s_{bc}s_{cd}s_{da}=-1\}}{(n)_4}.
\]
There are absolute constants \(K,n_0\) such that, if \(n\ge n_0\) and \(\delta\ge K n^{-2/7}\), then
\[
[z^k]Z_{G_s}(z)>[z^k]Z_{K_n}(z)^2\qquad (3\le k<n).
\]
The coefficients of degrees zero, one and two agree. When \(n\) is odd, the coefficient of degree \(n\) on the right is zero, so this proves the **entire coefficientwise and all-positive-activity comparison** for this class, including the previously inaccessible near-perfect coefficient. For even \(n\) the theorem concerns the below-top coefficients only.

In particular it suffices that \(\delta\ge n^{-1/4}\) for all sufficiently large \(n\), or more generally \(\delta n^{2/7}\to\infty\). The constants are absolute but not optimized or made numerical here.

Moreover, every signing can be switched to within \(3\delta(n-1)(n-3)\) edge-sign changes of either the all-positive or the all-negative signing. Consequently, any large-order counterexample left by this theorem has a switching representative differing from one of those two signings on only \(O(n^{12/7})\) edges.

## 1. Exact signed-collection representation

For \(l\) distinct labels, consider collections of vertex-disjoint unoriented simple cycles, each of length at least three, covering exactly \(l\) labels. Write \(s(\mathcal C)\) for the product of their edge signs. Define
\[
C(z)=\exp\left(\sum_{j\ge3}\frac{z^j}{2j}\right)=\sum_{l\ge0}c_lz^l,\qquad
S_n(z)=\sum_{l=0}^n s_lz^l,\qquad
s_l=\frac{1}{(n)_l}\sum_{\mathcal C:\,|\mathcal C|_{\rm vertices}=l}s(\mathcal C).
\]
The empty collection has weight one. Thus \(s_0=c_0=1\), \(s_1=s_2=c_1=c_2=0\). Extend \(s_l=0\) for \(l>n\). Let \(b_l=(1/2)_l/l!=\binom{2l}l/4^l\), where the parenthesized \(1/2\) denotes rising factorial. Coefficientwise comparison of the defining exponential series gives
\[
0\le c_l\le b_l\le(l+1)^{-1/2}.
\]
The last bound follows by induction from \(b_{l+1}/b_l=(2l+1)/(2l+2)\).

Project a matching of the lift onto the base clique. The components are paths (including isolated labels), doubled edges and simple cycles. On a given set of \(p\ge1\) labels the weighted number of paths is \(p!\); a doubled edge has weight one; an unoriented simple cycle of length \(j\ge3\) has weight \(1+(-1)^j s(C)\). Expand each of the last factors into its neutral and signed terms. If \(h=n-k\ge1\), the number of paths is \(h\) and their ordinary normalized generating factor is \(1/(h!(1-z)^h)\). The neutral perfect components give
\[
E(z)=\exp\left(z^2/2+\sum_{j\ge3}z^j/(2j)\right)=(1-z)^{-1/2}f(z),
\qquad f(z)=e^{-z/2+z^2/4}.
\]
Separating marked signed collections from the neutral components gives the exact identity
\[
\frac{h!}{n!}[z^k]Z_{G_s}(z)
=[z^k](1-z)^{-h}E(z) S_n(-z). \tag{1}
\]
Indeed the factor \((n-l)!/n!\) from removing the \(l\) marked labels is exactly \(1/(n)_l\). In the all-positive case \(S_n\) can be replaced by \(C\) for the coefficients in question, and \(f(z)C(-z)=(1+z)^{-1/2}\).

For comparison let \(\widetilde s_l\) be defined by taking every fixed collection on \(l\) abstract slots and assigning labels independently and uniformly from \([n]\), including repetitions, instead of using a uniform injection. Average its sign and multiply by \(c_l\). Put \(A=(s_{ij}/n)_{i,j=1}^n\). The signs of components on disjoint slots are independent in this model; each length-\(j\) component has mean sign \({\rm tr}(A^j)\). Hence
\[
\widetilde S(z)=\sum_{l\ge0}\widetilde s_l z^l
=\exp\left(\sum_{j\ge3}\frac{{\rm tr}(A^j)z^j}{2j}\right),\quad |z|<1. \tag{2}
\]

## 2. A self-contained permutation mixing lemma

Suppose \(b\) disjoint ordered blocks of four positions in a uniform random permutation of \(n\) labels are designated. A block is bad when its ordered tuple belongs to any prescribed set of distinct quadruples of density \(\delta\). Let \(X\) count bad blocks. Then
\[
{\mathbb P}(X=0)\le e^{-b\delta/5}. \tag{3}
\]
If \(b\delta=0\) this is trivial. Otherwise construct \(X^s\), the size-biased version of \(X\), as follows. Select a uniform designated block and an independent uniform bad ordered quadruple. Force that tuple into the chosen block by successively swapping each required label into its designated position in the original uniform permutation. Previously placed labels are never displaced. For a fixed tuple, the resulting permutation is uniform conditional on that ordered tuple: after each step the remaining unfixed positions are uniform (equivalently, the operation is equivariant under permutations of the unfixed labels). Thus the output permutation has the original law conditioned on the chosen block being bad, averaged over that block. By symmetry each block has bad probability \(\delta\), so for any function \(g\),
\[
{\mathbb E}[Xg(X)]=(b\delta){\mathbb E}[g(X^s)].
\]
At most four positions outside the chosen block are changed; since the designated blocks are disjoint, at most five of their indicators change. Therefore \(X^s\le X+5\) pointwise.

For \(t\le0\), \(M(t)={\mathbb E}e^{tX}>0\) satisfies \(M'(t)=(b\delta){\mathbb E}e^{tX^s}\ge b\delta e^{5t}M(t)\). Integrating from \(t\) to \(0\) gives \(\log M(t)\le -(b\delta)(1-e^{5t})/5\). Let \(t\to-\infty\) to get (3). This uses no independence assumption on the designated blocks.

## 3. Exponential signed cancellation and a relative collision estimate

In a fixed collection of cycles, split each cycle of length \(j\ge4\) into \(\lfloor j/4\rfloor\) disjoint consecutive quadruples, leaving at most three unused positions. If at least \(l/2\) slots lie in these long cycles, there are \(b\ge l/14\) blocks, since \(\lfloor j/4\rfloor\ge j/7\).

For consecutive positions with labels \(a,b,c,d\), interchange the two interior labels \(b,c\). The ratio of the two cycle signs is \(s_{ab}s_{cd}s_{ac}s_{bd}\), the sign of the four-cycle \(a,b,d,c,a\). The swaps on the designated blocks commute and each ratio is invariant under every such swap. For either injection or independent sampling, averaging over all these swaps makes the sign average zero whenever some designated block has negative switch sign. Under injective sampling (3) therefore bounds the absolute mean sign by \(e^{-\delta l/70}\). Under independent sampling a block has negative switch probability \(\delta'\ge (n)_4\delta/n^4\ge\delta/2\) for \(n\ge12\), and the blocks are independent. The same bound holds in that model.

The remaining, triangle-heavy collections contain more than \(l/6\) triangles. Multiplying each collection by \(2^{\#\text{triangles}}\) changes its exponential generating function from \(C(z)\) to \(C(z)e^{z^3/6}\). Since \(c_j\le1\), every coefficient of this product is at most \(e^{1/6}\). Hence their normalized count is at most \(e^{1/6}2^{-l/6}\). Combining the two cases gives
\[
|s_l|,\ |\widetilde s_l|\ \le B_l:=b_l e^{-\delta l/70}+ e^{1/6}2^{-l/6}. \tag{4}
\]

We also need the difference of the two signed averages, not just their separate decay. Fix a long-cycle collection as above, and let \(q\) be the mean sign for an injection, \(r\) the independent-sampling mean sign, \(R\) the event of at least one repeated label among the independent slots. For \(l\le n\),
\[
r=(1-{\mathbb P}(R))q+{\mathbb E}[\operatorname{sign}(\mathcal C)\mathbf1_R].
\]
The repeated-label event is invariant under every interior swap. Thus the signed expectation on its right can be restricted to the event that no designated block has negative switch sign. By the union bound over the pairs of equal slots, its absolute value is at most
\[
\sum_{i<j}{\mathbb P}(Y_i=Y_j,\ X=0)
\le \frac{\binom l2}{n}(1-\delta')^{(b-2)_+}.
\]
Indeed conditioning on one specified equality of two independent uniform labels leaves all other labels independent uniform; at most two designated blocks are affected. Since \((1-\delta')^{(b-2)_+}\le e^2 e^{-\delta b/2}\), and \({\mathbb P}(R)|q|\le \binom l2 e^{-\delta b/5}/n\), the difference obeys \(|q-r|\le (1+e^2)l^2 e^{-\delta l/70}/(2n)\). For triangle-heavy collections use the trivial bound \(|q-r|\le2{\mathbb P}(R)\le l^2/n\). For \(l>n\) use \(s_l=0\), (4) and \(l^2/n\ge1\). After averaging over collections, there is an absolute constant \(C_0\) with
\[
|s_l-\widetilde s_l|\le C_0\frac{l^2}{n}B_l. \tag{5}
\]
In particular the collision estimate preserves exponential cancellation, rather than charging all collisions with their unsigned weight.

For \(0<\delta\le1\), (4) and comparison to the integral of \((1+t)^{3/2}e^{-\delta t/70}\) yield
\[
\sum_{l\ge0}(1+l^2) B_l=O(\delta^{-5/2}),\qquad
\sum_{l\ge0}|s_l-\widetilde s_l|=O(n^{-1}\delta^{-5/2}). \tag{6}
\]
All implied constants are absolute.

## 4. Uniform transfer of the entire high-coefficient interval

Let \(n/2\le k<n\), \(h=n-k\ge1\), \(a=h+1/2\), \(x=k/n\). Write \(P_k=[z^k](1-z)^{-a}>0\) and
\[
r_l=\frac{[z^{k-l}](1-z)^{-a}}{P_k}
=\prod_{j=0}^{l-1}\frac{k-j}{n-1/2-j}\quad(0\le l\le k),
\qquad r_l=0\quad(l>k).
\]
This sequence is nonnegative and decreasing. For \(l\le n/4\) each factor differs from \(x\) by \(O((1+j)/n)\), uniformly, and all factors are at most one. A telescoping product comparison, with the trivial estimate for larger \(l\), yields
\[
|r_l-x^l|\le C_1 l^2/n\quad(l\ge0). \tag{7}
\]
Because \(\sum(1+j^2)|[z^j]f(z)|<\infty\) (majorize by \(e^{z/2+z^2/4}\)), (4), (6), and convolution give \(\sum(1+l^2)|[z^l]f(z)S_n(-z)|=O(\delta^{-5/2})\). Equations (1), (5), and (7) now give
\[
\frac{h! [z^k]Z_{G_s}(z)}{n!P_k}
=f(x)\widetilde S(-x)+O(n^{-1}\delta^{-5/2}). \tag{8}
\]
This is uniform down to \(h=1\), so no large-saddle assumption is needed.

For the all-positive reference, one must control the alternating binomial series instead of taking absolute moments at \(x\) near one. We give details. Its normalized coefficient is \(\sum_{l\ge0}(-1)^l b_l r_l\). Put \(\epsilon=1-x\), \(L=\lfloor n/4\rfloor\), \(d_l=r_l-x^l\). For \(0\le j\le L\), with \(q_j=(k-j)/(n-1/2-j)\), we have
\[
|q_j-x|\le (1+2\epsilon j)/n,\qquad q_j\le x e^{1/n}.
\]
Indeed \(q_j-x=(x/2-\epsilon j)/(n-1/2-j)\) and the denominator is at least \(n/2\). Thus for \(1\le l\le L+1\)
\[
|d_l|\le \frac{2x^{l-1}}{n}(l+\epsilon l^2),\qquad
|d_{l+1}-d_l|\le\epsilon|d_l|+\frac{2x^l}{n}(1+2\epsilon l)\quad(l\le L).
\]
The first follows by telescoping the products using \(q_j\le x e^{1/n}\); the second follows from \(d_{l+1}=x d_l+(q_l-x)r_l\). Since \(b_l\le(l+1)^{-1/2}\) and \(b_l-b_{l+1}=b_l/(2(l+1))\), these estimates imply
\[
\sum_{l=0}^{L-1}|b_{l+1}d_{l+1}-b_l d_l|=O(\sqrt L/n).
\]
For explicit justification, the terms after inserting the bounds are constant multiples of \(1/n\) times sums bounded by \(O(\sqrt L)\): \(\sum_{l=1}^L l^{-1/2}\), \(\epsilon\sum l^{1/2}x^{l-1}\), and \(\epsilon^2\sum l^{3/2}x^{l-1}\). The last two use \(\epsilon\sum x^{l-1}\le1\) and \(\epsilon^2\sum l x^{l-1}\le1\), respectively. The term \(l=0\) is \(O(1/n)\). Alternating summation by parts therefore bounds the prefix difference by \(O(\sqrt L/n)\) (also \(d_0=0\)). Both tails are alternating series with decreasing nonnegative magnitudes, and each is bounded by \(b_{L+1}\le (L+2)^{-1/2}\). Consequently
\[
\frac{h! [z^k]Z_{K_n}(z)^2}{n!P_k}
=\sum_{l\ge0}(-1)^l b_l r_l
=(1+x)^{-1/2}+O(n^{-1/2}). \tag{9}
\]

## 5. Spectral sign of the limiting difference

The real symmetric matrix \(A\) has eigenvalues \(\lambda_i\in[-1,1]\) and \(\sum_i\lambda_i^2=1\). For \(0\le x<1\), put \(L_s(x)=\log(\widetilde S(-x)/C(-x))\), using the real exponential series (2). The derivative obtained by summing the geometric series is
\[
L_s'(x)=\frac{x^2}{2}\sum_i\frac{\lambda_i^2(1-\lambda_i)}{(1+x)(1+\lambda_i x)}
\ge \frac{x^2}{8}(1-{\rm tr}(A^3)).
\]
For independent labels the mean triangle sign is \({\rm tr}(A^3)\) and the mean four-cycle sign is \({\rm tr}(A^4)\). A negative four-cycle sign is a product of two triangle signs and forces at least one to be negative, also for repeated labels because \(s_{ii}=1\). Thus
\(1-{\rm tr}(A^4)\le2(1-{\rm tr}(A^3))\).
But \(1-{\rm tr}(A^4)\ge2\delta(n)_4/n^4\ge\delta\) for \(n\ge12\). Consequently for \(x\ge1/2\),
\[
L_s(x)\ge \delta x^3/48\ge \delta/384,\qquad
f(x)\widetilde S(-x)-(1+x)^{-1/2}
=(1+x)^{-1/2}(e^{L_s(x)}-1)\ge \delta/768. \tag{10}
\]
Here all denominators in the derivative are positive, and each summand is nonnegative.

Subtract (9) from (8). Uniformly over \(n/2\le k<n\) the normalized difference is at least
\[
\delta/768-O(n^{-1}\delta^{-5/2}+n^{-1/2}). \tag{11}
\]
For \(\delta\ge K n^{-2/7}\), the first error divided by \(\delta\) is \(O(K^{-7/2})\); choose absolute \(K\) sufficiently large. The second error divided by \(\delta\) is \(O(K^{-1}n^{-3/14})\). This proves strict positivity for all sufficiently large \(n\) throughout the high-coefficient range. The explicit two-thirds region of [the prior theorem](signed-lift-spectral-saddle-agent66.md) supplies strict positivity for \(3\le k<n/2\), because a negative four-cycle implies a negative triangle. Degree zero through two agree by the same projection identity (or direct regular-graph counting). For odd \(n\), the right-hand degree-\(n\) coefficient is zero.

## 6. Switching-distance consequence

Choose a root \(r\) such that the density of negative four-cycles on ordered quadruples starting with \(r\) is at most \(\delta\); averaging guarantees such a root. Switch so every root edge is positive. Let \(m=n-1\) and \(d_j\) be the negative degree of vertex \(j\) among the other \(m\) vertices. The number \(D\) of ordered distinct triples \(i,j,k\) on which \(s_{ij}\ne s_{jk}\) equals the number of negative four-cycles \(r,i,j,k,r\); hence
\[
D=\sum_j2d_j(m-1-d_j)\le\delta m(m-1)(m-2).
\]
Let \(u_j=\min(d_j,m-1-d_j)\), and let each vertex choose a majority sign (ties arbitrary). Then \(D\ge(m-1)\sum_j u_j\). If \(a\le m/2\) vertices choose the less frequent majority sign, there are \(a(m-a)\) edges joining opposite majority classes, each charged at least once to a minority incidence. Thus \(a\le2\sum u_j/m\). The total number of edges differing from the global majority sign is at most \(a(m-1)+\sum u_j\le3\sum u_j\le3\delta m(m-2)\). If that sign is positive, the root edges already agree. If it is negative, switch just the root to make them agree as well. This proves the claimed distance bound, including the exactly zero-density case.

## Status and residual

This is an analytic proof, not an exhaustive census or a full Lean formalization. The new ingredient is the size-biased four-position switching argument, particularly the collision estimate preserving exponential signed cancellation. It proves all coefficients for a substantial, quantitatively expanding class of arbitrary signs, including the previously uncontrolled high coefficients. It leaves signings with \(\delta<K n^{-2/7}\), structurally close to switching balance or antibalance; neither the entire signed-lift conjecture nor the original unrestricted even-degree conjecture is claimed solved. The new estimates (3)–(11) require independent mathematical review.
