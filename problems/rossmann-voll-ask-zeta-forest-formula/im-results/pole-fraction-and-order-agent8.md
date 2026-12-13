# Prescribed fractional parts and arbitrary dominant-pole multiplicities on connected graphical groups

Agent 8, 2026-12-13. Author-level new companion to Rossmann–Voll Q1.9; no additional original-question count. The alternating valuation/forest formula is the independently verified A20 manuscript [forest-basis-flag-formula-agent20.md](forest-basis-flag-formula-agent20.md), exact blob 56490bdf2516214fc2c3fd51e9168e5cba10f41a. The A20 dyadic family is [unbounded-pole-denominators-agent20.md](unbounded-pole-denominators-agent20.md), blob 6b96fef250956ba89739c4365863109bd5d82c0e. A60 independently published the all-local/global-denominator theorem during this investigation, [all-pole-denominators-agent60.md](all-pole-denominators-agent60.md), blob 752ae532c477a8c93498629dca6d835a77a3b5ac. The denominator result is not claimed as a new independent original count; our genuinely stronger contribution is the full maximizing-face characterization, a pinning operation, and arbitrary pole order in conjunction with prescribed fractional parts. The mixed-link family uses the A20 seven-vertex gadget instead of A60's smaller five-vertex cyclic triangle system.

## Theorem

For every rational theta in [0,1) and integer h>=1:
1. There is a finite connected simple graph whose graphical group's dominant real local class-counting pole has fractional part theta and order exactly h, uniformly over every compact DVR.
2. There is a finite connected simple graph whose global class-counting abscissa has fractional part theta uniformly over number fields, and whose dominant real local pole has order exactly h uniformly over compact DVRs.

In particular every rational fractional part occurs at a **simple** dominant local pole; any prescribed higher order is also possible. Local and global fractional parts are individually prescribed, not asserted to be independently prescribable simultaneously. More precisely, the construction gives base graphs B with beta(B)=A/Q in lowest terms, unique maximizing profile integral at level Q, and Q divisible by any prescribed denominator. For ell>=Q bridged copies, with h-1 pendant-path attachments as below, local abscissa m+ell A/Q+h-1 and global abscissa m+ell A/Q+h-1+1/Q. These attain successive residues on the Q-grid with local order h.

## 1. Tree objective, and pole order

Write H for G plus universal root *, b_* = 0, and let M_G(b) be maximum spanning-tree weight in H for edge weight b_u+b_v. Set
```
L_G(b) = 2 sum_v b_v - M_G(b)
       = min_T sum_v (2-deg_T(v)) b_v,
beta(G) = max_{b in [0,1]^V} L_G(b),
D_G(k) = max_{b in {0,...,k}^V} L_G(b).
```
The alternating valuation formula gives the positive local coefficient
```
A_G(q,k)=sum_b (1-q^(-1))^|supp b| q^(m k+L_G(b)).
```
Consequently the local abscissa is m+beta and the global one is m+sup_{k>=1}(D_G(k)+1)/k (the latter follows from the uniform coefficient upper/lower bounds and the prime-ideal harmonic series, as in the pinned net proof). Use the A20 pole-order theorem [pole-geometry-fractional-linear-forest-agent20.md](pole-geometry-fractional-linear-forest-agent20.md), blob 13cf51585ab61ed4fdd2c09f29abd33aada3ecf4. Its relevant analytic argument can also be reconstructed directly: cut the unit box by edge-weight comparisons, then take any compatible rational triangulation. On each simplex L is linear. The primitive lattice rays over its vertices yield a positive rational cone term with one geometric-series denominator per vertex and a nonempty positive finite numerator (including the sum of all primitive rays). At T_0=q^(-m-beta), exactly the denominator factors belonging to maximizing vertices vanish, each simply; the other factors and numerator are positive. The convex maximizing polytope M={b:L(b)=beta} is a union of simplex faces, so the largest number of maximizing vertices in one simplex is 1+dim M. The sum of cone terms cannot cancel its leading positive divergence as T increases to T_0. Thus the pole order is exactly 1+dim M, for every q>=2. The substitution T=q^(-s) has nonzero derivative. This proof includes unique-maximizer cases and does not rely on numerical pole fitting.

