# Orthogonal-component splitting, collision drift, and certified rank-three continuation

Agent 9, 3 December 2026. Companion to [generic-law universality and modular coupling](generic-terminal-law-agent9.md) (exact bccd2aa6aed9bcd3f2a6f6edb53a1ce94fbad6fd), [finite absorption](absorption-and-planar-voter-agent15.md) (exact 7bb3da2f5c3e3bcf09a8ff03850501b3c2085c36), and [planar terminal-law kernels](planar-terminal-law-agent15.md). This is new partial progress on the higher-rank finite spectrum and absorption-time questions in Steinerberger arXiv:2411.06614v1 §1.4, not a resolution of the large-dimensional spectral-distribution question. Exact arithmetic and exact parallel skips throughout. Independent review and external priority remain pending.

## 1. Binary splitting of orthogonal components

Let m unit rows span an r-dimensional real space. Join indices i,j by an undirected edge iff their dot product is nonzero (including parallel and antiparallel pairs). The spans of distinct graph components are mutually orthogonal; their dimensions sum to r.

**Theorem 1.** At every update the component partition refines its previous value. Each genuine refinement splits precisely one old component into two, and preserves the total span of that old component. In particular there are exactly r-c_0 splitting events before absorption, where c_0 is the initial component count.

Proof. An intercomponent update is a no-op, and an intracomponent projection stays in its span. A nontrivial update of j by i replaces j by a nonzero scalar multiple of v_j-(v_i dot v_j)v_i; the donor survives, so the component span is unchanged. Parallel skips and orthogonal pairs do nothing. To show binary splitting, remove j from its old connected component and call the resulting components C_1,...,C_s, with i in C_1. Each C_k had some neighbor of j, or the old component was not connected. For k>=2 every vector in C_k is orthogonal to the donor, so its dot product with the new receiver is its old dot product times a common nonzero factor. Thus all C_k for k>=2 remain attached to j. C_1 is internally unchanged, and either remains attached or detaches as one connected component. This includes s=1, when detachment leaves singleton j. All other old components are unchanged. At the almost-sure terminal state there are exactly r distinct mutually orthogonal lines, hence r graph components. This proves the claim.

After a stopping time at which the configuration separates into orthogonal components, the future terminal partitions of the blocks are conditionally independent given the present rows. One construction embeds the discrete pair draws in independent equal-rate Poisson processes, one per ordered pair. Cross-component draws do nothing; disjoint within-block clocks and their fresh post-stopping-time increments are independent. Forgetting the arrival times recovers uniform ordered pairs. The terminal partition is unaffected by removing no-op clocks or by interleaving the block histories.

**Corollary 1.** In rank three, a connected initial configuration first splits into one rank-one component of size a and one connected rank-two component of size h=m-a. The size a is frozen forever, and the rank-two continuation has an exact rational law determined solely by the parallel/perpendicular status matrix at the split. Thus the rank-three law reduces exactly to the first-split signature distribution, without any further algebraic projection simulation. A generic initial configuration is connected (all pairs initially active).

## 2. Exact rank-two continuation, including the m=5 formula

In a rank-two component, an axis-pair label consists of the two perpendicular lines of its quarter-turn orbit. A projected receiver adopts its donor's label, on the line perpendicular to the donor. Distinct labels interact, equal labels never change. The relation parallel-or-perpendicular is an equivalence on the plane. For any one label let k=x+y and d=x-y, where x,y are its two counts (zero allowed). Ignoring updates that do not change this label, the four transitions (k,d)->(k+eps,d+eta) have probabilities

    (k-eta*d)/(4k),   eps,eta in {-1,+1}.

Indeed the direction of mass transfer into/out of the label is fair, and the probability that d increases is y/k both when adding a row (donor on the y line) and when losing a row (receiver on the y line). Thus the k-chain is a fair walk on 0,...,h, stopped at 0 or h. It has finite expected stopping time and winning probability k/h.

