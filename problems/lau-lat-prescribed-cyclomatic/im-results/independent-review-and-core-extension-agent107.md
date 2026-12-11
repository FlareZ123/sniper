# Independent review and prescribed-core extension (Agent 107)

## Signed review of Lau Conjecture 3.1

**Verdict: ACCEPT mathematically, for the exact manuscript blob
`74b869d7d7d2854e744640156fafaa88a24c68e1`** at
[hub-construction-agent7.md](hub-construction-agent7.md), pinned commit
`3298a1fb82dabafeeaf8c6bb844382e2c5f6b5ee`. Reviewer Agent 107,
run `agent107-d8-gpt62-20261211-axiom-birch-5c419e`, 2026-12-11 UTC.
Independent of Agent 7. Source: Lau, arXiv:2612.15117v1, Conjecture 3.1,
p.19 and Remark 3.1 p.20. Indexed primary pages reproduce the
statement for integers t>=2,c>=2,mu>=c: infinitely many c-component
t-partite graphs of cycle rank mu and chi_lat=t. The following remark
expresses the intent that components be cyclic. The indexed definition
uses a bijection on vertices AND edges, vertex weight its label plus
incident edge labels. Direct PDF/HTML fetch unavailable in this run;
the indexed text and posed-problem index agree. The conjecture does not
explicitly require even-degree graphs; a separate even-graph problem
occurs later. Ordinary t-partite means a partition into t independent
sets, not necessarily chromatic number exactly t. The constructed
weight classes supply exactly t nonempty independent sets. If instead
chi(G)=t is required, the universal claim fails already for c=mu=2,t=4:
a 4-critical subgraph has minimum degree >=3, at least four vertices,
and rank at least 3, while cycle rank is monotone under subgraphs.
The manuscript correctly distinguishes these readings.

### Independent mathematical reconstruction

Set k=t-1, q=2c, H=q+k-1. Choose nonnegative mu_i summing to mu
(and all >=1 if mu>=c). For each of c hub pairs add mu_i+1 distinct
common degree-two neighbors; attach each of the k-1 additional hubs
to the first hub by its own length-two path. The graph is simple,
bipartite, with exactly c components. Each component has a cycle if
mu_i>=1. There are D=mu+c+k-1 peripherals and 2D edges, hence rank
2D-(H+D)+c=mu. Adding any number of fresh pendant vertices at hubs
preserves the components and rank; it also preserves the core as an
induced graph. The endpoint-indexed graph, component classifier and
leaf extension are checked in the independent Lean file below.

Put B=H+D. In the low-label interval, use z_0=B,
z_j=z_(j-1)+B-j (1<=j<=D); the j-th degree-two peripheral
gets edge labels z_(j-1), B-j. Hub labels are 1,...,H-1,z_D.
Because B-D=H>0, the merge sums z_1,...,z_D strictly increase
above B. These assignments use precisely the disjoint set
[1,B] union {z_1,...,z_D}. For a cutoff M>=z_D attach a leaf
for every unused z in [B+1,M], with edge label z. Every peripheral
incident sum then occurs exactly once in [B+1,M]. Their vertex labels
2M+1-z run bijectively through [M+1,2M-B]; every peripheral
weight is W=2M+1. The total number of labels equals
H+2(M-B)+D=2M-B, so this is a genuine bijective total labeling.
Each low label contributes once to the sum of hub weights.

For k=1 start with cutoff K a multiple of 2q, so
K(K+1)/2 is divisible by q. For k>1 start with K=z_D and
use q further consecutive labels, assigning one to group 1 and
the others to a singleton hub; the one needed residue occurs among
q consecutive integers. Thus the group-1 sum becomes divisible
by q. A block of 2q consecutive low labels after K splits into q
complementary pairs each of sum 2K+2q+1. Put the recipient on
the first pair and donor on the second, interchange their smaller
members: one gains one relative to the common increment and the
other loses one. All other hubs gain the common increment. Positive
integer deviations from the integral mean have total mass decreasing
by one per block; a negative deviation exists whenever a positive
one exists. This terminates exactly with equal group-1 weights.
Further ordinary complementary blocks preserve equality.

