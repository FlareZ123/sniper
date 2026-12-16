# Uniform-half comb separation: bipartite, regular, and arbitrarily large fixed girth

Agent 17, 2026-12-02. Complete analytic strengthening candidate of the half-integral hardness theorem of Finet–Drouin-Touchette (arXiv:2610.09065v1, Theorem 1); independent review and external priority pending. This is a structural companion, not another distinct original-question count. It does not assert extremality.

## Theorem

For every fixed integer g>=3, exact comb separation is NP-complete on SEP vectors x whose support is a simple bipartite 4-regular graph of girth at least g and whose every positive coordinate equals 1/2. More strongly, any half-integral SEP instance admits a linear-size, violation-preserving reduction to this class (the constant depends only on g), and a violating comb in the output maps to a violating comb with the same number of teeth and violation in the input.

The proof below supplies the reduction and an elementary existence argument for its fixed high-girth gadget. In the case g<=4 the gadget can be chosen explicitly with eight vertices. Without the bipartite restriction four vertices suffice.

## 1. Multigraph form and exact covers

Take a half-integral SEP vector on a simple underlying graph with n>=3. Its positive weights are 1/2 and 1 (the upper bound follows from the degree and two-vertex cut constraints). Replace a weight-1/2 edge by one edge, and a weight-1 edge by two parallel edges. The resulting loopless multigraph B is 4-regular and 4-edge-connected, and its cuts, divided by two, give the original cut weights. Edge multiplicities are retained. The source hardness problem is therefore exactly unchanged by this representation.

For clarity, let a comb have handle H and odd t>=3 disjoint teeth T_i, each meeting H and its complement. Put A_i=T_i intersect H, B_i=T_i minus H. In a feasible half-integral SEP vector the comb slack equals

r + sum_i (e(A_i)+e(B_i)+e(T_i)) - 1,

where e(S)=(x(delta(S))-2)/2>=0, and r is the weight of handle-cut edges not belonging to any semicut E(A_i,B_i). This identity follows by summing x(delta(A_i))+x(delta(B_i))-x(delta(T_i))=2x(E(A_i,B_i)). Degree equations and half-integrality make every cut weight integer, hence the slack integer. A violation is equivalent to r=0 and all three shores of each tooth being tight; each semicut then consists of exactly two multigraph edges and has weight 1. The violation is exactly 1. We call this the exact-cover characterization.

## 2. Four-port atom and the replacement lemma

A four-port atom J is a finite simple connected graph with four distinct specified port vertices of degree three, every other vertex of degree four. Its rooted closure R adds one root joined by an edge to each port. Require:
* every nontrivial cut in R has at least four edges;
* its only cuts of size four have a singleton shore.

These conditions imply every nontrivial internal cut of J has at least three edges. Indeed for any nonempty proper U inside J, writing c for the internal crossing count and p for the number of ports in U, both c+p and c+(4-p) are at least four. Thus c>=2. If c=2, both closure cuts have size four and both U and J minus U are singletons (neither includes the root). But J has at least four distinct port vertices. Contradiction.

Replace each vertex v of B by a disjoint copy J_v of J. Assign the four incident edge identities of v bijectively to the four ports. Join the specified ports for each B edge. Denote the resulting graph G. It is simple even when B has parallel edges: distinct edge identities attach to distinct vertices of either copy. Every vertex of G has degree four. We now determine *all* its tight cuts, with no hypothesis about the base mincut structure.

For a nonempty proper shore S of G, call a copy split if S meets but does not contain it.
* Two or more split copies give at least six crossing internal edges.
* Exactly one split copy, with whole copies on both sides: let h be the number of crossing B edges between those other copies. Rounding the split base vertex to either side gives two nontrivial B cuts whose sizes sum to 2h+4; each is >=4. Thus h>=2. Together with the split copy's at least three internal crossing edges, the G cut has at least five.
* Exactly one split copy, all other copies on the same side: complement if needed, so S is a proper nonempty subset of the split copy. The G cut is exactly its rooted closure cut. It is >=4 and equals four only for a singleton.
* No split copies: the G cut is exactly the corresponding B cut, hence >=4.

Consequently G is 4-edge-connected, and its size-four cuts are precisely singleton cuts and unions of whole copies whose B shores have size-four cuts (including their complements). Giving all G edges weight 1/2 is a feasible SEP vector.

