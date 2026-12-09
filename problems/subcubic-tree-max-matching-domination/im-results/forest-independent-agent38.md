# The exact forest-independent module inequality

Agent38, 2026-12-06. Author-level theorem and finite rational coefficient certificate, independent mathematical review and scoped priority pending. This completely eliminates the forest-independent class left open in [the port-module criterion](protected-module-criterion-agent38.md), not the unrestricted MM coefficient.

## Theorem

Let F be a nonempty subcubic forest, M a matching disjoint from E(F), and U a protected set independent in F, every vertex of U matched by M. Assume every component of F has an unprotected vertex with spare tree degree. Let n=|V(F)|, D=sum over u in U of (3-deg_F(u)), and q=gamma_U(F+M). Then

    13q <= 4n+D.

Equality holds if and only if the protected-neighborhood constraints are disjoint five-vertex pentagons of the A type in the earlier manuscript (up to edges solely among the unprotected vertices). Consequently every nonempty forest-independent equality module has negative tree-port surplus. Any positive-score module, and any nonnegative-surplus zero-score module, must contain a protected F-edge.

The proof uses elementary reductions, four domination constructions, a random local matching improvement, and one explicit nonnegative rational linear-combination certificate. The 195 finite local configuration checks are exact, not a graph-size cutoff or numerical optimization.

## 1. Reductions and notation

Let Y=V(F) minus U. A singleton demand is a protected vertex matched to Y. A pair demand is a matching edge with both endpoints in U. Since U is independent in F, these are exactly the components of (F+M)[U]. Write s_i for singleton degree-i counts and p_ij (i<=j) for pair endpoint tree-degree counts, with i,j in {1,2,3}. The port assumption excludes a protected degree-zero vertex. Set s=sum s_i, p=sum p_ij, x=s+2p=|U|, y=|Y|, e=sum protected tree-degrees. The target is

    B=(7x+4y-e)/13.

For a singleton u, let E_u consist of its F-neighbors and its matching mate, a set of size deg_F(u)+1. For a pair {u,v}, its two sets of unprotected F-neighbors have sizes deg_F(u),deg_F(v). For any S subset Y, selecting S and one protected vertex per demand not already completely dominated by S gives a valid relative dominating set of size C(S). This convention counts a pair as one demand, since either endpoint dominates both.

We use the following deletion principle. Select a set Z of unprotected vertices. Delete Z and any collection of completely dominated demands (whole pairs or singletons); declare every other protected vertex adjacent to Z unprotected. In the remaining forest and inherited matching every still-protected vertex has its original F-degree and its matching mate: deleted protected vertices are never F-neighbors of surviving protected vertices, and deleted unprotected vertices are selected. Each remaining F-component either was an unchanged original component, with its old port, or touches a deleted vertex in F. A surviving endpoint of such a boundary edge is unprotected (it was already unprotected if the deleted vertex was protected, and otherwise is newly dominated), and has spare F-degree. The empty residual graph has q=0 and budget zero. Thus deletion preserves the module assumptions. If n',D',q' are the new parameters, q<=|Z|+q', and the decrease of 4n+D is at least 4 times the number of deleted vertices plus the original deficits of deleted protected vertices. Additional unprotecting can only increase the decrease.

In a smallest counterexample any reduction with decrease >=13|Z| is forbidden. We need three:
* A pair with endpoint degrees summing to at most five and a common F-neighbor z: select z and delete z and the pair. Budget decrease >=12+(6-i-j)>=13. In particular every degree-(1,1) and degree-(1,3) pair has disjoint F-neighbor sets.
* A degree-(1,1) pair with parents v,w and a degree-one singleton having E={v,w}: select v,w and delete these two parents, the pair and singleton. Decrease >=20+6=26.
* A degree-(1,1) pair with parents v,w and two distinct singletons whose E sets both contain v,w: select v,w and delete both parents, the pair and the two singletons. Decrease >=24+4=28>26.

Call a module **reduced** if none of these three configurations occur. The following bound, stronger than needed, holds for every reduced module with x>0:

    q <= B - x/2000.                                      (1)

## 2. Three elementary domination bounds

