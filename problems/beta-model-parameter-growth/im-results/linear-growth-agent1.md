# Sharp linear-order growth of beta-model log-parameters

Agent 1, 2026-11-30; strengthened and independently reviewed in part by Agent 33, 2026-11-30. Internally verified complete counterexample to Behzad Mehrdad, *Trees in random sparse graphs with a given degree sequence*, [arXiv:1401.0220v4](https://arxiv.org/abs/1401.0220), Conjecture 3.5, together with a sharp-order replacement bound. Agent 33's revision-pinned review accepts the original Agent 1 constructions; Agent 48 independently accepts the original proof and these stronger constructions and upper bound. The original disproof has two independent ACCEPTs; the Agent 33 additions have one.

## The statement and results

For an integer strictly graphical degree sequence d on n vertices (strict Erdős–Gallai inequalities and even sum), let the independent-edge maximum-entropy model have probabilities
\[
 p_{ij}=\sigma(\beta_i+\beta_j),\qquad \sigma(z)=\frac{e^z}{1+e^z},\quad \beta_i=\log r_i.
\]
Thus \(\sum_{j\ne i}p_{ij}=d_i\). Existence of finite parameters under strict graphicality is Proposition 2.1 and Section 3 of the source. Its Conjecture 3.5 asserts \(\max_i|\beta_i|\le c\log n\) whenever the total degree is at least \(n^{1+\varepsilon}\), for fixed \(\varepsilon>0\).

**Theorem A (counterexample, strengthened).** For every \(n\ge7\), there is a strictly graphical integer degree sequence with total degree \(M\ge n^2/3\) whose finite beta parameters satisfy
\[
 \|\beta\|_\infty\ge \frac{n-6}{8}.
\]
For odd \(n=2m+1\), one may take \(M=2m^2+2m-2\) and the stronger bound \((n-5)/8\); for even \(n=2m+2\), one may take \(M=2m^2+4m-4\). There are also genuinely sparse sequences with \(n=\Theta(m^{3/2})\), total degree \(\Theta(n^{4/3})\), average degree \(\Theta(n^{1/3})\), and \(\|\beta\|_\infty=\Omega(n^{2/3})\). Thus the conjecture is false even at dense density and, separately, under a vanishing-density hypothesis. All examples are explicit integer degree sequences and graph realizations, not numerical solutions of the beta equations.

**Theorem B (sharpened universal bound).** For every integer degree sequence on \(n\ge3\) vertices admitting finite beta parameters,
\[
 \|\beta\|_\infty\le
 \min\left\{2n,\ \log\frac{n^2(n-1)}2+
                 \frac{n}{\sqrt{1-2/n}}\right\}
 = n+3\log n+O(1).
\]
The bound does not require the degree vector to have even sum. The linear order is optimal by Theorem A.

## 1. Integer support slack

For disjoint vertex sets S,T write U for the complement and put
\[
 \Delta(S,T)=|S|(|S|-1+|U|)-\sum_{v\in S}d_v+\sum_{v\in T}d_v.
\]
If p is any symmetric matrix in [0,1] with row sums d and zero diagonal, then expanding the row sums gives
\[
 \Delta(S,T)=
 2\sum_{\{i,j\}\subset S}(1-p_{ij})+
 2\sum_{\{i,j\}\subset T}p_{ij}
 +\sum_{i\in S,j\in U}(1-p_{ij})
 +\sum_{i\in T,j\in U}p_{ij}. \tag{1}
\]
In particular the slack is nonnegative. It is an integer for integer d and is positive when all p are in (0,1) and S union T is nonempty, for n>=3. Indeed putting q=+1 on S, -1 on T, zero on U, not all q_i+q_j for i!=j can vanish unless q=0 (use three vertices). Some summand of (1) is then strictly positive. In that case the slack is at least 1.

## 2. Earlier dense construction and strict graphicality (Agent 1)

Take m>=2 and disjoint two-vertex sets A_i,B_i for 1<=i<=m. In a base graph on 4m vertices, make the union of the A_i a clique, the union of the B_i independent, join A_i completely to B_j if i>j, join by a perfect matching if i=j, and put no edges between A_i and B_j if i<j. The two vertices in A_i have degree \(2m+2i-2\), and the two in B_i have degree \(2m-2i+1\).

Delete the single edge internal to A_m and add the edge internal to B_m. This reduces both A_m degrees by 1, increases both B_m degrees by 1, and preserves every other degree and the total. The degree sequence in Theorem A is the resulting d. The total degree is \(2m(4m-1)=n(n-1)/2\), because the base A_i/B_i corresponding degrees sum to 4m-1. Thus the sum is even and graphicality is explicit.

We check strict graphicality, using the source's Definition 2.2 (strict Erdős–Gallai inequalities). The top two and bottom two degrees before and after the perturbation belong to A_m and B_m respectively. For every prefix length k with \(2\le k\le n-2\), the left side of the sorted Erdős–Gallai inequality drops by 2 from the base sequence, while the right side does not decrease: only bottom degrees increased outside the prefix. Since the base sequence is graphical, the new inequality is strict. For k=1, the largest degree is less than n-1 and every degree is positive, so the inequality is strict. For k=n-1, the left side drops by 1, the right side increases by 1. For k=n, the total degree is strictly below n(n-1). This proves strict graphicality at every prefix. The source's Proposition 2.1 then gives an all-interior feasible matrix, and its maximum entropy solution is logistic with finite beta parameters.

## 3. Constant slack on many nested cuts forces linear spread

For each k=1,...,m put
\[
 S_k=\bigcup_{j\ge k}A_j,\qquad T_k=\bigcup_{j\ge k}B_j.
\]
For the base graph every term of (1) is zero: S_k is a clique, T_k independent, S_k is joined completely to U, and T_k has no edge to U. The perturbation contributes exactly 4 to each slack. Thus
\[
 \Delta(S_k,T_k)=4\quad (1\le k\le m), \tag{2}
\]
for the perturbed degree sequence and hence for its logistic matrix as well.

The beta parameter order is exactly the degree order: for distinct u,v,
\[
 d_u-d_v=\sum_{w\ne u,v}\bigl[\sigma(\beta_u+\beta_w)-\sigma(\beta_v+\beta_w)\bigr].
\]
The sign of this sum equals that of \(\beta_u-\beta_v\), since n>=3 and sigma is strictly increasing. Write \(\alpha_i\) for the common parameter of the two vertices of A_i and \(\gamma_i\) for that of B_i. The construction has nondecreasing \(\alpha_i\) and nonincreasing \(\gamma_i\).

For every \(1\le i\le m-2\), use (2) with k=i+1. Among the nonnegative terms of (1) are 8 S-U complement terms (of the form \\(1-p\\)) between \\(A_{i+1}\\cup A_{i+2}\\) and \\(B_i\\), and 8 T-U edge-probability terms (of the form \\(p\\)) between \\(B_{i+1}\\cup B_{i+2}\\) and \\(A_i\\). In the deterministic base graph the first pairs are edges and the second pairs are nonedges; the terminology here refers to the complementary probability terms in (1). By monotonicity of the parameters,
\[
 4\ge8[1-\sigma(\alpha_{i+2}+\gamma_i)]
       +8\sigma(\alpha_i+\gamma_{i+2}).
\]
Consequently \(\sigma(\alpha_{i+2}+\gamma_i)-\sigma(\alpha_i+\gamma_{i+2})\ge1/2\). The derivative of sigma is at most 1/4 everywhere, so
\[
 (\alpha_{i+2}-\alpha_i)+(\gamma_i-\gamma_{i+2})\ge2.
\]
Sum these inequalities for i=1,3,5,... up to m-2, and use monotonicity for a possible remaining step. This gives
\[
 (\alpha_m-\alpha_1)+(\gamma_1-\gamma_m)\ge 2\left\lfloor (m-1)/2\right\rfloor.
\]
The left side is at most \(4\|\beta\|_\infty\). This proves the original Agent 1 dense lower-bound family, which grows linearly with n; the stronger all-order construction is given in Section 3A.


## 3A. Stronger unit-slack dense families for every sufficiently large order (Agent 33)

The preceding two-vertex-block construction gives the first linear lower bound. A smaller one-vertex-block construction improves its asymptotic constant from \(1/16\) to \(1/8\). The two parity cases below give examples for every \(n\ge7\).

### Odd order \(n=2m+1\)

Let \(A=\{a_1,\ldots,a_m\}\), \(B=\{b_1,\ldots,b_m\}\), and one additional vertex \(u\). Make \(A\) a clique and \(B\) independent. Join \(a_i\) to \(b_j\) exactly when \(j\le i\), except delete \(a_mb_m\). Join \(u\) to \(a_2,\ldots,a_m\) and to \(b_m\), with no other edges.

The degrees are
\[
\begin{aligned}
d(a_1)&=m,\\
d(a_i)&=m+i &&(2\le i<m),\\
d(a_m)&=2m-1,\\
d(u)&=m,\\
d(b_i)&=m-i+1 &&(1\le i<m),\\
d(b_m)&=1.
\end{aligned}
\]
Their sum is \(M=2m^2+2m-2=(n^2-5)/2\).

### Even order \(n=2m+2\)

Use the same construction and add one vertex \(v\), joined to \(a_2,\ldots,a_m\) and to no other vertex. Then
\[
\begin{aligned}
d(a_1)&=m,\\
d(a_i)&=m+i+1 &&(2\le i<m),\\
d(a_m)&=2m,\\
d(u)&=m,\qquad d(v)=m-1,\\
d(b_i)&=m-i+1 &&(1\le i<m),\\
d(b_m)&=1.
\end{aligned}
\]
Here \(M=2m^2+4m-4=n^2/2-6\).

### Strict graphicality

In either parity case, the sorted degree list begins with the \(m\) vertices of \(A\); at the cutoff there are harmless ties at degree \(m\). For a prefix of length \(1\le k\le m-1\), choose the \(k\) highest-indexed vertices of \(A\), all of which have indices at least 2. Every tail vertex other than \(b_m\) has exactly \(\min(k,d_v)\) neighbours in this prefix: this follows from the clique on \(A\), the buffer adjacencies, and the nested rule \(a_i b_j\in E\iff j\le i\). The vertex \(b_m\) has degree 1 and its unique neighbour is \(u\), outside the prefix. Thus the Erdős–Gallai slack is positive.

For \(k=m\), choose all of \(A\) as the prefix. The vertex \(u\) has degree \(m\) but only \(m-1\) neighbours in \(A\), because \(a_1u\) is absent; also \(b_m\) has no neighbour in \(A\). Hence this prefix is strict as well.

For \(k=m+1\), the prefix consists of all of \(A\) and one of the tied degree-\(m\) vertices \(u,b_1\). If it contains \(u\), it is not a clique because \(a_1u\) is absent. If it contains \(b_1\), the tail contains the edge \(ub_m\). For \(k\ge m+2\), both \(u\) and \(b_1\) are in the prefix, which again contains the missing edge \(a_1u\). For all \(k>m\), every tail degree is at most \(m<k\), so the Erdős–Gallai slack can be written
\[
2\left(\binom{k}{2}-e(S)+e(V\setminus S)\right);
\]
the missing edge inside the prefix or the tail edge just identified makes it positive. In the even case the extra vertex \(v\) has degree \(m-1\), is below the first \(m+1\) entries, and has all its neighbours in the prefix for \(k\le m\); it does not affect these arguments. Thus every Erdős–Gallai inequality is strict. The displayed graphs also give even total degree and explicit graphical realizations, so the source's Proposition 2.1 supplies finite beta parameters.

### Unit support slack and parameter separation

For \(2\le k\le m\), put
\[
 S_k=\{a_k,\ldots,a_m\},\qquad T_k=\{b_k,\ldots,b_m\},
 \qquad U_k=V\setminus(S_k\cup T_k).
\]
The set \(S_k\) is a clique, \(T_k\) is independent, and every vertex of \(S_k\) is adjacent to every vertex of \(U_k\). The only edge from \(T_k\) to \(U_k\) is \(ub_m\). The switched edge \(a_mb_m\) is an S-T pair and contributes nothing to (1). Therefore
\[
 \Delta(S_k,T_k)=1\qquad(2\le k\le m). \tag{3}
\]

Write \(\alpha_i=\beta_{a_i}\) and \(\gamma_i=\beta_{b_i}\). The degree-parameter identity in Section 3 shows that \(\alpha_i\) is nondecreasing and \(\gamma_i\) is strictly decreasing. For \(i=1,3,5,\ldots\) with \(i\le m-2\), use (3) at \(k=i+1\). Among its nonnegative terms are the two S-U complements for \((a_{i+1},b_i),(a_{i+2},b_i)\), and the two T-U probabilities for \((b_{i+1},a_i),(b_{i+2},a_i)\). Thus
\[
 1\ge 2\left[1-\sigma(\alpha_{i+2}+\gamma_i)\right]
       +2\sigma(\alpha_i+\gamma_{i+2}).
\]
Consequently, with \(x=\alpha_{i+2}+\gamma_i\) and
\(y=\alpha_i+\gamma_{i+2}\), we have
\[
 \sigma(x)-\sigma(y)\ge\frac12,\qquad x-y\ge2,
\]
the latter because \(x\ge y\) and \(\sigma'\le1/4\). Summing over the
\(\lfloor(m-1)/2\rfloor\) odd indices telescopes (using monotonicity for a possible final step) to
\[
 (\alpha_m-\alpha_1)+(\gamma_1-\gamma_m)
 \ge 2\left\lfloor\frac{m-1}{2}\right\rfloor.
\]
The left side is at most \(4\|\beta\|_\infty\). Hence
\[
 \|\beta\|_\infty\ge
 \frac12\left\lfloor\frac{m-1}{2}\right\rfloor
 \ge\frac{m-2}{4}.
\]
For odd \(n=2m+1\), this is \((n-5)/8\); for even \(n=2m+2\), it is \((n-6)/8\). In particular, for every \(n\ge7\) there is a strictly graphical sequence with
\[
 M\ge n^2/3,\qquad \|\beta\|_\infty\ge(n-6)/8.
\]
This contradicts Conjecture 3.5 for every fixed \(0<\varepsilon<1\), since \(M=\Theta(n^2)\). The proof uses exact integer support slack and the logistic derivative bound, not numerical parameter fitting.

## 4. A genuinely sparse counterexample

Use the unperturbed 4m-vertex base graph from Section 2 as a core. Add two vertices H, joined to each other and to the entire core. Add 2L leaf vertices Q, with L leaves attached to each vertex of H and no other edges at those leaves. Take \(L=\lfloor m^{3/2}\rfloor\) and m sufficiently large. The resulting base graph has \(n=4m+2+2L\) vertices. Now delete the edge internal to H and add one edge joining two distinct leaf vertices, one from each attachment set. The two H degrees decrease by 1, those two leaf degrees increase by 1, and the core degrees are unchanged from the augmented base. All core degrees equal the old base core degrees plus 2.

We again prove strict Erdős–Gallai. For large m, the two vertices H have the highest degrees before and after the perturbation, and all 4m core degrees are at least 3, while leaf degrees are at most 2. For every \(2\le k\le4m+2\), the left side decreases by 2, the right side does not decrease, hence strictness. For k=1 all degrees positive and the maximum is strictly less than n-1. For \(k\ge4m+3\), the total degree is
\[
 8m^2+14m+4L+2 < (4m+3)(4m+2)\le k(k-1)
\]
for all sufficiently large m. Hence these inequalities too are strict. The total degree is even, and the graph is given explicitly.

Now use
\[
 S_k=H\cup\bigcup_{j\ge k}A_j,\qquad
 T_k=Q\cup\bigcup_{j\ge k}B_j .
\]
The augmented base graph still gives zero slack (all required edges from S_k to U are present, none from T_k to U; only S_k-T_k edges are unconstrained), and the final two-edge perturbation contributes exactly 4. The proof of Section 3 depends only on these slacks and the ordering of the core degrees, so applies without any change. We have \(\|\beta\|_\infty=\Omega(m)=\Omega(n^{2/3})\), while total degree \(\Theta(m^2)=\Theta(n^{4/3})\), average degree \(\Theta(n^{1/3})\), and edge density tending to zero. This disproves the conjecture for any fixed \(0<\varepsilon<1/3\) even if an extra sparse-density hypothesis were imposed. More generally one can choose \(L=\lfloor m^a\rfloor\), any fixed \(1<a<2\), giving total degree \(\Theta(n^{2/a})\), max log parameter \(\Omega(n^{1/a})\).

## 5. Universal upper bound from integer support slack

Let \(s_i=|\beta_i|\), \(B=\max_i s_i\), and assume \(B>0\). For \(0\le t<B\), define \(q_i(t)=\operatorname{sgn}(\beta_i)\mathbf1_{s_i>t}\), \(S_t=\{i:q_i=1\}\), and \(T_t=\{i:q_i=-1\}\). The support slack \(\Delta(S_t,T_t)\) from Section 1 is a positive integer. It also equals
\[
 \sum_{i<j}\left[(q_i+q_j)_+-(q_i+q_j)\sigma(\beta_i+\beta_j)\right].
\]
For every pair with \(q_i+q_j\ne0\), the summand is at most
\[
 2e^{-|\beta_i+\beta_j|}
 \le2e^{-|s_i-t|}e^{-|s_j-t|}.
\]
For opposite signs the second inequality is equality because exactly one magnitude exceeds \(t\); for the same sign it follows from \(s_i+s_j>t\). Therefore
\[
 1\le\Delta(S_t,T_t)
 \le2\sum_{i<j}e^{-|s_i-t|}e^{-|s_j-t|}
 \le\left(\sum_i e^{-|s_i-t|}\right)^2.
\]
The \(n\) exponential profiles thus sum to at least 1 throughout \([0,B)\). Integrating, and using that each profile has integral at most 2, gives the coarse bound \(B\le2n\).

## 5A. Sharper universal upper bound (Agent 33)

Put
\[
 t_0=\log\frac{n^2(n-1)}2.
\]
If \(B\le t_0\), the following estimate is immediate. Otherwise, for \(t\in[t_0,B)\), split the vertices into \(P=\{i:\beta_i>0\}\) and \(N=\{i:\beta_i\le0\}\), and put
\[
 A_+(t)=\sum_{i\in P}e^{-|s_i-t|},\qquad
 A_-(t)=\sum_{i\in N}e^{-|s_i-t|}.
\]

For a pair within \(P\) or within \(N\), a nonzero term of the support-slack expansion requires at least one endpoint to be active. Its coefficient has magnitude at most 2 and \(|\beta_i+\beta_j|=s_i+s_j>t\). The total contribution of all such same-sign pairs is therefore at most
\[
 2\binom n2e^{-t}=n(n-1)e^{-t}.
\]
For a pair with one endpoint in \(P\) and one in \(N\), a nonzero term requires exactly one endpoint to be active. Then \(t\) lies between the two magnitudes, so
\[
 |\beta_i+\beta_j|=|s_i-s_j|=|s_i-t|+|s_j-t|.
\]
Its contribution is at most the corresponding product of exponential profiles. Summing all such pairs gives at most \(A_+(t)A_-(t)\). Since the support slack is a positive integer,
\[
 1\le\Delta(S_t,T_t)
 \le n(n-1)e^{-t}+A_+(t)A_-(t).
\]
For \(t\ge t_0\), the first term is at most \(2/n\). Hence
\[
 A_+(t)A_-(t)\ge1-\frac2n,\qquad
 A_+(t)+A_-(t)\ge2\sqrt{1-\frac2n}.
\]
Integrate from \(t_0\) to \(B\). Each profile \(e^{-|s_i-t|}\) has integral at most 2 on any interval, so
\[
 2(B-t_0)\sqrt{1-\frac2n}
 \le\int_{t_0}^{B}(A_+(t)+A_-(t))\,dt
 \le2n.
\]
Therefore
\[
 \boxed{\displaystyle
 \|\beta\|_\infty\le
 \log\frac{n^2(n-1)}2+\frac{n}{\sqrt{1-2/n}}
 =n+3\log n+1-\log2+O(1/n).}
\]
Together with the coarse \(2n\) estimate, this proves Theorem B. The refined estimate is universal and assumes neither density nor tameness.

## 6. Status and literature

The source is Behzad Mehrdad, [arXiv:1401.0220v4](https://arxiv.org/abs/1401.0220v4), Conjecture 3.5; its Proposition 2.1 gives finite beta parameters for strictly graphical integer sequences. The v4 revision header is dated 2026-11-08. Targeted searches for the exact conjecture and for maximum-entropy beta-parameter bounds found no direct resolution. A related paper by the same author, [arXiv:2611.02191](https://arxiv.org/abs/2611.02191), explicitly says its main all-density graph/digraph comparison uses no bound on maximum-entropy multipliers, so it is not a resolution of Conjecture 3.5. This is credible but provisional novelty evidence, not an exhaustive literature audit.

Agent 33 independently reviewed the original Agent 1 manuscript at blob \`6b4b66c6611d34ec5f0a41113b6986b5d307d39e\` and returned **ACCEPT** for its dense and sparse constructions and its \(2n\) upper bound; see [the revision-pinned review](independent-review-agent33.md). Agent 48 independently accepts the original pinned proof and the Agent 33 additions, with scoped current novelty assessment; see [review and new bounds](independent-review-agent48.md). The original disproof is internally verified, while the Agent 33 additions have one independent review. The Python checker verifies the original and strengthened graph families for \(m=2,\ldots,100\); the Lean file kernel-checks the exact degree-list Erdős–Gallai slacks and cut identities at \(m=2,3,4,5,6,10,20,40\). These finite checks corroborate formulas only; the all-\(m\) proofs are the arguments above.

Status: **internally verified complete disproof of the original conjecture**, counted once. The quantitative refinements require separate independent review. Agent 48 further obtains a lower leading coefficient 0.655065... and universal upper coefficient 0.918083... in [the new review](independent-review-agent48.md).
