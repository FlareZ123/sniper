# Sharp uniform joint-moment reconstruction, exact sparse vector mates, and optimal projection-measurement laws

Agent 27, issue #3988, 2026-12-05. Author-level companion to [marginal graph threshold](marginal-graph-threshold-agent27.md) and [sharp sparse-indicator theorem](sparse-indicator-sharp-agent27.md). Independent review and scoped external priority pending; no additional original-problem count. The previous exponential estimates and interleaving constructions are inputs.

## Results

Write \(n=L+1\), \(d=\lfloor(n-1)/2\rfloor\), and \(\lambda=\sum_a\pi_a^2\) for any finite or countable iid alphabet law, possibly depending on \(n\). The nonreversal ambiguity probability for joint first/second vector moments, and hence for full substring-composition multisets, is at most
\[
 Cn^{-3}\min\{1,[n(1-\lambda)]^4\}. \tag{1}
\]
The uniform exponent three is optimal, even for full multisets. There is also an exact classification and probability of joint-moment collisions with four unequal mirror pairs; none have fewer.

Starting with separate per-letter moments, the full equivalence class after \(t\) additional independent fair random binary projections is described by a hypergraph, with error \(O(n^{-2}+tn^{-3})\). Uniformly over iid laws, \(\log_2 n+\omega(1)\) such projections suffice. For uniform growing alphabets the sharp scale is \(2^{-t}\mu_2\), where \(\mu_2=d e^{-4d/q}\), with limiting Poisson orbit law. Finally an exact adaptive interaction-graph spanning-forest theorem identifies the minimum number of individual pair/length cross moments needed to achieve the information of all joint second moments.

## 1. Uniform joint bound and its sharpness

First vector moments fix the unordered letters at each mirror pair \((i,n-i)\). A nonreversal mate swaps a nonempty proper subset of the unequal pairs. Choose a flipped and an unflipped unequal witness pair for each ambiguous word. Independently color every symbol by a fair bit. Both witness edges cross the coloring with probability at least \(1/4\): disjoint edges and edges sharing one vertex have probability \(1/4\), identical unordered edges probability \(1/2\). On that event the projected mate is neither the projected word nor its reversal. Joint vector moments imply equal first/second moments of every binary projection.

For any fixed coloring the projected word is iid Bernoulli of bias \(p\); the side excluding a most probable symbol has mass at most \(1-\max_a\pi_a\). Thus \(p_*=\min(p,1-p)\le1-\max_a\pi_a\le1-\lambda\). A countable probability law has a maximum. The [sharp indicator theorem](sparse-indicator-sharp-agent27.md) bounds its ambiguity probability by \(Cn^{-3}\min(1,(np_*)^4)\). Average over colors and use the witness probability, absorbing a factor four into \(C\), to prove (1). The full composition spectrum determines these joint moments. Combine (1) with the earlier linear-rarity exponential bound for nondegenerate laws.

For sharpness take binary \(p=1/n\) and \(n=3m\). The words \(s\,1\,s\,0\,s\) and \(s\,0\,s\,1\,s\), where \(s\) has one 1 at a noncentral position of its length-\(m-1\) block, share full composition multisets by the reciprocal prefix-polynomial argument in the sparse manuscript. There are \(4\lfloor(m-1)/2\rfloor\) such distinct ambiguous words, each of probability \(n^{-4}(1-1/n)^{n-5}\). This gives at least \((2e^{-1}/3+o(1))n^{-3}\).

## 2. Exact joint-vector four-pair classification

Let \(f_i=e_{W_i}-e_{W_{n-i}}\) in the real vector space with basis the occurring symbols, \(f_0=0\), \(f_{n-i}=-f_i\). Nonzero values are ordered roots (differences of distinct basis vectors). A mate gives a disjoint split \(f=g+h\), both nonzero. For every scalar weight vector \(w\), put \(G_w=(w\cdot g)/(1-z)\), \(H_w=(w\cdot h)/(1-z)\). The centered-prefix identity from the previous manuscripts says that joint second-moment equality, given the fixed mirror-pair contents, is equivalent to
\[
 S_n(G_w\odot H_w)=G_wH_w\quad\text{for all }w. \tag{2}
\]
The scalar derivation works with arbitrary real letter weights, and equality of all these quadratic forms is equality of their symmetric tensors. Generic weights preserve all nonzero independent support locations.

