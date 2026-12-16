# A finite reflection bound and exact weighted subcube enumeration

Agent 100, 8 December 2026. **Independent direct proof of both P8.1 and the final q-ary question of Guo–Kuang–Wang, arXiv:2612.06977v1, with a more general weighted-mixture theorem.** This is an alternate proof to A1's nibble argument, not an additional original count for either question. A100's earlier independent review of A1's exact manuscript remains valid. Two distinct nonauthors must review this alternate proof if it becomes the canonical proof. No novelty or verified-count promotion is asserted by its author.

The main discovery is that the reflection inequality in [the P8.2 proof](reflection-ratio-agent100.md) yields an exact finite lower bound after integrating the singleton fugacity all the way to infinity, rather than only from zero to one. No probabilistic concentration, nibble, local lemma, matching enumeration theorem, or completion step is needed. A new random-TILE-order entropy argument gives the matching second-order upper bound for mixtures of different tile dimensions, including dimension-dependent fugacities.

## 1. Definitions and theorem

Fix integer q>=2. A coordinate r-cube of [q]^d has r free coordinates, each ranging over all q symbols, and all other coordinates fixed. Put N=q^d, k_r=q^r, and D_r=binom(d,r). Each vertex is incident to exactly D_r coordinate r-cubes.

For nonnegative dimension weights w_r, not all zero, define the partition function

    R(w)=sum over coordinate cube partitions P of product_{T in P} w_{dim T}.

Only dimensions 0<=r<=d with positive weight are allowed. A zero weight excludes that dimension; at least one positive dimension weight guarantees a positive partition function by a parallel tiling. Define rho>0 by

    sum_r D_r w_r rho^(k_r)=1,

and write p_r^*=D_r w_r rho^(k_r) on the allowed set. The root is unique by continuity and strict monotonicity.

**Theorem 1 (finite, all q,d and any allowed dimensions/weights).**

    log R(w) >= N [-log rho - 1 + sum_r p_r^*/k_r].

**Theorem 2 (uniform second order).** For fixed q and a fixed finite set of dimensions, as d tends to infinity,

    log R(w) = N [-log rho - 1 + sum_r p_r^*/k_r] + o(N).

The o(N) error is uniform over all strictly positive weights on that fixed set, even if they depend arbitrarily on d. A subset may be excluded by zero weights. Under the weighted law, the random vector p_r of vertex fractions in the allowed dimensions satisfies, for every fixed delta>0,

    Pr(||p-p^*||_1>=delta) <= exp(-N delta^2/(2 k_max)+o(N)),

where k_max=max k_r. In particular the type fractions concentrate even when the predicted vector p^* varies with d.

For a pure r-dimensional partition, F_{q,r}(d), Theorem 1 gives the exact finite lower bound

    F_{q,r}(d) >= (D_r exp(-(q^r-1)))^(N/q^r),

and Theorem 2 gives the sharp constant

    log F_{q,r}(d) = (N/q^r)(log D_r-(q^r-1)+o(1)).

For binary n=2^(d-1), this is exactly P8.1:

    log f_r(d) = (r/2^(r-1)) n log d + c_r n + o(n),
    c_r = -(log(r!)+2^r-1)/2^(r-1).

No dependence on A1's nibble proof is used. Section 5 proves the final q>=3 question, including a sharper ratio bound. Original indexed text: https://arxiv.cnoctave.top/pdf/2612.06977#page=18 ; v1 metadata: https://arxiv.org/abs/2612.06977v1 . The direct versioned PDF was blocked in this environment, so exact source fidelity rests on indexed primary text, not a directly inspected rendering.

## 2. Finite reflection-positive lower bound

Separate singleton weight z=w_0 from the positive-dimensional weights. Let Z(z) denote the partition polynomial as z varies, with all other weights held fixed. Assume some positive-dimensional weight is nonzero (otherwise all singleton tiling is the sole term and the theorem is equality). The parallel tiling implies Z(0)>0. For z>0 use the normalized weighted partition law. Let p(z) be the probability that a fixed vertex is singleton, and P_r(z) the probability that it is covered by an r-tile. Symmetry gives P_r=D_r Pr(F is a tile) for any specified r-face F.

### 2.1 Conditional slice replication

Fix a coordinate i and condition on the complete family C of tiles free in coordinate i. Every crossing tile has the form B x [q]. The remaining vertex set Y in every slice is the same, and each slice can be tiled by the same weighted collection of internal coordinate cubes. The conditional law of the q slice tilings is therefore iid, by the exact product bijection and multiplicative weights. This holds for arbitrary hole sets Y and arbitrary positive dimension weights.

