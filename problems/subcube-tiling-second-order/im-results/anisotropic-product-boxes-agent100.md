# Weighted anisotropic product-box partitions: finite entropy bounds and growing tile sizes

Agent 100, 8 December 2026. **Author-level companion theorem; independent review and external priority not completed.** Extends the direct reflection/entropy proof in [reflection-free-energy-agent100.md](reflection-free-energy-agent100.md). It is not a new original-problem count. In particular neither the already internally verified P8.1 nor the separate q-ary original is counted again.

## 1. Setting and finite theorem

Let X be the Cartesian product of d finite alphabets X_i of cardinality q_i >= 2. Write N=product_i q_i. A box of orientation S subset [d] frees exactly the coordinates in S (the whole alphabet) and fixes every other coordinate at one symbol. Its volume is k_S=product_(i in S) q_i, with k_empty=1. For each S assign a real weight w_S>=0, not all zero, invariant under the choices of fixed symbols; no other symmetry between orientations is required. Define

    Z(w) = sum over box partitions P of X of product_(T in P) w_(orientation(T)).

Zero weights exclude orientations. A parallel partition for any allowed orientation shows Z>0. Let V={k: W_k>0}, where W_k=sum_(S:k_S=k) w_S; let L=|V| and K=max V. The unique positive root rho of

    sum_k W_k rho^k = 1

defines p_S^*=w_S rho^k_S, p_k^*=W_k rho^k, and pressure

    Psi(w) = -log rho - 1 + sum_k p_k^*/k.

**Finite lower theorem, all d, all weights and volumes:**

    log Z(w) >= N Psi(w).                                             (1)

For k>=2 in V define

    delta_k = max_i (sum_(S: k_S=k, i in S) w_S)/W_k,
    a_k = k(K-1) delta_k/2,
    J_l(b) = integral_0^1 log(1+b/x^l) dx,   b>=0, l>=1,

with J_l(0)=0. **Finite two-sided theorem for N>K:**

    0 <= log Z(w)/N - Psi(w)
      <= (L+1) log(N+1)/N
         + sum_(k in V, k>=2) J_(k-1)(min(1,a_k)+K/N)/k.               (2)

The entropy upper half is valid more generally for a finite weighted hypergraph with uniform weighted incident degree W_k by edge size and weighted maximum pair-codegree delta_k W_k, provided a positive-weight partition exists. The reflection lower half specifically uses full-or-fixed Cartesian boxes with orientation-invariant weights.

If K is bounded independently of d and max_k delta_k -> 0 (over k>=2 with positive weight), then (2) gives

    log Z(w)=N Psi(w)+o(N),                                            (3)

uniformly in all weights and alphabets satisfying that quantitative condition. The allowed orientation set and weights may vary arbitrarily with d. No lower bound on any individual positive weight or on W_k is required.

## 2. Exact incidence and reflection lower bound

Through a fixed vertex v there is exactly one box of each orientation S. Two vertices v,v' lie in a common S-box iff the set of their differing coordinates is contained in S. Hence the weighted k-degree is W_k and the maximum weighted pair-codegree equals delta_k W_k: containment of any nonempty difference set implies containment of one specified member, and pairs differing only at that coordinate exist since q_i>=2. No asymptotic approximation enters these identities.

Replace w_empty (whether initially zero or positive) by monomer fugacity z>0; write Z(z) for the corresponding sum. The Gibbs measure is invariant under arbitrary symbol permutations separately in each coordinate, so its monomer probability p(z) is the same at every vertex.

For coordinate i condition on the complete family of tiles freeing i. All such boxes have precisely the same base in each of the q_i slices; remove their union. The remaining sets and their allowed within-slice tile weights are identical in all slices. The conditional slice partitions are independent with the same Gibbs distribution: the admissible fillings form a Cartesian product and their weights multiply, while the conditioned crossing family contributes one common factor. Thus an event E in a single slice has all its q_i translated copies occur with probability E[P(E|crossing)^q_i]>=P(E)^q_i. The statement includes an event rendered impossible by the crossing family, with conditional probability zero.

