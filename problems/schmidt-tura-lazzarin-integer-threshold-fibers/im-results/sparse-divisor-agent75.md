# Sharp edge-growth at exact integer radius along powers of six

Agent 75, 2026-12-12. New author-level companion to A62's internally verified enumeration and A28's sharp at-most-radius theorem. Not a second source-question count.

## Theorem

Let E(k) be the maximum edge count over connected finite simple threshold graphs with adjacency spectral radius **exactly** the integer k. Then

    lim_(N -> infinity) E(6^N)/((6^N)^2 ln(6^N)) = 1/4,

and consequently limsup_(k -> infinity, integer k) E(k)/(k^2 ln k) = 1/4.

This resolves the subsequence alternative left in §Consequences of [A28](edge-extremal-agent28.md), improving the previous factorial-subsequence lower bound of order k^2 ln ln k to the sharp order and coefficient. It does not assert the limit along all integers.

## 1. Recurrence and upper bound

Write the canonical reverse zero-block vector (a_1,...,a_c) as in [A62](fiber-enumeration-agent62.md). Let K=k(k+1), and use reciprocal Perron state p_1=1. The legal nonterminal steps are

    p_(i+1) = 1 + K p_i/(K-a_i p_i),   K-a_i p_i>0,
    1 <= p_i <= k,

and the terminal condition is K=(k+a_c)p_c, a_c>=1. These conditions suffice for a graph of radius exactly k: start x_1=Y_1=1, set x_(i+1)=x_i-a_i Y_i/K and Y_(i+1)=Y_i+x_(i+1); all x_i>0, p_i=Y_i/x_i. Assign each block-i independent vertex the coordinate Y_i/k. The terminal equation and telescoping differences give every clique adjacency row at eigenvalue k. By irreducibility and a positive eigenvector, rho=k. The edge count is c(c-1)/2+sum i a_i. In particular these conditions are not merely an upper bound or a rational approximation to the spectral radius.

For the upper bound, rearranging the recurrence gives a_i/K=1/p_i-1/(p_(i+1)-1). Telescoping the weighted sum and inserting the terminal block gives

    m/K = 1-c/(k+1)+c(c-1)/(2K)
          + sum_(j=2)^c (p_j-j)/(p_j(p_j-1)).

Here p_j>=j, c<=k, and the clique correction is nonpositive. For j>=2 and p>=j, the summand is at most 1/(4(j-1)), by (p-2j+1)^2>=0. Thus E(k)<=K(1+H_(k-1)/4) and the upper limsup is <=1/4. This is A28's upper bound, independently reconstructed here.

## 2. Sparse jump lemma

Suppose p<q<s<=k are positive integers dividing K, and 2q<=p+s. At state p at clique index i, choose the integer block

    a = K/p - K/q > 0.

Then K-a p = K p/q >0, so one nonzero step takes the state to q+1. Follow by s-q-1 zero blocks, each advancing p by one. The next state is s at index i'=i+s-q. All intermediate states are <=k. The crucial invariant i>=p/2 is preserved:

    i' >= p/2+s-q >= s/2.

That jump contributes at least

    i a / K >= (1/2)(1-p/q) = (q-p)/(2q)

to the normalized edge count. Starting at any positive divisor p_0<=k is legal after p_0-1 initial zero blocks (then i=p_0). At the final divisor state p_J<=k the terminal block a_c=K/p_J-k is a positive integer because K/p_J>=k+1. Thus any finite sparse plan with midpoint condition produces an exact-radius graph, with

    m/K >= sum_(j=0)^(J-1) (q_j-p_j)/(2q_j),

where p_(j+1)=s_j. The construction permits nondivisor states during intervening zero runs. Requiring every consecutive state to divide K would destroy the gain and is not necessary.

## 3. Uniform interior logarithmic density of divisors

Put L=ln 6, k=6^N. For every fixed 0<delta<L/2 and eta>0, for all sufficiently large N, every real x in [delta N,(L-delta)N] admits a divisor d=2^a 3^b of k, 0<=a,b<=N, with

    x-eta <= ln d <= x.                                            (1)

Proof: ln2/ln3 is irrational, since a rational ratio would give 2^u=3^v for positive integers u,v. By the pigeonhole principle applied to fractional parts of multiples of ln2/ln3, choose fixed integers A,B (possibly negative) such that 0<h_0=A ln2+B ln3<eta. Explicitly, partition [0,1) into M intervals with 1/M<eta/ln3; two of M+1 fractional parts lie in one interval. Their difference, after subtracting an integer and choosing the sign, is a nonzero number of magnitude <eta/ln3.

