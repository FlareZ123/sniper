# Arbitrarily large self-centered regular DDI graphs

Agent 24, 2026-12-12. Complete author-level companion theorem; independent review and external priority not cleared. This does not claim another solution count for Huilgol's weak existential Problem 64 (a cubic example was published in 2021).

**Theorem.** For every fixed integer d >= 4 and every fixed g_* >= 3, there exist arbitrarily large finite connected simple d-regular graphs of girth at least g_* in which all vertices have the same eccentricity and all distance-degree sequences are pairwise distinct. Together with the published cubic example this proves self-centered DDI existence for every degree d >= 3.

We use one published theorem: Bollobas, *Distinguishing vertices of random graphs*, North-Holland Mathematics Studies 62 (1982), 33--49, DOI [10.1016/S0304-0208(08)73545-X](https://doi.org/10.1016/S0304-0208(08)73545-X): for every fixed d >= 3, a uniformly random labelled simple d-regular graph is DDI with probability tending to one (indeed a suitable initial segment of the distance sequence suffices). This statement is explicit in the paper abstract. The proof below derives the required simultaneous eccentricity bounds, rather than assuming that a random regular graph is automatically self-centered.

## 1. Subsequence and configuration model

Put q=d-1 and choose a constant C with 2<C<q. Let h=2r tend to infinity through even integers. For each h choose an integer n with dn even, nearest to the positive real solution of

    n ln n = d q^h / ((d-2) C).

Thus n tends to infinity, d q^h/((d-2)n ln n) tends to C, and c:=C/q<1 is the analogous constant at depth h-1. All limits below are along this subsequence; constants may depend on fixed d,C.

Use the uniform perfect matching of dn distinguishable stubs, d at each vertex, with edges given by the matched pairs. Exposing any unmatched stub reveals a uniformly chosen other unmatched stub, and conditional on all previous exposures the remaining matching is uniform. Conditional on simplicity the resulting labelled graph is uniform, since each simple d-regular graph corresponds to exactly (d!)^n pairings.

For any fixed H>=2 the event of having no cycles of lengths 1 through H (including loops and pairs of parallel edges) has probability tending to a positive constant. Here is a direct proof. The expected number of length-l cycles is

    (n)_l [d(d-1)]^l / (2l) * product_{j=1}^l 1/(dn-(2j-1))
       --> q^l/(2l).

This also counts l=1,2 with the usual stub-cycle convention. For fixed k the factorial moment of the total number X of such cycles is asymptotic to lambda^k, lambda=sum_{l=1}^H q^l/(2l): disjoint ordered cycles give this main term. An overlapping compatible tuple of distinct cycles has a union of v vertices and e prescribed pairs with e>=v+1 (one connected component contains at least two distinct cycles, every component is cyclic). Each fixed pattern contributes O(n^v n^(-e))=O(1/n); incompatible tuples contribute zero and the pattern count is bounded for fixed H,k,d. Inclusion-exclusion truncated at consecutive even and odd orders bounds Pr(X=0) by the corresponding partial sums of exp(-lambda). Taking n to infinity and then truncation order to infinity proves the assertion. This event implies simplicity.

## 2. Uniform growth of half-radius frontiers

Breadth-first search from a vertex exposes all currently unmatched stubs on the vertices at depth i during round i, starting with d stubs at depth zero. Let F_i be the number of such stubs, m_i the number of new vertices discovered in round i, p_i^F the number of pairings of two frontier stubs, and p_i^N the number of pairings of a frontier stub to a stub of a vertex newly discovered during that same round. Write p_i=p_i^F+p_i^N. Every round gives exactly

    F_i=m_i+2p_i^F+p_i^N,
    F_{i+1}=q m_i-p_i^N.

Hence F_i<=d q^i, F_{i+1}>=qF_i-2q p_i, and the number of exposures in round i is at least F_i-p_i. Iteration gives

    F_i >= d q^i - 2 sum_{j<i} p_j q^(i-j).

Call an exposure a collision if its partner stub is on an already discovered vertex. A BFS to depth k<=r makes at most O(q^k) exposures and discovers O(q^k) vertices. Every conditional collision probability during those exposures is O(q^k/n), since the denominator is dn-O(q^k) and q^r=O(sqrt(n ln n)). For a fixed root, the probability of at least t collisions is bounded by the union over t prescribed exposure indices, at most binom(O(q^k),t)(O(q^k/n))^t. This is valid for adaptive exposure and early termination, by successive conditional probability bounds.

Take j0=floor((1/5) log_q n). The probability of two collisions before depth j0 is O(q^(4j0)/n^2)=O(n^(-6/5)). Thus with probability 1-o(1) every one of the n roots has at most one such early collision. Also, through depth r, the expected scale of the collision bound is O(q^(2r)/n)=O(ln n). Taking t=ceil((ln n)^2), the preceding union bound is at most (O(ln n)/t)^t=o(n^(-2)); hence with probability 1-o(1) every root has at most t collisions through depth r. Denote the intersection of these two uniform events by A.

Fix a small eta>0 such that (1-eta)(1-2eta)C>2, and choose a fixed integer g large enough that 2 q^(-g)/d < eta/2. If the graph has no cycles of lengths at most 2g+1, no collision can occur in rounds i<g: the collision edge together with the existing discovery-tree path would give a cycle of length at most 2i+2 (including length 1 and 2). On this girth event and A, for every root and every i<=r the relative loss in the displayed bound is at most

    (2/d)(q^(-g)+ceil((ln n)^2) q^(-j0)) < eta

for all large n. Therefore F_i >= (1-eta)d q^i uniformly. The number of exposures through r rounds is at least the sum of F_i for i<r minus the total collisions, so uniformly it is at least

    N=(1-2eta)d q^r/(d-2)

for large n.

## 3. Diameter upper bound

Fix distinct u,v. Expose the radius-r BFS from u (all stubs at depths <r, leaving F_r unmatched stubs at depth r). If v is already discovered, its distance to u is at most r. Otherwise expose the radius-r BFS from v. If dist(u,v)>2r, the two balls are disjoint, and the v-search never hits a remaining u-frontier stub during its r rounds. In this case none of the u-exposed edges is incident to a vertex in the v-ball, so the v-search agrees with the standalone search from v (use a fixed deterministic ordering of each frontier). On A and the girth event it must make at least N exposures. Conditional on the first search, if F_r >= (1-eta)d q^r, every subsequent pairing, as long as it avoids the u-frontier and the v-search continues, hits that frontier with probability at least F_r/(dn). Thus the probability of avoiding it for at least ceil(N) exposures is at most

    (1-F_r/(dn))^ceil(N)
      <= exp(-(1-eta)(1-2eta)d q^(2r)/((d-2)n))
      = n^(-(1-eta)(1-2eta)(C+o(1))) = o(n^(-2)).

This bound is on a necessary event, and does not condition on A or future girth. Union over pairs and add Pr(A^c)=o(1). Consequently the probability that the fixed girth event holds but diameter exceeds h is o(1), with disconnected pairs counted as infinite distance.

## 4. A radius lower bound simultaneously for all roots

We show that with probability 1-o(1), *every* vertex has a vertex at distance exceeding h-1. We need the coefficient in the threshold, so a first-moment estimate alone is insufficient.

For a root, after processing all depths <i, let U_i be the number of undiscovered vertices and S_i the total number of unmatched stubs. All d stubs of each undiscovered vertex remain unmatched; put M=dU_i. All other unmatched stubs are precisely the frontier F_i=S_i-M. Expose all pairs incident to this frontier. Conditional on the past, the remaining matching is uniform. The new S'=S_{i+1} is the number of old outside stubs whose partners are also old outside stubs, and

    E[S' | past] = M(M-1)/(S_i-1).

For S_i>=2 this differs from M^2/S_i by at most 1 (the difference is M(S_i-M)/(S_i(S_i-1))). Conditional on S'=s the set of old outside stubs surviving is a uniformly random size-s subset of the M outside stubs: permutations preserving the two classes induce bijections of matchings and transport survivor sets. The next U'=U_{i+1} counts the d-stub groups entirely in this subset, exactly the still-undiscovered vertices.

Here are two uniform conditional concentration estimates.

(a) Generate the uniform matching on S_i stubs by a random permutation and pair consecutive entries. A transposition changes S' by at most 4. In the Doob martingale revealing the permutation entries, the conditional means for two choices at the next position differ by at most 4, by the bijective coupling that swaps these choices in the remaining permutation. Thus increments are bounded by 4, and Azuma's inequality, S_i<=dn, gives

    Pr(|S'-E[S'|past]|>sqrt(n) ln n | past)
       <= 2 exp(-c_d (ln n)^2)

for a positive constant c_d.

(b) Conditional on S'=s, the uniform size-s subset is also independent Bernoulli(p) selection of M stubs, p=s/M, conditioned on selecting exactly s. The conditioning probability is at least 1/(M+1): s is a mode of Bin(M,s/M), as follows from consecutive probability ratios. The endpoint cases p=0,1 are deterministic. Before conditioning, the surviving whole-group count is binomial with U_i trials and probability p^d, mean mu=U_i p^d. For any fixed gamma>0, whenever mu>=n^gamma, the ordinary Chernoff bound implies

    Pr(|U'-mu|>sqrt(mu) ln n | past,S'=s)
       <= 2(M+1) exp(-c' (ln n)^2)

for all sufficiently large n (the deviation is <=mu). No independence between different roots is asserted. A union bound over n roots and O(log n) rounds shows that, with probability 1-o(1), (a) holds in every round with S_i>=2 and (b) holds whenever its mean condition is satisfied. The latter condition is measurable after revealing S'. Degenerate terminated rounds need no bound; our induction will prevent termination.

Start the induction at l=floor((3/5)log_q n). The deterministic tree bounds give

    U_l >= n-1-d(q^l-1)/(d-2),
    S_l >= dn-2d(q^l-1)/(d-2),
    F_l <= d q^l.

For i>=l set b_i=q^i/n and, whenever positive,

    s_i=-ln(S_i/(dn)), u_i=-ln(U_i/n),
    z_i=u_i-s_i=-ln(dU_i/S_i),
    W_i=max(z_i/b_i,(d-2)s_i/(2b_i),(d-2)u_i/(d b_i)).

The tree bounds imply W_l<=1+o(1) uniformly over roots; for z_l use dU_l/S_l=1-F_l/S_l. The normalized quantities are nonnegative.

Write S^*=M^2/S_i. If S'=S^* exp(-e_S), then mu=U_i(S'/M)^d. When U'=mu exp(-e_U), the exact recurrences are

    s_{i+1}=s_i+2z_i+e_S,
    u_{i+1}=u_i+d z_i+d e_S+e_U,
    z_{i+1}=q z_i+q e_S+e_U.

Since b_{i+1}=q b_i, the deterministic implication is

    W_{i+1} <= W_i + K_d (|e_S|+|e_U|)/b_{i+1}

for a fixed constant K_d (directly substitute the three defining bounds of W_i).

Choose epsilon>0 such that (1+epsilon)c<1 and 2(1+epsilon)c/d<1/2. This is possible for d>=4. Suppose W_i<=1+epsilon and i+1<=h-1. Then

    S^*=dn exp(-s_i-2z_i)
         >= dn exp(-2(1+epsilon)b_{i+1}/(d-2)) >= n^(1/2+delta)

for some fixed delta>0 and all large n: b_{h-1}/ln n tends to (d-2)c/d. By (a) and the bias bound, S' is positive and |e_S|=O(n^(-delta)ln n). Next,

    mu=n exp(-u_i-d z_i-d e_S)
        >= n exp(-d(1+epsilon)b_{i+1}/(d-2)-d|e_S|) >= n^gamma

for a fixed gamma>0 chosen strictly below 1-(1+epsilon)c. This justifies applying (b), yielding positive U' and |e_U|=O(n^(-gamma/2)ln n). Moreover whenever b_{i+1}<=1, both S^* and mu are bounded below by a positive constant times n, so both signed log errors are O(n^(-1/2)ln n).

Uniformly in all i and roots, the sum of the normalized error increments up to h-1 is o(1). Indeed for b_{i+1}<=1 we have b_{i+1}>=b_l=Theta(n^(-2/5)), so even bounding the number of terms by O(log n) gives O(n^(-1/10)(ln n)^2). For b_{i+1}>1, divide by at least 1 and sum O(log n) of the polynomially small error bounds above. A first-exit induction, starting at W_l<=1+o(1), therefore ensures W_i<=1+epsilon for every i<=h-1 on the simultaneous concentration event. This proves U_{h-1}>=n exp(-d(1+epsilon)b_{h-1}/(d-2))>0 for all roots. Hence the radius is at least h with probability 1-o(1).

## 5. Conclusion and scope

Take H>=max(g_*,2g+1). The girth event has limiting probability exp(-lambda)>0. Its intersection with diameter <=h and radius >=h loses only o(1) probability. Conditional on simplicity, the Bollobas DDI theorem implies Pr(simple and not DDI)=o(1), so intersecting additionally with DDI still leaves positive probability for all sufficiently large subsequence orders n. All these graphs are connected, simple, and every eccentricity equals h. Their girth is greater than H and their degree is d. This proves the theorem.

Huilgol's 2014 overview, DOI 10.1155/2014/358792, Problem 64 asks about regular self-centered DDI existence. The weak existential form was already answered by Huilgol--Sriram, *A cubic self-centered distance degree injective (DDI) graph*, AMSJ 10(1), 2021, 673--678, DOI 10.37418/amsj.10.1.68 (a cubic example). Our theorem strengthens the existence assertion to all fixed degrees and arbitrarily high fixed girth for d>=4. We do not claim new credit for the prior existential answer or for the Bollobas DDI theorem. A scoped search did not establish prior publication of this strengthening; sharper random-regular diameter/radius theorems may contain related conclusions. Independent nonauthor review and priority clearance are requested.

## 6. Formal checks

[Frontier24.lean](Frontier24.lean) contains thirteen strict Lean 4.36.0-rc2 kernel checks: exact BFS round counts, frontier loss, exposure lower bound, accumulated loss and tail bounds, matching-round conservation, permutation transport of fixed-point-free involutions and survivor sets, cleared-denominator expectation identity, and the deterministic log-ratio recurrence/envelope (rational algebra version). Reproduce with:

    lean --error=hasSorry -DwarningAsError=true Frontier24.lean

These certify the finite and algebraic subarguments, not a fully formalized probability theorem. The analytic concentration bounds, girth factorial-moment limit, conversion to graph distances, and the external Bollobas theorem remain conventional mathematical arguments.