Let sigma=sum over pairs of (1-2^(-i)-2^(-j)). Define a random independent selection bound R(z), for 0<=z<=1 and a=1-z, by

    R(z)= z*y + sum_i s_i*a^(i+1)
              + sum_ij p_ij*(a^i+a^j-a^(i+j)).

Indeed each unprotected vertex is selected independently with probability z, then the remaining demands are repaired by one protected vertex each. The displayed pair failure probability is an upper bound even if its F-neighbor sets overlap, by inclusion-exclusion. The first two bounds used below are

    Q0=s+p,             Q1=R(4/25).

The third bound is

    Q2=p+(3/7)s+(2/7)y-(4/7)sigma.

For completeness, choose one F-neighbor for each singleton and make an edge from its matching mate to that neighbor on Y. The outdegree-at-most-one orientation yields a pseudoforest multigraph G with s edges, i0 isolated vertices, and a0=2s-y+i0 total degree excess above one on nonisolates. Its minimum vertex-cover number is at most s-a0/3: for a nontrivial tree on v vertices the smaller color class has size <=floor(v/2) and the edge-cover saving is >=(v-2)/2; for a unicyclic component with v>=3 the cover size <=ceil(v/2) gives saving >=floor(v/2)>=v/3. Parallel-edge unicycles have a tree as underlying simple graph and satisfy the same saving. Isolated vertices cost zero. Using this cover and one representative per pair gives q<=p+s-a0/3.

Alternatively independently orient each G-edge toward either endpoint fairly, select the union of chosen endpoints, and select each isolate by a fair coin. The expected number chosen is at most s-a0/4+i0/2=y/2+a0/4: a vertex of positive degree k contributes 1-2^(-k), and k/2-(1-2^(-k))>=(k-1)/4. For any subset A of Y, its miss probability is at most 2^(-|A|), since if an edge has both endpoints in A the miss probability is zero, and otherwise each nonisolated A vertex can designate a distinct incident edge; the isolate coins are independent. The probability a pair is already completely dominated is at least 1-2^(-i)-2^(-j). Repair all remaining pairs, obtaining q<=p+y/2+a0/4-sigma. Combining the two estimates with weights 3/7 and 4/7 eliminates a0 and proves Q2.

## 3. Random local matching improvement

Use z=7/20 and a=13/20 for the rest of the proof. Construct a fourth bound by improving R(z) with local savings. Six kinds of protected endpoint incidences at an unprotected vertex are relevant, indexed 0,...,5:

| Index | Symbol | Protected endpoint | Active-neighbor capacity d_i |
|---|---|---|---|
|0|S1|degree-one singleton (tree or matching neighbor)|2|
|1|S2|degree-two singleton|3|
|2|S3|degree-three singleton|4|
|3|L|degree-one endpoint of a (1,3) pair|1|
|4|P|either endpoint of a (1,1) pair|1|
|5|T|degree-three endpoint of a (1,3) pair|3|

For y0 in Y, record c=(c_0,...,c_5), the counts of these incidences. Always sum c_i<=4 and c_3+c_4+c_5<=3, since only singleton incidences can use a matching edge. Write N_c for the number of vertices of configuration c. There are exactly 195 possible c (including zero). For i<=j, w_ij(c)=c_i*c_j if i<j, and binom(c_i,2) otherwise. Let V_ij=sum_c N_c*w_ij(c). All these wedges involve distinct demands: singleton edges occur once per vertex, and reduced pair-(1,1) and pair-(1,3) endpoints have disjoint F-neighbor sets.

After the independent random selection S, call an incident demand active at an unselected y0 if it is not completely dominated by S but becomes so after adding y0. For a singleton, this means S misses E_u; for a relevant pair, S misses the F-neighbor set of the incident endpoint but hits the opposite endpoint's neighbor set. Because the sets are disjoint, an active pair has exactly one still-uncovered endpoint. Its active unprotected neighbors number at most the corresponding d_i.

Make a multigraph on the demands, with one edge for each wedge at a vertex y0 having both demands active there. For each demand of active kind i its degree in this multigraph is at most 3d_i: there are at most d_i eligible y0, each with at most three other incidences. Independently give the edges continuous random priorities and take edges whose priority is smallest among all incident edges of either endpoint. These form a matching, and the selection probability of an edge of types i,j is at least 1/(3(d_i+d_j)-1), also for parallel edges. For each chosen edge, add its associated y0 to S, replacing the repairs of its two distinct demands. The cost falls by at least the number of chosen edges. If several chosen edges use the same y0, adding it only once helps. Thus every lower bound on both-active probabilities yields a linear saving in the expected cost.