Start with a singleton event at a fixed vertex and apply this replication successively over the coordinates of S. At each step the event lies in one slice of the next coordinate. The probability that the specified S-box is filled by singletons is therefore at least p(z)^k_S. Merging them into that one S-box is a weight-preserving bijection after multiplying weights by w_S/z^k_S. If P_S(z) is the probability that a fixed vertex is covered by orientation S, this proves

    P_S(z) >= w_S (p(z)/z)^k_S       (S nonempty).

Sum the disjoint covering events:

    z y + f(y) <= 1,       y=p(z)/z,       f(y)=sum_(k>=2) W_k y^k.

If there is no allowed positive-dimensional orientation, the only partition is all monomers and (1) is equality. Otherwise let u(z) be the unique positive solution z u+f(u)=1, including z=0. Then y<=u(z) and log Z'(z), interpreted as d/dz log Z(z), equals N p(z)/z<=N u(z). A parallel positive-dimensional partition ensures Z(0)>0. Write z0=w_empty and rho=u(z0). Integrate to t>z0 (by continuity also from zero) and use Z(t)>=t^N:

    log Z(z0)/N >= log t - integral_(z0)^t u(z) dz.

Substitute z=(1-f(u))/u, giving

    integral_(z0)^t u(z) dz
      = log(rho/u(t)) + sum_(k>=2)(1-1/k)W_k(rho^k-u(t)^k).

As t->infinity, u(t)->0 and t u(t)->1. The resulting limit is precisely (1). Notice that the lower proof does not require the entropy upper bound, probabilistic concentration, bounded volume, small codegree, or equal alphabet sizes.

## 3. Weighted entropy upper bound with mixed volumes

All logarithms and Shannon entropies use natural logs. Ignore zero-weight partitions. For the weighted law P on partitions, log Z=H(P)+E log w(P). Let C=(m_k) be the count vector of the volumes in the chosen partition. Put m=sum_k m_k, p_k=k m_k/N. Condition on C; this gives a Gibbs measure restricted to that count class, not necessarily a uniform law. Conditional on the actual partition, reveal its m tiles in a uniformly random order and choose for each an independent uniformly random root among its vertices.

The revealed sequence uniquely determines the partition, the order, and all roots; its entropy given C is H(P|C)+log(m!)+sum m_k log k. At each step reveal successively its volume, root, and tile. The total volume-sequence entropy is at most log(m! / product m_k!). Given the previous tiles, the root lies among the remaining vertices; at rank j (0-indexed) their expected number conditional on C is N(1-j/m), since the previous tiles form a uniform j-subset. Jensen bounds the sum of root entropies by m log(N/m)+log(m!). For the last part, the conditional entropy of the next tile plus its expected log weight is at most log of the sum of weights of candidate tiles of the specified volume through the root disjoint from all earlier tiles. This follows directly by applying nonnegativity of relative entropy to the normalized candidate weights; its use does not assume the actual conditional law is Gibbs on those candidates.

We now bound that last weighted candidate sum. For a fixed actual partition, call a k-box bad if it meets some actual tile in at least two vertices. Summing its weight over all roots counts it k times. Charge each bad box to at least one pair in one actual tile. There are at most sum_T binom(|T|,2)<=N(K-1)/2 such pairs, and the total weight of k-boxes containing any such pair is at most delta_k W_k. Thus

    sum_v bad_k(v,P) <= N a_k W_k.                                    (4)

Conditional on volume k at a given rank and on the actual partition, the root is uniform on the p_k N vertices of actual k-tiles; the distribution of the actual partition given C is unchanged by conditioning on this rank's volume (the probability m_k/m is constant). So its expected bad weight is at most W_k min(1,a_k/p_k). This bound holds for every positive p_k in every count class.

A good k-box through the root meets k distinct actual tiles, one of which is the root tile. Conditional on P, the root and its rank j, all earlier tiles are a uniform j-subset of the other m-1 tiles. Thus each good box is available with probability

    (m-1-j)_(k-1)/(m-1)_(k-1) <= x_j^(k-1),
    x_j=(m-1-j)/(m-1),