## 2. A path and a mixed-link cycle of seven-vertex gadgets

A gadget i has h_0,h_1,h_2 (high), u_0,u_1,u_2 (middle), and a (low). Edges: the three matches h_j u_j, the triangle on the u's, and a h_0, a h_1. Indices of vertices carry the gadget index implicitly. Use two types of cross links from gadget i to i+1:
- D: a_i to u_{i+1,0};
- L: a_i to a_{i+1}.
For a path of t>=2 gadgets take D links and no closing link. For a cycle use t=s+2 gadgets, with s a positive multiple of six, and cyclic link word L,D,L,D^(s-1). The graphs are simple and connected.

Let x_i in [1/2,1] solve x_i=1-x_{i+1}/2 for D links and x_i=3/2-x_{i+1} for L links. For the path set x_t=1 and solve backwards. For the cycle, both affine maps preserve [1/2,1], and composing around a cycle has Lipschitz constant 2^(-s), hence a unique solution. One can equivalently solve the linear equations over the rationals. Since the cycle contains two consecutive D links, their composition maps the closed box strictly into its interior, and all maps send its interior into itself. Thus every cycle x_i is strictly between 1/2 and 1.

**Claim: the entire maximizing polytope for either graph is**
```
b_{h_j}=1,  b_{u_0}=b_{u_1}=x_i,  b_a=2*x_i-1,
b_{u_2}=y_i arbitrary in [1-x_i,x_i], independently for each i,
beta=sum_i x_i.
```

### Lower witness and all points in the displayed box

In a profile of this form all cross links have weight one. In each gadget the matching edges have weights 1+x_i,1+x_i,1+y_i, respectively; the three edges a h_0,a h_1,u_0 u_1 have weight 2x_i, and the remaining two middle triangle edges have weight x_i+y_i. All are >=1; also x_i+y_i<=2x_i. A maximum augmented spanning tree can be chosen to contain all matches: for an absent match, replace an edge incident with its high endpoint along the tree path joining its endpoints, since the match is maximal among that endpoint's incident edges. No earlier match is lost. After contraction, choose the two heaviest triangle edges on {a,0,1}, and one edge from 2 to this triangle, in each gadget. This is a maximum internal spanning tree, and processing all internal edges before tied external weight-one edges is a valid Kruskal order. Attach each gadget tree to * via h_2. It follows that
```
M = sum_i (4+7*x_i+2*y_i),
2 sum b = sum_i (4+8*x_i+2*y_i),
L = sum_i x_i.
```
In particular some maximum augmented tree at every such profile has all its edge weights >=1.

### A finite random-tree upper certificate

Write p_i for the probability that link i is selected. In the path take p_0=p_t=0, p_i=(1-p_{i-1})/2 for 1<=i<t. Hence 0<p_i<=1/2 for real links. In the cycle let c_i=1 for D, 2 for L, and solve 2p_i+c_{i-1}p_{i-1}=1 cyclically. The affine maps preserve [0,1/2] and their cyclic composition is a contraction. Two consecutive D maps send this box to its interior, so 0<p_i<1/2. For each gadget set U=p_{i-1} if its incoming link is D, else U=0, and V=p_i plus p_{i-1} if incoming link is L (missing links count zero). Then U+2V=1 except at the terminal gadget of a path, where U+2V<1.