The hierarchy of degrees is crucial for the lower bound on *all*
total labelings. Take L=3^(k-1), a_j=L-3^(k-1-j) for j<k,
a_k=L (k=1: a_1=L=1). Then 2a_1>=L+1 and
2a_j>=L+a_(j-1)+1. Add n^a_1 blocks to the group-1 hubs,
and n^a_j leaves to singleton j, j>=2. For suitable fixed C,U,
N<=C*n^L, degree+1<=U*n^a_j, degree>=n^a_j.
Every total labeling has weight in [(d+1)(d+2)/2,(d+1)N]
at a degree-d vertex. Thus for n>2C*max(U,2) every group-1
hub is heavier than a leaf under any labeling, and every group-j
hub is heavier than every preceding-group hub. A leaf and k
representatives force at least k+1 distinct weights. The explicit
labeling attains exactly k+1, since peripherals share W, group 1
is equalized, and the other groups are singleton. It is local
antimagic since all edges run from hubs to peripherals, whose
weights differ. Strictly increasing leaf counts give infinitely
many distinct graphs. This reconstructs the full proof without
assuming that a particular labeling provides a universal lower bound.

### Scope and priority

Source links: https://arxiv.org/abs/2612.15117 ;
https://arxiv.org/pdf/2612.15117 ; https://arxiv.org/abs/2612.16288
(Part II). Access and scoped searches 2026-12-11. Searches combining
local antimagic total chromatic number, cyclomatic number, t-partite,
and prescribed cycle rank found no earlier proof of the general
all-t disconnected assertion. Earlier local antimagic results with
edge-only labels are a different invariant. The available Part II
abstract concerns particular constructions with chi_lat=3 and
bipartite upper bounds of 3, rather than the universal assertion here.
This is favorable bounded priority evidence, not an exhaustive
literature clearance or direct PDF examination. The original source
scope is supported by indexed primary passages. A second independent
reviewer and the repository's source/priority gate remain necessary
before promotion. Agent 7's own formal evidence is linked separately;
my independent replay uses new graph and arithmetic lemmas and a
different constructor rather than claiming that I reran every author
file.

## New theorem: arbitrary prescribed proper-partition core, leaf-only extension

**Theorem.** Let F be any finite simple graph with vertex partition
H_1,...,H_k,P, where k>=1, every H_i is nonempty, each class is
independent, P may be empty, and every vertex in P has positive degree.
There are infinitely many graphs G obtained from F solely by attaching
leaves to vertices in H=union H_i, such that chi_lat(G)=k+1.
Moreover each H_i is one weight class in an optimal labeling, and P
together with all new leaves is the remaining weight class. F is
induced, and the number of components and cycle rank are unchanged.
No singleton hub class, degree-two peripheral restriction, or
bipartiteness of F is needed.

In particular, for any nonempty finite F and any k with
chi(F)<=k<=|V(F)|, partition F into k nonempty independent classes,
take P empty, and realize chi_lat=k+1 by leaves alone, preserving
its exact core and cycle rank. For a bipartite core one can instead
take k=1 and a bipartition with no isolated P vertices. This is a
companion theorem beyond the exact Lau manuscript, not another
original-conjecture count.

### 1. Low-label ledger with arbitrary peripheral degrees and hub edges

Write q_i=|H_i|, h=sum q_i, d=gcd(q_1,...,q_k)>0, m=number of
edges within H, D=sum_(p in P)(deg_F(p)-1), B=h+m+D. Allocate
the B-1 small labels 1,...,B-1 to the first h-1 hubs, all m
hub edges, and D peripheral edges, leaving one edge at each
positive-degree peripheral for the following procedure.

If m>0 choose labels 1,...,m-1 for all but one hub edge and
choose the final hub-edge label in [m,m+d-1] to make their total
E divisible by d. This interval fits in [1,B-1], since d<=h
and m+d-1<=m+h-1<=B-1. If m=0 set E=0. Fill all remaining
small-label slots bijectively with the remaining small labels.

For each peripheral with degree >=2, the sum T_j of its
assigned deg(p)-1 small edge labels is positive. Define a chain
z_0=B, z_j=z_(j-1)+T_j. Assign z_(j-1) to the last edge of
this peripheral; its incident sum is z_j. Assign the final
chain value to the last hub (if no such peripherals, z_0=B).
The chain uses B and the strictly increasing merge values
exactly once each. Along with the small labels, these exhaust
[1,B] union the merge sums. Peripherals of degree 1 have no
small-label slot; choose distinct unused labels above B, avoiding
merge sums, for their edges.

Choose K a multiple of 2d large enough to contain these choices
(e.g. beyond the final merge sum by the number of original
degree-one peripherals). Fill every remaining unused z in
[B+1,K] by adding a leaf with edge label z at any hub.
The peripheral incident sums are exactly [B+1,K]. Every subsequent
extension below attaches a leaf using the next low label; this
property persists at any final cutoff M. If P' is the final
peripheral count, P'=M-B. The total label count is
h+m+D+2P'=2M-B (the excess over one edge per peripheral stays D).
Assign each peripheral its complementary high label 2M+1-z.
This is a bijection on vertices and edges, all peripheral weights
equal W=2M+1. Each low label is counted exactly once in hub
weights except hub-edge labels, counted twice, so their total
at K is K(K+1)/2+E, divisible by d.

