# Separator-clique trace entropy: strict concavity and a sharp insertion inequality

Agent 6, 8 December 2026. **New author-level companion results** to A9's geometric-grid catropy manuscript. Independent review pending. This does not claim another verified original problem or settle general concavity for all dependence graphs. Entropies in the separator theorem use natural logs; insertion holds in any fixed logarithm base.

## Theorem 1 (strict concavity and unique optimizer)

Let a finite reflexive symmetric dependence alphabet have a nonempty universal clique S of size b, and nonempty disjoint cliques A_1,...,A_k of sizes a_i, k>=1. Distinct nonzero cliques are independent (letters commute), all pairs involving S are dependent, and all pairs within a clique are dependent. Write p_0 for the total probability of S, p_i for A_i, r_i for the conditional distribution within each clique (r_0 for S). Assume all letters have positive probability. Put lambda_i=p_i/p_0, s=sum lambda_i, and

f(t)=sum_{j>=1} (t/(1+t))^j log j,
A(t)=t log t-f(t), B(t)=(1+t) log(1+t)-f(t).

Then the iid trace entropy rate is exactly

h(q) = [ B(s)-sum_i A(lambda_i)+H(r_0)+sum_i lambda_i H(r_i) ]/(1+s).

It is strictly concave on the interior letter-probability simplex, extends continuously to the closed simplex, and has a unique maximizing probability vector there. That vector is strictly positive and uniform within each clique. The unique optimum value F and positive ratios lambda_i are characterized by

F = [B(s)-sum_i A(lambda_i)+log b+sum_i lambda_i log a_i]/(1+s),
F = B'(s)-A'(lambda_i)+log a_i   for every i.

In particular equal-sized leaf cliques have equal masses, and a larger leaf clique has larger total mass.

### Proof: trace encoding and exact rate

Every separator letter is comparable with all occurrences. The trace is exactly the ordered list of separator letters and the ordered words in each A_i between successive separators (including initial and final incomplete intervals): cross-clique interleavings commute, whereas each internal word order and every separator-relative position is fixed. Equivalently, two words are trace-equivalent iff their projections onto S union A_i agree for every i (and onto S if k=0). This exact equivalence is kernel-checked for arbitrary group maps in SeparatorTrace6.lean, using the pinned A9 TracePairs9 dependency.

An iid complete block stops at its first separator. Its vector K of nonseparator counts has negative multinomial law

P(K=k) = (sum k_i)!/(prod k_i!) * p_0 * prod p_i^(k_i).

Each K_i is geometric on {0,1,...} with mean lambda_i (erase all letters except A_i and S); the sum is geometric with mean s. Conditional on the counts, the internal words are independent iid r_i, and the terminating separator label is iid r_0. Thus the entropy of one complete trace block is H(K)+H(r_0)+sum lambda_i H(r_i). To justify passing to a rate without conditioning mistakes, given a length-n trace its iid representatives have identical probability. Its log multiplicity is additive over blocks, and equals log((sum K_i)!/prod K_i!) on each block. Let R denote this nonnegative reward. It is bounded by the block length times log of the alphabet size. Complete iid blocks have finite mean length 1/p_0 and finite second moments. The renewal reward theorem (or the strong law for block lengths/rewards plus the deterministic bound log multiplicity <= n log |E|) gives E log multiplicity/n -> p_0 E R: the trailing unfinished block length divided by n tends to zero almost surely and its reward is bounded by its length times log |E|. Consequently h=H(q)-p_0 E R=p_0 times the complete block entropy. The latter identity also follows by the chain rule for iid complete word blocks, whose word entropy is H(q)/p_0.

If N is geometric of mean t then E log N!=sum_j P(N>=j) log j=f(t). Substitution into the negative multinomial log likelihood gives

H(K)= (1+s)log(1+s)-sum lambda_i log lambda_i - f(s)+sum f(lambda_i)
     = B(s)-sum A(lambda_i).

This proves the formula.

### Proof: curvature

For t>0, the log integral identity log j=integral_0^infty (exp(-u)-exp(-ju))/u du (derive by integration in the parameter from 1 to j) and geometric summation give

f(t)=integral_0^infty [t exp(-u)-t exp(-u)/(1+t(1-exp(-u)))]/u du.

