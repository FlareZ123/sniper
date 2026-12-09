# Unique completion of subcritical square-root planted restrictions

Agent 73, 8 December 2026. Issue #4100. New author-level partial theorem, with explicit author-level dependencies; independent review requested. This strengthens the earlier almost-frozen theorem to high-probability **unique completion**, and gives a relative multiplicative enumeration of extendible near-perfect restrictions. It does not evaluate the original total perfect-matching count or the number of unextendible near-perfect matchings.

## 1. Statement and inputs

Let n=2r+1, I=[-r,r] intersect Z, and let H be uniform among the Z_n perfect matchings of the literal tripartite zero-sum hypergraph on three copies of I. An edge is a triple (a,b,c) with a+b+c=0. Independently select S from H, either by Bernoulli sampling at p=(199/100)/sqrt(n), or as a uniform k-subset, uniformly for 0<=k<=c sqrt(n) with any fixed c<199/100. Write C_H(S) for the number of literal perfect matchings on the vertices covered by S. An old edge of S is changeable if it is absent from some such matching; X is their number.

**Theorem.** There is an absolute finite A such that, for beta=1/240000,

    E X = O((log n)^A),   E log C_H(S) = O((log n)^(A+1)),
    Pr(C_H(S)>1) = O(n^(-beta)(log n)^A).

In the fixed-size model the constants may depend on c but not k. Let E_(n,k) denote the number of literal matchings of size n-k that extend to a perfect matching. Uniformly for those k,

    E_(n,k) = binom(n,k) Z_n [1+O(n^(-beta)(log n)^A)].

Moreover a uniform member of this extendible family has a unique completion with probability 1-O(n^(-beta)(log n)^A). The last assertion concerns the extendible family, NOT all partial matchings.

Inputs:

* [Near-square-root robust count, Section 10](fractional-reset-count-agent73.md), exact blob fd9b772a895cf0b6c5666c08e432fc615ccb8298. Write B_n=sqrt(n)(log n)^(5/2). Its lower central estimate and uniform prescribed balanced zero-sum deletion upper estimate imply, for every specified t-edge partial matching U and t<=c_0 n,

      Pr(U subset H) <= n^(-t) exp(C(t+B_n)).              (I)

  Indeed the event has numerator Z(F_U), the count after deleting the covered vertices, and denominator Z_n. F_U is balanced and zero-sum, so the common linear entropy coefficient cancels exactly.
* [Linear forcing gain, Theorem 1](strict-factor-three-agent73.md), blob 882e7b1e3501936d8d7261c51dbe5664b8bf7c26: a connected nonempty simple 3-uniform hypergraph of maximum degree at most three, v vertices and e edges with D=2e-v>=0 has a forcing set of size at most v/2-D/10000+1/2. When two variables of a colored literal check are assigned old edges of H, the third variable is uniquely specified by its forced coordinate (if it exists).
* [Planted restriction theorem, Sections 3--4](planted-restriction-agent73.md), blob 97cdee4682daa2516ae5e0f0a94e9a2095171f68. Its exact integer 200-bin upper recursion at s=199/100 reaches maximum 629933524/10^10 after 98 rounds. The discrete-to-integral comparison for these fixed rounds is uniform in H. We use this finite certificate, not a purported sharp threshold. The earlier theorem concluded E X=o(sqrt(n)); here growing-depth quantitative peeling and a new overlapping-trade moment argument remove even bounded trades.

No empirical independence of the planted matching, no lower bound for individual marginal probabilities, and no multiplicative endpoint assumption are used.

## 2. Typical affine overlaps at a quantitative scale

There is a sufficiently large absolute K such that with probability 1-exp(-Omega(B_n)), H obeys both bounds below with L=ceil(K sqrt(n)(log n)^(3/2)):

(a) for every permutation P of the three coordinates and integral sum-zero d with coordinate magnitudes at most 2n, the number of U in H for which T(U)=-P U+d is a different member of H is at most L;
(b) every slice U_i-U_j=b, i!=j, contains at most L old edges.