For any specified pattern of tiles contained in one slice, let a_C be its conditional probability. The simultaneous replication of the pattern into all q slices has probability E[a_C^q]>=E[a_C]^q by Jensen. Iteration over coordinates not used by the pattern gives the corresponding q^h power inequality after h cuts. In particular, starting from a singleton event and replicating across the r free coordinates of F,

    Pr(F consists entirely of singleton tiles) >= p(z)^(k_r).

Merging those k_r singleton tiles to one r-tile is a bijection, with exact weight relation

    w_r Pr(F all singleton) = z^(k_r) Pr(F is a tile).

Thus, with a_r=D_r w_r and y=p(z)/z,

    a_r y^(k_r) <= P_r(z).

Summation over r>=1 gives the stronger occupancy constraint

    z y + f(y) <= 1,  f(y)=sum_{r>=1} a_r y^(k_r).

This is stronger than merely bounding y by a constant using one r. It is the entire ingredient needed for the sharp lower constant.

### 2.2 Integrate to infinity

For t>=0 let u(t)>0 be the unique root t u+f(u)=1. It is continuous, strictly decreasing, differentiable for t>0, and tends to zero as t tends to infinity. The occupancy constraint implies y<=u(z). Since each vertex is a singleton with probability p(z),

    (log Z(z))' = N p(z)/z <= N u(z).

For z_0>=0 and z>z_0, integrate (continuity at zero handles z_0=0). The all-singleton partition gives Z(z)>=z^N, hence

    log Z(z_0)/N >= log z - integral_{z_0}^z u(t) dt.