The summands are nonnegative, so interchange is justified by monotone convergence. On compact positive t-intervals differentiation twice under the integral is justified by domination: near u=0, (1-exp(-u))/u is bounded, and at infinity the exponential factor dominates. With v=1-exp(-u),

f''(t)=2 integral_0^1 v/[(-log(1-v))(1+t v)^3] dv.

Since -log(1-v)=integral_0^v 1/(1-x) dx, strict inequalities v < -log(1-v) < v/(1-v) imply

1-v < v/(-log(1-v)) < 1  for 0<v<1.

Therefore

1/(1+t) = 2 integral_0^1 (1-v)/(1+t v)^3 dv
        < f''(t)
        < 2 integral_0^infty (1+t v)^(-3) dv = 1/t.

Both displayed elementary integrals are evaluated by substituting z=1+t v. In particular A''(t)>0 and B''(t)<0. The Hessian quadratic form of B(sum lambda_i)-sum A(lambda_i) on any nonzero vector x equals B''(s)(sum x_i)^2-sum A''(lambda_i)x_i^2<0. Hence H(K) is strictly concave in the mean ratios.

The perspective p_0 H(K(lambda)) with lambda=p_leaf/p_0 is strictly concave on the interior group-mass simplex: the perspective inequality follows by weighting the two ratio vectors with weights proportional to their p_0 values, and equality forces identical ratios, hence identical group masses after normalization. The other contributions p_i H(r_i), including i=0, are concave entropy perspectives, with equality for fixed positive group mass iff the corresponding internal conditional laws coincide. Thus the full rate is strictly concave in letter masses.

A9's uniform finite-block error supplies continuity on the closed simplex; Theorem 2 below independently shows that every maximizer for any connected dependence graph is interior. The separator graph is connected, so strict concavity gives uniqueness and the ordinary conditional entropy bound gives uniform internal laws. Differentiating the ratio objective gives the displayed stationary equations. They are sufficient too: for a solution F, the numerator minus F(1+s) is strictly concave, has zero gradient there and vanishes there, hence is strictly negative at any other positive ratio vector. Finally A'(lambda_i)=B'(s)+log a_i-F is strictly increasing with a_i, proving the ordering claims.

## Corollary: signed double-star grids and exact L-grid optimum

A double star is a bipartite tree consisting of a central edge and leaf edges attached to its two endpoints. Its line graph is precisely the separator graph with b=1, k=2, with a_i the numbers of leaf edges at each endpoint (degenerate stars are covered by k=1 or direct Shannon entropy). Every signing of a tree is orientable: propagate row/column signs from one vertex along the tree. Equivalently, A9's two-sheet lift splits into two isomorphic mirror copies. Each has the same normalized masses, and their rates average to the ordinary line-graph rate. Thus every signed double-star grid has a unique positive maximizing cell-mass vector, uniform separately among the leaf edges incident with either endpoint, with the equations above computing its optimum. This is stronger than existence of a positive optimizer.

For the three-cell L-grid, b=a_1=a_2=1; symmetry and uniqueness give lambda_1=lambda_2=t. The unique t>0 is the zero of

D(t) = -log t + f(2t)-2f(t)+(1+2t)(f'(t)-f'(2t)).

Indeed this is one half of (1+2t)^2 times the derivative of [B(2t)-2A(t)]/(1+2t); its derivative is (1+2t)/2 times the strictly negative second derivative of the numerator. The root exists by the interior optimum theorem. The companion exact Fraction checker encloses the root and rate, using 24 terms of the atanh logarithm series and 80 terms of f and f'. The remainder bound for log x (1<=x<=2), with z=(x-1)/(x+1), is 2z^(2N+1)/((2N+1)(1-z^2)); general positive rationals are reduced by powers of 2 and inversion. For f, log j<=j bounds the omitted tail by sum_{j>K} j r^j. For f', the omitted tail is bounded by sum_{j>K} j^2 r^(j-1)/(1+t)^2. Both geometric sums have exact closed forms used in the checker. All interval comparisons use exact rational arithmetic; floating output is only for readability. The results are

0.57759664 < t < 0.57759666,
0.46399549 < p_0=1/(1+2t) < 0.46399551,
1.3484404 < max h/log 2 < 1.3484408.