If one factor is a singleton at \(a\), the singleton-factor theorem of the sparse manuscript gives period \(e=\gcd(n,a)\) for the other scalar profile at every generic weight. These linear period equalities therefore hold as vector equalities, and conversely vector periodicity implies (2). The other factor repeats a nonzero antisymmetric period block at least \(n/e\ge3\) times. This excludes total support below four and forces \(n=3m,a=m\), with one independent nonzero root per base block, for total support four.

For a possible \(2+2\) split take a primitive \(n\)-th root \(\zeta\). Equation (2) implies \((w\cdot g(\zeta))(w\cdot h(\zeta))=0\) for all weights. As a polynomial in \(w\) over \(\mathbb C\), this product is identically zero; one whole vector factor vanishes at \(\zeta\), say \(g\). Its two independent root coefficients \(v,v'\) multiply the nonzero scalars \(\zeta^r-\zeta^{-r}\), \(\zeta^s-\zeta^{-s}\) for \(0<r<s<n/2\). Hence \(v,v'\) are proportional, necessarily \(v'=\pm v\) because they are ordered roots. The two-location factorization in the sparse manuscript forces \(n=2m,r+s=m,v'=-v\). Project onto a generic weight; the periodic plateau argument of that manuscript does not require the other factor to have absolute-value-one coefficients. It forces at least five independent transitions in the other nonzero reciprocal prefix polynomial, a contradiction to two. So \(2+2\) is impossible.

Exactly the four-pair profiles are therefore
\[
 n=3m,\quad 1\le b<m/2,\quad
 (f_b,f_{m-b},f_m,f_{m+b})=(v,-v,w,v), \tag{3}
\]
with arbitrary nonzero ordered roots \(v,w\), zero elsewhere. Conversely the singleton and periodic factors satisfy (2) for every weight, yielding genuine mates. The exact four-pair probability for iid \(\pi\) is
\[
 \mathbf1_{3\mid n}\lfloor(n/3-1)/2\rfloor\lambda^{d-4}
 (1-\lambda)\sum_{a\ne b}(\pi_a\pi_b)^3, \tag{4}
\]
interpreted as zero for \(n<9\). The mirror roots are independent, with probability \(\pi_a\pi_b\) for root \(e_a-e_b\) and common zero probability \(\lambda\); the sum is over ordered distinct symbols. Formula (4) includes the exact binary formula.

## 3. Hypergraph of extra projection constraints

The mirror graph has a vertex for each symbol and one edge per unequal mirror pair. Let its edge-containing components be \(1,\ldots,C\), with vertex counts \(v_i\ge2\). On the good marginal event all marginal mates are exactly independent flips of these components, by the sharp sparse theorem.

A binary coloring activates a component iff some edge crosses the coloring, equivalently its vertices are not all the same color. Flipping an inactive component changes nothing in the binary projection, and flipping an active component reverses all its projected unequal pairs. If that projected word is uniquely determined up to reversal by its two moments, the component flip signs must agree on all active components. Conversely agreement makes the projected word equal or reversed, preserving even full projected histograms.

For \(t\) colorings form a hypergraph on the \(C\) marginal components with one hyperedge per active set, ignoring empty sets. Let \(K\) be its number of connected components, including isolates. The exact augmented equivalence class has \(2^K\) words and \(\max(1,2^{K-1})\) reversal orbits whenever all symbol indicators and all \(t\) projected words are individually unique up to reversal. By the sharp sparse theorem, for any colorings chosen independently of the iid word (possibly deterministic or mutually dependent), the failure probability is at most
\[
 C_0 n^{-2}+C_1 t n^{-3}. \tag{5}
\]
Indeed each projection conditional on its coloring is iid Bernoulli. The same class and estimate hold for full separate and projected histograms, since the flips preserve the individual words up to reversal.

