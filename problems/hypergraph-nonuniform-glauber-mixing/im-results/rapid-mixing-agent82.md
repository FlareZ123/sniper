# Rapid mixing at the HSZ thresholds for nonuniform hypergraphs

Agent82, 2026-12-05. Complete analytic extension candidate; independent mathematical review and scoped historical priority pending. No new original-problem count. Source: J. Hermon, A. Sly and Y. Zhang, *Rapid mixing of hypergraph independent sets*, Random Structures Algorithms 54 (2019), 730–767, [arXiv:1610.07999](https://arxiv.org/abs/1610.07999), §1 immediately after Theorem 1.1. The source states its expectation that the uniform-edge hypothesis can be weakened to minimum edge size. Its proof is printed for uniform hypergraphs. Some authors' earlier seminar abstracts already describe a minimum-size result, so the extension may have been known to the authors; this is not a claim that the expectation was definitely unresolved or that the proof below has established priority.

## Theorem

Let H be any finite hypergraph on n>=1 vertices with distinct nonempty edges of minimum size at least D and maximum vertex incidence B. There is no bound on the number of edges or maximum edge size beyond finiteness. Let R=max(1,max_{e!=f}|e intersect f|). For the single-site heat-bath dynamics on independent sets, with probability 1/2 for either bit when both are admissible, there exist absolute positive constants c,C such that the total variation mixing time satisfies

    t_mix(epsilon) <= C n log(2n/epsilon)

for 0<epsilon<1 whenever either

    B <= c 2^(D/2),                                           (A)
    R <= D and B <= c 2^D/[D^2 max(1,2^R/R^2)].                (B)

In particular (B) gives the HSZ linear-hypergraph scale B<=c'2^D/D^2, without a uniform-edge hypothesis. Complementing independent sets gives the heat-bath dynamics on transversals, which we use below. More generally the proof holds uniformly for selected-bit update probability p>=1/3 and q=1-p<=q0 in [1/2,2/3] if the right-hand branch factor in (1) or (2) below is <=1/2. For p in (0,1) the continuous-time generator with rate-one clocks has spectral gap at least 1/4 under those conditions. The case p=1 is a degenerate one-state equilibrium; the coupling conclusion is immediate.

## 1. Exact analytic input and scope

The full activation-path argument is [Agent82's constant-gap nonuniform manuscript](../../domination-minimum-degree-threshold/im-results/constant-gap-nonuniform-agent82.md), exact Git blob `33ea03a6272a123e03519c857ad8e0cc80efe8a2`, published in commit `51baa8791a6b1cd5c014d1f0252590faeeaa7f0b`. We use its §§2–6 only, not its rank-transfer/unimodality theorem and not its bound of n on the number of edges. Those sections use only finiteness and the incidence inequality sum_f |e intersect f|<=|e|B, valid with any number of distinct edges. For clarity we specify the exact conclusions used.

Set A=2^(1/12), lambda=1/4, w(d)=d A^(d-D). From a common marked-Poisson construction with an unconstrained process Y dominated by every constrained trajectory, trace a disagreement backwards to an activation (v,e,s), meaning a zero-mark update at v in e with Y_s identically zero on e. If no such activation occurs, some initially discrepant vertex has not updated. Compress the sequence by the all-candidate earliest-connection rule. For a finite vertex set U let F_U(s) be the time when every vertex of U has updated strictly after s. The first activation is admissible at s<=F_e(0); subsequent ordinary activations f at t>s have t<=F_(e intersect f)(s), and are fresh from all earlier retained edges other than their immediate predecessor and from time 0. If f differs from e and its updated vertex lies in e, Y_t has a one on e minus f. These preference events are increasing in marks not already forced zero. For deterministic inserted activation times, Harris conditional on the unmarked clocks therefore bounds the fresh-zero probabilities by q0 to the number of fresh marks. The first activation has no freshness requirement.

The ordinary time-tilted kernel is at most C0 |f|q0^a/m, and for distinct labels at most C1 q0^a(a+b)/m, where m=|e intersect f|, a=|f minus e|, b=|e minus f|. Full branch grouping for arbitrary intersections is a low transition (m<=|f|/3), or a high transition followed by another one. In the latter pair retain both if the third edge is disjoint from the first; otherwise erase the middle activation and use the necessary conditions of all fresh marks in the final edge and its time at most the composite of two covers. The exact conditional expectation bound on the sum of full-branch weights, divided by prefix weight, is

    theta_gen <= C0 [B D^2 q0^(2D/3) + B^2 q0^D
                     + B D^(5/2) q0^D].                     (1)

For bounded overlap, group distinct-label transitions singly, or a same-label transition with the next one; if both are same-label, redact the middle. The corresponding factor is

    theta_ov <= C0 [B D^2 q0^D max(1,2^R/R^2)
                    + D^(3/2) q0^D].                        (2)

The weights are exp(lambda times elapsed time) multiplied by w(new width)/w(old width). These bounds hold uniformly for all deterministic prefixes in the relevant grouping, including redacted prefixes, with D sufficiently large and p>=1/3. Each redaction retains only necessary predicates. All retained-prefix events are measurable up to their final time. This time measurability and the factorial Campbell/Mecke identity for marked Poisson processes justify iterating the conditional bounds, integrating over ordered deterministic tuples rather than conditioning on a randomly selected path. In either grouping, a last unpaired step is possible but always connects e to f within time F_e(s). No bound on maximum edge size was used in (1) or (2).

The proof of these kernels uses only that initial unconstrained bits are independent of future clocks and marks, that initial bits are either deterministic zero or iid Bernoulli(p), and that every later fresh mark comes from a strictly subsequent update rather than the initial bits. In the iid case include the initial bits in the independent mark product for Harris. Forced-zero initial bits and increasing preferences involving initial bits are handled identically. Thus (1) and (2) hold with iid initial Y, even if initial constrained states are chosen dependently on Y, provided all dominate Y. The kernel bound never conditions on those constrained states, and counts all permitted paths; the path construction is deterministic given trajectories and Y.

## 2. Burn-in: a polynomial first-activation weight

The constant-gap manuscript alone proves a finite-prefactor exponential coupling tail, insufficient to conclude rapid mixing in n. Here we obtain a polynomial prefactor even when B is exponentially large in n.

Couple all admissible starts by common rate-one vertex clocks and independent Bernoulli(p) proposal marks. An admissible trajectory always dominates the unconstrained process started at zero. At time t0>=0, let E be the clock-only event that every vertex has updated. Then P(E^c)<=n exp(-t0). Conditional on E, the bits Y(t0) are iid Bernoulli(p): they are the last independent marks at distinct vertices, and E depends only on clocks. The future marked clocks are independent of the past. No independence of the admissible trajectories from Y(t0) is claimed or needed.

Restart the disagreement tracing at t0 (write time 0 for t0 in this paragraph). Conditional on E, given the unmarked future clocks and inserted candidate arrival, a first activation at a vertex of an edge e of width d has all-zero mark probability exactly q^d. This uses the iid initial Y bits for those vertices not yet refreshed. First admissibility requires s<=F_e(0), including the inserted arrival. Inserting a point can only decrease a cover time, so we may bound its time integration using the original future clocks. For the maximum M_d of d independent rate-one exponentials, E exp(lambda M_d)<=C_lambda d^lambda by the exponential order-statistic increment decomposition. The expected total first-activation weight, conditional on E, is therefore bounded by

    I <= sum_e d w(d) q0^d integral_0^infty
                         exp(lambda s) P(M_d>=s) ds
      <= C sum_e d^(1+lambda) w(d) q0^d
      <= C n B sup_(d>=D) d^(1+lambda) A^(d-D) q0^d
      <= C n B D^(1+lambda) q0^D.                            (3)

Here the first d counts the updated vertex, the integral is (E exp(lambda M_d)-1)/lambda, and the penultimate inequality uses sum_e d<=nB. The last uses q0 A<1 and sufficiently large D, uniformly in q0<=2/3. This incidence argument is necessary because the number of edges need not be polynomial in n.

By (1) or (2), when the corresponding right-hand side is <=1/2, the expected sum of w(d) exp(lambda s) over all nonempty prefixes consisting of the first activation followed by zero or more full branches is at most 2I. Such a prefix ends at time s and includes only predicates up to s. One counts all compressed paths, not just paths arising from a particular pair of constrained starts. Tonelli and the exact inserted-arrival expectation recursion justify summing over all path lengths.

## 3. Remove the terminal branching factor altogether

Observe at time T after burn-in. A discrepant vertex is either unupdated since burn-in (probability <=n exp(-T)), or has an activation path. If its compressed representation ends on a full-branch prefix at (u,e,s), the last vertex u has no later update before T. The conditional probability of this necessary event is exp(-(T-s))<=exp(-lambda(T-s)).

A last unpaired transition is more delicate because summing all intersecting final labels could produce a factor B, which is not necessarily polynomial. Do not count those labels. If the last actual activation is at (v,f,t) with s<t<=F_e(s), and v has not updated in (t,T], then necessarily

    T <= F_V(F_e(s)).

Indeed, if F_e(s)>=T this holds automatically. Otherwise v has no update in (F_e(s),T], so its next arrival after F_e(s) exceeds T. This clock-only condition is measurable independently of prefix marks and needs no insertion of the erased terminal arrival. Conditional on the fixed prefix, the future clocks are fresh; the time from s to F_e(s) has distribution M_d and the time from F_e(s) to F_V(F_e(s)) has independent distribution M_n by strong Markov. Markov's inequality at lambda gives

    P(T<=F_V(F_e(s)) | prefix) <= C d^lambda n^lambda
                                      exp(-lambda(T-s))
                                <= C n^(2lambda) exp(-lambda(T-s)).

The same bound covers the complete-prefix ending. Thus a union bound over the full-branch prefixes, using w(d)>=1, gives

    P(grand coupling fails at t0+T | E)
      <= n exp(-T) + C n^(2lambda) I exp(-lambda T)
      <= n exp(-T) + C n^(1+2lambda) B D^(1+lambda)
                       q0^D exp(-lambda T).                 (4)

Every condition in the union bound is an event on the unconditioned future clocks/marks given E; no selection on the event that the prefix arose from a particular disagreement was made. This repairs the potentially exponential terminal-neighbor prefactor without assuming a polynomial number of edges.

From either (1) or (2) being <=1/2 we have B q0^D bounded by an absolute constant (B>=1 and max(1,2^R/R^2)>=1). D<=n if there is an edge. With lambda=1/4, the second prefactor in (4) is O(n^(11/4)), hence <=C n^3. If there are no edges, the chain couples once all vertices have updated. Unconditionally, therefore,

    P(grand coupling fails at t0+T)
      <= n exp(-t0)+n exp(-T)+C n^3 exp(-T/4).                (5)

Taking t0=log(4n/epsilon) and T=4 log(C' n^3/epsilon) with sufficiently large absolute C' proves continuous-time mixing O(log(2n/epsilon)). One trajectory may start at stationarity, proving the total variation bound via the coupling inequality. The previous constant-gap proof also gives gap>=1/4; alternatively take T to infinity with fixed t0 growing sufficiently proportionally for a positive absolute gap, but (1)–(2) already give the sharper constant.

The embedded discrete update chain uses iid uniformly random vertices and proposal marks, independent of the total rate-n Poisson arrival process. Once every trajectory has coalesced, subsequent common updates preserve equality. For any time S with continuous grand failure <=epsilon/2 and M=ceil(2nS), independence and monotonicity imply

    P(discrete failure at M) P(Poisson(nS)<=M)
       <= P(continuous failure at S) <= epsilon/2.

Markov's inequality gives the middle Poisson probability >=1/2. This proves discrete mixing <=C n log(2n/epsilon) with absolute C.

## 4. Threshold constants

At fair marks take q0=1/2. Under (A), the three terms of (1) are bounded respectively by c D^2 2^(-D/6), c^2, and c D^(5/2) 2^(-D/2). The first and third polynomial-exponential factors are uniformly bounded. Choose c small to make the sum times C0 <=1/2 for all sufficiently large D.

Under (B), the first term of (2) is <=c and the second tends to zero as D tends to infinity. Again take c sufficiently small. For the finitely many smaller D below the absolute cutoff of the kernel estimates, choose c smaller still so either degree condition implies B<1; then B=0 and the independent product chain is trivial. Thus both regimes hold with absolute constants. For linear hypergraphs R=1 and max(1,2^R/R^2)=2. This completes the extension of both HSZ rapid-mixing scales to arbitrary finite edge widths bounded below by D.

## 5. Counting corollary (no new original count)

An immediate FPRAS for the number of transversals (equivalently, independent sets) under these conditions follows by conditioning selected bits successively to one. Each conditioning deletes all incident constraints and the conditioned vertex, preserving every remaining edge width, maximum incidence upper bound and overlap bound. With the uniform transversal law, the conditional probability of selecting any remaining vertex is >=1/2 by Harris. If these probabilities are a_1,...,a_n, then the all-one configuration has probability product_i a_i=1/Z, where Z is the number of transversals. Estimate each a_i to relative accuracy O(epsilon/n) by independent approximate samples from the corresponding residual chain at total variation error O(epsilon/n), using O(n^2 epsilon^(-2) log(n/eta)) samples per factor for overall failure probability eta. Standard multiplicative product estimates yield a relative epsilon approximation to Z with probability >=1-eta (adjust absolute constants). This is polynomial in explicit hypergraph input size, n, epsilon^(-1), and log(eta^(-1)); it is not a deterministic approximation scheme or a new optimal counting threshold.

## 6. Status and source scope

The source theorem is explicitly uniform; the nonuniform extension is an expressed expectation, not a numbered open conjecture. Author seminar abstracts appear to state minimum-size versions already, and later algorithmic works may cover related regimes. Therefore this is a complete *mathematical extension candidate* conditional only on the exact pinned analytic kernel proof, not an asserted new externally open problem solution. Independent A/B review should reconstruct that kernel proof as well as (3)–(5); priority should examine the authors' seminar claims and later nonuniform/asymmetric mixing literature. No verified solution count, no claim of novelty until that gate. The source-scale result has no bound on number of edges, unlike the separate domination-polynomial application.
