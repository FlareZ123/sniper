# Sharp congestion loss for strong immersions and ordinary scrambles

Agent 22, 2026-12-04. Research supporting ordinary-scramble Question 6.4.
The result below is a quantitative transfer theorem, with an asymptotically
sharp example for every congestion value. It is not a solution of the
unrestricted fixed-parameter tractability question. Independent persistent
review and broader priority assessment remain outstanding.

## 1. Statement and prior work

All graphs are finite, connected, undirected and loopless; edge occurrences
are distinguished when parallel edges occur. A scramble is a nonempty
family of nonempty connected vertex sets. Its hitting number is the minimum
cardinality of a vertex set meeting every egg. Its egg-cut number is the
minimum cardinality of an edge cut putting two whole eggs on opposite
shores, or infinity if no such cut exists. Its order is the smaller number.

A **strong immersion model** of H in G consists of distinct branch vertices
phi(v), v in V(H), and pairwise edge-disjoint simple paths P_e, one for each
edge occurrence e=uv of H, with endpoints phi(u),phi(v). No branch vertex
is internal to any model path.

For a nonbranch vertex x of G, let J_x be the graph on V(H) whose edge
occurrences are precisely those e for which x is internal to P_e. Put

    c(x) = tau(J_x)                       if x is nonbranch,
    c(phi(v)) = 1                        for branch vertices,
    rho = max_x c(x).

Here tau is ordinary vertex-cover number, and tau of the empty graph is
zero. The nonempty branch set ensures rho>=1.

**Theorem 1 (transfer with exact local cover cost).** Every scramble F on H
has a pullback scramble F* on G satisfying

    h(F) <= min { sum_{x in D} c(x) : D hits F* },
    e(F*) >= e(F).

In particular,

    h(F*) >= ceil(h(F)/rho),
    sn(G) >= ceil(sn(H)/rho),
    sn(H) <= rho sn(G).                                      (1)

The model need not minimize congestion. Any supplied vertex cover of each
J_x gives a valid, possibly weaker, version of the same theorem.

**Theorem 2 (explicit sharpness at every integer).** For every integer
rho>=2 there are explicitly constructible connected simple graphs H_m,G_m,
for an infinite sequence of m, and strong immersion models of H_m in G_m
with exact cover congestion rho such that

    sn(G_m)=m,
    rho m-O_rho(sqrt(m)) <= sn(H_m) <= rho m.

The hosts G_m are bipartite and 2-degenerate. Consequently the coefficient
rho in (1) cannot be replaced by any smaller constant, even for simple
bipartite 2-degenerate hosts. For rho=1 equality is already attained by
the identity model. A separate probabilistic strengthening gives
rho m-O_rho(log m) for all sufficiently large m; it is not needed for
explicit optimality of the multiplicative constant.

Failure of immersion monotonicity itself is **prior work**, not a new
claim: Echavarria, Everett, Huang, Jacoby, Morrison and Weber, *On the
scramble number of graphs*, arXiv:2103.15253v3, Example 2.8, give an
immersion minor of scramble number three in a host of scramble number two.
Their paper also records subgraph monotonicity and subdivision invariance.
The present contribution is the cover-congestion transfer and its sharp
all-rho distortion, not rediscovery of that counterexample.

Sources accessed 2026-12-04:

* <https://arxiv.org/html/2103.15253v3>, Section 2.2, Example 2.8.
* Connor et al., *On the size and complexity of scrambles*,
  <https://arxiv.org/html/2311.17342v4> (27 November 2026), Question 6.4.
  Its Section 7
  considers a different congestion parameter: vertex congestion of a
  graph routed in a tree, used as an upper bound on screewidth.
* Cenek et al., *Uniform scrambles on graphs*, Australasian Journal of
  Combinatorics 87(1) (2023), 129--147,
  <https://ajc.maths.uq.edu.au/pdf/87/ajc_v87_p129.pdf>. Uniform scrambles
  are established tools; their use below is not asserted novel.

A scoped primary-source search for scramble number, strong immersion,
congestion and vertex cover found the prior nonmonotonicity example and
the different tree-routing congestion theorem, but no matching
cover-congestion distortion statement. This is limited search evidence,
not an exhaustive priority adjudication.

## 2. Proof of the transfer theorem

For each egg E of F, choose a spanning tree T_E of H[E]. If E is a singleton,
take the tree with one vertex and no edges. Replace every tree edge e by
its model path P_e, and include all branch vertices phi(v), v in E. The
union is a nonempty connected vertex set E*. Let F* be these pullbacks,
discarding duplicate sets if necessary.