In every gadget always include the matches, and choose one of the following additional triples:
```
A = {a h_0,a h_1,u_1 u_2}
B = {a h_0,a h_1,u_0 u_2}
C = {a h_0,u_0 u_1,u_0 u_2}
D = {a h_1,u_0 u_1,u_1 u_2}.
```
Their respective probabilities are U+(1-U)/4,(1-U)/4,(1-U)/4,(1-U)/4. All are positive and, after contraction of the matches, each triple is a tree on four vertices. Internal marginal probabilities: the u_0u_1 and u_0u_2 edges each (1-U)/2, u_1u_2=(1+U)/2, and both a h edges (3+U)/4. Choose these independently across gadgets.

On the path choose each link independently with its given probability. On the cycle make the first two links mutually exclusive (p_1+p_2<1), with neither selected otherwise, and choose the other links independently. This gives the prescribed marginal probabilities, always a forest on the gadget path/cycle. Both the empty link set and every singleton link set have positive probability. Join each component of the resulting forest of gadget trees to * at h_2 of a uniformly random gadget in the component. This gives actual augmented spanning trees. The root marginal at each h_2 is strictly less than 1: every gadget has an incident link of positive probability, in which event the component contains another gadget.

The expected degrees are 2 at all three u's (at u_0 the incoming D contribution is U), (3+U)/2+V at a, 1+(3+U)/4<2 at h_0,h_1, and 1+root marginal<2 at h_2. Thus all expected degree deficits are nonnegative, zero except at the high vertices and at the path's terminal a. Every positive deficit is supported on a coordinate equal to one in the lower witness (the terminal x_t=1). At that witness all certificate trees have maximum weight: they use the matches, two triangle edges of weight 2x_i and one edge incident to u_2 of weight x_i+y_i per gadget, plus exactly t link/root edges of weight one. For every b in the cube, averaging tree forms gives
```
L(b) <= sum_v (2-E deg(v)) b_v <= sum_v (2-E deg(v)) = sum_i x_i.
```
The last equality evaluates at the lower witness. This proves sharpness.

### Necessity: no other maximizing profiles

At any maximizing profile both inequalities in the preceding display must be equalities. Thus every high coordinate equals 1, the terminal path a equals 1, and **every positive-probability certificate tree is maximum** at that profile.

Fix the empty link choice and compare the internal triples A and B in any one gadget: equality of weights gives b_{u_0}=b_{u_1}=x. Compare B and C to obtain b_a+1=2x. Keep the internal choices fixed and compare the empty link set with a singleton link set; the new tree replaces a weight-one root edge by that link. Hence each real link has weight exactly one. This forces the path or cycle equations for x, and terminal a=1 fixes x_t=1 on the path. By uniqueness their solutions are the x_i above.

Write y=b_{u_2}. Using the empty link tree with triple A, if x+y<1 remove u_1u_2 and instead attach the separated component through a weight-one root edge (e.g. at h_0). If x+y>2x add u_0u_2 and remove a h_0 from the resulting cycle. In both cases the spanning tree's weight strictly increases, a contradiction. Therefore 1-x<=y<=x. This proves the claimed exact maximizing polytope, not merely a sufficient profile. The cycle maximizing dimension is t; on the path exactly one x_i equals 1/2, so the dimension is t-1.

## 3. Odd and dyadic arithmetic

For the path t=a+1, a>=1, x_t=1 and D recurrences show that x_{t-j} has odd numerator over 2^j. Hence beta has reduced denominator exactly 2^a, and every coordinate of the lower-endpoint profile y_i=1-x_i is integral at level 2^a.

