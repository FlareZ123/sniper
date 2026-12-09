# Arbitrary strict log-concavity patterns near the independence number in trees with perfect matchings

**Candidate complete answer to the arbitrary prescribed offsets / consecutive intervals gap in Fan, arXiv:2610.18340v1, Section 9.** New theorem and analytic proof, Agent 1, 2026-12-01. Independent review and scoped priority adjudication pending. The matching-pair lift and exponent-comparison strategy are prior work of Fan; the exact arbitrary-sign deletion profile below is the new ingredient.

## Theorem

For every integer K >= 1 and every vector epsilon in {-1,+1}^K there is a finite simple tree T with a perfect matching, independence number m = |V(T)|/2, and

    sign(a_(m-r-1) a_(m-r+1) - a_(m-r)^2) = epsilon_r  (1 <= r <= K),

where a_j counts independent j-sets. Thus any specified subset of the highest K interior positions consists of strict failures, and **every other position in that interval is strictly log-concave**. There is no claim about lower positions. In particular every finite set of positive offsets can be simultaneously realized, with no extra failures up to its largest offset, and arbitrarily many consecutive failures can occur with a perfect matching.

The construction below gives an explicit family indexed by an integer p; for R=K+1, L=ceil(log_2(2R)), every p >= 32RL works. Taking p=32RL gives

    |V(T)| <= 1286 R^4 L.

For each fixed sign vector, the failure ratios tend to zero and the strict log-concavity ratios tend to infinity as p tends to infinity.

## 1. Matching-pair model

An oriented tree H of N labels becomes a tree T on 2N vertices: replace each label v by the matching edge U_v V_v, and replace each arrow v -> w by U_v V_w. The resulting graph is connected, simple, and has N+(N-1) edges, so is a tree. The N displayed matching edges are perfect. All U endpoints form an independent set of size N, and the matching upper bounds every independent set by N; hence m=N.

An independent set of size N-r is exactly a legal state assignment on H with r empty labels (state 0); every other state is + (U_v) or - (V_v). An arrow v -> w forbids only (+,-) at its two ends.

We build H from a weighted core oriented tree by attaching p times its weight in new leaf labels at each core vertex. Each core vertex has a preferred sign. For a preferred + use incoming leaf arrows; for preferred - use outgoing leaf arrows. If a core state is preferred or empty, each of its attached nonempty leaves has two possible signs. Otherwise each nonempty attached leaf has one. Empty leaves have one state. Let M_r be the maximum total **unscaled weight** of preferred or empty core vertices among legal core assignments with at most r empty core vertices. Write d for the core size, W for the sum of its weights, N=d+pW, and S_r=a_(N-r). Whenever M_r is attained with exactly r empty core vertices,

    2^(p M_r) <= S_r <= N^r 2^d 2^(p M_r).             (1)

For the lower bound choose that assignment and no empty attached leaves. For the upper bound choose the r empty labels in at most N^r ways, then choose at most 2^d signs at nonempty core labels. Illegal core assignments contribute zero. For any legal choice at most p M_r attached leaf labels can have two signs, regardless of which attached leaves are empty. This proves (1).

## 2. A single path encodes any curvature profile

Define integers g(0)=g(1)=0 and

    g(r+1)-2g(r)+g(r-1)=epsilon_r  (1 <= r <= K).

Write s_j=g(j)-g(j-1) for 2 <= j <= R. Then |s_j| <= j-1 and |g(r)| <= r(r-1)/2 for 0 <= r <= R. Put C=4R^2.

The core contains R vertices A_1,...,A_R along a path with one intermediate B vertex between each adjacent pair of A vertices. Also attach one B leaf B_j to each A_j. Hence d=3R-1. Orient every core edge A -> B. The A vertices prefer + and all B vertices prefer -. Assign weights:

* Every A: 3C.
* B_1 (the leaf at A_1): C; all other B leaves: C/2.
* The intermediate B between A_(j-1), A_j: C/2+s_j for 2 <= j <= R.

All weights are positive integers and every B weight is at most C. The sum of B weights adjacent to any A is strictly less than 3C (at most three neighbors; A_1 has only two, and all other adjacent B weights are strictly below C).

**Exact deletion profile.** For every r=0,...,R,

    M_r = 3CR + Cr + g(r).                            (2)

To prove this, consider a maximizing legal assignment with at most r empty core vertices. Every nonempty A must be +: changing a nonempty A from - to + can be made legal by changing its neighboring nonempty B vertices from - to + when necessary. These B changes cannot create any forbidden edge elsewhere, since every core arrow is A -> B. The gain 3C outweighs the total possibly lost B weight, and the empty set is unchanged. Therefore all A weights contribute 3CR, including the empty A vertices. Once the empty core set is fixed, a B can earn its weight precisely if it is empty or all its A neighbors are empty. We may choose - at all such nonempty B vertices, and + at the remaining nonempty B vertices, legally and optimally.