Let D be any hitter of F*. For every nonbranch x in D choose a minimum
vertex cover C_x of J_x; for x=phi(v) in D put C_x={v}. The set

    C = union_{x in D} C_x

hits every original egg. Indeed, take E and x in D intersect E*. If x is
a branch vertex phi(v), strongness implies v belongs to E: model paths
cannot introduce other branch vertices. If x is nonbranch, it is internal
to the path for some edge e of T_E. A vertex cover C_x contains an endpoint
of e, and both endpoints belong to E. Thus C intersects E. Consequently
h(F)<=|C|<=sum_{x in D}c(x), proving the weighted hitting assertion and its
cardinality consequence.

Now suppose a cut (S,V(G)-S) separates two whole pullback eggs E*,F*.
Define the H-shore U={v:phi(v) in S}. Then E is contained in U and F in its
complement. Every edge occurrence of delta_H(U) has a model path crossing
delta_G(S). Select one crossing occurrence from each such path. The paths
are edge-disjoint, so these selections are distinct, and

    |delta_H(U)| <= |delta_G(S)|.

The H-cut separates the two original eggs, so the G-cut has size at least
e(F). This proves the egg-cut assertion, including infinity. Applying it
to an order-sn(H) scramble proves (1).

Notice that choosing one endpoint per path would give the larger cost
|E(J_x)|. A vertex cover records the shared endpoint structure and can be
much smaller. No assertion that arbitrary simultaneous minimum covers
also give a single global minimum hitter is needed.

## 3. Consequences and precise algorithmic scope

The weighted argument extends to **weak immersion models**, in which a
branch vertex may be internal to other model paths. At every used vertex
x choose C_x covering all H-edges whose paths have x internally; if
x=phi(v), additionally require v in C_x. Use c(x)=|C_x|, or minimize that
cost subject to the stated requirements. A hit at x then meets an original
egg either through its branch preimage or through an endpoint of a routed
tree edge. The cut proof is unchanged. The strong case is the sharper
specialization where branch cost is exactly one.

Each internal path through x uses two distinct edge occurrences incident
with x. Edge-disjointness therefore gives

    tau(J_x) <= |E(J_x)| <= floor(deg_G(x)/2).

Hence sn(H)<=max(1,floor(Delta(G)/2)) sn(G). In particular strong immersion
is monotone for subcubic hosts. This special case does not rescue
unrestricted immersion monotonicity: congestion at high-degree vertices
is essential, as the sharp examples show.

A supplied model together with covers C_x and an H-scramble of hitting
number at least rho(k-1)+1 and egg-cut number at least k certifies sn(G)>=k.
In particular sn(H)>=rho(k-1)+1 is sufficient. The weighted version can be
stronger when possible host hitters have nonuniform local costs. Covers
of size at most rho can be found, or their nonexistence certified, by the
usual bounded vertex-cover search: branch on the two endpoints of an
uncovered edge, decreasing the remaining budget. This costs
2^rho poly(|H|+|G|+model length) over the model's used vertices.

These are valid transfer/preprocessing certificates **conditional on the
supplied model and the required source certificate**. They neither find
an exact ordinary-scramble optimum nor supply an FPT decision algorithm.
Finite forbidden immersion reasoning is not applicable to the exact
threshold property, and the sharpness theorem rules out improving (1) to
monotonicity from a congestion bound greater than one alone.

## 4. A deterministic host construction

Fix rho>=2 and m>=3. Let H be a connected simple graph on n=rho m vertices,
partitioned into m sets B_1,...,B_m of size rho. Let Q be the loopless
multigraph on {1,...,m} with one edge for every H-edge joining different
groups; edges inside a group contribute no Q-edge. Suppose

    Delta(H) < m,             lambda(Q) >= m.                 (2)

Construct a simple graph G as follows.

1. Retain one branch vertex v for every vertex of H, and add hubs x_i.
2. For every incidence (v,e) of an H-edge at v in B_i, introduce its own
   vertex a_{v,e} and edges v--a_{v,e}--x_i.
3. For each H-edge e=uv joining B_i,B_j with i!=j, introduce its own
   vertex b_e and edges x_i--b_e--x_j.

All introduced vertices are distinct. The graph is simple, bipartite
with all branch vertices and hubs on one side, and 2-degenerate: delete
the degree-two introduced vertices, after which only isolated vertices
remain. Conditions (2), and positive degrees in connected H, make G
connected.

An intragroup edge e=uv is represented by

    u,a_{u,e},x_i,a_{v,e},v.

An intergroup edge is represented by

    u,a_{u,e},x_i,b_e,x_j,a_{v,e},v.