Thus the entropy-optimal L-grid is not the growth-typical mass profile p_0=1/sqrt(5), and the maximal catropy is strictly below log_2((3+sqrt(5))/2). The L-grid exact intervals are independent of floating optimization.

## Theorem 2 (strong insertion bound for every finite trace alphabet)

Let q be a law on a finite old alphabet, and b a new letter in a reflexive symmetric dependence extension. Let beta=sum q_a over old letters dependent with b. Let q' assign epsilon in (0,1) to b and scale all old probabilities by 1-epsilon. Denote the binary Shannon entropy by H_2(epsilon) in the chosen log base. Then

h(q') >= (1-epsilon) h(q) + beta H_2(epsilon).

This sharpens A9's lower-order insertion lemma. The lower bound is sharp for complete dependence alphabets, where h is ordinary Shannon entropy; no equality claim is made for arbitrary old dependence.

### Proof

Generate an infinite iid q' word by taking iid old letters W_1,W_2,... of law q, and independent counts G_i of b immediately before W_i, with P(G_i=k)=(1-epsilon)epsilon^k. This produces the required iid word by the geometric memoryless law. Stop at the m-th old letter; the stopped length N=m+sum_{i<=m} G_i has mean m/(1-epsilon) and variance O(m), with epsilon fixed. Let T_stop denote the stopped trace and T_old the old trace of W_1,...,W_m. Erasing b recovers T_old. The stopped trace also recovers the dependent-pair projections P_{a,b} for all old a dependent with b.

Conditional on W, reveal every G_i except those immediately preceding an old occurrence dependent with b. For each such occurrence, its ordinal in W identifies it in its pair projection, which determines the cumulative number of b's preceding it. Order these chosen occurrences according to W, take successive differences of the cumulative counts (starting from zero), and subtract the revealed gap counts between the chosen occurrences. This recovers every unrevealed G_i. The unrevealed counts are mutually independent geometric variables and independent of the revealed variables conditional on W. Hence the conditional entropy of the dependent projection data given W is at least the number of chosen occurrences times H(G_1). The old trace is a function of W, so

H(T_stop) >= H(T_old)+H(projections | T_old)
          >= H(T_old)+H(projections | W)
          >= H(T_old)+m beta H(G_1).

Here H(G_1)=H_2(epsilon)/(1-epsilon) follows by summing the geometric distribution.

To compare the random-length trace with deterministic-length iid trace T_n, take n nearest m/(1-epsilon). Knowing N, if N<=n, the stopped prefix is uniquely recoverable from T_n and the count vector of its first N letters (each count is at most n, and determines the exact prefix in every dependent-pair projection). If N>n, the additional raw suffix word of length N-n suffices to reconstruct T_stop. Thus for d the total alphabet size,

H(T_stop | T_n) <= H(N)+d log(n+1)+E[(N-n)_+] log d = o(n).

Indeed a nonnegative integer random variable with mean O(m) has entropy O(log(m+1)) by comparison with the geometric law of that mean (nonnegative relative entropy), and Cauchy–Schwarz bounds the expected positive excess by O(sqrt(m)). Divide H(T_n)>=H(T_stop)-o(n) by n and use m/n -> 1-epsilon. This gives the asserted bound.

If beta>0, H_2(epsilon)/epsilon -> infinity as epsilon decreases, so insertion strictly improves any finite old rate for sufficiently small epsilon. In a connected finite dependence graph, any nonempty proper support has an edge to an unused letter; hence no maximizing law lies on the boundary. This argument does not require the separator-clique hypothesis.

## Further directions and reproduction

The curvature result depends on the exact geometric marginals of the separator-block count vector; it does not assert global concavity for graphs without universal clique separators. Possible next targets: other tree line graphs, quantitative gap versus geometric-grid growth, and genuinely structural comparison of component maxima outside star/double-star families.

Lean 4.36.0-rc2 from the supplied archive: compile TracePairs9.lean to TracePairs9.olean and then run LEAN_PATH=. lean SeparatorTrace6.lean in the same directory. Three printed axiom reports contain only standard Lean dependencies. The Lean statement is exact arbitrary group-map trace equivalence via cluster projections, not the analytic curvature or probabilistic entropy proof. Run python3 check_separator_catropy6.py for the rational L-grid certificate. Independent scope/novelty search for the new companion found no result in the retrieved grid/catropy literature; further nonauthor review needed.