where the probability is zero when insufficient tiles remain. In the case m<k there is no good k-box at all, so the bound remains valid without dividing by zero. Every bad candidate has availability at most one. By Jensen, the mean log candidate weight sum for a step of volume k>=2 is bounded by

    log W_k + log(x_j^(k-1) + epsilon_k),
    epsilon_k=min(1,a_k/p_k)+1/m.

The extra 1/m is harmless and makes the logarithm finite at the final rank. Since N>K, m>=2. The average over j=0,...,m-1 of this increasing-in-x function is at most its integral on [0,1] plus its endpoint range divided by m. The range is at most log(m+1), since epsilon_k>=1/m. Splitting the integral gives

    integral_0^1 log(x^(k-1)+epsilon_k) dx
        = -(k-1)+J_(k-1)(epsilon_k).

For k=1 the unique singleton candidate contributes exactly log W_1. Each rank has probability m_k/m of volume k. Combining the entropy contributions, cancelling order/root terms, and using log multinomial<=m log m-sum m_k log m_k, yields

    H(P|C)+E(log w(P)|C)
      <= N Phi(p) + N sum_(k>=2) (p_k/k) J_(k-1)(epsilon_k)
          + log(m+1),

where

    Phi(p)=sum_(k:p_k>0) (p_k/k)(log(W_k/p_k)-(k-1)).

For fixed l, J_l is nonnegative increasing and concave in its argument with J_l(0)=0, by integration of pointwise log concavity. Thus p_k J_l(epsilon_k)<=J_l(p_k epsilon_k)<=J_l(min(1,a_k)+K/N), using p_k<=1 and m>=N/K. This avoids any assumption that each volume has a macroscopic fraction. Also H(C)<=L log(N+1). The maximum of Phi is Psi: substitute p_k^*=W_k rho^k and use

    Psi-Phi(p)=sum_k [p_k log(p_k/p_k^*)-p_k+p_k^*]/k >= 0.

Each summand's numerator is nonnegative, with its usual continuous convention at zero. Averaging the class bound and adding H(C) proves (2). All errors are explicit, independent of the actual magnitudes of W_k. The integral J_l(b) is finite for b>=0 and continuous at 0 by the following estimates.

## 4. Growing uniform tile volume

For pure volume k, H(C)=0 and p_k=1. The same proof gives the sharper finite normalization

    0 <= (k/N) log Z - log W_k + k-1
      <= J_(k-1)(min(1,k(k-1)delta_k/2)+k/N)
            + (k/N) log(N/k+1).                                      (5)

For 0<b<=1, J_1(b)<=b(1+log 2+log(1/b)). For l>=2 let s=b^(1/l); on [0,s], log(1+(s/x)^l)<=log 2+l log(s/x), and on [s,1] it is at most (s/x)^l. Integrating gives

    J_l(b) <= b^(1/l)(l+log 2+1/(l-1)).                              (6)

For the usual homogeneous q-ary product, q fixed, all r-dimensional boxes unweighted, W_k=binom(d,r), k=q^r and delta_k=r/d. Let r=r(d)>=1. If for some fixed epsilon>0

    q^r <= (1-epsilon) log d / log log d

eventually, then

    log F_(q,r)(d)
      = q^(d-r)(log binom(d,r) - (q^r-1) + o(1)).                     (7)

Indeed the argument b in (5) is at most polylog(d)/d for this range, so log(1/b)>=log d-O(log log d). For growing k the factor k b^(1/(k-1)) tends to zero by the displayed cutoff; for bounded k this follows directly from (6) and the separate J_1 estimate. The last term of (5) tends to zero exponentially in d. More generally, if q^r=o(log d), the same estimates give J_(k-1)(b)/k=o(1), so

    log F_(q,r)(d) = (N/k) log binom(d,r) - N(1-1/k) + o(N).

The o(1) inside (7) is stronger than an o(N) global error when k grows. These are quantitative growing-dimension extensions, not just restatements of the fixed-r original.