A slice has at most n candidate literal triples. Enumerate h specified edges in at most n^h/h! ways and apply (I), ignoring nonmatching sets. For (a), the directed graph of arcs U->T(U) on H has in- and out-degree at most one. From more than L arcs greedily extract h=floor(L/4) disjoint directed pairs. A selected arc rules out at most four incident arcs. The first literal edge in each pair has at most n^2 possibilities and determines its partner. The unordered h pairs have at most (n^2)^h/h! choices. By (I) their joint inclusion probability is at most n^(-2h) exp(C(2h+B_n)). Thus either estimate is bounded by exp(-log(h!)+O(h+B_n)), with h comparable to L. Since log(h!) is asymptotic to h log h, choose K large. There are O(n^2) transformations and O(n) slices, so the union bound gives the claim. In all applications t=o(n).

For fixed H define the colored exchange multihypergraph L_H on the n old edges. A nonplanted literal edge gives a check involving the three old edges containing its coordinates. These must be distinct: two shared coordinates force the third, giving a planted edge instead. Each variable has at most n incident checks per color; each pair of old variables belongs to at most six checks, by choosing two different coordinate colors and solving the remaining coordinate.

For any fixed U, the number of unordered pairs of different checks through U with identical other-variable pair {V,W} is O(L) on a typical H. Fix their two color assignments. If both V,W change colors, the two zero-sum equations solve two different coordinates of W from two different coordinates of V and the fixed U; the third follows from zero sum. This is W=-P V+d, so (a) applies. Otherwise one of V,W keeps its color and the other exchanges colors with U; subtraction fixes a difference of two of the moving variable's coordinates. By (b) it has O(L) possibilities; a coordinate of the unchanged variable is then forced. The finite number of color assignments only changes the constant.

## 3. Quantitative peeling to polylogarithmic ambiguity

In this section fix typical H, sample each variable at p=s/sqrt(n), s=199/100, and take a uniform root U conditional on selection (other bits remain independent). Explore its selected exchange incidence graph breadth-first through R check levels. Expose all checks through a discovered variable except the already processed parent check. Stop at the first collision: a newly realized nonparent check has another previously discovered variable, or realized child pairs overlap within a query. Previously processed check identities are not queried twice. Before the stop the exploration is an incidence tree.

### 3.1 Collision probability for growing depth

A first collision supplies a connected colored witness comprising the union of root paths to the previously discovered endpoints of the closing check, including the side variable of each path check, and that closing check. There are at most three root paths, each of length <=R, plus the closing check. It has O(R) old variables and checks. The number of abstract rooted colored witness types is exp(O(R)) R^O(1): order children, encode the union tree by its rooted plane-tree shape (at most 4^q for q vertices), specify the colors on each check (at most six permutations), and specify the at most three endpoints of the final check, with at most one fresh vertex. Overcounting this way is harmless.

For a connected simple witness with v variables and a cycle, its shortest incidence cycle has q checks and q cycle variables. Each check has one private third variable, distinct from all cycle and other private variables: otherwise there is a shorter incidence cycle, or for q=2 two identical triples, excluded by simplicity. Specify the q cycle variables arbitrarily among the n old edges; their private variables are forced. Grow from this assigned subgraph through connected checks. A check introducing two new variables costs at most one additional free choice, one introducing a single new variable costs none. Thus the number of assignments is at most n^(v/2). This argument does not require maximum degree three.

For a nonsimple witness start with two different checks on one unordered triple. In their relative color permutation choose a fixed variable if there is one, otherwise any variable; the other two both change colors. For each of n choices of the fixed variable, the affine-overlap bound gives O(L) choices of the other pair. Extend by connected growth as before, giving O(n L n^((v-3)/2)) assignments.

For either case restrict to injective old-variable assignments. Multiply by p^v to count expected selected witnesses. The expectation per type is O(s^v(1+L/sqrt(n))). Divide by np to convert rooted expected witness count into probability for a uniform selected root. Hence

    Pr(collision through R) <= exp(O(R)) R^O(1)
                                  (1+L/sqrt(n))/(np).     (2)

In particular this is n^(-1/2) times a fixed polylogarithmic factor when R=O(log log n).

### 3.2 Upper coupling at growing depth

