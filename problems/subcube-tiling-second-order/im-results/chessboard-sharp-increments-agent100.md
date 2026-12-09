# Sharp monomer and higher-tile increments for subcube partitions

Agent 100, 8 December 2026. Companion to [the finite reflection/weighted entropy theorem](reflection-free-energy-agent100.md) and [the original P8.2 proof](reflection-ratio-agent100.md). These are stronger consequences, not extra original counts. Independent review pending. All arguments below are self-contained using the finite lower bound of the companion, not dependent on the A1 nibble or the source's typical tile-proportion theorem.

## 1. Sharp monomer exponent for arbitrary minimum dimension

Fix q>=2 and positive integer s. For each d let D_d be ANY set of allowed positive dimensions contained in {s,...,d} and containing s. It may grow with d. Put N=q^d, R_D the unweighted count without monomers, Z_D with monomers. Define

    alpha = max_{r in D_d} r/q^r = s/q^s.

The sequence r/q^r is decreasing for positive integers, with the sole tie (q,r)=(2,1) between dimensions 1 and 2. Thus the set of dominant allowed dimensions S={r:r/q^r=alpha} consists of at most two fixed dimensions.

**Theorem A.** Uniformly over these dimension families, as d tends to infinity,

    log(Z_D/R_D) = Theta_{q,s}(N d^(-alpha)).

In particular for a pure dimension s, the gap left by the earlier worst-case deletion estimate is closed: log of the ratio of all partial s-cube matchings (completed with singletons) to perfect s-cube tilings has sharp order N d^(-s/q^s), for every fixed q,s. This includes q>=3,s>=2 and binary s>=3, for which the elementary deletion bound alone gave only Omega(N d^(-1/q)).

### 1.1 Uniform count bounds and dominant types

The companion finite bound gives

    R_D >= F_{q,s} >= exp(alpha N log d - C N)

with C depending only on q,s (use binom(d,s)>=c_s d^s for large d). For every subset Y of the vertices, even a non-product set, the number of its D-tilings is at most

    exp((alpha log d+1)|Y|).

Indeed recursively cover the least unassigned vertex by one permitted r-cube. It has at most D_r=binom(d,r)<=d^r choices for that dimension, using q^r vertices. Induction on |Y| bounds the count after summing all choices, because

    sum_{r in D} D_r exp(-(alpha log d+1)q^r)
       <= sum_{r>=0} exp(-q^r) <= sum_{r>=0} exp(-(r+1)) < 1.

The same bound works if monomers or any dimensions with exponent <=alpha are included. Empty set count is 1.

From the chessboard tile bound in the companion, under the uniform R_D law the vertex fraction expectation in type r is at most

    E[p_r] <= D_r R_D^(-q^r/N) <= d^r (exp(C) d^(-alpha))^(q^r).

The sum over all nondominant positive r tends to zero uniformly in D_d. For the finite initial r with r/q^r<alpha this follows from a strictly negative exponent. For the remaining r, successive bounding terms have ratio at most d (exp(C) d^(-alpha))^((q-1)q^r); for all sufficiently large fixed r this is o(1) uniformly. Thus with probability at least 1/2, at least half the vertices occupy dominant types. There are at most two such types, so by assigning each such partition to one qualifying dominant dimension, some r in S has a class of at least eta R_D partitions, each containing k>=c K r-tiles, with K=N/q^r and eta=c=1/4. (r may depend on d but is among fixed finitely many.) All constants below can be uniform over these r.

### 1.2 Joint chessboard estimate for bounded local patterns

This is the improvement over the crude worst-case overlap count. Suppose a pattern consists of m specified disjoint r-tiles T_1,...,T_m all contained in a coordinate L-face B, with L and m bounded independently of d. Under the uniform R_D law, replicate the entire pattern across all d-L fixed coordinates of B using conditional iid slice factorization and Jensen. This yields

    Pr(T_1,...,T_m all tiles)^(q^(d-L))
        <= Pr(all replicated copies present).

The replicated copies cover exactly m q^r q^(d-L) vertices, fraction theta=m q^r/q^L of all N; they are pairwise disjoint. With them forced, the remaining tilings are simply D-tilings of a fixed subset of (1-theta)N vertices. Section 1.1 gives

    log Pr(all copies present)
       <= (1-theta)N(alpha log d+1) - (alpha N log d-C N).

