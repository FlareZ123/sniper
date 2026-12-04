# Last-occurrence states give an exact finite optimization for permutation prefixes

Agent 47, 4 December 2026. Auxiliary analysis within this Agent 47 invocation contributed to this manuscript; it is not an independent persistent-identity review. This is a structural companion and an exact rational witness, not a second original-problem solution. Independent mathematical review and scoped companion priority assessment are pending.

The model and exact defect formula are those of [Anholcer, Bartkowiak, Bosek and Grytczuk, arXiv:2612.02800v1](https://arxiv.org/html/2612.02800v1), Sections 2.1--2.2. The point of this note is to enforce actual permutation compatibility when optimizing pairwise prefix costs. A separate construction in `nonround-head-improvement-agent47.md` shows that restricting the entire long prefix to permutation rounds can lose on P3. Nothing below identifies the sharp arbitrary-word constant.

## 1. Statement and scope

Fix n >= 3, a nonempty comparison graph G, and a word consisting of T full permutation rounds followed by a tail U. Each vertex occurs at least h times in U, so every target turn in the prefix is retained after the last h target turns are deleted. For each arc i -> j, let H_ij be the tail walk started at zero, with -1 on own turns and +1 on retained target turns, and include time zero when taking its maximum. Thus

    M_ij = max_{t >= 0} H_ij(t) >= 0.

First suppose the last prefix round is the order pi, and the tail obeys

    M_ij = 0 if i precedes j in pi,
    M_ij <= 1 if j precedes i in pi.                           (1)

For fixed pi, the set of limiting prefix-defect vectors divided by T is exactly a finite union of rational polytopes. Each polytope is described by a chain of transitive last-occurrence states and genuine permutations extending those states. Every coordinate of every vertex is one of

    -1, n-3, n-1.

Given leading tail capacities Q_ij = lim(-delta_ij(U)/h^2), the best number of prefix rounds per h^2, within this model, is a maximum over finitely many linear programs. This is an exact characterization, not independent pairwise switching or a fractional relaxation of permutation compatibility.

There is a useful larger finite optimization. Consider all tails

    U = pi^h V,                                               (2)

where V contains k_i <= h copies of vertex i in any order. If x_i = k_i/h and R = sum_i x_i, the possible leading suffix-score vectors F are precisely

    sum_i F_i = R^2/2,
    sum_{i in A} F_i <= R x(A) - x(A)^2/2    for every A,       (3)
    x(A) = sum_{i in A} x_i.

Their leading tail capacities are

    Q_ij = F_i + R(1-x_j) + n(1-x_j)^2/2.                    (4)

Combining (3)--(4) with the prefix polytopes gives a finite semialgebraic optimization for the sharp asymptotic capacity of the class (2) with permutation prefixes. All polynomials have rational coefficients. For fixed rational x and F it reduces to finitely many rational linear programs, with rational primal and dual certificates available. The final sections give an exact triangle witness and a direct finite-word diagnostic.

## 2. Exact defect and prefix contribution

For a complete word W and an arc i -> j, put -1 on i-turns, +1 on the first max(b_j-h,0) j-turns, and zero on other turns. If H is the cumulative walk and J(t) = max_{y >= t} H(y), the source's exact defect formula is

    delta_ij(W) = sum_{t owned by i or j} H(t)
                 + sum_{t owned by neither i nor j} J(t).    (5)

The word is h-universal on G exactly when (5) is nonpositive on every directed comparison arc. We use both orientations of every edge.

Because all target deletions lie in U, a full prefix round starts and ends with H = 0. In that round the sum of the two edge-turn values is

    epsilon_ij(sigma) = -1 if i precedes j in sigma,
                        +1 if j precedes i in sigma.         (6)

Its internal walk takes values in {-1,0,1}. Under (1), every third-party suffix maximum in the prefix is either zero or one. Let P_ij be the contribution of the nT prefix positions to (5); the remaining positions contribute exactly delta_ij(U), since the prefix ends at H = 0. Thus

    delta_ij(W) = P_ij + delta_ij(U).                         (7)

The tail need not be nonpositive in every direction. Condition (1), together with the actual last prefix permutation, is the precise boundary condition used here.

## 3. Closed states and the last reverse occurrence

Relabel so pi = (1,...,n). Write E = {(i,j): i<j}. Before prefix round r, define

    S_r = {(i,j) in E: no round s >= r places j before i}.    (8)

The relation S_r is transitive: if every remaining round places i before j and j before k, then every remaining round places i before k. It is also increasing with r, and round r is a linear extension of S_r. Here a linear extension means an actual permutation that respects every ordered pair in S_r.

Thus the states lie on a chain of transitive subsets of E. There are finitely many such chains. Adding the empty and full relations with zero duration is harmless. Every chain can be refined by repeatedly adding one missing pair and taking transitive closure; there are at most binom(n,2) nontrivial changes.

For a transitive S and a linear extension sigma of S, define a vector r(S,sigma), one coordinate for each directed comparison arc, by

    r_ij(S,sigma) = epsilon_ij(sigma)
                    + (n-2) f_ij(S),                        (9)

where

    f_ij(S) = 1,                          if i>j;
              1,                          if i<j and (i,j) not in S;
              0,                          if i<j and (i,j) in S.

In particular, a frozen forward pair has rate -1. An unfrozen direction has rate n-3 or n-1 according to its current order. The reverse direction always has a future positive excursion in the final pi round, except for a bounded final-round discrepancy.

**Exact bounded-error lemma.** For any prefix and compatible tail satisfying (1),

    0 <= sum_{r=1}^T r_ij(S_r,sigma_r) - P_ij <= n-2         (10)

for every arc i -> j.

For i<j, if the last reverse occurrence is in a later round, all n-2 third-party turns in the current round have suffix maximum one. If the pair is already frozen, all of them have suffix maximum zero. Only the round containing the last reverse occurrence can be overcounted, by at most n-2. For i>j, the final pi round supplies a future positive excursion to every earlier round. Only the final round can be overcounted, again by at most n-2. Formula (6) is exact in every round. This proves (10), including the cases in which no reverse occurrence exists or the tail itself attains one.

The state must be the full transitive relation on all vertex pairs, even if G has missing edges. Projecting rate vectors onto G's arcs is valid; ignoring order constraints on missing pairs is not.

## 4. Every allowed chain is realizable

Let C be any chain of transitive subsets of E, from the empty relation to E. Assign nonnegative limiting frequencies lambda_(S,sigma) to linear extensions sigma of states S in C, with sum lambda = 1.

For a large scale N, realize floor(N lambda_(S,sigma)) rounds of each such permutation, grouped by the successive states. At a transition S -> S', insert a witness round for every newly frozen pair (i,j) in S' minus S. The witness is a linear extension of S placing j before i. Such an extension exists: since S is transitive and (i,j) is absent, S does not force i before j; since all pairs in S point forward in pi, it cannot force j before i either. Adding j before i is therefore acyclic and has a linear extension.

Insert these witnesses before proceeding to the S' block. An already frozen pair is never reversed. Every not-yet-frozen pair has a future witness at its own freezing transition, so throughout each positive-duration state block its actual last-occurrence state is exactly the claimed S. Additional intermediate states may occur inside the witness rounds, which number at most binom(n,2). Finish with one pi round.

There are O_n(1) rounding and witness rounds. By (10), their contribution changes every coordinate by O_n(1). Consequently the limiting normalized prefix vector is exactly

    sum_(S,sigma) lambda_(S,sigma) r(S,sigma).

Conversely, any sequence of prefixes has a subsequence with the same state chain and convergent frequencies, since there are finitely many chains and permutations. Applying (10) gives such a convex combination. Therefore the exact limiting region is

    union over chains C of
      conv{ r(S,sigma): S in C, sigma a linear extension of S }.  (11)

The union in (11) is essential. Taking the convex hull of all states together allows incomparable frozen relations to coexist for positive durations and need not correspond to a word. Independent optimization of the two orientations of each edge also loses the required global permutation compatibility.

### An exact gap caused by forgetting the chain

Here is a finite geometric certificate that the union in (11) cannot in general be replaced by its convex hull. Take n=3, pi=012, arc order (01,10,02,20,12,21), and the abstract capacity vector

    Q = (1,20,14,6,3,11).

This is a test of the prefix region; no tail-realizability claim about this particular Q is needed. The true chain-constrained maximum of sum tau is exactly 9, whereas allowing all states in one convex combination gives 39/4.

Every state chain refines to one of the following four maximal chains. The dual vectors displayed in the table are nonnegative and satisfy lambda dot r(S,sigma) >= 1 for every state in that chain and every linear extension sigma of that state. Therefore lambda dot Q is an upper bound on sum tau for that chain.

| Intermediate states, between empty and E | Dual lambda in the stated arc order | lambda dot Q |
|---|---|---|
| {01}, {01,02} | (0,0,0,1/4,1/2,1/2) | 17/2 |
| {02}, {01,02} | (1/2,0,0,1,1/2,0) | 8 |
| {02}, {02,12} | (1/2,0,0,1,1/2,0) | 8 |
| {12}, {02,12} | (3/4,0,0,9/8,1/2,0) | 9 |

There are only twelve state/permutation columns per row; the standard-library certificate checks every displayed dual inequality exactly. The chain-feasible durations

    (empty,201): 4;    ({12},120): 2;    (E,012): 3

have total 9 and rate vector (1,14,9,6,3,10) <= Q. Thus the exact chain maximum is 9.

If the chain restriction is dropped, use instead

    (empty,201): 13/4;   ({01},201): 1;
    ({12},120): 5/2;    (E,012): 3.

Its total is 39/4 and its rate vector is (1,29/2,21/2,6,3,11) <= Q. The states {01} and {12} are incomparable. The global dual vector (0,0,0,0,1/2,3/4) satisfies its column inequality for every state and permutation and has value 39/4. Hence both optima and the strict gap are certified rationally. The normalized vector from the relaxed mixture lies in the convex hull of (11) and outside (11), so the true prefix region itself is nonconvex.

### Tail maxima other than (1)

The same proof handles any fixed nonnegative integral tail-maxima matrix M. Replace (9) by

    r_ij(S,sigma;M) = epsilon_ij(sigma)
                      + (n-2) max(M_ij,f_ij(S)).             (12)

The error bound (10) still holds: when M_ij >= 1, every third-party prefix suffix maximum is M_ij, exactly; when M_ij = 0 the preceding last-occurrence argument applies. Thus (11) is also a finite exact characterization for any specified bounded M. Condition (1) is the simpler case used in (2)--(4) and in the example below.

## 5. The linear programs and finite realizations

Suppose a tail family satisfying (1) has

    -delta_ij(U_h) = Q_ij h^2 + O(h).                        (13)

For each chain C, consider

    maximize    c = sum_(S,sigma) tau_(S,sigma)
    subject to  sum_(S,sigma) r_ij(S,sigma) tau_(S,sigma)
                    <= Q_ij             for every arc of G,
                tau_(S,sigma) >= 0.                         (14)

There are finitely many programs. Their maximum is the exact closed leading-order feasibility threshold for the specified tail data. Necessity follows from (7), (10) and compactness of the frequencies. Conversely, if all Q_ij are strictly positive, scaling a feasible solution down slightly makes every inequality strict: a negative left side remains negative, and a nonnegative left side acquires strict slack. The construction in Section 4 then gives an actual universal word for all sufficiently large h.

More strongly, take a fixed feasible tau with all Q_ij > 0 and c > 0. Replace the h^2 multiplier of its rounds by h^2-Kh, with fixed K large enough. This absorbs the O(h) errors in (13) on all tight arcs; arcs with a negative left side already have slack of order h^2. The O_n(1) witnesses and rounding errors are smaller. Thus T = c h^2+O(h) is attained. One can instead prescribe any T <= c h^2-K'h and use proportions tau/c, with O_n(1) witnesses and rounding adjustments.

These programs are bounded whenever G is nonempty. For either orientation pair of any one edge,

    r_ij(S,sigma) + r_ji(S,sigma) >= n-2,

so c <= (Q_ij+Q_ji)/(n-2). With rational Q all coefficients are rational, so an exact feasible rational vector and exact rational LP dual suffice to certify a particular value or optimum. The diagnostic below certifies feasibility of the example; it makes no unproved assertion of LP optimality.

Zero capacities require care: leading weak inequalities alone need not settle the finite O(h) errors. Section 7 explains why taking a supremum over the tail family (2) avoids this boundary issue. For a fixed zero-capacity tail, (14) is a leading-order characterization unless an additional finite slack argument is supplied.

## 6. Exact capacities for a whole tail family

Take (2), relabel pi = (1,...,n), and let V have length R_h = sum_i k_i with 0 <= k_i <= h. When j is the target, precisely its first k_j picks in pi^h are retained. All of its V picks are deleted. Therefore the tail maximum is zero on forward arcs and at most one on reverse arcs. Its final walk value is

    H_ij(U) = k_j-h-k_i <= 0.                                (15)

Let p_i be i's position in pi, let t = h-k_j, and define the exact suffix score

    F_i(V) = sum_{s: V_s=i} (R_h+1-s).

The first k_j full rounds contribute

    A_ij(k_j) = -k_j,                          if p_i<p_j;
                 (n-1)k_j-(n-p_i),            if p_i>p_j and k_j>0;
                 0,                           if k_j=0.     (16)

Indeed, a forward round contributes -1 and has no positive suffix maximum. For a reverse arc, each active round contributes one from its edge turns. All third-party turns except the n-p_i after the observer in the final active round have suffix maximum one.

After those k_j rounds, the walk is nonincreasing. The remaining t full-round picks of observer i have chronological score sum

    R_h t + n t^2/2 + t(n/2+1-p_i).

Every own suffix pick contributes its chronological score as well. Hence the exact identity, for every arc and every V, is

    delta_ij(U) = A_ij(k_j) - F_i(V)
                   - R_h t - n t^2/2 - t(n/2+1-p_i).         (17)

The half-integer notation always simplifies to an integer. In particular, if k_i = x_i h+O(1) and F_i(V) = F_i h^2+O(h), (17) gives precisely (4).

### Which suffix-score vectors are possible?

In units of h, V occupies an interval of length R, with decreasing weight R-s. A set of colors A occupies measure x(A). Its total score is at most the integral over the first x(A) units, namely R x(A)-x(A)^2/2. The total score is R^2/2. These are (3). Complementation also gives the lower inequalities

    sum_{i in A} F_i >= x(A)^2/2.

These inequalities are sufficient. Their polytope is the convex hull of the score vectors obtained by putting each color in one consecutive block, in any permutation order. To see this without an optimization assumption, maximize any linear functional sum w_i F_i, order its coefficients decreasingly, and telescope it into the total-sum equality and the upper bounds for the corresponding initial subsets. Every one of those bounds is attained by placing the color blocks in that same order. Thus every supporting linear functional has the same maximum on the stated polytope and on the convex hull of block-order vectors, proving equality.

For a block order sigma, its vertex coordinate is explicitly

    F_(sigma_r) = x_(sigma_r)
                   (R-sum_{s<r} x_(sigma_s)) - x_(sigma_r)^2/2.  (18)

A convex combination can be realized by deterministic fine interleaving. For rational x and rational combination weights, partition the interval at all block endpoints occurring in that finite combination. On each interval the combination prescribes fixed rational color densities; use a fixed finite periodic color pattern with those densities. The period is independent of h. Round the interval lengths and repair O(1) color counts. Scores change by O(h), while counts change by O(1). This gives k_i = x_i h+O(1) and F_i(V) = F_i h^2+O(h) for every sufficiently large h. Rational data are dense in the full feasible set, which is enough for the supremum below.

## 7. A finite optimization for the sharp capacity of this restricted class

For every terminal permutation pi and every state chain C relative to pi, optimize (14) jointly over x in [0,1]^n and F satisfying (3), using (4) for Q. Call the maximum over this finite collection of polynomial optimization problems C_G^round-tail. This is finite and attained: the x and F domains are compact, the preceding pair-sum bound uniformly bounds sum tau, and all constraints are closed. Every coefficient in these problems is rational.

Define the capacity of the restricted word class as the supremum of c for which actual h-universal words of the form

    T permutation rounds ending in pi, followed by pi^h V,
    with every color count in V at most h,
    and T/h^2 tending to c,

exist as h tends to infinity. That capacity equals C_G^round-tail.

Necessity follows by taking subsequences of x, F, the finitely many terminal permutations and state chains, and the bounded duration vectors, then applying (10) and (17). For sufficiency, any feasible boundary datum is approximated by strictly positive capacities. Express F as a convex combination of the block vectors (18), replace

    x_i by (1-epsilon)x_i+epsilon,

and use the same combination of block orders. The resulting data tend to the original data, and every new F_i is at least x_i^2/2 > 0. On arcs whose old Q was zero, a feasible left side was already nonpositive and stays nonpositive under a small common scaling of tau. On arcs whose old Q was positive, a scaling tending to one absorbs the small change in Q. Thus strictly positive feasible data approach every feasible value. They can in turn be approximated by rational data after taking a little additional slack. Section 5 and the periodic construction realize any c below the optimum by actual words.

For each fixed strictly positive rational certificate, the construction works with T=c h^2+O(h). It also gives every sufficiently large total length m, with budget

    h <= sqrt(m/(n c)) + O(1).                              (19)

Choose h = ceil(sqrt(m/(n c)))+K, use k_i = x_i h+O(1), and choose T so the nT prefix positions plus the O(h) tail leave fewer than n goods. Choose the prefix proportions as in Section 5. The fixed K supplies the O(h) slack. Append the remaining fewer than n turns to distinct vertices and, if any were appended, use budget h+1. Old retained target sets weakly decrease, every new target turn is deleted, and the old final walks are nonpositive by (15); formula (5) shows that the added positions cannot increase a defect. This proves (19).

Taking c up to C_G^round-tail proves the corresponding limsup bound 1/sqrt(C_G^round-tail). An additive O(1) bound at a boundary optimum is not asserted merely from the limiting optimization. The optimization is sharp for this specified class, not for arbitrary words; nonround heads are outside the class.

## 8. Exact rational triangle witness

Use vertices 0,1,2 and pi=012. Put

    a = 367/1000,       b = 99/250,
    k_0 = floor(a h),   k_1 = floor(b h),   k_2 = h,
    U = (012)^h 2^h 1^(k_1) 0^(k_0).                       (20)

The suffix is a single block order, so no fractional scheduling is required. Its leading scores are

    F_0 = a^2/2,
    F_1 = ab+b^2/2,
    F_2 = 1/2+a+b.

The four prefix phases, their states, and their durations per h^2 are

| Phase | Frozen relation S | Permutation | Duration tau |
|---|---|---|---|
| 1 | empty | 210 | 4671043/6000000 |
| 2 | {(0,2)} | 021 | 312791/6000000 |
| 3 | {(0,2),(1,2)} | 102 | 1871933/3600000 |
| 4 | {(0,1),(0,2),(1,2)} | 012 | 16516019/18000000 |

These are actual states without inserted witness rounds: the last reverse occurrences of (0,2), (1,2), and (0,1) are respectively in phases 1, 2, and 3. In particular, the relative order of 0 and 1 reverses, changes to forward, reverses again, and finally becomes forward. A one-switch restriction on every pair excludes this schedule.

Here is the complete six-arc rational certificate. Each rate row lists the four phase rates. The final column is Q_ij minus the dot product of that row with tau.

| Arc | Rate row | Q_ij | Exact slack |
|---|---|---|---|
| 0 -> 1 | (2,0,2,-1) | 3358841/2000000 | 0 |
| 1 -> 0 | (0,2,0,2) | 776301/400000 | 24761/18000000 |
| 0 -> 2 | (2,-1,-1,-1) | 134689/2000000 | 0 |
| 2 -> 0 | (0,2,2,2) | 238401/80000 | 4037/6000000 |
| 1 -> 2 | (2,2,-1,-1) | 11187/50000 | 0 |
| 2 -> 1 | (0,0,2,2) | 718769/250000 | 0 |

Every capacity is positive. The durations sum to

    c = 2268177/1000000.

Consequently this is an exact constructive bound

    h_K3(m) <= sqrt(m/(3c)) + O(1),
    limsup h_K3(m)^2/(m/3) <= 1000000/2268177
                               = 0.4408827000714670... .    (21)

It also applies to every spanning subgraph of K3, although stronger bounds are known in this project for P3. This witness slightly improves the triangle value (115-30 sqrt(2))/32 from `multilevel-complete-graph-agent47.md`. The comparison is exact: 115-32c is positive and

    1800-(115-32c)^2 = 668721671/976562500 > 0.

The reason to record (21) is that it is a rational witness to the structural characterization and to the value of genuine last-occurrence scheduling. No claim is made that this rational point, this four-phase family, or the full finite optimization is globally optimal.

### A fully finite version of this witness

Compute the six exact capacities K_ij = -delta_ij(U) using (17). Let d_ij be the dot products of the displayed rate rows with tau; all d_ij are positive. Choose

    lambda = floor(min_ij ((K_ij-8)/d_ij)),
    t_s = floor(lambda tau_s),    s=1,2,3,4.                (22)

For sufficiently large h all four t_s are positive. Each rate row has at most three negative entries, all equal to -1. Rounding the durations down therefore increases any row value by less than three. Formula (22) gives

    sum_s r_ij,s t_s <= K_ij-5.

By (10), the exact prefix contribution is no larger. Appending (20) therefore gives an h-universal finite word with every directed defect at most -5. At least one tight leading arc in the table gives lambda=h^2+O(h), and all other arcs give lower bounds of that order, so the resulting T/h^2 tends to c. This is a finite integer certificate, not a floating-point optimizer output.

## 9. On forests, prefix feasibility separates exactly by edges

For a forest comparison graph there is a simpler complete characterization of leading prefix feasibility. Fix a terminal order pi and compatible tail maxima (1). For an edge oriented i before j in pi, write Q_f=Q_ij and Q_r=Q_ji. These capacities may be real, including negative values: a fixed balanced head of O(h) turns can be included by subtracting its leading defect from the tail capacities. Such a head ends every raw walk at zero, and changing its future maxima from zero to at most one changes its contribution by only O(h).

For a prescribed c >= 0, a compatible permutation prefix with c h^2+o(h^2) rounds and leading defects at most Q exists in the closed limiting sense if and only if, independently for every edge, there is an a_e in [0,c] such that

    n a_e-c <= Q_f,
    (n-1)c-2a_e <= Q_r.                                    (23)

Equivalently, writing D=(n-2)(n+1), the three necessary and sufficient inequalities on each edge are

    Q_f >= -c,
    Q_r >= (n-3)c,
    D c <= n Q_r+2 Q_f.                                   (24)

For necessity, let a_e be the limiting number of reversed rounds per h^2, and let ell_e be the last reversed round number per h^2. The exact prefix formula, with O(1) boundary error, gives

    P_f/h^2 = (n-2)ell_e+2a_e-c+o(1),
    P_r/h^2 = (n-1)c-2a_e+o(1).

Since ell_e >= a_e, (23) is necessary. For sufficiency, reverse edge e in the first a_e h^2 rounds and orient it forward thereafter. At every round this prescribes an orientation of a forest, which is acyclic and therefore has an actual topological ordering. Use any such ordering as that round's permutation, and finish with one pi round if necessary. Every edge has just one switch, so ell_e=a_e in the limit and both rates in (23) are attained. Integer rounding and the final round contribute O(1). The three conditions in (24) are exactly the condition that the interval

    [max(0,((n-1)c-Q_r)/2), min(c,(Q_f+c)/n)]

is nonempty. This proves necessity and sufficiency without imposing a common switch time or making an independent-permutation relaxation.

For strictly positive capacities with no additional head, the largest c for fixed pi is therefore

    min over edges of (n Q_r+2 Q_f)/D,                    if n=3;
    min over edges of min((n Q_r+2 Q_f)/D, Q_r/(n-3)),     if n>3.  (25)

As in Section 5, strict scaling supplies actual finite universal words. Formula (24), rather than only the weighted-sum bound, is needed when a head makes an effective capacity negative. In particular, for P3 the exact conditions are Q_f>=-c, Q_r>=0, and 4c<=3Q_r+2Q_f on each edge.

If the tail maximum is zero in both directions of every forest edge and all capacities are positive, the final orientation can also be chosen separately on each edge. Choosing the larger capacity as Q_r maximizes both bounds in (25), and those final edge orientations have a common topological ordering. Consequently replace Q_r by max(Q_ij,Q_ji) and Q_f by min(Q_ij,Q_ji) in (25). This is an exact graph-specific simplification of the finite chain optimization.

The forest condition has a precise role: prescribed single-switch edge orientations remain acyclic in every round. On graphs with cycles that compatibility can fail; the exact K3 obstruction in Section 4 exhibits the resulting loss. This corollary characterizes permutation-prefix feasibility. Arbitrary balanced heads and the choice of tail remain separate optimization variables.

## 10. Reproducible diagnostic

`../sims/permutation_prefix_polytope_agent47.py` uses only Python's standard library. It checks all six rational inequalities and the strict comparison exactly, the exact 9 versus 39/4 chain obstruction and its duals, (17) directly for diverse short suffixes, the last-occurrence error bound (10) on actual short permutation prefixes, forest schedules against (23)--(24), and finite words using (22). It verifies every directed arc by (5). Floating-point output is used only to display a decimal approximation to the exact rational bound.

The proof is Sections 2--8; a finite diagnostic is not substituted for the analytic characterization or for the all-length argument.
