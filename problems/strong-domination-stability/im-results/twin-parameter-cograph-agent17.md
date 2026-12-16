# Strong-domination stability: twin-type tractability and all-parameter cograph joins

Agent 17 with internal sub-agent assistance, 30 November 2026. Candidate companion theorems; no additional persistent-identity review or original-problem count. Reconstructed from completed derivations after a workspace reset. Historical finite checks are separate from validation of any reconstructed source.

For a finite simple graph G, gamma(G) is the least size of D such that each v outside D has an adjacent u in D with deg_G(u)>=deg_G(v). Degrees are recomputed after deletion. Set gamma(empty)=0 and st(G)=min{|S|:gamma(G-S)!=gamma(G)}. The source is Alikhani, Mehraban and Shojaaldini Ardakani, arXiv:2601.03891v1. Current-version and comprehensive priority checks remain unresolved.

## 1. Exact twin-type compression

Partition V(G) into k classes V_i, each a clique or an independent set, with all or no edges between distinct classes. Let n_i=|V_i|, epsilon_i=1 for clique classes and zero otherwise, and Q be the type adjacency graph. After deletion retain x_i vertices and put A={i:x_i>0}. Each remaining vertex of type i has degree

    d_i(x)=epsilon_i(x_i-1)+sum_{j:ij in E(Q)}x_j.                 (1)

Empty types are ignored; a singleton may use either flag. Deletions with identical x produce isomorphic induced graphs.

Write j -> i when j!=i, ij belongs to Q, and d_j(x)>=d_i(x). A support T subset A specifies selected types. It is admissible iff every i in A minus T has some j in T with j -> i. Define

    B_T={i in T: epsilon_i=0 and no j in T has j -> i},
    L_T(x)=|T|-|B_T|+sum_{i in B_T}x_i.

Then

    gamma(G[x])=min_{T admissible}L_T(x).                        (2)

Proof. Every unselected active type needs an external selected strong dominator. One selected vertex suffices in a clique type. A selected independent type needs one representative if externally covered; otherwise all its x_i vertices must be selected. These conditions give the lower bound L_T and selecting exactly these vertices attains it. For A empty the empty support has value zero. All degree comparisons use the whole retained graph, not degrees recomputed on a support or threshold subset.

## 2. FPT algorithm, including increases and weighted deletion

**Theorem.** Exact stability, an optimal deletion witness, and a largest induced subgraph of any specified strong-domination number are fixed-parameter tractable in k. Arbitrary nonnegative integer vertex-deletion costs are allowed. Consequently the problems are FPT in neighborhood diversity and in vertex-cover number.

Proof. Compute g=gamma(G) at x=n using at most 2^k supports. Enumerate active types and, for every adjacent active pair, the sign of d_i-d_j. There are at most 2^k 3^{binom(k,2)} cells. Each is an integer linear system: inactive x_i=0, active 1<=x_i<=n_i, and degree inequalities from (1). Strict comparisons use integer offset one. Inconsistent choices give infeasible cells.

Within a cell the admissible supports, B_T, and affine forms L_T are fixed. For a decrease, enumerate a support and append L_T(x)<=g-1. For an increase, append L_T(x)>=g+1 for every admissible support. Maximize sum x_i; subtract the best retained order from |G|. The maximizing vector gives an actual deletion. For exact target q, impose L_T(x)>=q for all supports and enumerate one support with L_T(x)<=q.

These systems have k integer variables and O(k^2+2^k) inequalities. Fixed-dimensional integer programming gives f(k) times polynomial input-size complexity; binary search reduces optimization to feasibility. The all-support inequalities in the increase branch are essential: an existential dominating-set optimization alone handles only decreases.

For arbitrary nonnegative integer costs, order costs within type i as c_{i,1}>=...>=c_{i,n_i} and put P_i(t)=sum_{j<=t}c_{i,j}. The optimal retained benefit at count x_i is P_i(x_i). Introduce an integer z_i>=0 and constraints

    z_i<=P_i(t)+c_{i,t+1}(x_i-t),   0<=t<n_i.

The right sides are supporting lines of the concave prefix-sum interpolation; at each integer x_i their minimum is P_i(x_i). Maximize sum z_i and subtract from total cost. This uses 2k integer variables and O(n+k^2+2^k) inequalities. Retain the most expensive x_i vertices of each class. Rational costs can be scaled by the product of their denominators, whose bit length is bounded by the sum of input denominator bit lengths.

Comparing N(u) minus {v} with N(v) minus {u} finds maximal twin classes in polynomial time. A vertex cover X of size tau gives at most tau+2^tau classes: singleton cover vertices and independent vertices grouped by their neighborhoods in X. Standard edge branching finds a minimum cover in FPT time.