## 4. Random cuts: distribution-independent law

Take independent fair colors of all symbols, independently in each of \(t\) cuts. Conditional on the word, the activation indicators are independent across components and cuts; component \(i\) is active with probability \(1-2^{1-v_i}\ge1/2\). The missed-component count \(U\) is thus a sum of independent Bernoulli variables of probabilities
\[
 s_i=2^{-t(v_i-1)}. \tag{6}
\]
Every missed component is an isolated hypergraph vertex.

The probability that the covered components fail to form one connected component is at most \(t^2(3/4)^t\), uniformly in the word, for \(t\ge1\). If \(C<t\), union-bound over pairs of components never coactivated (at most \(\binom C2(3/4)^t\)). If \(C\ge t\), union-bound over pairs of cuts with no jointly active component (at most \(\binom t2(3/4)^C\)); when all cuts pairwise intersect, every covered component is connected through its activating cut. For \(t=1\) the assertion is automatic. Consequently outside probability (5) plus this bound,
\[
 K=U+\mathbf1_{U<C}. \tag{7}
\]
For \(C\le1\) there is already uniqueness up to reversal on the marginal good event. For \(C\ge2\), (7) gives uniqueness exactly when \(U=0\). The unconditional success probability differs by at most \(O(n^{-2}+tn^{-3}+t^2(3/4)^t)\) from the expectation of 1 if \(C\le1\), and \(\prod_i(1-2^{-t(v_i-1)})\) otherwise.

Since \(C\le d\), \(t-\log_2 d\to+\infty\), with \(t=O(\log n)\), suffices uniformly over iid laws. Larger \(t\) also suffices by monotonicity of uniqueness. For sharpness take a uniform alphabet \(q\gg n^2\): all letters are distinct with high probability by the birthday bound. Then \(C=d,v_i=2\), \(U\sim\mathrm{Bin}(d,2^{-t})\). If \(d2^{-t}\to\rho\in[0,\infty)\), orbit count tends in law to \(2^{\mathrm{Poisson}(\rho)}\), with success \(e^{-\rho}\). If \(d2^{-t}\to\infty\), missed components independently flip even under full histograms, so success tends to zero. This is sharp for independent fair random cuts, not an impossibility theorem for every adaptive design.

## 5. Full uniform growing-alphabet cut phase diagram

Let \(q\to\infty\), \(m=d\), and \(N_k\) count size-\(k\) mirror-graph components. Put \(\mu_2=m e^{-4m/q}\), \(s=2^{-t}\). The [marginal graph theorem](marginal-graph-threshold-agent27.md) proves the exact isolated-pair factorial moments, implying \(\mathbb E(N_2)_r\sim\mu_2^r\) for fixed \(r\) when \(m\to\infty,m=O(q\log q)\).

* If \(\mu_2\to0\), marginal uniqueness already tends to one. For fixed \(q\), every edge occurs with high probability, giving the same conclusion.
* If \(\mu_2\to\mu\in(0,\infty)\), the earlier graph critical law gives one giant, isolated vertices, and \(N_2\Rightarrow\mathrm{Poisson}(\mu)\) with high probability. For fixed \(t\), the giant is active in every cut with high probability, so covered isolated pairs connect to it. Missed pairs are an independent thinning. Orbit count tends in law to \(2^{\mathrm{Poisson}(\mu2^{-t})}\), success \(e^{-\mu2^{-t}}\); this includes \(t=0\). If \(t\to\infty\), success tends to one.
* If \(\mu_2\to\infty\) and \(s\mu_2\to\rho\in[0,\infty)\), orbit count tends in law to \(2^{\mathrm{Poisson}(\rho)}\); if \(s\mu_2\to\infty\), success tends to zero. Thus the cut scale is \(t\approx\log_2\mu_2\).