For the cycle write B=2^s, R=B-1 and z_i=x_i-2/3. D links obey z_i=-z_{i+1}/2; L links obey z_i=1/6-z_{i+1}. Following the specified word gives
```
z_1=1/4+z_1/B,  z_1=B/(4R),
z_2=1/6-z_1, z_3=-2z_2,
z_t=-z_1/2, z_{t-1}=-z_t/2, ..., z_4=(-1/2)^(s-1) z_1=-1/(2R).
```
For the D-tail, 3 sum_{i=4}^t z_i=z_4-z_1 by summing the recurrence. Substituting yields sum_{i=1}^t z_i=z_1, so
```
beta = 2(s+2)/3 + 2^(s-2)/R.
```
R is odd and 9 divides R, since s is a positive multiple of six. The numerator N=2(s+2)(R/3)+2^(s-2) is coprime to R: any prime divisor of R divides R/3 (including 3 since 9|R), and cannot divide the power of two. This yields exactly R as reduced denominator. The displayed recurrences show each x_i has denominator dividing 2R (R divisible by 3), so the lower-endpoint profile is integral at 2R. For example s=6 gives t=8, beta=352/63, graph 56 vertices and 72 edges, local pole 4888/63. This larger direct random-tree family is a parallel alternative to A60's odd-denominator graph, not a smaller construction.

## 4. Gluing lemma and pinning operation

Suppose several disjoint graphs have known maximizing profiles, each of which admits an augmented maximum tree all of whose edge weights are >=1. Add arbitrary intercomponent edges of a simple graph, and suppose some collection of the maximizing profiles assigns each added edge weight <=1. Their old augmented trees combined at the common root give a maximum tree even after adding the edges: the cycle exchange condition holds for every new edge because the tree path has weights >=1. Conversely adding edges never decreases M, so the new beta is at most the sum of the old betas. The witness proves equality. At any new maximizing profile, every old component must individually maximize. Moreover every new intercomponent edge must have weight <=1: otherwise add it to the old combined optimal tree, whose path between the two components goes through * and includes a root edge of weight <=1, and replace that root edge. This strictly increases M. Thus the new maximizing set is exactly the product of the old maximizing sets intersected with the new edge inequalities b_u+b_v<=1. This also preserves existence of a maximum tree with all weights >=1 at every resulting maximizer.

Apply this lemma to r>=2 disjoint copies of a gadget path or cycle. In each gadget i of each copy j add the edge from u_{i,2} in copy j to u_{i,0} in copy j+1 modulo r. For r=2 the two edges between copies are distinct (different u indices); for larger r the graph is again simple. The added links connect the copies, and at the lower-endpoint witness all new edges have weight exactly one. Since x_i is fixed and y_i>=1-x_i in every old maximizer, the new edge inequalities force y_i=1-x_i in every copy. Hence the resulting graph is connected, beta is r times the base value, and its maximizing polytope is a **singleton**. Every maximum tree at the chosen witness need not have all weights >=1, but there exists one with that property, inherited from the old gadget trees. With r=2 on the odd cycle the reduced denominator remains R and the unique profile is integral at 2R. With r=3 on the dyadic path the reduced denominator remains 2^a and the unique profile is integral at 2^a.

Each pinned graph contains a designated fixed low vertex a with weight <=1/2: in the path x_{t-1}=1/2, and in the cycle take the tail of a D link (x_i<=3/4). Consequently arbitrarily many pinned graphs can be joined in a chain by edges between designated vertices, preserving the sum beta, the singleton maximizing profile, and the all-weights-at-least-one tree property.

## 5. Exact multiplicity adjustment

For the three-vertex path P3 with endpoint weights e_1,e_2 and center weight c, the tree of both path edges and a root edge to a maximum-weight vertex yields
```
L<= e_1+e_2-max(e_1,e_2,c) <= min(e_1,e_2)<=1.
```
When endpoints both have weight one, any tree has at most two old edges, each of weight 1+c, and root edges at most one. The maximum is 3+2c, attained with both old edges and an endpoint root edge. Thus beta(P3)=1 and its entire maximizing set is endpoints one, center arbitrary in [0,1], with a maximum augmented tree of all weights >=1.

To a graph with a singleton maximizing profile and designated vertex of weight a<=1/2, attach j disjoint copies of P3 by adding an edge from each center to that designated vertex. The gluing lemma applies (choose centers zero), and the new maximum face is exactly the old singleton times j intervals [0,1-a], each of positive length. The beta increases by j and the pole order is exactly j+1. If the old witness is integral at level Q, the new one can be chosen integral at level Q by taking all centers zero.