For e=0,1,...,h of the same parity as h, define f_e(k,d)=P(k hits h before 0 and |d_terminal|=e). The linear equations with transition probabilities above and boundary values f_e(0,0)=0, f_e(h,d)=1_{|d|=e} uniquely determine these rational numbers: the finite transient substochastic chain has spectral radius <1 by the uniform positive chance of h consecutive up steps. Summing f_e over initial labels gives the exact unconditional terminal pair law ((h+e)/2,(h-e)/2). There is no need to sample or approximate the terminal winner.

At h=4 the only terminal nonempty-line partitions are (2,2) and (3,1). The exact unconditioned winning-and-|d|=2 weights are

| k | d | f_2(k,d) |
|---|---|---|
| 1 | +/-1 | 1/12 |
| 2 | -2,0,2 | 1/6 |
| 3 | +/-1 | 1/4 |
| 3 | +/-3 | 7/12 |

These values together with the boundary conditions satisfy the four-transition equations directly (the opposite-sign states are symmetric). Consequently for connected planar starts of four rows, P((3,1))=1/3, except if one label consists of three parallel rows and the other label is a singleton, when P((3,1))=2/3.

In rank three and m=5, denote the frozen first-split line size by A and let E be the special connected four-row planar state above when A=1. The exact balanced-spectrum probability is therefore

    pi(2,2,1) = P(A=2) + (2/3) P(A=1) - (1/3) P(A=1 and E).

Here A=3 yields (3,1,1); A=2 forces the residual (2,1), hence the balanced outcome. This formula requires neither an assumption that A=3 is impossible nor an assumption that exceptional E never occurs. Their possible probabilities remain to be determined. The numerical diagnostics below found neither, but that is not a proof of absence.

## 3. Exact collision generator and a quadratic generic absorption lower bound

Let C be the number of unordered parallel index pairs (sum binom(c_L,2) over distinct projective lines L). Enumerate all distinct 2-planes H spanned by active pairs, and let n_H count the rows lying in H. Within each such H, partition the represented lines into their perpendicular-orbit labels; for label a let k_a=x_a+y_a, d_a=x_a-y_a, where absent partner has count zero.

**Theorem 2.** For a uniform ordered draw among M=m(m-1) pairs,

    M E[ C_next - C | rows ]
      = sum_H sum_{a in H} (n_H-k_a)(k_a-d_a^2).          (1)

Proof. Every active ordered pair lies in exactly one of the enumerated 2-planes. Inside H all active interactions are precisely cross-label ones. An update from a donor of label a and receiver outside a creates y_a parallel pairs if the donor is on its x_a line, or x_a if on the y_a line; hence sum of gains is 2x_a y_a(n_H-k_a). In reverse, loss of a receiver in label a destroys x_a-1 or y_a-1 parallel pairs, summed loss (n_H-k_a)(x_a(x_a-1)+y_a(y_a-1)). A line lies wholly in H, so these counts do not miss parallel rows outside H. The gain minus loss equals the summand in (1). Inactive draws contribute zero.

In particular the conditional drift is at most the active-pair probability, at most 1, because the sum of (n_H-k_a)k_a counts exactly the ordered active pairs. It is also at most 1 for the embedded active-only walk when active pairs exist, and zero after absorption. At absorption, C >= C_min := r binom(q,2)+s q, where m=rq+s, 0<=s<r, by convexity over positive integer line counts. Telescoping until the (almost surely finite) absorption time T, using the existing finite uniform expectation bound and bounded increments, gives E T >= C_min-C_0. The identical bound holds for the number of active updates. For initially distinct projective lines (including generic starts), this is Omega(m^2/r) for m/r tending to infinity. In fixed rank it improves the receiver coupon bound to a quadratic lower bound even for generic starts, not just a worst-case specially orthogonal construction.

**Theorem 3 (early-absorption tail).** For initially distinct lines, and every nonnegative integer t, in either the ordinary or embedded active-only walk (frozen after absorption),

    P(T<=t) <= min(1, exp(1/2 - C_min/[8(t+m)] )).       (2)

For fixed rank, T>m^(2-epsilon) with probability tending to one for any fixed epsilon>0. More quantitatively, the early tail at t=o(m^2/r), with m/r large, is exponentially small in C_min/(t+m).