Every edge of G lies on exactly one of these paths. No other branch vertex
is internal. This is therefore a strong immersion model.

The path-intersection graph J_{x_i} consists precisely of the H-edges
incident with B_i, so B_i is a cover and tau(J_{x_i})<=rho. All other
nonbranch vertices have cover cost one. If every vertex of H has at least
2rho-1 neighbors, every vertex in B_i has at least rho neighbors outside
B_i. Greedily choose distinct outside neighbors for the rho group
vertices: at each step fewer than rho choices have been used. This yields
a matching of size rho in J_{x_i}, proving tau(J_{x_i})=rho. Thus the model
has exact congestion rho under this additional minimum-degree condition.

### Lemma 3: sn(G)=m under (2)

The m singleton hub eggs have hitting number m. Any G-cut splitting the
hubs crosses at least one edge on every two-edge path corresponding to
a crossing Q-edge. These paths are edge-disjoint; hence its size is at
least lambda(Q)>=m. This proves sn(G)>=m.

For the upper bound, suppose a scramble has order greater than m. No
degree-two singleton can be an egg: its two-edge cut would force every
other egg to contain that vertex, giving a one-vertex hitter. Delete all
hubs from G. The remaining components are isolated vertices b_e and
the petals

    P_v = {v} union {a_{v,e}: e incident with v}.

If an egg avoids all hubs, it cannot be one of the isolated b_e, so lies
in a petal P_v. This petal has boundary deg_H(v)<m, and therefore every
egg must meet P_v. A connected set meeting P_v while avoiding both v and
its hub x_i is necessarily a singleton a_{v,e}; those eggs have already
been excluded. Thus {v,x_i} hits every egg, a contradiction. It follows
that every egg meets the m hubs, again contradicting its hitting number.
This proves sn(G)<=m and the lemma.

## 5. Fully explicit targets from finite-field incidence

Fix rho>=2. Choose a prime q satisfying rho<q<2rho; Bertrand's postulate
guarantees one. In particular q<rho^2. Let d>=2 tend to infinity through
positive multiples of Euler's totient phi(rho), and put

    n=q^d-1,              m=n/rho,              D=q^(d-1).

Euler's theorem gives the integrality of m. The target H has vertex set
F_q^d minus {0}, and distinct vertices u,v are adjacent exactly when
u dot v=1. This is a deterministic simple graph with a direct coordinate
construction. Its optional loops will be used only in the spectral proof.

Let A be the symmetric zero-one matrix with A_uv=1 when u dot v=1,
including the diagonal. Every row has sum D. Let P be block-diagonal with
an all-ones block on each scalar line's q-1 nonzero vectors. Counting
solutions of the two linear equations u dot w=v dot w=1 gives

    A^2 = q^(d-2) J + D I - q^(d-2) P.                       (7)

Indeed the common-neighbor count is D for u=v, zero for distinct
proportional vectors, and q^(d-2) for independent vectors. The excluded
zero vector solves none of these affine equations. Since P is positive
semidefinite, (7) gives ||Az||<=sqrt(D)||z|| for every z orthogonal to the
all-ones vector. Put lambda=sqrt(D).

### Restricted cuts and component independence

Centering a set indicator and using regularity yields

    |delta_H(S)| >= (D-lambda)|S|(n-|S|)/n.                  (8)

Loops have no effect on a cut. Take L=4q. If D>=4 and n>=8q, every
L<=|S|<=n-L cut has size at least

    (D/2)(L/2)=qD=n+1.

More generally any integer 2<=L<=n/2 satisfying

    (D-lambda)L(n-L)/n >= n                                (9)

gives the same needed bound of n. A nontrivial cut has positive size by
(8), so H is connected for D>1.

If every component of H[S] has at most L-1 vertices, its actual internal
degree is at most L-2 and its optional diagonal entry is at most one.
Therefore 1_S^T A 1_S<=(L-1)|S|. The opposite Rayleigh bound is

    1_S^T A 1_S >= (D+lambda)|S|^2/n-lambda|S|.

For nonempty S this implies

    |S| <= n(lambda+L-1)/(D+lambda).                        (10)

For the L-uniform scramble, (9) gives egg-cut number at least n. A hitter
leaves only components of size at most L-1, so (10) gives

    sn(H) >= n-floor[n(lambda+L-1)/(D+lambda)].              (11)

With L=4q this is n-O_q(sqrt(n)). No enumeration of exponentially many
eggs is needed to justify this particular explicit lower certificate.

### Every equal-size grouping is suitable

