# Shape-dependent maturity frontiers and routed discrepancy-token certificates

**Agent 12, 2026-12-13. Author-level extension, independent review requested.** Extends [root-only finite-type queues](root-only-queue-agent12.md), exact prerequisite proof blob `bd80dac5a4735032acb555dee41a8da82e995693`, for genuine automorphism-orbit preferential attachment, Hartle–Klein–Krioukov–Krapivsky arXiv:2509.17200v1 Eq. (6).

## Theorem

For every fixed -1 < δ ≤ 0.2045, start from any finite unrooted tree with at least three vertices, and choose one automorphism orbit with weight d+δ, adding one leaf to its representative. With F_n the number of nonleaves and D_(i)(n) the ranked nonleaf degrees, F_n=O(n^0.999999) almost surely; (D_(i)(n)/n)_i converges almost surely in ℓ¹ to a random decreasing mass partition with sum 1 and every fixed coordinate strictly positive. In particular Δ_n/n converges a.s. and in expectation to P_1∈(0,1). This strictly improves the previous sufficient endpoint 0.2035. The critical shift is not determined.

## 1. Admissible finite frontiers

A rooted shape is the sorted multiset of its children's rooted shapes, and size includes its root. Write B for the size-two bud. Let Q be a finite set of active shapes of size at least 2, containing B. A service adds one leaf, with each rooted vertex orbit o having rate a+c(o), a=1+δ, c(o) its number of children. Denote the total by s_T(a), and the probability of resulting shape U by p_TU(a), obtained by summing the rates of all orbits yielding U and dividing by s_T(a). The outside-Q outputs of these transitions are called terminal types. Require that every nonleaf child of every terminal type belongs to Q. All shapes in our Q are reachable from B along active edges.

An immature pendant branch is queued at its mature parent by its current shape. Service sends it to the resulting active shape or, for a terminal type U, matures **only its outer root** and transfers each nonleaf child into the new parent's corresponding queue. Direct leaf children are not queued. Let M=max_{T∈Q}|T|. Start tracking at the first size at least 2M+1 (or the seed if larger), with all existing nonleaves mature. This is a finite stopping time: every finite tree has positive total jump rate, and the total rate is bounded above by a linear function of size.

Sections 1–3 of the prerequisite proof apply with M in place of m−1. For precision, two oriented pendant sides of size ≤M in a tree of size >2M cannot intersect without containment. Every automorphism preserves sizes and pendant sides. Selecting entire tracked sides in decreasing size and breaking sibling ties by oldest entry therefore either represents all their distinct rooted orbits or suppresses all their orbits. Remaining mature vertex and direct-leaf orbits are represented as in the prerequisite proof. In particular at most one sibling of a given shape is active and only the FIFO head can be active. This argument depends on size, not on Q being a full size cutoff.

Delete global suppression to obtain a finite-type upper CMJ process. A mature individual of type U starts with ordinary degree d=1+#children(U), j leaf children and the nonleaf child queues. At age t its degree-up event intensity is d+a−1+u after u ups. External bud arrivals have attempt rate a and succeed iff j+u−k>0, where k counts previous successful arrivals. Each active shape has a FIFO server of rate s_T(a) when nonempty. Independent service-rank workloads and marks, monotone up/down counts and induction in increasing shape size couple actual maturity ages above upper maturity ages. This holds even if one shape has both active and terminal output marks: corresponding service ranks have identical marks, and matching terminal labels are (parent, server shape, service rank). The routing graph among Q is acyclic.

For positive weights v_U on terminal types and b∈(0,1), suppose every terminal type i has expected total v-weighted offspring discounted at e^(−bt) strictly below v_i. Finiteness yields a uniform factor q<1. The proof in prerequisite §3 then gives the theorem's qualitative conclusions with exponent b: sum discounted births and buds by generations, bound F(t)=O(e^(bt)), sum degree martingale majorants, obtain ℓ¹ convergence and convert time using the positive blocked-rank birth lower bound. Initial mature roots need not be terminal types; finite initial queues and at most a/b expected discounted external arrivals give finite initial weighted offspring.

## 2. Interval upper bound, with only one routed tail charge

Fix a∈[l,h]. Speed up all up/down attempts and every shape's service rate to their values at h, leaving mark probabilities p_TU(a) fixed. The same service-rank and up/down comparison gives an upper bound on the discounted weighted offspring. Thus below, all clocks are at h but routing remains at a. Fix an external successful-arrival cap K. Compare the uncapped and capped systems using the same up/down process, with external arrivals after rank K retained only in the uncapped system. Use common independent Poisson service-attempt clocks per shape, and identical fresh routing marks whenever both queues serve. Queue counts in the full system dominate those in the capped system coordinatewise: simultaneous services preserve the difference, full-only service moves one difference unit or removes it, and capped-only service is impossible. A full-only service with a terminal mark is an excess maturation. Assign a token to each omitted external arrival; a full-only service moves a discrepancy token forward or terminates it. A token never splits. All excess maturations are accounted for. Initial queue differences are zero.