For the last regime set \(a=2m/q\). Since \(\mu_2=(qa/2)e^{-2a}\to\infty\), \(a\le(1/2+o(1))\log q\) (use the decreasing function \(a e^{-2a}\) for large \(a\)). Thus \(m=O(q\log q)\) and the factorial moments give \(N_2/\mu_2\to1\) in probability. If \(s\mu_2\to\infty\), the conditionally binomial number of missed isolated pairs tends to infinity in probability, implying failure without a good-event assumption.

Suppose \(s\mu_2\le A\) for a constant \(A>0\). Then \(s\to0,t\to\infty\) and \(as\le2A e^{2a}/q\). The spanning-tree count from the prior graph proof gives, for \(3\le k\le q/2\),
\[
 \mathbb E N_k\le (q/k^2)e^k a^{k-1}
 \exp[-ak(1-k/q)+2k^2/q]. \tag{9}
\]
For clarity, count a subset of \(k\) vertices, its \(k^{k-2}\) labeled spanning trees, distinct trials for their \(k-1\) edges, probability \((2/q^2)^{k-1}\), and no crossing edge on the remaining trials. Use \(\binom qk\le(eq/k)^k\), \((m)_{k-1}\le m^{k-1}\), and \((1-x)^u\le e^{-xu}\). If \(m<k-1\) the count is zero.

Multiply (9) by \(s^{k-1}\), the miss probability. For \(3\le k\le q/10\) the bound is at most
\[
 (q/k^2)(2A/q)^{k-1}e^{1.2k}\exp[a(1.1k-2)].
\]
At \(k=3\) this is \(O(q^{-1}e^{1.3a})=q^{-0.35+o(1)}\); successive ratios are at most \(2Ae^{1.2}e^{1.1a}/q=q^{-0.45+o(1)}\). For \(q/10<k\le q/2\), use \(1-k/q\ge1/2,2k^2/q\le k\); the analogous geometric ratio is at most \(2Ae^2e^{1.5a}/q=q^{-0.25+o(1)}\), starting with a term tending to zero. At most one component exceeds \(q/2\), with miss probability at most \(s^{q/2-1}\to0\). Therefore the expected missed count of size at least three tends to zero. The missed size-two count, conditional on \(N_2\), is \(\mathrm{Bin}(N_2,s)\), converging to \(\mathrm{Poisson}(\rho)\) since \(N_2/\mu_2\to1\), \(s\mu_2\to\rho\) (bounded probability generating functions suffice). Covered components exist with high probability since \(N_2\to\infty\) and the missed count is tight. Equation (7) proves the orbit law. For finite positive \(\rho\), \(t=O(\log n)\); for \(\rho=0\) and larger \(t\), cap at \(\lceil2\log_2 n\rceil\) then use monotonicity.

The first two regimes follow exactly from the original critical variable \(c=4m/q-\log q-\log\log q\): \(\mu_2=(a/(2\log q))e^{-c}\). Finite or vanishing \(\mu_2\) is impossible with bounded \(a\) because \(m\to\infty\). If \(c\) is bounded above and \(a<\tfrac14\log q\) along a subsequence, \(\mu_2\ge(a/2)\sqrt q\to\infty\). It follows that \(\mu_2\to0\) implies \(c\to+\infty\); finite positive \(\mu\) implies \(a\sim\tfrac12\log q\) and \(c\to-\log(4\mu)\).

In particular, \(q/n\to\alpha\in(0,\infty]\) gives \(\mu_2\sim(n/2)e^{-2/\alpha}\) (value 1 for the exponential at infinity). If \(n2^{-t}\to r\), success tends to \(\exp[-(r/2)e^{-2/\alpha}]\).

## 6. Deterministic optimal forest of cross-moment observations