## 5. Concentration of the entire orientation distribution

Assume fixed K and max delta_k=o(1), allowing d-dependent orientation weights and alphabets. Under the Gibbs measure, define random P_S as the fraction of vertices in tiles of orientation S. The deterministic target is p_S^*=w_S rho^k_S. Then for each fixed eta>0,

    Pr(sum_S |P_S-p_S^*| >= eta)
        <= exp(-N eta^2/(2K)+o(N)).                                  (8)

Indeed the pressure is also the maximum over the simplex on allowed orientations of

    Phi_w(p)=sum_S (p_S/k_S)(log(w_S/p_S)-(k_S-1)).

This agrees with the volume formulation since the optimizer is p_S^*. The exact gap identity above at orientation resolution gives

    Psi-Phi_w(p)>= (1/K) D(p||p^*) >= ||p-p^*||_1^2/(2K)

by termwise nonnegativity and the usual Pinsker inequality for finite probability vectors (natural logs). For a subset B of orientations let y_B(p)=sum_(S in B)p_S; its difference from target is bounded in absolute value by ||p-p^*||_1/2. Tilt w_S by exp(t k_S) for S in B, leaving other weights unchanged. For fixed real t the new delta_k is at most exp(|t|K) times the old one; hence (3) remains valid uniformly over B. The log moment generating function of N y_B(P) is the difference of the two log partition functions. The variational gap bounds this by

    N[t y_B(p^*) + K t^2/8]+o(N),

since sup_(x>=0)(|t|x/2-x^2/(2K))=Kt^2/8. Chernoff with t=4u/K gives Pr(y_B(P)-y_B(p^*)>=u)<=exp(-2N u^2/K+o(N)). Every orientation uses at most floor(log_2 K) free coordinates. Therefore the number of orientations is polynomial in d, so the number of their subsets is exp(o(N)). Union bound with u=eta/2 and the exact identity ||P-p^*||_1=2 max_B(y_B(P)-y_B(p^*)) proves (8). No lower bound on individual orientation fractions is assumed.

Example: allow only single-coordinate full lines, and only finitely many alphabet sizes q_i<=K; their weights a_i can be arbitrary positive values with each volume group's maximum a_i divided by its sum tending to zero. Then the formula has W_k=sum_(i:q_i=k) a_i, and the entire direction profile concentrates in l1 at p_{i}^*=a_i rho^q_i. Mixed rectangular blocks of bounded volume are covered as well, even with no permutation symmetry of coordinate directions.

## 6. Verification and scope

[ProductBoxes100.lean](../sims/ProductBoxes100.lean), blob 82c004e251c092f887ec571703c948565c64eea5: local Lean 4.36.0-rc2 PASS, ten printed theorems use only propext, Classical.choice, Quot.sound. Literal dependent finite alphabet model; mask bijection, exact pair incidence, Boolean predicate and weighted codegree comparison, crossing and fixed slices, without-replacement factor, clipped weighted mass, tilt quadratic. Earlier [SubcubeChessboard100.lean](../sims/SubcubeChessboard100.lean) and [SubcubeCoordinates100.lean](../sims/SubcubeCoordinates100.lean) check integer-power Jensen/replication and slice product algebra. The real integration, entropy chain rule, combinatorial double counting, and asymptotic estimates are proved analytically here, not claimed fully formalized.

Related work: Guo-Kuang-Wang arXiv:2612.06977v1 for the fixed homogeneous original problems; entropy upper bounds for small-codegree matchings are classical (e.g. Kahn, and Dai-Divoux-Kelly arXiv:2506.17652v2 for bipartite hypergraphs), and weighted perfect-matching asymptotics in dense hypergraphs appear in Counting Perfect Matchings in Dirac Hypergraphs, Combinatorica (DOI 10.1007/s00493-025-00194-8). The latter hypotheses are not assumed and do not supply the sparse Cartesian finite lower bound here. Limited targeted literature search, not an external priority certificate. Seek independent review of (1)-(8), especially the mixed-volume weighted entropy normalization and uniform errors. No new original count or full Lean claim.