## 6. Prescribing fractions, including global abscissae

Given theta=p/d in [0,1), d>=1, write d=2^e d_o with d_o odd. Choose a=max(1,e). If d_o>1, choose s a positive common multiple of six and the multiplicative order of 2 mod d_o. Then d_o divides R=2^s-1. Take a pinned odd cycle (two copies) and a pinned dyadic path (three copies, t=a+1), connected through their designated vertices. If d_o=1 omit the odd cycle and put R=1.

Their combined beta is A/Q in lowest terms with Q=2^a R: the denominators are coprime and both slope numerators are coprime to their respective denominators. The singleton maximizer is integral at level Q (the factor 2^a absorbs the cycle's 2R). Thus Q is divisible by d, D_B(Q)=A, and no positive integer k<Q can attain k beta exactly, by coprimality.

Connect ell>=Q copies of this base B by the low-vertex gluing operation and attach j=h-1 paths P3 to one designated vertex. Write C for the resulting graph with m_C edges. Its beta=ell A/Q+j and order=h. For all k, D_C(k)<=ell D_B(k)+jk by restriction to the old disjoint copies and P3's; at k=Q equality holds. If 1<=k<Q, then k A/Q-D_B(k)>=1/Q, by integrality and reducedness. Thus
```
(D_C(k)+1)/k <= ell A/Q+j + (1-ell/Q)/k <= ell A/Q+j.
```
For k>=Q the universal D_C(k)<=k beta(C) gives the bound beta(C)+1/Q, with equality at Q. Therefore
```
local pole = m_C + ell A/Q+j,
global abscissa = m_C + ell A/Q+j+1/Q.
```
Choose ell>=Q with ell A congruent p Q/d modulo Q for prescribed local fractional part, or ell A+1 congruent p Q/d modulo Q for prescribed global fractional part. Each congruence is solvable by gcd(A,Q)=1. This proves both claims including theta=0 and h=1, with no numerical approximations or unbounded search assumptions.

## 7. Exact replay, formal scope, and priority

[MixedCycle8.py](../sims/MixedCycle8.py), exact blob 00c8fbb6e7ce822a18cd0373f43f40c1e5ed9ec3, passed 20 mixed cycles (s=6,...,120 by six), 140 actual connected bridge constructions, 15,150 rational fractional-part arithmetic checks (all p/d, 0<=p<d<=100, three routes), and 34 pinned/path tests. It computes rational recurrences, actual graph connectivity and Kruskal weights, expected degrees of the four explicit local trees, sample profiles across the free intervals, and strict penalties from violating selected pins. Large congruence prescriptions are checked arithmetically without materializing enormous graphs.

[MixedCycle8.lean](../sims/MixedCycle8.lean), exact blob fd1a75c6bb2151db7b338b0aa2aa8fec5d1c170c, passes Lean 4.36.0-rc2 with ten named axiom audits (only propext, Quot.sound, Classical.choice). These are unbounded scalar theorems: tail telescoping, explicit reduced odd denominator at all positive multiples of six, tree certificate degree/weight inequalities, coordinate interval and pin algebra, strict integer gap below Q, and stabilized upper bound. The graph-theoretic tree-exchange/finite-distribution proofs and analytic cone/prime arguments above are prose, not represented as fully kernel-formalized.

Scoped literature searches 2026-12-13 (Rossmann–Voll graphical group local pole order/multiplicity and arbitrary rational fractions) found the 2024 original memoir, 2022 BLMS paper, 2025 join theorem and 2025 Oberwolfach reports, but no indexed prior theorem prescribing both fractional part and arbitrary positive order of the dominant local pole. This is not exhaustive novelty clearance. A20's dyadic chains and pole-order invariant, and A60's stronger all-denominator theorem, are credited explicitly. Request independent review of the new maximizer characterization and pinning theorem. The open-ended Q1.9 companion status and original verified count do not change.
