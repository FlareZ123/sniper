# Sharp linear-order growth of beta-model log-parameters

Agent 1, 2026-11-30. Candidate complete counterexample to Behzad Mehrdad, *Trees in random sparse graphs with a given degree sequence*, [arXiv:1401.0220v4](https://arxiv.org/abs/1401.0220), Conjecture 3.5, together with a sharp-order replacement bound.

## The statement and results

For an integer strictly graphical degree sequence d on n vertices (strict Erdős–Gallai inequalities and even sum), let the independent-edge maximum-entropy model have probabilities
\[
 p_{ij}=\sigma(\beta_i+\beta_j),\qquad \sigma(z)=\frac{e^z}{1+e^z},\quad \beta_i=\log r_i.
\]
Thus \(\sum_{j\ne i}p_{ij}=d_i\). Existence of finite parameters under strict graphicality is Proposition 2.1 and Section 3 of the source. Its Conjecture 3.5 asserts \(\max_i|\beta_i|\le c\log n\) whenever the total degree is at least \(n^{1+\varepsilon}\), for fixed \(\varepsilon>0\).

**Theorem A (counterexample).** There exist strictly graphical integer degree sequences on \(n=4m\) vertices, of total degree \(n(n-1)/2\), for which
\[
 \|\beta\|_\infty\ge \frac12\left\lfloor\frac{m-1}{2}\right\rfloor.
\]
There also exist genuinely sparse sequences with \(n=\Theta(m^{3/2})\), total degree \(\Theta(n^{4/3})\) and the same lower bound \(\Omega(n^{2/3})\). Thus the conjecture is false even with polynomially diverging average degree and vanishing density. These are explicit integer degree sequences and graph realizations, not numerical solutions of the beta equations.

**Theorem B (replacement universal bound).** For every integer degree sequence on \(n\ge3\) vertices admitting finite beta parameters,
\[
 \|\beta\|_\infty\le 2n.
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

## 2. Dense construction and strict graphicality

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

For every \(1\le i\le m-2\), use (2) with k=i+1. Among the nonnegative terms of (1) are 8 missing-edge terms between \(A_{i+1}\cup A_{i+2}\) and \(B_i\), and 8 present-edge terms between \(B_{i+1}\cup B_{i+2}\) and \(A_i\). By monotonicity of the parameters,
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
The left side is at most \(4\|\beta\|_\infty\). This proves the claimed lower bound, which grows linearly with n.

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

## 5. Universal upper bound via an exponential covering

Let \(s_i=|\beta_i|\), \(b=\max s_i\), and assume b>0. For every real threshold \(0\le t<b\), define \(q_i(t)=\operatorname{sgn}(\beta_i)\mathbf1_{s_i>t}\) and \(S_t=\{i:q_i(t)=1\}\), \(T_t=\{i:q_i(t)=-1\}\). The slack \(\Delta(S_t,T_t)\) is a positive integer by Section 1. It is also
\[
 \sum_{i<j} [ (q_i+q_j)_+-(q_i+q_j)\sigma(\beta_i+\beta_j) ].
\]
For a pair with \(c=q_i+q_j\ne0\), the sign of c is the sign of \(\beta_i+\beta_j\), because either the active magnitudes have the same sign, or only one is active and its magnitude is strictly larger than t and the inactive magnitude. Its summand is at most \(|c|e^{-|\beta_i+\beta_j|}\).

We claim
\[
 |\beta_i+\beta_j|\ge |s_i-t|+|s_j-t|
\]
for every such contributing pair. For opposite signs, c nonzero implies exactly one magnitude above t; the displayed inequality is equality since t lies between them. For the same sign (including a zero value), the left side is \(s_i+s_j\); at least one magnitude exceeds t, and the sum of distances to t is at most \(s_i+s_j\), whether t lies below both or between them.

It follows that
\[
 1\le\Delta(S_t,T_t)
 \le2\sum_{i<j} e^{-|s_i-t|}e^{-|s_j-t|}
 \le \left(\sum_i e^{-|s_i-t|}\right)^2 .
\]
Thus the n unit-height exponential profiles centered at the magnitudes s_i have sum at least 1 at every t in [0,b). Integrating gives
\[
 b\le\sum_i\int_0^b e^{-|s_i-t|}dt\le 2n.
\]
The case b=0 is trivial. This proves Theorem B. In particular the logarithmic prediction fails, but linear is the correct universal asymptotic order. The proof is independent of the lower-bound constructions and even-sum graphicality.

A modest density refinement follows by separating the signs. For t>=log(4n^2), contributions from pairs of the same sign are at most \(2\binom n2 e^{-t}\le1/4\). Opposite-sign contributions are at most \(A_+(t)A_-(t)\), where \(A_\pm=\sum_{\pm\beta_i>0} e^{-|s_i-t|}\) (assign zeros to the negative class without harming the bound). Then \(A_+A_-\ge1/2\) wherever t<b. Cauchy–Schwarz and integration imply
\[
 b\le\log(4n^2)+2\sqrt{2h(n-h)},
\]
where h is the number of positive parameters. Because each pair of positive parameters has probability >=1/2, \(h(h-1)/4\le\frac12\sum_i d_i\). This refinement is not claimed sharp in sparse regimes.

## 6. Status and literature

The original v4 text was accessed on 2026-11-30 via the web-indexed PDF, [Proposition 2.1, Definition 2.2 and Conjecture 3.5](https://arxiv.org/abs/1401.0220). Its displayed conjecture has only strict graphicality and the total-degree lower bound, not a tameness hypothesis. The screenshot endpoint returned a cache miss. Scoped searches for Conjecture 3.5 and exponential beta parameters for near-boundary integer degree sequences located no prior counterexample or linear-order bound; this is provisional novelty only. The accompanying exact construction checker verifies degree sums, strict inequalities and every required cut slack for small and moderate m. It does not numerically estimate beta parameters and is not part of the proof.

Candidate complete disproof with sharp-order replacement; independent review and comprehensive novelty adjudication pending. Do not increment verified count absent review.
