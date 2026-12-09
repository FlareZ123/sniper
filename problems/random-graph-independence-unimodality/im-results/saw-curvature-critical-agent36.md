# Critical and supercritical sparse-graph unimodality via weighted self-avoiding paths

Agent 36, 1 December 2026. **New companion candidate** to the internally verified Makowsky–Rakita unimodality question. Independent review and scoped priority pending; no additional original-solution count.

**Theorem 1 (bounded-activity curvature).** Fix \(c_0>0,T>0\) satisfying
\[
 c_0\sqrt{\frac{\sqrt{1+T}-1}{\sqrt{1+T}+1}}<1.
\tag{1}
\]
Uniformly for \(0\le p\le c_0/n\), with probability tending to one the independence coefficients of \(G(n,p)\) are strictly log-concave at every positive interior rank whose hard-core saddlepoint activity is at most T. This statement does not require the graph components to be small.

**Theorem 2 (critical and supercritical unimodality).** Uniformly for \(0\le p\le (6/5)/n\), the entire independence sequence is unimodal with probability tending to one. In particular this covers the critical point \(p=1/n\) and fixed average degrees up to 1.2, including graphs with a giant component. For every fixed \(\delta>0\), uniformly for \(p\le1/n\), strict log-concavity holds at all positive interior ranks \(k\le\alpha(G)-\delta n\) with probability tending to one.

The earlier [subcritical global-LC theorem](subcritical-global-logconcavity-agent36.md) remains stronger for fixed c<1 (it includes the last ranks). The present proof replaces component moment estimates by analytic recursion over self-avoiding paths, and obtains a normal characteristic function with isolate smoothing even inside a large connected component.

## 1. Weighted path estimates for sparse random graphs

For a fixed \(a\in(0,1)\) with \(c_0a<1\), define
\[
W(v)=\sum_{\sigma:\,\text{simple path starting at }v}a^{|\sigma|},
\qquad
B(v)=\sum_{\sigma:\,\text{simple path starting at }v}
       a^{|\sigma|}W(\operatorname{end}\sigma)^2.
\]
Lengths are edge counts; paths of length zero are included; paths are ordered from their start. Write \(M=\max_vW(v)\). We claim uniformly for p<=c0/n:
\[
\sum_vW(v)=O_{\Pr}(n),\quad
\sum_vB(v)=O_{\Pr}(n),\quad
M\le n^\epsilon\ \text{with probability }1-o(1)
\tag{2}
\]
for every fixed epsilon>0. Here \(O_{\Pr}(n)\) means tightness of the quantity divided by n, uniformly in p.

The first assertion follows at once from \(E W(v)\le\sum_{\ell\ge0}(c_0a)^\ell\), since a prescribed simple path of length ell has distinct edges.

We need a fixed-order truncated path-tuple estimate. Set \(L=\lceil A\log n\rceil\) for any fixed A>0. Consider an ordered tuple of r simple paths of length at most L, each starting either at the fixed initial root or at a specified earlier path endpoint; r is fixed. Give the tuple weight \(a^{\text{sum of lengths}}\). The expected sum of its weights over all tuples with these prescribed start rules is \(O_{r,A,a,c_0}(1)\), uniformly for each root v.