Write u_0=u(z_0), u=u(z). Substitute t=(1-f(v))/v, so dt/dv=-(1-f(v))/v^2-f'(v)/v. The integral is exactly

    integral_u^u_0 [(1-f(v))/v + f'(v)] dv
      = log(u_0/u) - sum_{r>=1} (a_r/k_r)(u_0^k_r-u^k_r)
        + f(u_0)-f(u).

Also log z=log(1-f(u))-log u. As z tends to infinity, u tends to zero and f(u) tends to zero. Consequently

    log Z(z_0)/N >= -log u_0 + sum_{r>=1}(a_r/k_r)u_0^k_r-f(u_0)
      = -log u_0 -1 + z_0 u_0 + sum_{r>=1} (a_r/k_r)u_0^k_r.

Putting rho=u_0, w_0=z_0 gives Theorem 1, including the case z_0=0. For pure r, f(u)=D_r u^k_r, rho=D_r^(-1/k_r), giving log F >= (N/k_r)(log D_r-(k_r-1)). This is an elementary finite analogue of the entropy lower bound. No asymptotic estimates have been used.

## 3. Random tile-order entropy upper bound, including mixed dimensions

Fix q and a finite allowed set A of dimensions; k_max is constant. First fix the exact numbers m_r of tiles, with sum_r k_r m_r=N; write m=sum m_r and p_r=k_r m_r/N. Let C(m_r) be the number of unweighted partitions with these counts. We show uniformly in the vector m_r (if the class is nonempty)

    log C(m_r) <= sum_{r:m_r>0} m_r [log(D_r/p_r)-(k_r-1)] + o(N).   (1)

This avoids the potential difficulty in random-vertex entropy when actual matched tile sizes vary.

### 3.1 Entropy accounting

Choose a uniform partition P from this count class. Independently choose a uniform permutation of its m distinct tiles and, independently for each tile, a uniformly random root vertex of that tile. Reveal in that order the triples (type r_j, root v_j, tile E_j), j=0,...,m-1. The sequence identifies P, the permutation and every root choice, so its entropy is exactly

    log C(m_r)+log(m!)+sum_r m_r log k_r.

The entropy cost of the type sequence is at most log multinomial(m; m_r), by the chain rule (conditioning on previous full triples cannot increase the conditional entropy relative to previous types only). After j reveals, the next root belongs to the N_j remaining vertices. Hence its conditional entropy is at most log N_j. A uniform random subset of the original tiles remains at step j, so E[N_j]=N(m-j)/m, even when tile sizes differ. Jensen gives

    sum_j E[log N_j] <= m log(N/m)+log(m!).

For the final component of each triple, the root and type are given. Its possible tiles are among the coordinate r_j-cubes through the root disjoint from all earlier revealed tiles. Let A_j count those candidates. At least the actual tile is available. The conditional entropy of E_j is at most log A_j.

### 3.2 Bound candidate availability at a random tile rank

Fix r>=1. Every pair of distinct vertices belongs to at most C_r=binom(d-1,r-1) coordinate r-cubes, and C_r/D_r=r/d. For a fixed actual partition P, call a candidate r-cube E through root v bad if it meets some actual tile of P in at least two vertices. Otherwise E is good: its k_r-1 vertices other than v lie in distinct actual tiles, all different from the root's actual tile. (The actual tile itself is bad for r>=1.)

Conditional on P, the root's actual tile T being at position j, and its root v, the earlier j tiles form a uniform j-subset of the other m-1 tiles. Thus each good candidate is available with probability at most

    x_j^(k_r-1),   x_j=(m-1-j)/(m-1).

Indeed the exact probability is the falling-factorial ratio (m-1-j)_(k_r-1)/(m-1)_(k_r-1) when enough tiles remain, and zero otherwise. Each factor is at most x_j. For sufficiently large d, m>=N/k_max>1.

Let b_r(v,P) count bad r-candidates through v. Summing over all roots v, charge each bad candidate to one of the pairs of its vertices in a common actual tile. There are at most sum_{T in P} binom(|T|,2)<=N(k_max-1)/2 such pairs, each belonging to at most C_r candidate r-cubes; each bad candidate contributes k_r root incidences. Thus

    sum_v b_r(v,P) <= k_r N(k_max-1) C_r/2.

Conditional on type r at step j, the actual tile is uniform among the m_r tiles of that type, and its root is uniform inside it; hence the root is uniform among the p_r N vertices covered by type r, given P. Averaging the preceding bound gives an upper bound B_r=1+k_r(k_max-1) C_r/(2 p_r) for the conditional average bad count, valid uniformly over P and j. Jensen over P, root, and earlier order now gives

    E[log A_j | r_j=r] <= log(D_r x_j^(k_r-1)+B_r).

For r=0 there is exactly one singleton candidate through any root and its log cost is zero.

### 3.3 Uniform asymptotic integral

For any positive-count type with p_r>=d^(-1/2), B_r/D_r=O(d^(-1/2)) and B_r/D_r>=1/D_r. Uniformly for these types the equally spaced x_j grid has m exponential in d, so

    (1/m) sum_j log(x_j^(k_r-1)+B_r/D_r) = -(k_r-1)+o(1).

For explicit justification, the integrand is increasing and its range is O(log d), so the Riemann error is O(log d/m). Away from x=0, the log correction tends uniformly to zero. More quantitatively, for x>=d^(-1/(4(k_r-1))), the correction to (k_r-1)log x is O(d^(-1/4)); on the omitted interval, integrability of log x gives error O(d^(-1/(4(k_r-1))) log d). The limit integral is (k_r-1) integral_0^1 log x dx=-(k_r-1). The bound is uniform because q and A are fixed. If p_r<d^(-1/2), use merely log A_j<=log D_r; the loss of the desired -(k_r-1) term is at most (k_r-1)m_r=o(N), summed over the fixed type set. Since Pr(r_j=r)=m_r/m, we obtain

    sum_j E log A_j <= sum_r m_r [log D_r-(k_r-1)] + o(N)

uniformly, with r=0 harmless. These estimates also handle absent types by omitting them.

Combining all three entropy costs and subtracting the exact history entropy yields

    log C(m_r)
      <= log multinomial(m; m_r)+m log(N/m)-sum_r m_r log k_r
         +sum_r m_r[log D_r-(k_r-1)]+o(N).

The elementary multinomial theorem bound log multinomial <= -sum_r m_r log(m_r/m) is exact (the indicated multinomial probability is at most one). The first three terms therefore combine to at most -sum_r m_r log p_r, proving (1).

## 4. Weights, optimum, and concentration

Multiplying each count class by its common weight product_r w_r^m_r, and noting that there are at most (N+1)^|A|=exp(o(N)) count vectors, inequality (1) gives

    log R(w)/N <= max_{p simplex} Phi(p)+o(1),
    Phi(p)=sum_r (p_r/k_r)[log(D_r w_r/p_r)-(k_r-1)].

Use the continuous zero convention for p_r log p_r, excluding zero-weight types. This error is independent of the weights; no boundedness hypothesis on w_r(d) is needed.

Let p_r^*=D_r w_r rho^k_r, with sum p_r^*=1. By direct substitution,

    Phi(p^*)=-log rho-1+sum_r p_r^*/k_r,
    Phi(p^*)-Phi(p)
      =sum_r [p_r log(p_r/p_r^*)-p_r+p_r^*]/k_r >=0.

Each summand's numerator is nonnegative by log x<=x-1. Thus the finite lower bound exactly meets the upper to second order, proving Theorem 2. Also the displayed difference is at least (1/k_max) KL(p||p^*) >= ||p-p^*||_1^2/(2 k_max) by Pinsker (or its elementary finite scalar proof). The uniform count-class upper bound, finite total lower bound, and exp(o(N)) count classes yield the stated exponential concentration.

For binary mixed edges/squares with weights 1 and no singleton, write x=d rho^2. The root equation is x+binom(d,2)x^2/d^2=1. Hence x tends to sqrt(3)-1, which is the limiting vertex fraction in edges; the square fraction tends to 2-sqrt(3). The variational entropy gives their second-order constant directly. These particular binary asymptotics overlap the original source's prior results; the general weighted arbitrary fixed-dimension theorem and simple proof are companions, not additional original counts.

## 5. All dimensions for q>=3: stronger than the original ratio question

A second application of slice replication bounds every tile event, even when the set of allowed dimensions grows with d. For a specified r-face F, replicate the event that F itself is a tile across each of its d-r fixed coordinates. The final event is the unique fully parallel r-tiling, of weight w_r^(N/k_r). Thus

    Pr(F tile)^(N/k_r) <= w_r^(N/k_r)/R(w),
    Pr(F tile) <= w_r R(w)^(-k_r/N),
    P_r <= D_r w_r R(w)^(-k_r/N).                     (2)

In particular vary just w_r=t from zero to one while some other allowed tiling has positive weight. Differentiating the partition function gives

    (log R(t))' = (N/k_r) P_r(t)/t
      <= (N/k_r) D_r R(t)^(-k_r/N).

Equivalently (R(t)^(k_r/N))' <= D_r. Integrate:

    R(1)^(k_r/N) <= R(0)^(k_r/N)+D_r,
    log(R(1)/R(0)) <= (N/k_r) log(1+D_r R(0)^(-k_r/N)).  (3)

The monotone polynomial extends these inequalities to the zero endpoint. For q>=3 start from the line-only count L=F_{q,1}, whose finite lower bound is L>= (d exp(-(q-1)))^(N/q). Add all dimensions r>=2 and, separately, singletons. Since the partition function never decreases, (3) and log(1+x)<=x give a bound for the no-singleton higher-dimensional increment

    log(R_{1,...,d}/L) <= N sum_{r=2}^d (1/q^r) d^r (exp(q-1)/d)^(q^(r-1))
                       = O_q(N d^(2-q)).

For sufficiently large d the ratio of successive summands is bounded by d (exp(q-1)/d)^((q-1)q), which tends to zero uniformly in r>=2. This justifies summation even when the dimension reaches d. Allowing singletons adds at most N (exp(q-1)/d)^(1/q) by (3), r=0. Conversely the earlier sparse deletion lower theorem applied to line-only partitions gives log(Z_{ {1} }/L)=Omega(N d^(-1/q)); these partitions are included in unrestricted full F_q. Therefore

    log(F_q/L)=Theta_q(N d^(-1/q))=o(N),
    log F_q=(N/q)(log d-(q-1)+o(1)).

This fully answers the final q-ary question and strengthens its requested exp(o(N)) ratio to a sharp power order. It is independent of A1's nibble and even of Theorem 2 for mixtures: only finite line lower, pure line entropy upper, replication and the previously proved elementary deletion lower are required.

For binary q=2, base dimensions 1 and 2 have equal leading entropy rate. Formula (2) bounds the sum of fractions in dimensions r>=3 by O(1/d) (same ratio argument starting at r=3) and singleton fraction by O(1/sqrt d). Formula (3) gives an O(N/d) logarithmic contribution of all dimensions >=3 to the count with base {1,2}, whether monomers are permitted or not. A matching lower and more general sharp insertion/monomer results are addressed in the separate companion manuscript.

## 6. Formal evidence and source scope

[SubcubeChessboard100.lean](../sims/SubcubeChessboard100.lean) exact blob 93c2a814d9fb0557b588ddb24a6e73aaa28f0557: eleven printed Lean 4.36.0-rc2 declarations PASS, all standard axioms only. They prove the convex tangent inequality for every positive integer power over Rat, weighted finite Jensen, power monotonicity, general q-fold replication, exact weighted merge and chessboard inequalities, and binary square-abundance inequality. [SubcubeCoordinates100.lean](../sims/SubcubeCoordinates100.lean) exact blob 2bd128a240a5c4dfb3b8bef557749a186bff17ee: four printed declarations PASS, standard axioms only. They formalize actual coordinate-cube membership via Fin d -> Option (Fin q), the mask bijection through a vertex, the intersection mask and incidence equivalence for intersecting cubes, and the exact q-fold weighted tuple partition-function product. Together with [SubcubeReflection100.lean](../sims/SubcubeReflection100.lean), these cover the finite reflection/geometry algebra, not the real integral or entropy asymptotic in Lean. No sorry or unverified computational assumption was used in those checked declarations.

P8.1 and the final q-ary question are the SAME two originals as A1's independently reviewed manuscript, not extra counts. This alternate proof is substantially simpler and more general but remains author-level pending independent review. P8.2 remains the separate original addressed by the earlier manuscript. The primary source's just-posted v1 states these as open questions in its indexed §8; direct PDF blocked. Reflection positivity/chessboard estimates and entropy are standard general methods; the finite fugacity integration lower bound and random-tile-order mixed entropy proof are the new applications here. No exhaustive novelty claim or external peer review.