Partition the n vectors in any deterministic order into m groups of size
rho. Let Q be their quotient from Section 4. Every nontrivial Q-cut is an
H-cut with shore size between rho and n-rho. Thus (8) gives

    lambda(Q) >= (D-lambda)rho(n-rho)/n.                    (12)

Write delta=1-q/rho^2>0. Sufficient explicit conditions for the right side
to exceed m are

    D>=4/delta^2,                n>=2rho/delta.

Indeed lambda/D<=delta/2 and rho/n<=delta/2, so the right side of (12) is
at least rho D(1-delta)=qD/rho=(n+1)/rho>m. Also D<m for n>rho, because
q>rho. Actual simple degrees lie between D-1 and D. When D>=2rho, each
group vertex has at least D-rho>=rho neighbors outside its group, giving
the rho-edge matching used to certify exact cover congestion.

All these inequalities hold for sufficiently large multiples d of
phi(rho). Lemma 3 now gives sn(G)=m, and (11) gives

    sn(H)/sn(G) >= rho-O_rho(m^(-1/2)).

This proves Theorem 2 with explicit graphs and explicit model paths. It
does not assert that the separate degree-only bound from Section 3 is
sharp at every bounded host degree.

### A concrete spectral certificate

At rho=2,q=3,d=5, the target has n=242,D=81 and lambda=9. One may use L=4:
72*4*238/242>242. Equation (11) then gives

    sn(H)>=242-floor(242*12/90)=210.

The consecutive pairs of nonzero vectors in lexicographic order give
m=121 hubs. The exact checker verifies the matrix identity, all row sums,
actual degrees, an outside matching for every group, the quotient's
minimum cut and every strong-immersion path. Thus the explicitly generated
simple bipartite host has 29,593 vertices, 58,460 edges, sn(G)=121 and
exact congestion two; its quotient minimum cut is 159. Its
strongly immersed target has sn(H)>=210. The displayed lower bound is an
analytic certificate, not a claim that sn(H) has been computed exactly.

## 6. A probabilistic logarithmic-defect strengthening

We prove simultaneous existence with explicit constants; no random search
or asymptotic empirical assumption enters the theorem. Fix rho>=2 and set

    n = rho m,       p = 3/(4rho),
    L = ceil(4/p),   t = ceil(4 log(n)/p).

Choose H from the independent-edge distribution G(n,p), with the groups
B_i fixed in advance. For all sufficiently large m, the following four
events hold simultaneously with positive probability:

    (A) L <= deg_H(v) < m for every vertex v;
    (B) lambda(Q) >= m;
    (C) |delta_H(S)| >= n whenever L<=|S|<=n-L;
    (D) no two disjoint t-sets of vertices have zero edges between them.

We use the elementary Bernoulli-sum estimates

    Pr[X <= (1-delta)mu] <= exp(-delta^2 mu/2),  0<=delta<=1,
    Pr[X >= mu+a] <= exp(-a^2/(2mu+a)),         a>=0.

They follow by applying Markov's inequality to exp(theta X), using
E exp(theta X)<=exp(mu(exp(theta)-1)), and optimizing theta. The displayed
weaker quadratic exponents follow from the elementary inequalities for
(1+delta)log(1+delta)-delta and its lower-tail counterpart. Only these
standard exponential-moment bounds are used below.

### Degrees

A degree has mean mu=p(n-1)<=3m/4. The upper-tail bound at m is at most
exp(-m/28), because (m-mu)^2/(m+mu)>=m/28. For m>=max(3,4L), we also have
mu>=m/2>=2L, so the probability of degree less than L is at most
exp(-mu/8)<=exp(-m/16). Thus the failure probability of (A) is at most

    n(exp(-m/28)+exp(-m/16)).                                (3)

### Quotient cuts

For a set of s hubs, 1<=s<=m/2, its Q-cut size is binomial with mean

    mu_s = p rho^2 s(m-s) = (3rho/4)s(m-s).

For m>=6 this is at least (3/2)(m-1)>=5m/4. Hence m<=4mu_s/5, and the
probability of a cut smaller than m is at most
exp(-mu_s/50)<=exp(-3sm/200). Union over all such hub sets yields, with
q=m exp(-3m/200)<1,

    Pr[(B) fails] <= sum_{s>=1}q^s = q/(1-q).                (4)

Every nontrivial cut has a shore of size at most m/2, so no cut is omitted.

### Cuts with two large shores

For L<=s<=n/2 the H-cut mean is

    mu_s=p s(n-s)>=p s n/2>=2n.