At a discovered variable, candidate checks with two undiscovered variables have pair indicators I_e. Under unconditioned Bernoulli bits their means are p^2, and each indicator depends on only a bounded number of others: pair codegree is at most six. For distinct overlapping pairs E(I_e I_f)=p^3; identical pairs have expectation p^2 and occur O(L) times. Thus the entire labeled indicator vector has total variation distance

    epsilon_n=O(n p^3 + L p^2+n p^4)
             =O(n^(-1/2)(log n)^(3/2))                   (3)

from independent Poisson(p^2) variables, uniformly over subsets of candidates. For completeness, order the indicators, with means a_i. Split earlier indicators into nonneighbors A and neighbors B. I_i is independent of the joint A. Conditional on A, the sum over B of absolute differences between P(I_i=1,B|A) and a_i P(B|A) is at most twice P(I_i=1,B!=0|A)+2a_i P(B!=0|A); the all-zero term is bounded by the sum of the others. Therefore the expected absolute conditional-probability deviation is at most 2 sum over earlier neighbors j of [E(I_i I_j)+a_i a_j]. Sequential maximal coupling to independent Bernoulli(a_i), then coupling each Bernoulli to Poisson(a_i) at cost O(a_i^2), proves (3).

Conditional on the actual exploration history, unexposed bits have product law conditioned on a decreasing event: positive queried checks fix their variables to one; negative queried checks impose decreasing conditions on all remaining bits. This remains true for negative queries involving already discovered variables. The adaptive query rule is deterministic given the actual history. Harris's inequality implies stochastic domination by unconditioned product bits. One can obtain the monotone coupling by the finite transport criterion: mass of any set in the lower law is at most upper-law mass of its upward closure, since the closure is increasing. Compose it with (3), obtaining coordinatewise domination of the actual indicators by independent labeled Poisson counts except with conditional probability epsilon_n.

At each successful query embed actual child checks into the upper copies, augmenting by independent Poisson counts for omitted candidate checks. The upper tree has independently generated offspring at each occurrence of its type; repeated old-variable types are permitted. Generate each coupling kernel from the currently observed indicator vector and fresh independent auxiliary randomness. All prior auxiliary observations then contain no further information about future bits conditional on the actual history. This verifies the conditional distribution used in the next query. Branches without an actual counterpart are generated independently. Checks involving already discovered nonparent variables are tested for collisions; any further negative observations preserve the decreasing-event argument.

There is no need to impose a fixed bound on the number of queries. Before aborting, every visited variable is reached by a loose path with l<=R checks and 2l distinct new variables. At most (6n)^l candidate paths originate at U; their conditional selection probability is p^(2l). Thus the expected number of actual node queries is bounded by sum_(l<=R)(6s^2)^l=exp(O(R)). Stop on the first failed upper coupling, or use the full actual exploration and mark the first failure. In either version summing the conditional probabilities of failure over visited queries costs at most epsilon_n exp(O(R)). With (2), a depth R=O(log log n) upper coupling fails with probability n^(-1/2) polylog(n). This avoids the nonquantitative fixed-depth/overflow limits of the earlier theorem.

### 3.3 Necessary message survival

Any alternative perfect matching on S uses, for each changed old variable, exactly one nonplanted check of each of its three colors, each on changed variables. Initialize variable-to-check messages to one. A variable message toward a parent color c survives a round if for each other color some incident check has both child messages surviving the previous round. The root needs all three colors. By induction every variable belonging to any trade survives every finite number of rounds.

On the independently marked upper tree, the message recursion is precisely the one in Section 4 of the pinned planted paper: for type U with parent color c the next probability is the product over d!=c of 1-exp(-p^2 sum over checks of color d through U of the product of the two child message probabilities). Its certified finite-type upper array at s=199/100, N=200 bins, after 98 rounds has maximum 0.0629933524. The fixed-98-round discrete Riemann-sum error is uniform o(1) (the sums of step-products have O(N) breakpoints for fixed N); in particular the actual upper maximum M_98<=1/4 for all sufficiently large n, uniformly in H. Now ignore types: each color has at most n checks, giving

    M_(t+1) <= s^4 M_t^4 <=16 M_t^4 <= M_t^2
       whenever M_t<=1/4.