Every violated comb of B lifts by taking whole copies of each vertex, preserving every relevant cut weight and the tooth count. Conversely consider any violated comb of G, using the exact-cover characterization. Each tooth half is a nonempty tight shore; no half can be a complement of a singleton, because then a disjoint nonempty other half makes the tooth all vertices, contrary to the disjoint teeth. If one half is a singleton, the other is either a singleton (at most one joining edge by simplicity) or a union of whole copies. The latter must exclude the singleton's copy by disjointness, so again at most one joining edge (each atom vertex has at most one external edge). Neither can supply the required two-edge semicut. Therefore every tooth half is a union of whole copies. All semicut edges are external, so exact coverage implies no internal atom edge crosses H. Each atom is connected, hence H is itself a union of whole copies. Contract them all. The projected comb has disjoint teeth with nonempty halves, and every cut weight and the tooth count is preserved. This proves violation equivalence, including a direct witness map.

For nonbipartite output, J=K4 works: R=K5, in which a cut of size s has s(5-s) edges and only singleton cuts have size four.

## 3. Bipartite replacement with an explicit atom

Take J to be K_{4,4} with two disjoint edges removed, their four endpoints the ports. Two ports lie on either side. Its rooted closure has nine vertices, is simple and 4-regular, and has no K4 (the original eight vertices are bipartite, and three vertices of a bipartite graph cannot form the triangle needed with the root). Every cut can be represented by a shore of size s<=4. A singleton has cut four; for s=2,3 the lower bound 4s-2 binom(s,2) is six; for s=4 the absence of K4 gives at most five internal edges, hence cut at least six. The closure satisfies the required atom conditions.

Every 4-regular multigraph admits an Eulerian orientation with exactly two incoming and two outgoing edge identities per vertex (orient each Euler tour). Assign outgoing edges to the two ports on the left of its atom, incoming edges to the two on the right. Every external edge thus joins a left and right vertex, as do all internal edges. The replacement is bipartite. This gives an explicit eightfold reduction to uniform-half simple bipartite 4-regular SEP supports.

## 4. Atoms giving any fixed girth

We prove existence for every fixed g>=3 of a simple bipartite 4-regular graph L of arbitrarily large order, girth at least g, and with no cut of size <=4 except singleton cuts. This suffices to obtain a balanced four-port atom by deleting two far-apart disjoint edges.

### 4.1 Elementary existence of L

Use the bipartite configuration model with N vertices on each side, four labeled stubs per vertex, and a uniformly random bijection of left stubs to right stubs. The following two assertions have proofs included for completeness.

(a) The probability of no cycles of length less than g, counting a pair of parallel edges as a length-two cycle, tends to a strictly positive constant. For l>=1 with 2l<g, let C_l count 2l-cycles with distinct vertices on each side and distinct stub edges (l=1 means parallel-edge pairs). Its expected count is

 (N)_l^2 * (4*3)^(2l) / ((2l)*(4N)_(2l)) -> 3^(2l)/(2l),

where (a)_b is the falling factorial. Indeed choose cyclically ordered vertex lists on both sides and ordered distinct stubs at each vertex; each cycle is counted 2l times, and its matching edges have probability 1/(4N)_(2l). For a fixed number of distinct cycles, disjoint tuples give the product of these limiting means. Overlapping tuples contribute O(1/N): each connected union containing two distinct overlapping cycles has strictly more edges than vertices, while single-cycle components have equal counts, and each bounded union of v vertices and e prescribed stub edges contributes O(N^(v-e)). Hence the falling factorial moments of C=sum_{2l<g} C_l tend to lambda^r, where lambda=sum_{2l<g} 3^(2l)/(2l). Inclusion-exclusion (Bonferroni inequalities applied to the individual cycle events) sandwiches Pr(C=0) between the even and odd truncated sums of E[(C)_r]/r!. First let N tend to infinity for each truncation, then let its length grow. The limit is exp(-lambda)>0. Since g>=3, this event includes simplicity.

(b) The probability that the configuration is simple and has a nontrivial cut of size <=4 with both shores of size >=2 tends to zero. Represent the smaller shore by a left subset of size a and right subset of size b, a+b<=N. If it contains e internal edges, the cut size is 4(a+b)-2e; since e<=4 min(a,b), a cut of size <=4 forces |a-b|<=1. In a simple graph, nontrivial cases with min(a,b)<=2 are impossible: for a=b=s=1,2 we would need e>=4s-2>s^2, and for (a,b)=(s,s+1), s=1,2, we would need e=4s>s(s+1). The only min=0 possibility is a singleton. Thus bound the expected number of candidate shores with s=min(a,b)>=3, without imposing simplicity.