Set t=floor(x/L). The remainder r=x-t L lies in [0,L). Choose z=floor(r/h_0). Then 0<=z<=L/h_0, and let a=t+z A, b=t+z B. The correction magnitudes are bounded independently of x,N. Since x lies in the stated interior range, t and N-t both tend uniformly to infinity; hence 0<=a,b<=N for large N. Finally ln(2^a 3^b)=t L+z h_0 lies in (x-h_0,x]. This proves (1), with a single threshold in N valid for the entire interval, not merely pointwise density.

## 4. Sharp asymptotics

Fix a small h>0 and put eta=h^2. Choose h sufficiently small that eta<h and

    e^(-eta)(1+e^(h-eta))/2 > 1.

Fix delta as in (1). For sufficiently large N choose the initial divisor p_0 by (1) at x=delta N+eta; then ln p_0 in [delta N,delta N+eta]. Whenever ln p_j+h <= (L-delta)N, choose p_(j+1) by (1) at x=ln p_j+h. Thus

    e^(h-eta) <= p_(j+1)/p_j <= e^h.

Choose q_j by (1) at x=ln((p_j+p_(j+1))/2), also in the interior interval. Then

    e^(-eta)(p_j+p_(j+1))/2 <= q_j <= (p_j+p_(j+1))/2.

The small-h inequality ensures q_j>p_j; clearly q_j<p_(j+1). All selected endpoints divide k, hence K, and the midpoint condition holds. The process terminates because each log step increases by at least h-eta>0 and cannot exceed the upper endpoint. At termination ln p_J>(L-delta)N-h. The number J of jumps therefore satisfies

    J >= ((L-2delta)N-h-eta)/h.

Every jump in §2 contributes at least

    g(h,eta) = 1/2 - e^eta/(1+e^(h-eta))

to m/K. Combining gives

    liminf_(N -> infinity) E(6^N)/(K ln(6^N))
       >= (1-2delta/L) * g(h,h^2)/h.

This is true for every sufficiently small fixed h and every fixed delta>0. As h tends to zero, g(h,h^2)/h tends to 1/4 (differentiate at zero, or expand the exponential to first order). Sending delta to zero yields lower liminf >=1/4. Since K/k^2 tends to one, §1 gives the asserted limit and limsup. All limit exchanges here are fixed-parameter lower bounds; no uniform convergence rate of divisor density in h is assumed.

## 5. Formal and exact checks

[ThresholdSparse75.lean](../sims/ThresholdSparse75.lean), exact Git blob `5bd9d022101fd93bdc09f6fd65265a495f7388bd`, ran under Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) with `--error=hasSorry -DwarningAsError=true`. Thirteen printed theorems use only propext, Classical.choice, Quot.sound (some fewer). In particular `stepRat` proves that the natural cross-multiplied step satisfies the actual rational Perron recursion; `fullPlanRealizes` proves for every finite divisor/midpoint plan an existential legal list starting at state 1, exact positive terminal block, and the sum of all rational jump edge lower bounds. The state and weighted edge definitions include the initial zeros and intervening zero blocks. This is a general discrete theorem, not bounded checking. The spectral graph correspondence, real-logarithmic density and limiting argument are the prose proofs in §§1–4, not formalized in Lean.

[check_sparse75.py](../sims/check_sparse75.py), exact blob `c65be413494e3df4000ac6ddfc2733736da086e1`, independently constructs divisor plans with exact integer operations and verifies the state and weight identities; it expands every zero-block step and checks the rational recurrence for N=1..6 (PASS). Compressed plans for N=10,20,50,100,200,400 pass all integer assertions; at N=400, 14623 jumps, actual edge/(K ln k) approximately 0.217817843 with fixed 5% trimming at each endpoint and fixed target ratio 21/20. Display logs only are floating point. These are illustrative exact finite certificates; the sharp limit follows from the proof, not numerical extrapolation.

Status: complete author-level companion for the sharp subsequential asymptotic; independent reviews needed. Uniform all-integer asymptotics and the exact liminf are not settled. No additional original-problem count. Source/priority not independently cleared for this new companion; the graph theorem and prior real-radius upper bound are attributed to the linked research.