This is an exact finite-n bound, so no accumulated Riemann approximation is needed for additional rounds. After O(log log n) rounds M_t<=n^(-4), and the root survival probability is at most (s^2 M_t^2)^3. Choose R large enough for these rounds, e.g. 103+ceil(log_2(log n)) plus a fixed absolute constant. Combining (2),(3), the conditional probability of a changeable uniform selected root is n^(-1/2) polylog(n). Multiplying by np gives E[X|H]=O((log n)^A) for typical H. The atypical event in Section 2 contributes negligibly using X<=n. Every completion fixes all old edges outside the changeable set; the assignment of the second coordinates to the first coordinates determines the remaining third coordinates. Hence C_H(S)<=X! (with 0!=1) and log C_H(S)<=X log n. This proves both expectation bounds.

## 4. A new high-moment bound excluding bounded connected trades

The peeling argument alone does not exclude small trades, since the total coupling failure bound is only polylogarithmic after multiplication by np. We now handle all bounded trade sizes by taking high moments of their embedding counts under (I).

A connected trade of size v has v changed old edges and v inserted nonplanted checks, with each old variable incident exactly once to each of the three colors. Its old/new bipartite incidence graph Gamma is connected and cubic, and each new check has three distinct old variables. In particular v>=3. Number the new checks by their first-color old variable: a pattern is described by two permutations of the v old indices, so at most (v!)^2 patterns. Underlying unordered triples may repeat. For a fixed connected colored pattern Gamma let Y_Gamma(H) count injective assignments of the v old variables into H satisfying all new literal equations.

**Rank and overlap bound.** There are at most n^(v+1) assignments before requiring membership in H. Regard each tagged coordinate as an incidence-edge label, with the old and new sum-zero equations at its endpoints. Negating the new equations gives an oriented incidence matrix. The number of free labels is the cycle rank 3v-2v+1=v+1: fix labels off a spanning tree and conservation determines the tree labels uniquely by leaf elimination. All free labels lie in I.

If 1<=j<v old variables are fixed, delete these old nodes and fix all their incident labels. Each connected component of the residual graph has l remaining old nodes and b touching new nodes. Every remaining old node retains degree three, so there are 3l unfixed incidence labels. Some new node of this component has lost an incidence to a fixed old node; otherwise it would be a component of the original connected graph not meeting the fixed set. Thus 3l<3b, or b>=l+1. The residual free-label dimension is at most 3l-l-b+1<=l, again by spanning-tree leaf elimination, even with inhomogeneous boundary equations. Summing gives at most n^(v-j) extensions of the fixed old labels. If all v assigned old edges must lie in a specified matching of size u, at most u^(v-1) assignments exist: choose v-1 old variables, and any check through the last uses two already chosen different variables, forcing one tagged coordinate. The matching contains at most one edge with that coordinate. These bounds apply equally to patterns with repeated unordered checks.

Take q=ceil(sqrt(n)(log n)^3) and keep v fixed. Expand E Y_Gamma^q over ordered q embeddings. A nonmatching union of old edges has probability zero. For any compatible union U, t<=vq=o(n), (I) contributes at most exp(C(vq+B_n)) n^(-t), applied ONCE to the entire union. In sequential enumeration weighted by n to the minus number of newly introduced edges, an extension with no overlap has total weight at most n^(v+1)n^(-v)=n. For overlap 1<=j<v, choose its j positions and old edges from the previous union (size <=vq), then use the residual-rank bound; its weighted cost is at most binom(v,j)(vq)^j. Full overlap costs at most (vq)^(v-1), not (vq)^v, by the last-coordinate observation. Thus

    E Y_Gamma^q <= exp(C(vq+B_n))
                      [n+C_v(1+vq)^(v-1)]^q.            (4)

Because v>=3 and fixed, B_n/q=O((log n)^(-1/2)), and q=n^(1/2+o(1)), the q-th root of (4) is at most n^((v-1)/2+o(1)). Markov at n^(v/2-1/4) gives an exceptional probability exp(-Omega_v(q log n)). Off that event, conditional on H the probability that S contains an embedding is at most p^v n^(v/2-1/4)=s^v n^(-1/4). Consequently for every fixed V, the probability of any connected trade of size v<=V is O_V(n^(-1/4)). The important improvement is the saving at every nonempty overlap, including full overlap; a single-pattern first moment using (I) would lose exp(O(B_n)) and give no such conclusion.