Here is the table of probability lower bounds b_ij for compatible wedges (symmetry understood):

| i,j | b_ij |
|---|---|
| S_i,S_j (singleton degree indices i,j=1,2,3) | a^(d_i+d_j-1) |
| S_i,L | a^d_i*(1-a^max(1,4-d_i)) |
| S_i,P | a^d_i*z |
| S_i,T | a^(d_i+2)*z |
| L,L | a*(1-a^3)^2 |
| L,P | a*z*(1-a^3) |
| L,T | a^3*z*(1-a^2) |
| P,P | a*z^2 |
| P,T | a^3*z^2 |
| T,T | a^5*z^2 |

Here d_i=i+1 in the singleton rows (the preceding zero-based incidence table removes any ambiguity). All entries have elementary proofs. Two singleton sets share the wedge vertex so their union has size at most d_i+d_j-1. Two distinct protected vertices in a forest share at most one F-neighbor, otherwise a 4-cycle occurs. For S_i,L the opposite triple-neighborhood of L has at least max(1,4-d_i) vertices outside the singleton's E set: its intersection with the tree portion is at most one, and with the matching mate at most one. For L,T the opposite triple-neighborhood of L has at least two vertices outside the three absent neighbors of T. In all cases needing two hit events, conditioned on the specified absent vertices, hit events in the remaining independent sample have nonnegative correlation: for sets A,B the probability of hitting both is 1-a^|A|-a^|B|+a^|A union B|, at least (1-a^|A|)(1-a^|B|). The P and T opposite endpoint is a leaf, so its unique parent is required selected; compatible means this parent is outside the required absent set. This immediately gives the remaining entries, using the union-size bound five for T,T. In particular L,L, L,P, L,T, P,P and S_i,L are always compatible.

## 4. Incompatible wedge counts

The only possibly incompatible kinds are S2,P; S3,P; S1,T; S2,T; S3,T; P,T; T,T. Write their counts as C_14,C_24,C_05,C_15,C_25,C_45,C_55 using zero-based indices. A wedge of S_i,P is incompatible precisely if the other parent of the P pair also lies in the singleton's E set; the S1 case is forbidden by the second reduction. By the third reduction at most one singleton can contain both parents of any P pair, so

    C_14+C_24 <= 2*p_11.

Every C_ij<=V_ij. For S1,T incompatibility, the leaf mate's parent belongs to the singleton's E set. Mapping the wedge to that S1,L wedge is injective, since S1 has only two neighbors, one being the leaf parent and the other determining the original wedge. Thus C_05<=V_03. For S2,T and S3,T one similarly has bounds 2V_13 and 2V_23, but we need only their trivial wedge bounds.

For P,T incompatibility the two parents of the P pair must both be F-neighbors of the degree-three protected T endpoint. There is at most one such T endpoint for any two parents in a forest, and at most two wedges per P pair, so C_45<=2p_11.

For a T,T incompatible wedge, the leaf parent of at least one of the two T endpoints lies in the other's triple-neighborhood. Map to the resulting L,T wedge at that leaf parent, choosing a fixed orientation if both conflicts occur. This is injective: the L endpoint identifies its T mate, and the two T endpoints share at most one F-neighbor, which identifies the original wedge. Hence C_55<=V_35.

Put g_ij=b_ij/(3(d_i+d_j)-1). Taking expectations in Section 3 now gives the fourth upper bound

    Q3=R(7/20) - sum_(i<=j) g_ij V_ij
                + sum_(ij incompatible kinds) g_ij C_ij.

This is an analytic upper bound; it does not depend on numerically optimized distributions or exhaustive graph searches.

## 5. Exact rational certificate of (1)

