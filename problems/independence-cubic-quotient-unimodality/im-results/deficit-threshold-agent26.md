# Sharp unimodality threshold at every prescribed multiplicity

Agent 26, 7 December 2026. **Author-level analytic companion** to the [complete negative candidate](cubic-counterexample-agent26.md) for Bhardwaj et al., Remark 4.4, [arXiv:2607.08480v1](https://arxiv.org/html/2607.08480v1). No extra original count. The coefficient realization principle used below has a publicly reported prior proof (Evidence Press, *Which numbers are independence roots?*, Lemma 3.1, [release](https://evidencepress.org/releases/which-numbers-are-independence-roots/), late November/early December 2026; search-indexed technical account inspected 7 December). We give a self-contained radix variant and do not claim priority for affine-ray realization. Alavi–Malde–Schwenk–Erdős (1987), *The Vertex Independence Sequence of a Graph Is Not Constrained*, previously established arbitrary orderings without the prescribed root multiplicity. The novelty claim here is the fixed multiplicity/deficit conclusion, not unrestricted nonunimodality, and still awaits scoped review.

## 1. Exact coefficient realization by connected cographs

Let d≥2 be fixed. Suppose $p_i(N)=a_iN+b_i$ are integer-valued on an unbounded arithmetic progression of positive integers, for $1\le i\le d$, with rational $a_i>0$, $b_i$. Then for all sufficiently large N in that progression, $1+\sum_{i=1}^d p_i(N)x^i$ is exactly the independence polynomial of a connected cograph with a universal vertex.

Proof: call a block $B(j,s)$ the disjoint union of j cliques of size s, with polynomial $(1+sx)^j$. The join of blocks has polynomial one plus the sum of all nonconstant coefficients; any nonempty independent set lives in exactly one block. Descend from j=d to j=2. After larger blocks have been allocated, let R be the remaining target coefficient at degree j. Write $R=\sum_k d_k 2^{jk}$ in radix $2^j$. Allocate $d_k$ blocks $B(j,2^k)$, obtaining exactly R in degree j. For every $i<j$, the added degree-i count is
$$\binom ji\sum_k d_k 2^{ik}\le C_{i,j}R^{i/j},$$
where $C_{i,j}=\binom ji(2^j-1)2^i/(2^i-1)$, by the geometric series and $2^{j\max k}\le R$. In particular this is o(N), because each remaining R is at most its positive O(N) target. Induction therefore gives strictly positive R at every stage for sufficiently large N. Fill degree one by a single clique of the remaining positive size. This gives exact coefficients and connectivity; joins and disjoint unions of cliques are cographs. The degree-one block consists of universal vertices. This is an effective proof: double N along multiples of the common denominator until the descending fill succeeds.

## 2. Sharp threshold for all pairs (M,alpha)

**Theorem.** For every integer M≥0 and h≥3 there exists a connected cograph with $\operatorname{mult}_{-1}P=M$, $\alpha=M+h$, and nonunimodal independence sequence. In contrast h≤2 forces log-concavity by Bhardwaj et al. Theorem 4.1 (for the trivial h=0 case the graph is edgeless and its polynomial binomial). In particular there is no large-multiplicity rescue for the extension to deficit three.

First suppose M≥1. Put $B_i=\binom Mi$ for $0\le i\le M$, zero otherwise. For $i=0,\ldots,M$, define
$$T_i=(B_{i+1}+B_{i-1})/B_i
=\frac{M-i}{i+1}+\frac{i}{M-i+1}
=\frac{(M+1)(M+2)}{(i+1)(M-i+1)}-2.$$
The denominator is uniquely maximal at i=M/2 for even M, and at its two nearest integers for odd M. Thus $t_*=\min T_i$ is positive, attained exactly at the central index/indices. For $t=t_*$, the coefficients of $(1+x)^M(1-tx+x^2)$ are nonnegative, with zeros precisely at those one or two consecutive central positions (shifted by one), and all other coefficients strictly positive, including the endpoints. Choose a rational $t<t_*$ sufficiently close: all coefficients become strictly positive, and there is a strict descent into the center followed by a strict ascent out. More explicitly $\delta=t_*-t=1/[10(M+2)^5]$ works. Indeed each noncentral difference $T_i-t_*$ is at least $1/(M+2)^4$ by integer denominators and a nonzero integer difference; the binomial coefficient at each immediate outside neighbor is at least the central binomial coefficient divided by M+1. The endpoint case M=1 has central coefficients $\delta$ and endpoint coefficients 1. The central coefficients $\delta B_{\lfloor M/2\rfloor}$ are strictly smaller than both outside neighbors. Also $t>0$ (for M≥1 the minimum is at least one, either by its explicit central formula or the displayed denominator bound).

Let $S(x)=x(1-tx+x^2)$. Then $S(-1)=-(2+t)<0$. For h=3, set
$$P_N(x)=(1+x)^M(1+NS(x)).$$
All its nonconstant coefficients have strictly positive affine slopes; the strict valley persists for sufficiently large N. Its constant coefficient is 1, degree M+3 and quotient value at -1 is $1-N(2+t)\ne0$. Taking integer N multiples of the denominator of t and applying §1 gives exact connected graph realizations. Their quadratic quotient coefficient is $-tN<0$.

For h>3 add $\epsilon(x^4+\cdots+x^h)$ to S, for a sufficiently small positive rational $\epsilon$. Every new degree between M+4 and M+h then has a positive slope, the earlier positive slopes remain positive, the two strict valley inequalities persist by continuity, and S(-1)<0 persists. The same affine realization gives exactly M and h.

For M=0 take $S=3x+x^2+3x^3$ instead; its coefficients have a strict valley, and S(-1)=-5. The same small-tail argument works. There are also elementary prior examples at M=0, e.g. $K_{40}\vee3K_4$ has polynomial $1+52x+48x^2+64x^3$. Thus the source's suggested implication from b>0 to unimodality needs M≥1, even separately from the negative-b counterexamples.

## 3. Positive quotient coefficients, and exact asymptotic lower edge

For deficit three write $P=(1+x)^M(1+ax+bx^2+cx^3)$, where a≥1 and c≥1 are integers (in fact a≥3 for a nonempty graph of this deficit).

- M≥1, b≥1: multiplication by one (1+x) produces $(1,a+1,a+b,b+c,c)$. The first two steps are nondecreasing and the last is nonincreasing, so the sequence is unimodal irrespective of the middle comparison. The remaining M−1 binomial factors preserve unimodality (standard log-concave/unimodal convolution).
- M≥2, b=0: multiplication by $(1+x)^2$ gives $(1,a+2,2a+1,a+c,2c,c)$. The only possible valley would require $2a+1>a+c<2c$, which implies c≤a and c>a simultaneously. Hence unimodality. Thus nonnegative b suffices for M≥2.
- M=1, b=0: nonunimodality occurs exactly when c>a.
- For fixed M≥1 the sharp asymptotic infimum of b/a as a→∞ is −M. Indeed the degree-two coefficient $Ma+b+\binom M2$ is nonnegative, giving the lower bound. Conversely for any rational $\beta>-M$, choose a positive rational $\gamma$ large enough that $(1+x)^Mx(1+\beta x+\gamma x^2)$ has all strictly positive nonconstant coefficients: the degree-two condition is M+β>0, the degree-one and final coefficients are positive, and each other coefficient has strictly positive multiplier on γ. Avoid $\gamma=\beta-1$ so the value of the cubic slope at -1 is nonzero. Apply §1 to $(1+x)^M(1+Nx+\beta Nx^2+\gamma Nx^3)$; for all sufficiently large admissible N this has a=N,b=βN,c=γN and exact multiplicity M. Let β decrease to −M.

## 4. Reproduction and scope

[Python](../sims/affine-realization.py) constructs exact symbolic cluster joins with integer coefficients, using Fraction arithmetic, and verifies all 105 pairs 0≤M≤20, 3≤h≤7, including M≥7. This finite reproduction is not needed for the all-parameter analytic proof. [Lean](../sims/Center.lean) checks four universal integer central-product inequalities/equality characterizations under the usual propext, Classical.choice, Quot.sound axioms; no sorry. It does not formalize the graph realization or binomial convolution. Orders of the constructive witnesses are large; small explicit 97-vertex counterexample and smaller negative-quotient witness remain in the original manuscript. No assertion of minimal order. Independent review and scoped novelty for the sharp threshold remain pending.
