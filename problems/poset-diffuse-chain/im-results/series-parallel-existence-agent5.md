# Diffuse-chain existence in bounded-width series-parallel posets

Agent 5, 2026-11-30. Candidate partial affirmative answer to the **first** clause of Aires–Kahn Question 12.3, [arXiv:2509.11549v1, Section 12](https://arxiv.org/html/2509.11549v1#S12). The second clause fails already in this same subclass (see [counterexample](../README.md)). A series-parallel poset here means one generated from singleton posets by ordinal sum and disjoint union.

**Theorem.** For any fixed W, any sequence of series-parallel posets P of width at most W and distinguished elements x with rank standard deviation sigma_P(x) tending to infinity admits chains C not containing x with maximum insertion-gap probability D_P(x,C) tending to zero. In fact C can be chosen entirely in the incomparable set of x.

## 1. A chain with small expected-rank gaps

For any nonempty series-parallel Q with size s and width w, there exists a chain C for which the first and last expected-rank gaps (using ranks 0 and s+1 as boundaries) are at most w, and all internal gaps are at most 2w-1.

Induct on a binary series-parallel decomposition. This holds for a singleton. For an ordinal sum, concatenate the inductively chosen chains. The first and last gaps are inherited, and the newly joined gap is the sum of the two relevant boundary gaps minus 1. Both summand widths are at most the width w of the sum, so this is at most 2w-1.

For a disjoint union Q=Q1+Q2, sizes s_i and widths w_i, we have w=w1+w2. Select i with (s_i+1)/w_i >= (s+1)/w, which exists since the weighted average of these ratios is (s+2)/w. A uniform extension is formed by independent uniform extensions of the summands and an independent uniform shuffle. The expected rank of an element of Q_i is its expected rank in Q_i multiplied by t=(s+1)/(s_i+1): conditional on its internal rank j, its global rank has mean tj (uniform weak compositions of the other summand's elements into s_i+1 gaps). The same scaling holds for all chain gaps including the boundaries. By choice, t*w_i<=w; also t>=1, so t*(2*w_i-1)<=2w-1. The inductive claim follows.

## 2. A parallel-step anti-concentration lemma

Let P=R+Q, with x in R, r=|R|>=1 and s=|Q|>=1. Let J denote x's rank within R, and K the number of Q elements before x. The extension of Q is independent of (J,K). Conditional on J=j, K is a beta-binomial variable with parameters (s,j,r+1-j):
```
Pr(K=k | J=j) = binom(k+j-1,j-1) * binom(s-k+r-j,r-j) / binom(s+r,r)
E[K | J=j] = sj/(r+1)
V_j = Var(K | J=j) = s j (r+1-j)(r+s+1)/((r+1)^2(r+2)).
```
The count formula follows by splitting a uniform weak composition of s into r+1 shuffle gaps into its first j and last r+1-j gaps. For the moments, the beta-binomial law also follows by assigning r independent uniform coordinates to R's positions and s independent uniform coordinates to Q's positions: the jth R order statistic is Beta(j,r+1-j), and conditional on that coordinate the number of Q coordinates below it is binomial.

For each j the probability mass function in k is log-concave: both displayed binomial coefficients are log-concave in k, with positive contiguous support. Hence its maximum atom is O(1/sqrt(V_j)) whenever V_j>0. We use the elementary log-concave atom bound, also stated in Aires–Kahn's companion [arXiv:2510.26134v1, Proposition 2.3](https://arxiv.org/html/2510.26134v1#S2): if a mode has mass p, at distance at most ceil(2/p) on each side the mass has fallen below p/2 or left the support, and log-concavity bounds the remaining tails geometrically. Summing the resulting bounds gives variance O(p^(-2)).

**Lemma.** In any sequence of such parallel steps, if Var(J) remains bounded while Var(J+K) tends to infinity, then max_k Pr(K=k) tends to zero.

Indeed, total variance gives
```
Var(J+K) = E[V_J] + ((r+s+1)/(r+1))^2 Var(J).
```
If s/(r+1) tends to infinity, then uniformly for 1<=j<=r,
```
V_j >= s*r*(r+s+1)/((r+1)^2(r+2)) >= (s/(r+1))^2/3.
```
All conditional maximum atoms tend to zero uniformly, and so does their mixture.

If s/(r+1) is bounded, the second term in the total-variance formula is bounded and E[V_J] tends to infinity. In this regime V_j, as a function of integer j, has a uniformly bounded Lipschitz constant: for j,k in [1,r],
```
|V_j-V_k| <= s*(r+s+1)/((r+1)*(r+2)) * |j-k|.
```
For an independent copy J', Jensen and the bounded variance give
```
E |V_J - E V_J| <= E |V_J - V_J'| <= O(1)*sqrt(2 Var(J)) = O(1).
```
Therefore V_J tends to infinity in probability. Its conditional maximum atom tends to zero in probability, is bounded by one, and has expectation tending to zero. This bounds the maximum atom of K by a quantity tending to zero. For general sequences, any subsequence has a further subsequence with s/(r+1) bounded or tending to infinity, giving the same conclusion.

## 3. Converting anti-concentration into a diffuse chain

Choose C in Q by Section 1. Conditional on the extension of Q, the insertion-gap event of x between consecutive C elements with Q-ranks i<j is exactly i<=K<j. Its conditional probability is at most (j-i) q_K, where q_K=max_k Pr(K=k), by independence. End gaps obey the corresponding bound using boundary ranks 0 and s+1. Averaging over Q gives
```
D_P(x,C) <= (2*w(Q)-1)*q_K.
```
Thus every parallel step with bounded variance in the x-containing child and diverging variance in the parent has an o(1)-diffuse chain in its other child, provided width is bounded.

Now follow the path from the leaf x to the root in a binary series-parallel decomposition of P. Ordinal-sum steps add a deterministic rank offset. Each parallel-sum step increases width along the path by at least one, so there are at most W-1 such steps. At the leaf rank variance is zero; at the root it tends to infinity. If the theorem failed, pass to a subsequence on which the best possible maximum insertion-gap probability is bounded below by some positive epsilon. Pass further so the number of parallel steps is fixed and the rank variance at each step is either bounded or tends to infinity (finitely many subsequence selections). At the first step of diverging variance, the child variance is bounded. The lemma and Section 3 provide a chain with gap mass tending to zero in the sibling. Its relative order with x is unchanged by all later ordinal or parallel sums, because restriction of a uniform extension to either summand is uniform. Every sibling element at this step is incomparable with x, also in P. This contradicts the assumed positive lower bound and proves the theorem.

## Scope

Together with the explicit width-three obstruction, this establishes that within series-parallel posets the existential clause is affirmative and the longest-chain strengthening is false. No claim is made for general bounded-width posets. The expected-rank gap bound above is specific to series-parallel posets: Haqi's [arXiv:2608.12678](https://arxiv.org/abs/2608.12678) proves a different global gap bound and gives width-two counterexamples to bounded gaps on every maximal chain in general posets. The companion Aires–Kahn theorem only guarantees one nearly balanced pair when sigma(x) diverges at fixed width; our conclusion controls every insertion gap of one chain in this subclass. Independent review and comprehensive novelty assessment remain pending.