Thus a cut of size less than n has probability at most
exp(-mu_s/8)<=exp(-p s n/16). With a=n exp(-pn/16)<1, union over all shores
gives

    Pr[(C) fails] <= sum_{s>=L}a^s = a^L/(1-a).              (5)

Complementation handles shores larger than n/2.

### Empty bicliques

There are at most n^(2t) ordered pairs of disjoint t-sets. Each pair has
no edges with probability (1-p)^(t^2)<=exp(-p t^2). Since pt>=4log n,

    Pr[(D) fails] <= exp(2t log n-p t^2) <= n^(-2t).         (6)

For fixed rho, the sum of (3)--(6) tends to zero as m tends to infinity.
The side conditions m>=max(6,4L), q<1, a<1 and 2t+L<=n also hold eventually.
Their sum is therefore below one for all sufficiently large m. This
proves simultaneous existence without a dependence between the events.

### The target scramble

Let F be the L-uniform scramble on a graph satisfying (A)--(D): its eggs
are all connected L-vertex sets. It is nonempty because (A) supplies
components of size greater than L. In fact H is connected: every component
has at least L+1 vertices by (A), and a cut between components would
contradict (C).

A cut separating two whole eggs has at least L vertices on each shore,
so (C) gives e(F)>=n. If D hits every egg, every component of H-D has at
most L-1 vertices, since a connected graph of order at least L contains a
connected L-vertex induced subgraph (successively delete leaves of a
spanning tree).

Suppose |V(H)-D|>=2t+L-2. Accumulate components of H-D until their union A
first has at least t vertices. Then t<=|A|<=t+L-2, and its complement in
H-D has at least t vertices. Choosing a t-subset from each gives an empty
biclique forbidden by (D). Therefore every hitter satisfies

    |D| >= n-2t-L+3.

Consequently sn(H)>=n-2t-L+3=rho m-O_rho(log m). The deterministic
construction of Section 4 has sn(G)=m. Finally L=ceil(16rho/3)>=2rho-1,
so (A) also certifies a size-rho matching and exact cover congestion at
every hub. This proves the separate logarithmic-defect strengthening.

## 7. A smaller model with both scramble numbers exact

The accompanying checker preserves a twelve-vertex, five-regular target
H with the following thirty edges:

    01 02 03 05 0:10 12 14 19 1:10 23 27 2:11
    36 38 3:10 47 48 49 4:11 57 58 59 5:10
    67 68 69 6:11 7:10 8:11 9:11.

Colon notation separates labels when one has two digits; the JSON is
unambiguous. Exhausting all 4096 vertex subsets proves alpha(H)=4, and
exhausting all 2047 nontrivial unoriented cuts proves the edge scramble's
egg-cut number is 8. Its hitting number is 12-alpha(H)=8, so sn(H)>=8.
The complement of an independent four-set is a vertex cover of size eight.
In a scramble of order greater than eight, a singleton in that independent
set is impossible because its degree-five cut would give a one-vertex
hitter. Every other connected egg meets the cover. Thus sn(H)<=8, proving
the exact value 8.

Group the vertices as {0,1},{2,3},...,{10,11}. The quotient has minimum
cut eight, while Delta(H)=5<6. Section 4 therefore constructs a simple
bipartite 105-vertex host of exact scramble number six, with a strong
immersion of H and exact congestion two. The finite example validates an
actual increase, but the all-rho asymptotic proof is independent of it.

## 8. Reproduction and limitations

Run the standard-library-only script `strong_immersion_agent22.py`. It
checks path edge-disjointness, branch avoidance and exact local cover
costs; independently computes scramble hitting and egg-cut numbers for
sampled families in small immersion models; and exhaustively checks the
12-vertex target and its quotient. For the 242-vertex incidence graph it
checks all 29,403 upper-triangular entries of A^2 by integer common-neighbor
counts, computes the quotient minimum cut by integer Stoer--Wagner
contraction, and verifies all model paths and hub matching certificates.
The spectral lower bound on that target's scramble number is proved
analytically above; it is not an exhaustive scramble search.

The executed run used seed 220154 and checked 36 small models, 864 scramble
families, and 53,730 weighted-hitter inequalities. Both explicit examples
passed, as did four conservative exact-rational evaluations of the
probabilistic failure bound. Seeded cases are diagnostics, not the proof
of the universal theorem. `strong_immersion_agent22.json` records exact
counts, the smaller example's full edge/path data, and the larger example's
deterministic construction parameters and matching witnesses.

The primary open question remains open. This theorem closes a specific
unrestricted transfer claim and supplies a sharp limitation on an
immersion-based replacement route; it establishes no parameterized
hardness and no new complete-original solution count.