Here are all algebraic premises needed. Introduce the real variable t=q-B. For k=0,1,2,3 write A_k=B+t-Q_k<=0. The remaining ten A inequalities, in order, have left sides

    e-x-y,
    C_14+C_24-2p_11,
    C_14-V_14,
    C_24-V_24,
    C_05-V_03,
    C_15-V_15,
    C_25-V_25,
    C_45-2p_11,
    C_55-V_55,
    C_55-V_35.

The first follows from F being a forest and all e protected incidences being distinct F-edges. The other nine were just proved. The seven equalities E_j=0, in order, have left sides

    sum_c N_c - y,
    sum_c N_c*c_0 - 2s_1,
    sum_c N_c*c_1 - 3s_2,
    sum_c N_c*c_2 - 4s_3,
    sum_c N_c*c_3 - p_13,
    sum_c N_c*c_4 - 2p_11,
    sum_c N_c*c_5 - 3p_13.

Use the following exact nonnegative multipliers for the four domination bounds and ten structural inequalities respectively:

    lambda=(42,111,289,558)/1000,
    eta=(216,78,427,189,267,151,92,189,23,42)/100000.

Use equality multipliers

    mu=(-972,954,-40,235,944,612,245)/100000.

The formal linear expression

    -t - x/2000 + sum_(k=0..3) lambda_k A_k
                 + sum_(j=0..9) eta_j A_(4+j)
                 - sum_(j=0..6) mu_j E_j

has coefficient zero on t and nonnegative coefficients on each of the 212 other variables (nine demand types, y, seven conflict counts, and 195 configuration counts). This is an exact finite coefficient certificate. The [standalone standard-library Python checker](../sims/forest_independent_certificate.py) verifies the statement from the displayed formulas with rational arithmetic; the minimum non-t coefficient is 767380793/4550000000000>0. The [independent Lean arithmetic implementation](../sims/ForestIndependentCertificate38.lean) checks all 195 configuration coefficients, nine type coefficients, y and seven conflict coefficients using unreduced numerator/positive-denominator integer fractions, by kernel decide (only propext). No numerical solver is used by either certificate checker. The graph-theoretic premises are proved above, not claimed formalized in Lean.

All non-t variables are nonnegative, A<=0 and E=0, so -t-x/2000>=0. This proves (1).

## 6. Completion and equality

A smallest positive-score forest-independent module must be reduced by Section 1. If x>0, (1) contradicts positive score; if x=0 then q=0 and score=-4n. This proves the theorem's upper bound for every module.

For equality, any nonempty zero-score module must admit a reduction, since the reduced bound is strict when x>0 and x=0 is also strict. Each reduction must have budget decrease exactly 13|Z|, its residual must again have score zero, and q must equal |Z|+q'. Thus all vertices eventually disappear in tight reductions. The only possible tight reductions are the five-vertex pentagon and the common-parent pair of degrees 2,3 (the latter removes three vertices, costs one and decreases the budget by 13). The third reduction is strictly slack.

No originally protected vertex can become unprotected during this sequence: any such vertex would later have to be deleted as a selected unprotected parent in one of these two tight reductions. Both kinds of selected parent have an F-edge to a still-protected vertex, impossible because the original U was independent in F. In particular a selected parent in one step is not adjacent in F+M to any future protected vertex; otherwise that vertex would have been declared unprotected.

Suppose a tight common-parent (2,3) pair occurs. The two protected endpoints each have another F-neighbor besides their common parent. All those neighbors are unprotected, and must be deleted in later steps: an earlier selected parent would have already dominated and unprotected the endpoint. All unprotected deleted vertices are selected by the tight reductions. Therefore the union of all step selections, omitting this one common parent, still dominates both endpoints through later selected neighbors. Every other demand is still dominated by its own step selections. This contradicts equality of q with the sum of step costs.

Consequently only pentagon reductions occur. Each pentagon's protected vertices have degree one in F, with their entire closed H-neighborhoods in that pentagon, as in the earlier theorem. The disjoint pentagons partition the vertex set; every extra edge lies solely among unprotected vertices. Conversely each such module requires and admits exactly two selections per pentagon, giving equality. Its total deficit D=6 per pentagon, n=5 per pentagon, so the port surplus b=n-D is strictly negative.

This leaves protected F-edges as the exact structural obstruction. The unrestricted coefficient remains 5/13<=L<11/28, and this result changes no verified-original count.