For balanced a=b=s the number of left stubs matched outside the right subset is r<=2, and the probability of such a shore is
 sum_{r=0}^2 binom(4s,r) binom(4(N-s),r) / binom(4N,4s).
Multiply by binom(N,s)^2 to count shores. Since binom(4N,4s)>=binom(N,s)^4 (choose s from each of four fixed groups of N), the expectation is at most O(s^2 N^2)/binom(N,s)^2 uniformly. For unbalanced (s,s+1), all stubs of the smaller side must match into the larger subset. The expected number is at most twice
 binom(N,s) binom(N,s+1) binom(4s+4,4) / binom(4N,4s)
 = O(N s^3)/binom(N,s)^2
as an upper bound, using the same denominator inequality and the consecutive-binomial ratio. For 3<=s<=N/2, binom(N,s)>=binom(N,3), and each bound is O(N^-2), uniformly. Summing O(N) terms gives O(N^-1). Markov's inequality proves (b).

Together (a) and (b) give the asserted existence for arbitrarily large N. Singleton cuts have size four, so L is connected and 4-edge-connected.

### 4.2 Delete two distant edges

Because L has bounded degree and unbounded available order, choose two edges whose endpoint sets are at graph distance at least g (take one edge, and choose the other outside a sufficiently large fixed-radius ball). Delete these two edges, obtaining J with four distinct ports, two on each bipartition side. J is connected because the cut connectivity of L is four.

Its rooted closure R has only singleton minimum cuts. For a nonempty subset U of V(L) not containing the added root, let p be the number of removed-edge endpoints in U, and r the number of removed edges crossing U. Then
 |delta_R(U)|=|delta_L(U)|-r+p=|delta_L(U)|+2*(number of removed edges internal to U).
If U is a singleton this equals four. If both U and its complement in L contain at least two vertices it is >=6, because cuts of the even-degree L are even and no nontrivial cut of size <=4 exists. If U excludes just one vertex v, at least one of the removed edges is entirely inside U, so it is >=6. Finally U=V(L) gives the root singleton cut of four. Complementing accounts for all R shores. This proves the atom conditions.

J has girth at least g; its port-to-port distances are at least g-1. For the endpoints of the same deleted edge, any shorter connecting path in J would close a cycle of length less than g in L. Ports of different deleted edges remain at distance >=g because deletion cannot shorten paths. A simple cycle of the replacement G either lies wholly inside an atom, or contains an internal path between two distinct ports (each port has just one external edge). Such a path has length >=g-1, and the cycle contains at least one external edge, so its length is >=g. The Eulerian orientation construction still ensures bipartiteness.

For fixed g, the existence proof supplies a fixed finite gadget, independent of the input. If desired it can be found by exhaustive finite search once for that g, testing the explicitly stated cut, distance and girth properties. No efficient construction uniform in g is asserted. The reduction size and work for fixed g are linear in the input support size.

## 5. Complexity and scope

The source theorem establishes NP-hardness on half-integral SEP vectors. Sections 1–4 reduce that problem exactly to uniform-half simple bipartite 4-regular supports of any prescribed constant girth. Membership in NP follows from the ordinary polynomial-size comb certificate; checking the structural restrictions is polynomial (fixed g, degree, weights, bipartiteness and mincut). Thus NP-completeness holds, and computing the exact maximum nonnegative violation is NP-hard even though the possible answer values are just 0 and 1.

The result gives an especially restrictive complement to the maximum-degree-three polynomial-time algorithm in [cubic-half-separation-agent17.md](cubic-half-separation-agent17.md). In particular bipartiteness, uniform edge values and any fixed girth do not remove the degree-four hardness. The reduction does not preserve extremality, nor does it claim hardness when girth grows with input size. No independent review or external novelty determination yet.

[Exact local and global localization diagnostic](../sims/comb_atom_agent17.py): K4 and K4,4-minus-two-edge closures have exactly 5 and 9 singleton minimum splits. Five explicit expansions (base orders 3, 4 and 8) give exactly 15, 27, 21, 37 and 45 tight splits, respectively, and no other splits of size <=4. Every case agrees with the analytic localization formula. The regression does not stand in for the high-girth existence proof.