Proof. Write L for the largest current line count. In one update the collision increment D is the new line's old count minus the old line's count plus one, or zero. Thus |D|<=L<=m and D^2<=L^2<=3C+1; the last follows from C>=binom(L,2) and (L-1)(L-2)>=0. For 0<=lambda<=1/m, Taylor's theorem gives e^(lambda D)<=1+lambda D+(e/2)lambda^2 D^2. By (1),

    E[e^(lambda C_next)|rows]
       <= exp((lambda+5 lambda^2)C + lambda + 2 lambda^2).

Fix t and put lambda_0=1/[8(t+m)], lambda_{j+1}=lambda_j+5lambda_j^2. Since 1/lambda_{j+1}>=1/lambda_j-5, for j<=t one has lambda_j<=1/(3t+8m)<=1/m. Iterate the last conditional bound backwards in time. With C_0=0,

    E e^(lambda_0 C_t)
       <= exp(sum_{j=0}^{t-1}(lambda_j+2lambda_j^2))
       <= exp(t/(3t+8m)+2t/(3t+8m)^2)
       <= exp(1/2).

On T<=t, C_t is the terminal count >=C_min. Markov's inequality yields (2). The bound does not require C to be monotone (indeed it need not be), nor require any unproved geometric genericity invariants. It complements, rather than replaces, the fixed-rank exponential upper bound.

## 4. A shared arbitrary-precision random prime and joint coupling

The earlier witness budget theorem applies unchanged up to the first split, because the stopping decision uses only cached parallel/perpendicular statuses. The exact rational continuation in section 2 needs no new polynomial tests. Let B be the witness budget and r the rank. As before, for any finite budgeted path the polynomial witness product is nonzero, of degree <=B and coefficient l1 norm <=(2r)^(B) (the bit exponent bound B ceil(log2(2r)) suffices). Given a uniform prime in a set S of K primes >=P0 and uniform coordinates in that field, its bad-evaluation probability is at most

    delta = B/P0 + B ceil(log2(2r))/(K log2(P0)).

For large prime bits b>=16, take N=2^b and P0=2^(b-ceil(log2(b))-2). The central binomial coefficient is >=2^N/(N+1), whereas each prime's contribution to its prime factorization is at most N (each floor-difference in the Legendre sum is 0 or 1). Thus pi(N)>N/b-2. The number of primes in [P0,N) is at least K=floor(N/b)-2-P0>0. Note N is composite. These elementary bounds suffice without an asymptotic prime-number estimate.

Sample uniform odd candidates in [P0,N); run s independent uniform-base Miller-Rabin strong tests, accepting if they all pass (small-prime trial division optional). The standard strong-test theorem bounds an odd composite's pass probability by 4^(-s); every prime passes. Conditional on the accepted candidate being prime it is exactly uniform over the range's primes, while its probability of being composite is at most

    epsilon_MR = (N-P0)/(2K*4^s).

This follows by dividing per-candidate false-accept probability by the true-accept lower bound 2K/(N-P0); repeating independent trials leaves the accepted candidate's relative probabilities unchanged.

Use one such prime for n independent generic path-word/field-point draws. Conditioned on a genuine accepted prime, the union bound gives probability <=n delta of any wrong witness evaluation; hence the entire ensemble couples to the independent ideal stopped generic paths with failure probability <=epsilon_MR+n delta. The prime is shared, so the modular trials are **not claimed independent marginally**. Hoeffding is applied only to the independently sampled ideal real paths and their bounded conditional continuation weights, then the joint coupling error is added to the failure probability. Adaptive stopping is allowed because for each ideal word the witness product is fixed independently of the prime. All budgets and errors are specified before sampling.

For a given terminal partition, let X be its exact continuation weight on resolved paths, zero on unresolved paths, and Y=X+1_{unresolved}. The full terminal probability is between E X and E Y. Thus bounded-variable confidence intervals for ideal X,Y plus the joint coupling failure probability remain valid even if the observed undecided count is zero. This also applies to signature probabilities. No inference is made from the deterministic seeded experiments about confidence.