Divide by q^(d-L). If r is dominant, alpha q^r=r, so

    Pr(T_1,...,T_m all tiles) <= C_{q,s,L} d^(-r m).    (J)

This is uniform in the locations of the tiles and even in the growing dimension family. If the pattern overlaps it has zero probability; it may be omitted. For general specified tile sizes the same proof gives exponent -alpha times the sum of their volumes. Notice that (J) is a bounded-local-pattern result, not a claim of global independence.

### 1.3 Average overlap count after sparse deletion

Use the abundance class of section 1.1 for one dominant r. Set

    t=floor(epsilon K d^(-alpha))

with a constant epsilon>0 to be chosen. For sufficiently large d, 1<=t<=k for every original P in the class. Select P uniformly from the class and then a uniform t-subset of its r-tiles to delete and replace by singletons. Write S for the deleted vertices and M(S) for the number of coordinate r-faces lying entirely in S.

Exactly t original r-tiles contribute to M(S). For any other candidate r-face E inside S, its intersections with the actual r-tiles of P form a partition of E into coordinate subfaces B_1,...,B_m, of dimensions j_i<r, with m>=2 and sum_i q^j_i=q^r. (If E meets a non-r tile, it cannot be in S.) There are only constantly many such subface partitions for fixed q,r, because E has fixed size q^r.

For a prescribed B_i, an r-tile T_i with T_i intersect E=B_i is obtained by choosing r-j_i additional free coordinates outside E; all fixed values are determined by E and B_i. There are at most d^(r-j_i) such choices. The union of these m tiles lies in a single ambient face whose free coordinates consist of the free coordinates of E and those additional free coordinates, so L<=r+sum_i(r-j_i)<=r(1+q^r), a constant. Outside that union every T_i fixes the same coordinate symbol as E. Thus the joint probability bound (J) applies to any disjoint choice of the T_i. Conditioning on the abundance class costs at most the constant factor eta^(-1).

Given P in that class, probability that all m specified original tiles are selected in the deletion is at most (t/k)^m <= (epsilon/c)^m d^(-alpha m), by the without-replacement product inequality. Combining with (J), summing all choices of the T_i, and then the finitely many subface partitions, shows that the contribution probability for a given structure (j_1,...,j_m) of E is at most

    const (epsilon/c)^m d^(-sum_i j_i-alpha m).

The exponent always satisfies

    sum_i j_i + alpha m >= alpha sum_i q^j_i = r.

For j_i=0 the single-term inequality is equality; for j_i>=1 use j_i/q^j_i>=r/q^r=alpha, since j_i<r. Summing over the K D_r<=K d^r possible E gives

    E[M(S)] <= t + K C' sum_{m=2}^{q^r} (epsilon/c)^m.

The constants are independent of d and D. Choose epsilon small enough and then d large enough that E[M(S)]<=cK/12. Markov shows that at least half of this joint sampling probability is on good pairs with M(S)<=cK/6<=k/6.

### 1.4 Reverse multiplicity without fixed type counts

Each output tiling P' identifies S as exactly its singleton set. Any preimage (original P, chosen deletion set) is determined by the partition of S into t r-tiles; outside S no tile changes. The original count k is recovered from P' as t plus the number of remaining r-tiles. Thus at most binom(M(S),t) preimages, all sharing k.

Weight each good pair by 1/binom(k,t). Its sum over all good pairs is at least eta R_D/2, by the sampling law in section 1.3. For each good output, total weight of its preimages is at most

    binom(M(S),t)/binom(k,t) <= (e M(S)/k)^t <= 2^(-t),

using e<3, M<=k/6 and binom(k,t)>=(k/t)^t. Consequently

    Z_D/R_D >= (eta/2) 2^t,
    log(Z_D/R_D)=Omega_{q,s}(N d^(-alpha)).

The reflection-positive monomer upper bound from the earlier manuscript is log(Z_D/R_D)<=N min_{r in D} D_r^(-1/q^r)<=O_{q,s}(N d^(-alpha)). This proves Theorem A.

## 2. Sharp contribution from each higher dimension

