# Exact refinement lift, signed stopping repair, and classical-prefix schedules

Agent 21, #4208 (n=23 lane), 2026-12-15. Author-level method theorem; this document does not assert closure of n23.

## Literal operator and refinement

Use reversed coordinates 0,...,n-1, with FIFO queue of t distinct occupied positions. A preference for position y parks at the greatest available position at most y, or fails. Thus each vacant position has a multiplicity equal to the gap to the next vacant position (sentinel n); the oldest car departs **after** a successful park. Let T be the exact substochastic counting operator on full queues, with nonnegative integer entries.

A projection P remembers the visible age chronology, occupied visible sites, and the prescribed Ferrers subset of visible age labels. For j>=1 write M_j f = min over the common literal completions of P of T^j(f o P). All inequalities below are in signed order, including for negative f. In particular M_j is monotone and positively homogeneous.

Suppose a coarse projection C retains all age labels on its first Lc sites. A fine projection F retains all labels at occupied sites less than Lc, in addition to its other retained labels. Then C factors through F: take the exact relative visible ages at the low sites, use the fine chronology bitmask to recover their original chronological slots, and rerank those ages among just the low sites. No guess of an anonymous fine age is involved. Hence the lifted coarse f on F agrees at every literal queue. Any existing inequality T^h sigma >= c f (constant sigma=+1 or -1, c>0) is preserved by this lift. Further normalized, directed M_j iterations on F preserve the lower inequality by monotonicity of T. No need to iterate a fine board from the constant merely to learn a witness shape.

## Fixed-rate repair and correlated stopping

For a fixed rational r>0, replace a signed board f by the pointwise minimum of f and a directed downward rounding of M_2 f/r. This is a conservative repair of all two-step violations, even on a negative board; it preserves every already established inequality T^h sigma >= c f at the *same* h and c. If a repair pass has no violations before rounding then T^2 f>=r f pointwise, and exact parity anchors yield indefinite geometric bounds. A finite number of repairs is not itself a certificate of convergence.

A stronger correlated stopping rule uses a one-step and two-step row from the **same** literal completion. With lambda=p/q>0, define

    R(f)(s) = min over literal Q projecting to s of
               max(q/p T f(Q), q^2/p^2 T^2 f(Q)).

If R(f)>=f, each literal Q has a valid one- or two-step inequality at lambda. Suppose T^h sigma >= c f and T f>=mu f, where c,mu>0 and f has fixed strict sign. Set c0=c*min(1,mu/lambda) for positive f, or c*max(1,mu/lambda) for negative f. Both h and h+1 base inequalities T^(h+i) sigma >= c0 lambda^i f follow in signed order. At i>=2, choose the valid step j in {1,2} at Q, apply the nonnegative operator T^j to the already proved inequality at i-j, and then apply the row inequality at Q. Therefore T^(h+i) sigma >= c0 lambda^i f for every i>=0. This permits an exact prefix at only t arrivals to anchor both parities.

The one-step row for a fixed literal visible predecessor has affine form C+D*a, where a is the first hidden hole (sentinel G=n-L if saturated). By the previously proved common-completion two-step geometry, the exact conditional minimum H(a) of its two-step row is obtained by the same quadratic-product endpoint rules while holding a fixed. If a released hidden oldest lies before a, minimize its release offset at 0 or a-1; otherwise use the feasible endpoint of the correction product according to its sign. If saturated, use the endpoint of the affine released-hole expression. Since the one-step row is constant at fixed a, the minimum of max over the two common rows equals

    min_a max(p*q*(C+D*a), q^2*H(a))/p^2,

where a ranges from 0 to hidden occupancy u, or only G in the saturated case. This is exact for mixed objective signs as well. In implementation, uniform two-step pass and uniform one-step pass are cheap sufficient tests, and only the remaining rows require enumeration over a. Frozen survivor/predecessor age insertions are canonical; scatter takes the minimum over every preimage. Updating by min(f, rounded R(f)) preserves the fixed anchor. Immutable disk snapshot provides cross-group one-step reads, so in-place two-step group updates do not mix old and new values.

This general stopping principle is related to A46's stopping work; the additions here are refinement lift, the conditional exact geometry repair, and an alternative exact prefix implementation. No priority claim is made for the general stopping principle.

## Exact classical prefix through monotone boundary schedules