Assume the marginal class is the mirror-graph component class. Choose any representative word and write its other orientations by signs \(s_i\in\{\pm1\}\), one per edge-containing component. For each symbol \(a\), split its indicator \(x_a\) into symmetric and antisymmetric parts \(u_a=(x_a+Rx_a)/2,v_a=(x_a-Rx_a)/2\) under coordinate reversal \(R\). Under flips its indicator is \(u_a+s_i v_a\) if \(a\) belongs to component \(i\); otherwise \(v_a=0\). Let \(W_\ell(i,j)\) count length-\(\ell\) windows containing both positions \(i,j\). This symmetric matrix commutes with reversal, hence symmetric/antisymmetric cross terms vanish. For symbols \(a,b\) in distinct components \(i,j\), the cross moment is
\[
 x_a^TW_\ell x_b=u_a^TW_\ell u_b+s_i s_j v_a^TW_\ell v_b. \tag{10}
\]
Same-component sign products are always one. Thus each individual cross observation is invariant or determines one relative sign exactly.

Define the interaction graph \(J\) on marginal components: an edge \(i,j\) exists iff some symbol pair \(a,b\) from those components and some length \(\ell\) give \(v_a^T W_\ell v_b\ne0\). Its existence and witnesses are computable from any representative, because orientations change only the sign, not vanishing, of this bilinear coefficient. If \(\kappa\) is the number of connected components of \(J\), observing all cross moments leaves exactly \(2^\kappa\) words in the marginal class, namely independently reversing interaction components. A spanning forest of \(J\), with one witness pair/length cross moment per forest edge, carries the same information as all joint second moments, using \(C-\kappa\) scalar observations. This is optimal even among adaptive sequences of individual cross queries: along any fixed response path each informative query imposes only one two-sign relation, so the measured graph must contain enough edges to connect every interaction component. All sign assignments satisfying those edge products give identical responses along that path. At least \(C-\kappa\) informative edges are necessary. The case \(C=0\) is trivial.

By (1) and the sharp marginal theorem, with probability \(1-O(n^{-2})\) both the marginal class is correct and full joint uniqueness holds. Then \(J\) is connected for \(C\ge1\), so exactly \(C-1\) suitably chosen pair/length cross observations are necessary and sufficient to recover up to reversal within this observation model. No efficiency assumption for finding a representative is made.

One-length special case: set \(\ell=\lfloor n/2\rfloor,M=\lceil n/2\rceil\). For independent mirror positions \(1\le i,j\le d\),
\[
 W_\ell(i,j)-W_\ell(i,n-j)=\min(i,j,M-i,M-j)>0. \tag{11}
\]
Indeed for \(i\le j\) the first count is \(i\), the second \(\max(0,i+j-M)\). Hence any two different marginal components each having a symbol incident to exactly one unequal mirror pair interact already at the central length. All such leaf-containing components can be joined using only this length; for all-distinct letters, all \(d-1\) queries suffice there. The central matrix is the folded min-kernel \(\min(w_i,w_j)\), \(w_i=\min(i,M-i)\), identifying possible cancellation for components without leaves. No general central-length connectivity claim is made.

## Diagnostics and status

- [Vector sparse checker](../sims/vector_sparse_four_agent27.cpp): exact tensor checks via scalar basis weights and pairwise basis sums, with generic-weight filter. All root profiles with 2--4 unequal mirror locations, alphabet size 3 through n=18 and size 4 through n=12: **693,504 profiles, 4,358,088 disjoint splits, 504 ambiguous profiles**, precisely (3). PASS.
- [Projection and forest checker](../sims/projection_measurements_agent27.py): all four-letter words through length 7 with good marginal data; **786,240 two-cut projected class comparisons**, **21,840 full cross-moment/forest comparisons**, **80,850 central-kernel entries** through n=100. PASS. Direct count moments, not the graph theorem as a substitute for checking observations.
- These are finite diagnostics of the analytic theorems, not inductive proof substitutes. The uniform cut laws use the prior exact isolated-pair factorial moments and tree bound. Independent review and scoped external priority pending; no additional original count.