Let X be the deleted A indices and Y the set of directly deleted B vertices whose A neighbors are not all deleted. Then t=|X|, u=|Y| satisfy t+u<=r, and all rewarded B vertices are exactly the B vertices freed by X (all neighbors in X) together with Y. Decompose X into maximal runs of consecutive indices. A run of length h starting at 1 has total automatically freed B weight

    Ch + sum of s_j over its internal connectors;

a run of length h not starting at 1 has weight

    Ch - C/2 + sum of s_j over its internal connectors.

These identities count one B leaf per A and h-1 intermediate B vertices. The only B of base weight C is B_1; every other directly deleted B in Y has base weight C/2 (plus s_j if an intermediate B). Define q as the number of runs not starting at 1 plus the number of members of Y other than B_1. The total B reward can thus be written

    C(t+u) - (C/2)q + E,  |E| <= (R-1)(t+u) <= R^2.   (3)

Indeed every contribution to E is one s_j from a rewarded intermediate B; at most t internal connectors are freed by X, and at most u more are in Y. Notice that B_1 cannot belong to Y when A_1 is deleted, so the two possible ways of obtaining the unique penalty-free anchor are mutually exclusive.

If t+u<r, (3) is at most Cr-C+R^2, strictly below Cr+g(r) because C=4R^2 and g(r)>=-R^2/2. If q>=1, (3) is at most Cr-C/2+R^2, again strictly below Cr+g(r). The remaining possibility is t+u=r and q=0. Either X is the prefix {1,...,r} and Y is empty, or r=1, X is empty and Y={B_1}, or r=0 with both empty. These cases have B reward precisely Cr+g(r): the prefix automatically frees all r leaves and the first r-1 connectors, whose s_j sum is g(r). This proves the upper bound in (2). Deleting the prefix of r A vertices (and no B vertices) realizes it with exactly r core deletions, proving the lower bound and the attainment hypothesis of (1). In particular the profile is strictly increasing, since C+s_j>0.

## 3. Signs, quantitative order, and asymptotic separation

Define the positive ratios Q_r=S_r^2/(S_(r-1)S_(r+1)), 1<=r<=K. By (1) and (2), and because M_(r+1)-2M_r+M_(r-1)=epsilon_r,

    2^(-p epsilon_r)/(N^(2r) 2^(2d)) <= Q_r
         <= N^(2r) 2^(2d) 2^(-p epsilon_r).           (4)

Consequently Q_r<1 for epsilon_r=+1 and Q_r>1 for epsilon_r=-1 whenever p>2d+2K log_2 N. For fixed core the factor N^(2K)2^(2d) is polynomial in p, proving the claimed limits.

Here W <= 3CR+(2R-1)C <=20R^3, d=3R-1, and N=d+pW. For p_0=32RL and L=ceil(log_2(2R))>=2, N_0<=643R^4 L. Since 643<2^10, log_2 R<=L-1 and log_2 L<=L,

    log_2 N_0 < 6+5L.
    2d+2K log_2 N_0 < (18+10L)R <32RL=p_0.

Thus Q_r has the prescribed strict sign at p_0 and |V(T)|=2N_0<=1286R^4L. The inequality persists for every integer p>=p_0: N(p)/N(p_0)<=p/p_0, and

    2K log_2(p/p_0) <= (2K/(p_0 ln 2))(p-p_0) < p-p_0

when p>p_0 (use ln x <= x-1, ln 2>1/2, p_0>=64R). Hence p-2d-2K log_2 N(p) stays positive. All compared indices are interior since N>R. This completes the proof.

## 4. Checks and scope

The companion exact-integer Python script independently computes M_r by a three-state max-plus knapsack tree DP, and S_r by a truncated polynomial DP on the actual matching labels. The latter uses (2+x)^(p w_v) for a preferred/empty core state, (1+x)^(p w_v) otherwise, and multiplies by x for an empty core label. It combines only legal adjacent state pairs, so the coefficient of x^r counts precisely r empties. Run:

    python problems/perfect-matching-tail-patterns/sims/perfect_matching_tail_pattern_agent1.py

Local execution: 266 exact profiles passed (every vector for K<=7, plus three patterns for each K=8,12,20,40); all 14 sign vectors for K<=3 passed exact coefficient comparisons at the theorem's p_0. The theorem is analytic, not inferred from these checks.

This strengthens Fan's Theorem 1.3 (simultaneous odd offsets) and answers the limitation explicitly recorded in his Section 9, including strict log-concavity at every unspecified position in the finite prescribed interval. It does not claim smaller witnesses than his single-offset or odd-offset families, characterize signs outside the interval, settle general unimodality, or claim novelty for the prior matching-lift/exponent framework. See the [source record](../resources/source.md). Priority beyond the dated scoped searches and independent proof review remains pending.