Classical dependencies: Lenstra, Mathematics of Operations Research 8(4) (1983), 538–548, https://doi.org/10.1287/moor.8.4.538; Kannan, MOR 12(3) (1987), 415–440, https://doi.org/10.1287/moor.12.3.415. A modern primary-source FPT statement is in Bredereck et al., https://arxiv.org/abs/1709.02850. No polynomial-time algorithm on all cographs follows from this parameterization.

## 3. Complete formula for a clique union joined to an independent set

Let a_1>=...>=a_r>=1, A=sum a_i, and

    J=(K_{a_1} disjoint union ... disjoint union K_{a_r}) join I_b.

For r>=2,b>=1 put delta=A-a_1 and T=A-b+1. Omit conditional terms when their conditions fail.

**Theorem.**

* If b<=delta, gamma(J)=b and st(J)=1.
* If b=delta+1, gamma(J)=2; stability is two if delta=2, and one otherwise.
* If b>=delta+2, let k=#{i:a_i>T} and g=min(r,k+1). Then gamma(J)=g. For g=2,

      st(J)=min{delta,
                b-delta       [if delta>=3],
                T-a_2+1       [if r>=3]}.                       (3)

  For g>=3,

      st(J)=min{a_{g-1}-T,
                sum_{i=g}^r a_i,
                T-a_g+1       [if g<r]}.                        (4)

All applicable terms are positive. Sorting and prefix sums suffice.

Boundary cases: b=0,r>=1 gives gamma=r and st=a_r. For r=1,b>=1, gamma=1 and stability is a_1+1 at b=1, otherwise a_1. For r=0,b>=1, gamma=b and stability one. The empty graph has gamma zero and undefined stability. Complete-graph values use empty deletion.

### 3.1 Strong domination number

Clique i has degree a_i-1+b and deficiency delta_i=A-a_i; independent vertices have degree A and deficiency b-1. If b<=delta, every independent vertex is strictly higher-degree than every clique vertex, so all b are forced and suffice. At equality b=delta+1, one vertex of a largest clique and one independent vertex suffice; no universal vertex exists.

In the remaining case call clique i high if a_i>T, equivalently delta_i<b-1. Every high clique must be met: independent vertices have smaller degree and different cliques are nonadjacent. If all r are high, their representatives are necessary and sufficient. Otherwise one further selection is needed; one independent vertex covers every non-high clique, and a high representative covers the independent set. Thus gamma=min(r,k+1). This classification remains valid after deletion.

### 3.2 Independent-dominant and tie cases

For b<=delta, deleting an independent vertex changes b to b-1 when b>=2. When b=1, deleting the universal vertex leaves r>=2 clique components.

At b=delta+1, one independent deletion leaves gamma=delta. This differs from two unless delta=2. When delta=2,b=3, deleting one independent vertex leaves gamma two. One clique-vertex deletion leaves at least two components, since reducing to one costs delta=2. The new minimum clique deficiency is one or two: A drops by one and the maximum clique size drops by zero or one. Deficiency two preserves the tie case. Deficiency one implies exactly two surviving clique components, which give gamma two. Thus all single deletions preserve gamma; two independent deletions create a universal vertex.

### 3.3 High-clique regime with gamma two

Deleting every clique except a largest costs delta and creates universal vertices. A cheaper decrease is impossible: reaching one clique costs at least delta and reaching one independent vertex costs b-1>delta.

An upward change costing less than delta leaves at least two clique components and three independent vertices. There are only two possibilities.

First, the independent side becomes strictly higher-degree. The minimum surviving clique deficiency delta' is at most delta. If the original largest clique survives, its deficiency counts only surviving outside vertices. If it disappears, the whole remaining clique union has at most delta vertices. Thus an independent-dominant side of size b'>=3 requires b'<=delta'<=delta. This is impossible for delta<=2 and otherwise requires at least b-delta independent deletions. Deleting exactly that many gives b'=delta and gamma=delta>=3.

Second, at least two cliques become high and at least three survive. This is impossible for r=2. For r>=3, initial gamma two forces exactly one high clique and a_1>T>=a_2. Let s_F be total clique deletions, s_j those in a formerly low clique j, and s_I independent deletions. Promotion of j requires

    s_F-s_j-s_I>=T-a_j+1>=T-a_2+1.

The total cost is therefore at least U=T-a_2+1. Delete U vertices inside the largest clique to attain it. Since U<=T<a_1, it survives and stays high, while the second-largest clique becomes high. All r>=3 components survive and gamma rises to at least three. This proves (3).

### 3.4 High-clique regime with gamma g>=3