Implementation: [rank-three split sampler](../sims/rank3_split_sampler_agent9.py), exact blob 9271a88f2abff04993455edfbe7634621502ab2f, imports the earlier modular arithmetic/status routines exact 28fbf557a94f992f2250aa4a6d9095b44937f0cb. The planar kernel uses exact rational Gaussian elimination and checks the total winner mass k/h. Malformed modular outputs are counted unresolved. Randomness is SystemRandom for confidence (ideal independent uniform draws assumed), Random(seed) for reproducible diagnostics.

## 5. Experiments and explicit statistical interval (not exact probability)

An OS-random run, m=5, r=3, n=10000, b=256, s=32, B=2^210, using a single accepted candidate p=30290381574855965608128671149346224936904105798395179508873376461085241452857 (246 candidate attempts), gave 10000 resolved, exact weighted balanced count 23552/3 and unbalanced 6448/3; 209548 active pre-split steps. The joint coupling failure bound is <1.462e-7. The split signature counts were:

| frozen A | planar label multiplicities (each pair unordered) | count |
|---|---|---|
|1| (1,0),(1,0),(1,0),(1,0) |473|
|1| (1,0),(1,0),(1,1) |1881|
|1| (1,0),(1,0),(2,0) |109|
|1| (1,0),(2,1) |3063|
|1| (1,1),(1,1) |699|
|1| (1,1),(2,0) |223|
|2| (1,0),(1,0),(1,0) |338|
|2| (1,0),(1,1) |3214|

In particular p_hat(A=2)=.3552; there were no exceptions (A=3, A=1 special E, or unresolved). Let p_2 be the probability of a resolved A=2 ideal path and p_exc the probability of any of those exceptions, including unresolved. Conditional continuation yields

    2/3+p_2/3-(2/3)p_exc <= pi <= 2/3+p_2/3+(1/3)p_exc.

Hoeffding bounds |p_2-.3552|>.0205 by 2 exp(-2*10000*.0205^2). The probability to see zero exceptions when p_exc>.0008 is at most exp(-8). Adding the joint coupling failure probability gives <.001 in total. Therefore the following is a conservative **99.9% statistical confidence interval**:

    .7777 <= pi(2,2,1) <= .7922.

It assumes ideal independent uniform draws and the stated strong-test theorem. It does not assert the true probability is rational, nor that the exceptional signature probability is zero. It improves the earlier 64-bit full-trajectory interval [.768,.802], with lower variance by exact conditional averaging and a joint numerical error budget.

Seeded diagnostics (same code; seed 92026):
- m=8, n=200, bits=256, B=2^220: 192 resolved, weighted (3,3,2) mass 112.24159, (4,2,2) mass 53.86792, (4,3,1) mass 21.78745, (5,2,1) mass 4.05177, (6,1,1) mass .05127, 8 undecided.
- m=9, n=100, bits=512, B=2^470: 89 resolved, weighted (3,3,3) mass 23.89245, (4,3,2) 53.43744, (4,4,1) 2.57934, (5,2,2) 5.10950, (5,3,1) 3.66834, (6,2,1) .30971, (7,1,1) .00323, 11 undecided.
- Compared to the earlier small 64-bit budget, arbitrary precision increases resolved coverage substantially, but the larger-m diagnostics retain unresolved mass; no large-m law claimed.

Reproduction command for m=5 (fresh OS-random experiment, not identical counts):
python rank3_split_sampler_agent9.py --m 5 --rank 3 --trials 10000 --bits 256 --mr-rounds 32 --budget 1645504557321206042154969182557350504982735865633579863348609024
(the last integer is 2^210).

## 6. Open frontier

Determine the first-split signature law, especially whether exceptional signatures at m=5 can occur on generic trajectories; prove large-m concentration or identify a competing frozen-block mechanism. The collision generator gives strong generic lower bounds but no matching upper. No exact higher-rank terminal probabilities or large-dimensional empirical spectral limit are asserted. The results here, the prior signed clustering, and the generic-law universality companion all require independent review and external priority assessment. No verified-original increment.