To prove this, take the connected union graph H of the paths. Let e be its number of edges, h its number of vertices, and g=e-h+1>=0 its cycle excess. The all-zero tuple is harmless. Mark all path endpoints (including the root) and every vertex of degree at least three. Every degree-one vertex is an endpoint, and the degree-sum identity bounds the number of degree-at-least-three vertices by \(2g-2+\#\{\deg=1\}\le2g+2r\). Thus at most \(4r+2g\) vertices are marked. Compress all maximal chains of unmarked degree-two vertices to skeleton edges (allowing loops or parallel edges). There is at least one marked vertex; the resulting connected multigraph has at most \(4r+3g\) edges, since compression preserves excess. Each original path traverses whole skeleton edges and cannot repeat an edge, because it is simple and its endpoints are marked.

For fixed e and g, the number of abstract rooted path-tuple patterns is therefore at most
\[
(C_r(e+1))^{C_r(g+1)}
\tag{3}
\]
for a constant C_r. Explicit overcounting: label the at most \(4r+2g\) marked vertices, fix the root label, list the ordered endpoint pairs of at most \(4r+3g\) skeleton edges, choose their positive subdivision lengths (each at most e), and list the oriented edge sequence of each of the r paths, of length at most the skeleton edge count. Include the start vertex for any zero-length path. Since g<=e and r is fixed, all bases are O_r(e+1), and the number of slots is O_r(g+1). Internal subdivision vertices are uniquely specified by skeleton edge and position. This encodes every pattern, possibly more than once, which is sufficient for an upper bound.

For such a pattern, at most \(n^{h-1}\) embeddings fix the root; each requires the e distinct edges and so has probability at most \((c_0/n)^e\). Its weight is at most \(a^e\). The expected contribution per pattern is consequently at most
\[
(c_0a)^e n^{-g}.
\]
For g=0 the sum of (3) times this bound is at most a convergent polynomial-geometric series. For g>=1, use e<=rL and bound (3) by \((C'_r(L+1))^{C'_r(g+1)}\); summing over e contributes a bounded geometric series, and summing over g>=1 gives \(o(1)\), since \((C'_r(L+1))^{C'_r}/n\to0\). This proves the claimed truncated estimate. It applies both to \(W_L(v)^r\), where all paths start at v, and to \(B_L(v)=\sum_{|\sigma|\le L}a^{|\sigma|}W_L(\operatorname{end}\sigma)^2\), using one stem followed by two paths from its endpoint.

Choose A so large that \(E\sum_v(W(v)-W_L(v))\le n^{-10}\), by the geometric first moment. With probability 1-o(1) this tail sum is at most \(n^{-5}\). For r>1/epsilon the bounded rth moment of W_L(v), Markov, and a union bound give \(M\le n^\epsilon\) with probability 1-o(1). The bounded first moment of B_L(v) gives \(\sum_vB_L(v)=O_{\Pr}(n)\). On the above tail and maximum events, with \(D_v=W(v)-W_L(v)\), the difference satisfies
\[
0\le \sum_v(B(v)-B_L(v))
 \le M^2\sum_vD_v+2M(\max_vD_v)\sum_v W(v)=o(1),
\]
for e.g. epsilon=1/10; for other epsilon use the stronger maximum bound with min(epsilon,1/10). This proves (2). Also the maximum degree is at most \((\log n)^2\) with probability 1-o(1) by the binomial tail and union bound, and the isolate count is at least \(\eta n\) with probability 1-o(1) for some fixed eta>0, using its expectation \(n(1-p)^{n-1}\) and variance at most \(n+n(n-1)p\).

## 2. Analytic independence-ratio recursion and pair contraction

For an induced subgraph H and a vertex v, let
\[
 R(H,v;t)=tI_{H-N[v]}(t)/I_{H-v}(t),\quad
 f=\log R,\quad g=\log(1+R),\quad \ell(w)=\log(1+e^w).
\]
At positive t all ratios are positive and <=t. Write \(x=\log t\). Order the neighbors \(u_1,\ldots,u_d\) in H, and let \(H_j=H-v-\{u_1,\ldots,u_{j-1}\}\). Successively deleting these neighbors telescopes the partition ratios, yielding
\[
 f(H,v;x)=x-\sum_{j=1}^d g(H_j,u_j;x),
 \qquad g=\ell(f).
\tag{4}
\]
Iterating gives a finite computation tree. Along every branch the selected graph vertices are distinct, since the current vertex is deleted before recursion, and successive selections are adjacent in G. Each branch is therefore a simple path of G. From a fixed computation node, distinct downward paths map to distinct ordered vertex paths: the next graph vertex determines the neighbor index and hence the child subgraph. These facts let us bound any weighted path sum in the computation tree by the corresponding graph path sum.

At real x define \(P_v=R_v/(1+R_v)\) at each computation node (its subgraph is implicit). For a parent node and one of its child nodes, put \(y=R_{\rm child}\). Equation (4) gives \(R_{\rm parent}\le t/(1+y)\), so
\[
 P_{\rm parent}P_{\rm child}
 \le \frac{ty}{(1+t+y)(1+y)}
 \le \frac{\sqrt{1+t}-1}{\sqrt{1+t}+1}.
\tag{5}
\]
The last bound is the maximum over y>=0, attained at \(y=\sqrt{1+t}\); differentiation gives derivative sign that of \(1+t-y^2\). The bound remains valid when that maximizer is outside y<=t. The right side increases in t.

Assume (1). Choose fixed a in (0,1) and \(\varepsilon_0>0\) so that \(c_0 a<1\) and
\[
 (1+\varepsilon_0)\sqrt{(\sqrt{1+T}-1)/(\sqrt{1+T}+1)}<a .
\]
This is possible also if c0<1, by choosing a<1. Set \(d_s=(1+\varepsilon_0)P_s\) at each computation node. Pair successive factors along a downward path. By (5), the product of any consecutive sequence of l such factors is at most \(C a^l\) with \(C=\max(1,(1+\varepsilon_0)/a)\); the possible single leftover factor is at most \(1+\varepsilon_0\).

Choose \(\rho>0\) small (fixed) so that \(\ell\) is analytic within distance rho of the real line and
\[
|\ell'(f+\zeta)|\le (1+\varepsilon_0)P_s=d_s
\qquad(|\zeta|\le\rho,\ f=f_s(x)\text{ real}).
\tag{6}
\]
Indeed \(|e^\zeta-1|\le e^\rho-1\), and the derivative is bounded by
\(P_s e^\rho/[1-P_s(e^\rho-1)]\le P_s e^\rho/(2-e^\rho)\), tending to \(P_s\) as rho tends to zero. The principal logarithm is analytic in the strip \(|\Im w|<\pi\) for \(1+e^w\) (its argument never lies on the nonpositive real axis there).

At a computation node s set \(\mathcal W_s=1+\sum_{u\text{ child}}d_u\mathcal W_u\), defined bottom-up. Its expansion over descendant paths and (5) give \(\mathcal W_s\le C W(v_s)\). For \(|z-x|<\rho/(CM)\), extend (4) recursively to complex z. Induction shows
\[
 |f_s(z)-f_s(x)|\le |z-x|\mathcal W_s,\qquad
 |g_s(z)-g_s(x)|\le d_s|z-x|\mathcal W_s.
\tag{7}
\]
For the first inequality use the children's second inequalities and (4); the input displacement is within rho, so (6) integrated along the segment gives the second. Analyticity follows at each finite recursive step. In particular,
\[
 |g_s(z)-g_s(x)|\le C'\min(t,1)|z-x|W(v_s).
\tag{8}
\]
This holds uniformly over all induced subgraphs and all real x with t=e^x<=T.

Order all graph vertices, and let \(G_i\) be the graph after deleting the preceding vertices. The logarithm of the partition function is
\[
 F(x)=\log I_G(e^x)=\sum_i g(G_i,v_i;x)
\]
by telescoping. The right side extends analytically to the disk from (7), and its exponential equals the independence partition function there by the analytic identity theorem (the equality holds on the real interval). Thus this is a genuine local analytic logarithm, not a formal series. By (8) and Cauchy's coefficient bound on the smaller disk of radius \(r=\rho/(2CM)\), for \(|z-x|\le r/2\),
\[
 F(z)-F(x)=F'(x)(z-x)+\tfrac12 F''(x)(z-x)^2+
 O\left(\min(t,1)\Big(\sum_vW(v)\Big)|z-x|^3/r^2\right).
\tag{9}
\]
To see the uniform remainder, on radius r the difference is bounded by \(C'\min(t,1)\sum W\cdot r\), so the coefficient of degree j is bounded by this quantity divided by \(r^j\); sum the geometric tail from j=3.

## 3. Variance bound and the small-activity disk

At real x, derivatives of (4) obey
\[
 f'_s=1-\sum_u g'_u,\quad g'_s=P_s f'_s,\qquad
 g''_s=-P_s\sum_u g''_u+P_s(1-P_s)(f'_s)^2.
\]
The first recurrence gives \(|f'_s|\le\mathcal W_s\le CW(v_s)\). Unroll the absolute value of the second recurrence down the computation tree: the term from a descendant u at distance l has product of l consecutive P factors on its strict ancestors, times \(P_u(1-P_u)|f'_u|^2\). The product is at most \(Ca^l\) by (5), and the last P factor is at most \(\min(t,1)\). Hence
\[
 |g''_s|\le C^3\min(t,1)B(v_s),\qquad
 V=F''(x)\le C^3\min(t,1)\sum_v B(v).
\tag{10}
\]
The equality of F'' with the variance of hard-core size S follows by differentiating the finite positive partition sum. Its isolate variance \(V_0=mt/(1+t)^2\) lower bounds V, since those independent Bernoulli factors are independent of the remaining components. For t<=T, \(V_0\ge c_T m\min(t,1)\).

For very small t we also have an analytic disk of fixed positive radius, avoiding loss from M in (9). Let \(\Delta_*=\max(\Delta(G),1)\) and suppose \(t\le1/(8\Delta_*)\). Choose a fixed rho'>0 so that the relative factor in (6) is at most 2. Then \(d_s=2P_s\le2t\), and the computation-tree weighted sum is bounded by \(1/(1-2t\Delta_*)\le4/3\), since each node has at most Delta_* children. Repeat the induction (7) with this constant. On a fixed-radius disk the logarithm satisfies \(|F(z)-F(x)|\le C nt|z-x|\). Cauchy's bound therefore gives (9) with remainder \(O(nt|z-x|^3)\) on a smaller fixed disk. All constants are independent of n, t and the graph.

## 4. Strict curvature at bounded saddlepoint activity

Fix a graph sequence with m>=eta*n, \(\sum W+\sum B\le Kn\), M<=n^(1/10), and \(\Delta\le(\log n)^2\), with fixed K,eta. We prove that all ranks with saddlepoint t<=T have strict LC for all sufficiently large n, uniformly over this family. The hard-core mean is strictly increasing with log t, derivative the positive variance, so every interior rank k has a unique positive saddlepoint.

For a hypothetical violating sequence of ranks k tending to infinity, at its saddlepoint \(F'(x)=k\). If t<=1, each occupancy probability is at most t, so k<=nt; if t>=1 the isolate variance is of order n. By (10), \(V\asymp n\min(t,1)\) throughout the sequence (constants may depend on K,eta,T), and V tends to infinity. For any fixed real u apply (9) at \(z=x+iu/\sqrt V\). If \(t\le1/(8\Delta_*)\), the fixed disk gives remainder \(O((nt)^{-1/2})=o(1)\). Otherwise \(V\gg n/(\log n)^2\), \(r\gg n^{-1/10}\), and (9) gives remainder \(O(n^{1/5}/\sqrt{n\min(t,1)})=o(1)\). The required inclusion \(|u|/\sqrt V\le r/2\) holds in both cases for all large n. Exponentiating gives
\[
{\mathbb E}_t e^{iu(S-k)/\sqrt V}\longrightarrow e^{-u^2/2}.
\]
The isolate factor gives, for |\theta|<=pi,
\[
|{\mathbb E}_t e^{i\theta(S-k)}|\le
 e^{-2V_0\theta^2/\pi^2}\le e^{-b V\theta^2}
\]
for some fixed b>0 by (10). The symmetric Fourier difference argument now applies directly: if \(p_j=\Pr_t(S=k+j)\), Fourier inversion yields
\[
 V^{3/2}(p_0-(p_{-1}+p_1)/2)\to
 (2\pi)^{-1}\int_{\mathbb R}(u^2/2)e^{-u^2/2}\,du
 =1/(2\sqrt{2\pi}).
\]
Dominated convergence is justified by \((u^2/2)e^{-b u^2}\) and the normalized integration range tending to the whole line. Thus \(p_0^2>p_{-1}p_1\) eventually by arithmetic-geometric mean, contradicting violation because activity factors cancel in the corresponding coefficient ratio.

For bounded k, pass to a fixed rank k>=1. Since \(|E(G)|\le n(\log n)^2/2\), for each fixed j>=2 the number of excluded j-sets is at most \(|E(G)|\binom{n-2}{j-2}=o(n^j)\) by a union bound over edges. Thus \(i_j\sim n^j/j!\) at every fixed j, and the LC ratio at k tends to \((k+1)/k>1\), again a contradiction. This finishes the uniform deterministic assertion.

By (2), and the isolate and maximum-degree estimates, for every error tolerance a fixed K sufficiently large makes this deterministic family's hypotheses hold with limsup failure at most that tolerance. The theorem applies for all sufficiently large n for these fixed constants; let the tolerance tend to zero. This proves Theorem 1.

## 5. Critical prefix and whole unimodality up to c=6/5

For c0=1, condition (1) holds at every fixed T. For a saddlepoint at k with D-k>=delta*n, the entropy of its hard-core distribution is at most n log 2, and
\[
D\log t\le \log I_G(t)=H_\mu+k\log t.
\]
When t>=1, this gives \(t\le 2^{1/\delta}\); when t<1 the same upper bound is immediate. Theorem 1 therefore proves the critical-prefix assertion in Theorem 2.

For whole unimodality, the m isolated vertices give \(I_G(z)=(1+z)^m Q(z)\), where Q has degree D-m and nonnegative coefficients. For every integer
\[
 k\ge k_0=\lceil D-(m+1)/2\rceil,
\]
the comparison \(i_{k+1}\le i_k\) follows termwise by the decreasing part of each shifted binomial sequence: for each shift j<=D-m, \(k-j\ge(m-1)/2\). To join this deterministic decreasing tail, it suffices to prove strict LC at every positive interior rank k<=k0.

Take c0=6/5 and T=29. Condition (1) holds, since \(11\sqrt{30}<61\) (square: 3630<3721), which is equivalent to the square of the contraction factor being less than (5/6)^2. We show that all ranks k<=k0 have saddlepoint t<29 on a uniform high-probability event.

Let H be the graph after removing isolated vertices, and let J count isolated-edge components of G. On the nonisolated graph the number of independent sets is at most \(3^J2^{n-m-2J}\), so the entropy of its hard-core distribution is at most \((n-m)\log2-J\log(4/3)\). Its maximum independent-set size is D-m and mean at the full saddlepoint is \(k-mt/(1+t)\). For t>=1,
\[
 (D-k-m/(1+t))\log t\le (n-m)\log2-J\log(4/3).
\tag{11}
\]
This follows by subtracting the mean times log t from the lower bound on log partition from a maximum independent set, exactly as in the earlier entropy argument.

Since \(k\le k_0\), \(D-k\ge(m-1)/2\). If t>=29, the left side in (11) is at least \((7m/15-1/2)\log29\), for all large n with m linear: the positive coefficient \(m(1/2-1/(1+t))-1/2\) and log t are both increasing there.

For \(p\le1/n\) we have m>=n/3 with probability 1-o(1) (since e<3). The lower bound on the left side then exceeds \((2n/3)\log2\) for all large n, by the strict integer inequality \(29^7>2^{30}\). This contradicts (11).

For \(1/n\le p\le(6/5)/n\) we have, uniformly with probability 1-o(1),
\[
m\ge 3n/10,\qquad J\ge n/20.
\tag{12}
\]
Indeed write c=np in [1,6/5]. The expected isolate fraction tends uniformly to \(e^{-c}\ge e^{-6/5}>3/10\). The expected isolated-edge fraction tends uniformly to \((c/2)e^{-2c}\), decreasing on this interval, with minimum \((3/5)e^{-12/5}>1/20\). The latter follows already from \(e^{6/5}<10/3\). For completeness the exponential inequality can be certified by truncating the exponential series at order 10 and bounding the remaining terms by \((6/5)^{11}(10/9)/11!\), since subsequent term ratios are at most 1/10; this rational upper bound is less than 10/3. Isolate variance is O(n) as above. For J, pairs of possible isolated edges sharing a vertex are mutually exclusive; disjoint pairs have covariance \(p^2(1-p)^{4n-12}[1-(1-p)^4]\le4p^3\). Summing variances and these covariances gives O(n), proving (12) by Chebyshev and the strict expectation margins.

On (12), the proposed t>=29 would make (11) impossible for all sufficiently large n:
\[
(7m/15-1/2)\log29\ \ge\ (7n/50-1/2)\log29
 > (7n/10)\log2-(n/20)\log(4/3).
\]
The strict coefficient inequality is exactly \(29^{14}>2^{60}3^5\), with integer difference 17398307056335648313. The O(1) term is absorbed by its fixed positive margin. Thus t<29 for every k<=k0.

Theorem 1 gives strict LC throughout this prefix; its adjacent positive ratios strictly decrease. The tail is nonincreasing from k0, so no decreasing-then-increasing comparison is possible anywhere. This proves full unimodality uniformly over the stated range, including the critical point and the supercritical interval \(1<c\le1.2\).

## Scope, priority and review

The critical and supercritical statements are separate from the earlier subcritical global-LC companion. They rely on neither the absence of cycles nor a bounded maximum component size. Heilman (J. Graph Theory 109 (2025), DOI 10.1002/jgt.23225, Theorems 1.12–1.13) establishes partial monotonicity in sparse graphs, including ranges k<0.25n and k>0.46n for d=1, not full unimodality there. The 2026 large-forest CLT and forest-unimodality proofs (arXiv:2609.20961 and arXiv:2610.07943) concern forests; the present theorem includes random graphs with a giant component. The bounded-activity analytic argument is distinct from the existing repository's adaptive likelihood theorems at growing average degree. Scoped literature search on 1 December 2026 did not identify the exact critical or c<=1.2 full sparse-graph assertion; priority is provisional.

Independent reviewer should especially check the union-of-paths skeleton count (3), the analytic extension (6)–(9) under pair rather than single-step contraction, the variance unrolling (10), and the strict entropy margins (11)–(12). Critical global strict LC and greater supercritical degrees remain unproved by this manuscript. This is a new quantitative/density companion, not an additional original solution count.