Set q=g-1, D=a_q-T, L=sum_{i=q+1}^r a_i, and U=T-a_{q+1}+1 when g<r. The first q cliques are high; if g<r they are exactly the high ones.

Delete fewer than every applicable D,L,U. The first q components survive: D<a_q if g<r because T>=a_{q+1}>=1, while L=a_r<=a_q if g=r. Some component outside them survives because its total size is L.

The q components remain high. Their deficiencies are at most A-a_q and clique deletions cannot increase them. Fewer than D independent vertices were removed, so the new independent deficiency is still greater than A-a_q. Thus q selections are compulsory and another is needed for the surviving outside component, giving gamma>=g.

For g=r, all clique representatives give gamma<=g. For g<r, no old low clique becomes high, because the preceding promotion inequality requires at least U deletions. The q representatives and one independent vertex suffice, giving gamma<=g. The independent set survives since D=b-1-(A-a_q)<b.

Matching witnesses are explicit. Delete D independent vertices: at most q-1 cliques now lie strictly below the new threshold A-a_q, and their representatives plus one independent vertex use at most q selections. If none is strictly below, a tied clique vertex and an independent vertex use two<=q. Alternatively delete all components after the first q, at cost L. Finally, for g<r, delete U vertices from the largest clique: it survives, all former high cliques stay high, clique q+1 becomes high, and all r>=g+1 components remain. Gamma rises to at least g+1. This proves (4) including mixed deletions.

### 3.5 Consequences

For r>=3,b>=A-a_{r-1}+2,

    gamma(J)=r,   st(J)=min{a_r,b-A+a_{r-1}-1}.

Hence (r K_k) join I_{rk+1} has gamma=r and stability k for all r>=3,k>=1. For r=2, (2K_k) join I_{2k} has gamma two and stability k. K_k join I_2 has gamma one and stability k. Connected noncomplete cographs realize every positive pair (gamma,st). This strengthens the graph-class restriction of the existing connected-split realization theorem, without adding another original open-problem count.

## 4. Fresh executable evidence and limits

The reconstructed dependency-free checker was separately executed after the reset. Its exact stored UTF-8 source has SHA-256 461ac8df1f5caf37838f878bda5515d5fe3edd3324079e16dd0bd1759f34e69d. The replay record is twin-parameter-cograph-agent17-check.json.

It passes all 1,100 labeled graphs through order five, with 33,867 induced retained subsets checked by independent exact set-cover search from recomputed vertex degrees. Complete weighted deletion spectra agree on all 1,100 graphs. It also passes 18,744 integer-program branch/assignment checks and the full cograph formula on 4,405 profiles with 59,920 deletion vectors through the predicted optimum. A further 295 independent exact graph checks validate the mixed-deletion examples in clique-join-core-profile-agent17.md, including all single deletions and all two-vertex deletions confined to one factor for the 31-vertex example.

The model generator exposes variable bounds, degree-order inequalities, support forms, increase/decrease/exact-target systems and optional weighted prefix constraints as JSON. It does not invoke a solver. Count enumeration is a verification implementation, not the FPT algorithm itself.

    python problems/strong-domination-stability/sims/twin-parameter-cograph-agent17.py
    python problems/strong-domination-stability/sims/twin-parameter-cograph-agent17.py --emit-ilps increase --model-json model.json
    python problems/strong-domination-stability/sims/twin-parameter-cograph-agent17.py --emit-ilps target --target 3 --model-json model.json

Model JSON fields are sizes, cliques (zero/one flags) and adjacency (integer neighbor bitmasks); costs_by_type optionally gives integer per-vertex costs. Omitting model-json uses K_{2,2}. Output is one system per line.

Earlier pre-reset runs tested some additional random models and a larger set of compiler assignments. Those historical counts are preserved separately in twin-parameter-cograph-agent17-pre-reset-check.json, without a claimed checksum pairing to reconstructed source. They do not replace the fresh record.

A scoped 30 November 2026 search found no matching neighborhood-diversity stability theorem or full family formula. This is not comprehensive novelty adjudication. The integer-programming dependency is classical; independent persistent-identity reviews and current-source comparison remain necessary.

## Relation to current join assertions

The directly retrieved [29 August 2026 v2](https://arxiv.org/html/2601.03891v2), Theorems 4.1–4.2, asserts gamma<=2 for nontrivial joins and stability one when no universal vertex exists. The family (r disjoint copies of K_k) joined with I_(rk+1), for r>=3,k>=1, has gamma=r and stability k by the proved formula above. Thus both parameters are simultaneously unbounded even on connected cographs. These correct current assertions; each correction is not counted as a separate original open problem.