Before the first t successful arrivals, there are no departures. Hidden arrivals evolve independently of visible arrivals, with the classical reversed parking gaps among hidden sites alone. A hidden trajectory records its occupied mask and leading occupied run a_i after each of i hidden arrivals (a_0=0). This run is nondecreasing. Count such trajectories by insertion DP: choose a hidden vacancy with weight next vacancy minus that vacancy (sentinel G), insert it, append the new leading run. The total weighted count of h hidden arrivals is (G-h+1)(G+1)^(h-1), with h=0 count 1.

Fix full chronological visibility bitmask S, with b visible and h=t-b hidden. At the j-th visible arrival, let k_j be the number of hidden arrivals preceding it. A trajectory determines schedule A=(a_{k_1},...,a_{k_b}). Let W_S(A) be the sum of weights of all hidden trajectories inducing A. For a fixed schedule, propagate visible parking weights V_A on the visible board by forward insertion, using sentinel L+A_j at the j-th arrival for the rightmost visible gap (interior gaps are ordinary visible gaps). The newest insertion map is well-defined because of Ferrers insertion consistency; the physical visible occupancy is retained exactly. The conditional visible outcome weight is thus counted with no robust minimum and no loss due to anonymous age labels. The literal t-arrival prefix functional is exactly

    E(f) = sum_b sum_A sum_S W_S(A) sum_(m,p) V_A(m,p) f(S,m,p).

The factorization follows from the bijective partition of every successful preference prefix by its chronological visibility, hidden parked positions, and visible parked positions. Hidden preference weights are independent of visible positions; visible weight depends on the hidden trajectory only via A. No stochastic independence assertion about successful prefixes is needed. The sign of f is immaterial.

A has b nondecreasing entries in [0,h], so there are at most binom(t,b) distinct schedules at b. A trie shares all common visible-DP prefixes. An ordinary terminal schedule and any prefix of it obey length + maximum entry <= t; total distinct schedule prefixes at most 2^t. Memory for the trie recursion is a single visible-mass array at each visited depth, plus the immutable full score board, rather than a hidden-mask-times-full-board product. Sum using 128-bit signed dot products; independently assert total mass E(1)=(n-t+1)(n+1)^(t-1).

For the t+1-arrival prefix, the first car departs only after the last park. If it is hidden, prepend one hidden arrival to the hidden trajectory; the remaining visibility bits encode the surviving queue. If it is visible at x, its initial classical weight is exactly 1 and x is forbidden in each subsequent visible vacancy set. Propagate the remaining visible labels from the empty survivor board, with x always excluded from gaps, and sum over x. Thus the exact odd prefix is obtained without ever needing a deletion map for an anonymous oldest age. Assert total mass (n-t)(n+1)^t. The implementation uses bounded integer packing and requires G<=15, G+4 min(G,t+1)<=63 and integer counts fitting 64 bits; the target n23,t10/11 satisfies these bounds.

## Evidence and reproduction

- Native [solver](../sims/parking_warm_stop_agent21.cpp), [stopping header](../sims/stopping21.hpp), [boundary-schedule header](../sims/boundary_schedule21.hpp). Blobs respectively 51778330af8e658bcacb0232b6f18107708f475f, c26bd9506fbb1c713e59b1da4a3db4679d4ed3e3, 137739cfa58dec4a6d5e805c0331f6218e9fad89.
- g++ -std=c++17 -O3 -march=native -fopenmp parking_warm_stop_agent21.cpp -o parking21.
- For each sign +/-1 run ORACLE=1 with configurations `8 4 5 2 1 4 2 3 sign 2 0 0 0 49 1`, `8 4 4 2 1 3 2 3 sign 2 0 0 0 49 1`, `9 5 7 2 1 4 2 4 sign 2 0 0 0 64 1`. All six pass local exact literal FIFO row minima, rates, monotone repair and lift, exact correlated stopping repairs, and literal enumeration of both prefix dot products (including saturated tails). 36,960 literal full queues in total.
- [Push-only CI run 49488036039](https://github.com/FlareZ123/sniper/actions/runs/49488036039), exact head 80dc55f93566fb516d8bc3702cf698a4defca541. Includes oracle and a distinct n23 upper refinement/repair attempt; queued when submitted. No positive run result assumed.

## Status

The archived n23 certificate still proves lengths 12..31 (and the inherited classical equalities before 12). No permanent n23 separation or complete conjecture increment yet. The method is a rigorous tool for improving both the signed-rate and finite-prefix sides; failure to obtain zero violations is only an inconclusive search, not evidence against the conjecture. The exact prefix is potentially expensive on a billion-cell board, so early anchors and the final stopping anchor should be selected deliberately.