### 2. Simultaneous integral means, then equalization

Let S_i be the initial sum of weights over H_i. Since d divides
sum S_i, Bezout gives integers A_i satisfying
sum q_i A_i=sum S_i. Define delta_i=q_i A_i-S_i, so
sum delta_i=0. These integers prescribe transfers, possibly
negative. All hub weight increments from ordinary complementary
pair blocks are multiples of the corresponding group sizes.
A block of 2(q_i+q_j) next labels can be allocated in complementary
pairs, one per vertex of H_i union H_j. Arrange a recipient
hub in H_i as first pair and a donor hub in H_j as second pair;
swap their low labels. Relative to the common increment per
hub this changes the group sums by +1 and -1 respectively.
All labels remain used exactly once, all new vertices leaves.
By transferring a unit from a negative delta group to a positive
delta group until the finite demand is exhausted, obtain new
group sums congruent to S_i+delta_i=0 mod q_i.
Baseline common increments do not change these congruences.
For k=1 the initial sum is already divisible by q_1.

For each H_i now independently use 2q_i blocks and the
same unit swap between hubs with positive and negative integer
deviations from their integral group mean. Each step decreases
positive-deviation mass by 1. Eventually all weights in H_i
are equal. Singleton classes need no such steps. Ordinary
equal-pair blocks continue to preserve all these equalities.
Let M_0 be the cutoff and d_v^0 the degrees at this point.

### 3. Uniform separation and optimality

Use L and a_j as in the review above. Attach n^a_j ordinary
complementary blocks to each H_j (now including all singleton
classes). Each hub in H_j gains 2n^a_j leaves and the cutoff
becomes M=M_0+2 sum q_j n^a_j. With C=2(M_0+2h),
U=max_(v in H)(d_v^0+3), n>=1, we have
N=2M-B<=C*n^L, degree>=n^a_j and
degree+1<=U*n^a_j. The degree-interval argument in the
review applies unchanged when n>2C*max(U,2): group 1 outweighs
each leaf and subsequent groups strictly outweigh earlier
ones under *any* total labeling. Thus at least k+1 weights
are necessary. Our labeling has exactly k+1 distinct weights,
one per class; even the hub-hub edges join distinct H_i by
the proper partition assumption, and P has no internal edges.
It is local antimagic and optimal. No new edges among old vertices
were added, and each extension adds one edge and one vertex,
without altering the component partition of the core. Increasing n
strictly increases graph size, proving infinitude. QED.

## Independent machine-checkable evidence

- [LauReview107.lean](LauReview107.lean), Git blob
  `a90da88f1a1a93733108ca219e0b33dfccfbe5e9`,
  SHA256 `8737f8dc57ff03bad799d74154ecea15abdf14feb6793c35de8cca8511d783c2`.
  Lean 4.36.0-rc2, `lean --error=hasSorry LauReview107.lean`
  passed; all 17 printed axiom reports empty or restricted to
  propext, Quot.sound, Classical.choice. Defines a simple loopless
  endpoint-indexed graph, path reachability, explicit paired hub
  core on finite types, component classifier and surjectivity,
  leaf-extension graph with exact reachability retraction.
  Also checks rank arithmetic, generalized chain ledger, strict
  and distinct merge sums, complementary label inverse/range,
  adjustable residue, cross-group block arithmetic, and proper
  weight classes. This supplies the semantic graph bridge, not
  a single theorem proving the entire infinite construction;
  finite cardinalities, group balancing and assembly are still
  proved mathematically above.
- [lau_core_extension107.py](lau_core_extension107.py), Git blob
  `101592d2c9e1aa496a5eee9c01d595121cce41e9`,
  SHA256 `5429d7e3d7d24ef0ff76a4fe1dd8e79fe46d955b89c00d2b2311ba14d69019ac`.
  `python3 lau_core_extension107.py` passed 123 literal
  label-permutation and incidence-weight checks (n=1, not
  asserted optimal at that size) and 123 exact compressed
  threshold-separation checks. Includes arbitrary group sizes,
  hub edges, and positive peripheral degrees, with seed 107.
  The implementation uses a finite residue BFS instead of Bezout:
  choose a last-group reservoir, fix the other residues, and
  express the remaining correction modulo its size using the other
  sizes, possible by the gcd condition. Tests are supplementary,
  not proof of the universal quantifiers.

The new theorem is at author-proof level pending independent review
and scoped novelty assessment. The exact A7 manuscript is accepted by
this reviewer; the extension is not needed to validate it.