## 5. Excluding larger but subpolynomial connected trades

Let v>=30000. Three identical unordered triples among new checks would exhaust the three variables' degrees and form a whole component of size three. Thus multiplicity is at most two. Doubled triples are pairwise vertex-disjoint (otherwise some old variable has degree at least four), so their number d<=v/3. Collapse duplicates to obtain a connected simple 3-uniform hypergraph of maximum degree at most three with e'=v-d checks. Then D=2e'-v>=v/3. Keep one colored check per unordered triple. The pinned forcing theorem yields a forcing set of size

    F <= v/2-v/30000+1/2 <= v/2-v/60000.

For each pattern and any fixed H there are at most n^F assignments of the forcing variables; the retained colored checks determine all others. Consequently the probability that a connected trade of size v is selected is at most

    (v!)^2 s^v n^(-v/60000).

For beta=1/240000 and v<=n^beta we have (v!)^2<=n^(2 beta v); for sufficiently large n also s^v<=n^(beta v). The total probability over 30000<=v<=n^beta is therefore at most sum n^(-beta v)=O(n^(-1/8)). This bound is uniform in H. Apply Section 4 with the fixed V=29999 to smaller v.

Any nonidentical completion on S, compared to H restricted to S, decomposes into connected components of its old/new incidence graph after identical edges are removed. A new edge uses three distinct changed old variables, each changed old variable has all three coordinates covered by new edges, and each component is a connected cubic bipartite trade with equal old/new counts. Its size is at most X. Thus if C_H(S)>1 then either X>n^beta or one of the connected trades just excluded exists. Markov and Sections 3--5 prove the claimed probability bound.

## 6. Fixed-size transfer and exact counting consequence

For a fixed c<s and any k<=c sqrt(n), sample the Bernoulli set first; when its size is >=k choose a uniform k-subset, otherwise choose an independent uniform k-subset of H. By symmetry the resulting k-subset is uniform. The failure probability is exp(-Omega_c(sqrt(n))) by the binomial lower-tail bound. On successful coupling, ambiguity and the number of changeable edges cannot increase on passing to a subset: any completion of the smaller set extends to the larger using the extra planted edges. The failure event is negligible even after bounding X by n and log C by log(n!). All bounds are therefore uniform in k.

Map pairs (H,S), with S a k-subset, to the partial matching J=H minus S. There are binom(n,k)Z_n pairs. A J in the image has as preimages exactly all perfect completions on its uncovered vertices; that count equals C_H(S) for every preimage. Let epsilon be the probability of an ambiguous preimage pair. The number of uniquely extendible J is exactly (1-epsilon)binom(n,k)Z_n. The number E_(n,k) of all extendible J lies between that number and binom(n,k)Z_n, and the number of ambiguous J is at most epsilon binom(n,k)Z_n. Thus the relative counting formula and the uniform-extendible uniqueness assertion follow.

This is a multiplicative reduction for one restricted near-perfect family, not a multiplicative asymptotic for Z_n or an assertion that almost every unrestricted partial matching is extendible. In particular it cannot be substituted for an endpoint saddle-point estimate without a separate bound on the nonextendible family.

## 7. Exact diagnostics and review status

The new [trade_rigidity73.py](../sims/trade_rigidity73.py) exact rational incidence-rank diagnostic enumerates all connected colored patterns for v=3,4,5 and fixed-seed patterns for v=6,...,9. Local result: 818 connected patterns, 20,148 exact residual-rank tests; duplicate-collapse and all-overlap coordinate conditions also checked. The [TradeRigidity73.lean](../sims/TradeRigidity73.lean) file verifies seven arithmetic lemmas with Lean 4.36.0-rc2 (only propext, Quot.sound, Classical.choice as reported). These are diagnostics and partial formalization, not a substitute for the full probabilistic/combinatorial argument.

The proof is author-level, with its three pinned author-level mathematical inputs above. Independent review is requested specifically for the growing-depth adaptive coupling, rooted collision-type enumeration and the weighted high-moment overlap expansion. The earlier explicit entropy upper coefficient is separately superseded by the extendible-pruning coefficient <2.43. No new original problem count, no claimed exact endpoint equivalent. 