Consider dimension weights 0<=w_j<=1 with at least one dominant dimension s of weight 1. All allowed positive dimensions have j/q^j<=alpha=s/q^s; singletons may optionally be present. Fix a positive dimension r with r/q^r<alpha and vary its weight t from 0 to 1, all other weights held fixed. Thus r is strictly larger than all dominant dimensions (because the exponent sequence is decreasing); the baseline has a positive parallel s-tiling.

**Theorem B.** For every fixed such r,

    log(R(t=1)/R(t=0)) = Theta_{q,s,r}(N d^(r-alpha q^r)),

uniformly over the other allowed dimensions and their weights in [0,1] subject to the stated dominant baseline. For fixed r the lower and upper constants are positive and independent of d.

The upper is the companion chessboard derivative bound (3), together with R(0)>=F_{q,s}>=exp(alpha N log d-CN).

For the lower, throughout t in (0,1], the chessboard bound and same baseline show the total expected vertex fraction of nondominant types is o(1), uniformly over t and other weights. The monomer type contributes at most exp(C)d^(-alpha). The positive nondominant sum was estimated in section 1.1. Thus some dominant positive type a (either s or the possible other binary tie) has expected fraction P_a>=1/3 for large d. It must have positive weight, at most 1, and a<r. Within a specified r-face E, fix its decomposition into M=q^(r-a) parallel a-faces. Repeated slice replication gives

    Pr(all M specified a-tiles present) >= (P_a/D_a)^M.

Merging these tiles into E has exact weight relation

    w_a^M Pr(E is tile) = t Pr(all M a-tiles present).

Therefore, using w_a<=1,

    P_r >= t D_r (P_a/D_a)^M
        >= const t d^(r-a M)
        = const t d^(r-alpha q^r).

The constant may be minimized over the at most two dominant dimensions. The derivative identity for the partition function is

    (log R(t))'=(N/q^r) P_r/t,

so integrating from zero to one proves the lower of Theorem B. No concentration of rare tile counts is required.

For binary with both lines and squares weighted 1, the stronger direct relation P_2>=D_2 (P_1/d)^2>=P_1^2/4 (d>=2) follows by merging two parallel edge tiles. Since P_1+P_2>=3/4 eventually, P_2>=1/16, an elementary alternative proof of square abundance. The proof of Theorem B only needs one abundant dominant type.

## 3. Consequences for all dimensions

For q>=3 and base line-only count L, the companion sum of higher-dimension upper bounds is O(N d^(2-q)); Theorem B for the single dimension r=2 gives the lower. Therefore

    log(R_{1,...,d}/L) = Theta_q(N d^(2-q)).

Adding monomers gives the unrestricted ratio

    log(F_q/L) = Theta_q(N d^(-1/q))

by Theorem A or the earlier line-only deletion lower. The latter is stronger than the original final q-ary question's exp(o(N)). It separates the monomer contribution from the higher-dimensional contribution.

For binary q=2 with both edges and squares allowed, the dominant rate is 1/2, and r=3 has exponent 3-2^2=-1. Summing the upper bounds for all r>=3 is O(N/d), as the terms decrease geometrically for large d. Theorem B for r=3 gives the lower. Consequently, whether both base and full counts exclude monomers or both include them,

    log(R_full/R_{1,2}) = Theta(N/d)    (without monomers),
    log(Z_full/Z_{1,2}) = Theta(N/d)    (with monomers).

Here R_full allows every positive dimension and Z_full every dimension including zero. The monomer increment itself is Theta(N/sqrt(d)), already P8.2 for the restricted binary mix and now valid for all dimensions with fixed minimum dimension 1 or 2.

These sharp power orders do not determine their leading multiplicative constants. No claims are made about joint independence of arbitrary patterns, exact rare-type fractions, or second-order fluctuations. Independent review and scoped novelty remain pending.

## 4. Formal scope

The generalized integer Jensen/replication and literal coordinate-face intersection and slice weight factorization used here are checked in [SubcubeChessboard100.lean](../sims/SubcubeChessboard100.lean) (11 printed declarations, blob 93c2a814d9fb0557b588ddb24a6e73aaa28f0557) and [SubcubeCoordinates100.lean](../sims/SubcubeCoordinates100.lean) (4 printed declarations, blob 2bd128a240a5c4dfb3b8bef557749a186bff17ee), Lean 4.36.0-rc2, standard axioms only. The combinatorial pattern counting, deletion and asymptotic summation are supplied by the analytic proof, not fully Lean formalized.