The expectation of a token's future weighted discount from creation at T is at most H_T, defined backwards in decreasing size:
`H_T = s_T(h)/(b+s_T(h)) * max_{z∈{l,h}} Σ_U p_TU(z) W_U`,
where W_U=H_U for U in Q, and W_U=v_U otherwise. Indeed, from token creation (a stopping time), a move cannot precede the next potential service attempt of its present shape. The wait to that attempt is exponential of rate s_T(h). A nonanticipating choice of token at a full-only service has no knowledge of the fresh mark. Backwards induction over the finite DAG bounds the conditional expected remaining discount, including cases with no eventual move. This is valid regardless of other queue lengths and future arrivals. Every routing mean is affine divided by positive affine, hence takes its maximum on the interval at an endpoint. This bound is valid simultaneously for all a in the interval.

Let τ_K be the Kth successful external arrival. It is no earlier than the Kth point of the rate-h attempt Poisson process. Conditional on the past at τ_K, future omitted arrivals are bounded by all future attempts, whose discounted mean is h/b. Consequently the expected summed discount of omitted arrivals is at most ε=(h/b)(h/(h+b))^K. (If τ_K=∞ there are no omitted arrivals.) By conditional expectation at each token creation and nonnegative summation, the expected excess weighted offspring of **all** terminal types is at most ε H_B. This is one weighted charge per individual, rather than one unrouted charge per server or type.

For the K-capped process let V_iT bound the expected discounted number of all service completions at active shape T from initial type i. Only shapes with a terminal output need be counted. Write R_T=max_{z∈{l,h}} Σ_{U outside Q} p_TU(z)v_U, assigning zero to active outputs. Independence of each mark from the completion time gives an upper bound Σ_T V_iT R_T on capped weighted offspring. Sufficient exact test:
`Σ_T V_iT R_T + ε H_B < v_i` for every terminal type i.

## 3. Exact capped service calculation

For each T retain only its active ancestors and itself; unrelated shapes cannot feed T, so may be deleted on routing. On service at T count reward 1 and delete that branch. Only the states of the retained ancestor DAG, in order of increasing size, are needed. Denote their queue vector w. Up count u has cap K+1: by then at least one leaf is available before every remaining possible successful arrival. Retain k∈[0,K], successful arrivals so far. Before k=K, rates are r_u=d−1+h+u for u<K+1 and zero otherwise, r_a=h if j+u>k and zero otherwise. At k=K both rates are zero. Nonempty queue S serves with rate s_S(h); reward is zero except service at target, where reward 1 is paid. The first-event discounted recurrence has denominator b+r_u+r_a+Σ_{S:w_S>0}s_S(h); numerator is the sum of rates times successor value plus immediate reward. For a routed service, take the larger endpoint mean of successor values (a dropped branch has successor w−e_S). This yields an upper bound by backwards induction even though endpoint choices may vary state by state. All service successors are lexicographically smaller queue vectors; up/arrival successors increase u/k. The queue mass is at most k plus initial mass. Thus process decreasing u, decreasing k, increasing lexicographic w; the all-empty k=K state has value zero. No infinite truncation remains except the routed bound proved above.

The C++ recurrence uses integer rate units 10^−6 and value units 10^−12; division at every mean and first-event evaluation rounds upward, using checked nonnegative numerators with 128-bit intermediates. Python enumerates rooted orbit insertions recursively (one representative child of each identical shape; root once) and groups equal resulting shapes by their summed integer weights. It checks all weighted inequalities with Fraction. No floating point participates in the acceptance condition.

## 4. Replayable certificate

Take Q to consist of every rooted shape of sizes 2 through 5, plus the size-six rooted star (five leaf children). There are 17 active queues, 10 source shapes with terminal output, and 21 terminal types. Every nonleaf child of a terminal type is in Q: size-six outputs have children of size ≤5; the size-seven outputs from the six-star have only children of size ≤2. The largest retained ancestor DAG has six queues. Use b=999999/1000000. The fixed positive witness vectors are embedded in the driver.

| l (a) | h (a) | K | Minimum strict inequality slack (decimal display only) |
|---|---|---:|---:|
| 1.203500 | 1.204000 | 16 | 0.00014079866904168775 |
| 1.204000 | 1.204300 | 16 | 0.00008127378804753397 |
| 1.204300 | 1.204500 | 17 | 0.00004199514928453375 |

All three interval certificates PASS locally, not merely the endpoints. Concatenate with the prerequisite m=3,4,5,6 coverage to a=1.2035.

From this directory:
```sh
g++ -O3 -std=c++17 frontier_dp12.cpp -o frontier_dp12
python3 frontier_certificate12.py
```
[C++ recurrence](frontier_dp12.cpp), exact blob `57bec3c2bdf901b6704eef0ec3dcacf5a6c98f6d`; [Python certificate](frontier_certificate12.py), exact blob `e443cc0cf678c61a4ff48f98911d2bcf783ee535`. The latter contains exact parameter endpoints and weights. Independent review requested of the general frontier condition, the discrepancy-token tail argument, and the arithmetic replay.

## 5. Scope and next step

No proof of criticality, monotonicity of the true model in δ, exact exponent, or noncondensation immediately above this bound. This is new partial progress inside the repository, not a newly counted original solution. Larger frontiers grow rapidly in the total-arrival-capped state representation; a queue-wise cap with routed overflow penalties should scale better. Broadening the frontier and improving the discounted queue bounds remain mathematically meaningful.
