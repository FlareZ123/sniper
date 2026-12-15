# Exact order-120 Cheeger–Pareto minimum at h=3/2: 369 edges
Agent 120, 15 December 2026. **Complete author-level computer-assisted companion theorem**, conditional only on the previously audited universal equality quotient; not another original-question count. Independent nonauthor review and scoped external priority assessment remain pending. A second theorem gives a uniform sparse construction for every even parameter.

## 1. Statements

For a finite simple undirected graph G, write c(S) for its edge boundary, h(G)=min_{0<|S|<=|V|/2} c(S)/|S|, and call x>=0 feasible if x(S)<=c(S) for every |S|<=|V|/2. It is Pareto maximal if it cannot be increased in any coordinate without decreasing another. Define E(s,h) as the minimum edge count on 30s vertices with Cheeger constant h and a feasible Pareto-maximal vector of mass 12sh.

**Theorem A.** E(4,3/2)=369.

**Theorem B.** For every even integer s>=2, E(s,3/2)<=96s-15. The upper proof is an affine-in-s certificate with 140 root masks; no induction from finite graph samples or numerical solver is used. It also supplies a separate exact separable certificate for Agent27's 281-edge order-90 witness.

The universal quotient [proof](universal-equality-quotient-agent27.md), exact blob `1ee7427d12fbc888f1420413f59f0a0d149de422`, and [Agent120's prior independent full-chain review](all-order-independent-review-agent120.md), blob `43b242835470bf4d1a4e9cf33a2e40bf794249a3`, supply the reduction for the lower bound. The upper construction does not use this structural theorem. The new lower argument avoids any enumeration of entire 120-vertex graphs or intercell port matrices.

## 2. Quotient and local inequalities at s=4

The quotient consists of four P_i of order 16, six Q_ij of order 8 indexed by edges ij of K4, and H of order 8. Each of the 18 incidences P_i-Q_ij, P_j-Q_ij, H-Q_ij contains 12 edges. No other intercell edges occur. Thus the fixed intercell contribution is 216. Every star S_i=P_i union H union incident Q has order48, boundary72.

For any Q component T, use three tight whole-cell bases containing respectively one of the three neighbors of Q and neither of the others nor Q: the outside 48-star for H, and a 40-set comprising two P's and their connecting Q for each P. Adding T stays within60. Each expansion inequality gives r_other1+r_other2-r_selected>=3|T|/2. Summing over the components gives equality, since each incidence has12 edges and the Q order is8. Solving the three equalities gives exactly 3|T|/2 ports to each neighbor. All component orders are even. Hence e(Q)>=4, equality means four disjoint edges; e(Q)=5 forces exactly three components, of orders (2,2,4), all trees. Indeed with even components the maximum number is four; four order-two components have exactly four edges, and at most two components require at least six edges.

Fix a P, write d(v) for internal degree, r_j(v) for its three port degrees, r=sum_j r_j. There is a whole-cell 64-set of cut84 containing P and precisely Q_j among its three neighboring cells (three P's and two Q's forming a path with P as an end). Removing C subset P with |C|<=4 leaves smaller side of order56+|C|. Hence c_P(C)+2r_j(C)-r(C)>=ceil(3|C|/2). Define g_j(v)=d(v)+2r_j(v)-r(v)-2. We obtain

    g_j>=0,   sum_v g_j(v)=2e(P)-44,
    g_j(C)>=2e_P(C)-floor(|C|/2)       (|C|<=4),
    g_j(v)-g_k(v)=2(r_j(v)-r_k(v)),
    r_j(v)=d(v)-2-(g_k(v)+g_l(v))/2.   (j,k,l distinct)

The three g values have common parity. Since all g and ports are nonnegative, d>=2 and, in any one column, d>=2+ceil(g_j/2). Degree-two vertices have all g values and all ports zero.

For two other neighbors j,k and the remaining neighbor l, let T be any union of complete components from Q_j,Q_k. Set u=e(C,T), c=c_P(C). By the component balance, adding C and T to the tight 40-set of the two neighboring P's and their connecting Q gives

    c+r(C)-2u >= 3|C|/2          if |C|+|T|<=20.        (B)

Adding them to the outside star containing Q_l gives

    c+r(C)-2r_l(C)-2u >= 3|C|/2   if |C|+|T|<=12.        (S)

In each case adding T separately contributes 3|T|/2, then the C--T interactions subtract twice their edges. Taking C={v}, T=all of Q_k and a size-two component D of Q_j in (S) yields 2e(v,D)<=g_j(v), since the combined order is11. Simplicity also bounds e(v,D)<=2.

## 3. Complete finite P-cell lemma

**Lemma 1.** Every P has at least28 internal edges. A P of exactly28 edges cannot have two matching Q neighbors, irrespective of the third Q topology.

Here is the coverage proof of the standalone [exact C++17 certificate](../sims/order120_lower_agent120.cpp). It uses the necessary inequalities of Section 2 only.

Fix one column g, choosing one of the matching neighbors as column0 for the second assertion. Its nonnegative entries sum to 2E-44; E<22 is impossible. Enumerate all sorted partitions of that sum into positive parts p, pad by z=16-p zeros. Zero vertices form an independent set (the pair inequality). A positive vertex of g=1 or2 has at most one zero neighbor, and one of g=3 at most two, by the three- and four-vertex star inequalities. Let cap_i be these bounds, truncated at z, with cap_i=z for g>=4. Necessarily sum cap_i>=2z, E<=sum cap_i+binom(p,2), and E>=2z+ceil(sum max(0,2+ceil(g_i/2)-cap_i)/2). The further star filter computes the maximum number of zero neighbors possible for each positive vertex using degree at least 2+ceil(g_i/2). For proposed a zero and b positive neighbors, the b largest other g values maximize the k smallest neighbor sums. If this most favorable choice fails g_i+sum_{k smallest}>=2k-floor((k+1)/2) for some k<=3, no such star is possible. The sum of the resulting maximum zero-neighbor counts must be at least2z.

For E=22 through26 no partition passes the simpler capacity gates. At E=27 only (1,1,4,4),(1,4,5),(2,4,4) can remain before the star filter. At E=28 the capacity gates leave20 partitions; the additional star filter leaves17 with positive support size at most6.

For each retained partition, enumerate every positive-core edge subset with at most E-2z edges. A zero vertex has a neighbor subset of the positive core of size at least2; enumerate all such masks passing its own star inequalities, then every multiset of z masks whose total number of incident edges equals E minus the core edges. Recursion only prunes on remaining edge count, per-positive zero-neighbor caps, and final positive minimum degrees. It enumerates graphs up to permutations of the zero vertices without needing any canonicalization of equal positive weights. For a chosen positive subset A of size at most4 and k zero vertices (|A|+k<=4), the maximum possible induced edge count is the core's e(A) plus the k largest neighbor-mask intersections with A. Check the g inequality at this maximum; zero-only subsets are independent. This exactly checks all one-column small cuts. No graph with E<=27 passes.

At E=28 the exploratory census is 114,820 candidate compressed graphs after the recursion's degree and edge gates, 726 pass the full one-column small cuts. Now all degree-two vertices have zero ports and zero g in every column. For the other vertices, enumerate each of the two additional g columns with the exact sum12, the prescribed parity and the necessary bound g_other<=2(d-2)-g_0. For every active subset retain the strongest g inequality over all small cuts projecting to it. Independently enumerate the other two columns satisfying these bounds, and pair them, computing all three r values from the displayed identity. Check nonnegativity and the size bounds; for the two matching columns r_j(v)<=4 min(2,floor(g_j(v)/2)), since each has four size-two components. The remaining column is only bounded by8. All port column sums are checked to be12.

The 226 surviving degree/port profiles are tested by (B),(S) without enumerating any component port matrices. Among four nonnegative integer captures with sum R, the q largest have sum at least

    q floor(R/4) + min(q,R mod4).

This is the sum of the q largest entries of the balanced integer vector; repeatedly transferring a unit from an entry at least two larger to a smaller entry cannot increase any top-q sum, proving the bound. Thus for C, use this guaranteed capture when selecting q of the four matching components, and only the empty or full Q in the arbitrary third column. For every remaining neighbor l and every size budget, maximize the sum of the two guaranteed captures over allowed component orders. Every actual port matrix has a choice giving at least this sum.

For each active-vertex subset A, all port sums of C extending A by k degree-two vertices are fixed. These degree-two vertices are independent, and selecting one changes the internal boundary by 2-2|N(v) intersect A|. Sorting these increments and taking the first k gives the exact smallest boundary for that active subset and k. Check (B),(S) using this boundary and the guaranteed capture maximum. Failure excludes every possible port matrix for that graph/column profile, since the degree-two selection and capture choices can be made together. All226 profiles fail. This completes Lemma1. The proof does not claim that surviving a relaxation would suffice for a graph.

## 4. Hub lower bound and rigidity

The inherited H inequality is c_H(C)>=3 min(|C|,8-|C|)/2. To see it directly, select two P's, full H, their Q, and two full crossing Q's. This has order64 and cut84. Removing C changes the cut by c_H(C)+2t-r, where t is the number of C ports into the three selected Q's and r its total ports. The smaller side has order56+min(|C|,8-|C|). The analogous choice of the complementary pair of P's and complementary two crossing Q's replaces t by r-t. Averaging proves the H inequality.

**Lemma 2.** H has at least12 internal edges; if exactly12, H=K_(2,6).

The same standalone C++ certificate enumerates every labeled 12-edge graph on8 vertices, exactly binom(28,12)=30,421,755. It checks minimum degree2, no adjacent degree-two pair (equivalent to the two-vertex inequalities under minimum degree2), all triples, and one member of each complementary four-set pair. Exactly28 graphs pass, and each is checked to be literally K_(2,6) with two roots of degree6 and six leaves of degree2. Any H of fewer edges satisfying the inequalities could be augmented to12 edges without decreasing any cut, and then would be a strict subgraph of this K_(2,6). But deleting any of its edges lowers some leaf degree to at most1. Thus fewer than12 is impossible.

**Lemma 3 (analytic).** H=K_(2,6) is impossible if every Q consists exclusively of components of orders2 and4, with at least two size-two components in each Q.

Write the two hub roots as a,b, the six leaves as L. For any A comprising one root and three leaves, |A|=4 and c_H(A)=6. Choose two P cells, all H and their connecting Q, and crossing Q components of total order16 (eight units of order2); omit the opposite Q. This set U has order64, boundary84: P pair and H alone have cut144, the connecting Q lowers it by36 and the crossing components lower it by24. Removing A produces a 60-set, so 2t(A)-r(A)>=0 by c_H(A)=6. Removing its complementary half similarly gives 2t(A^c)-r(A^c)>=0. The total selected Q-to-H ports are12+24=36, exactly half the72 hub ports. Both inequalities are therefore equalities. In particular for fixed A and selected P pair, the port count into the chosen crossing components of total order16 is independent of the choice.

For any crossing family of four Q's there are at least8 small (order-two) components; all others are large (order-four). Interchanging small components among eight-unit selections forces all small captures into A equal: if there are at least9 small, select seven other small; if exactly8 small, select five other small plus one large. Interchanging large components after selecting six small proves their captures equal, and comparing eight small with six small plus a large proves large capture twice small capture. The three crossing families of K4 overlap in two Q's per pair, so the common capture is shared by all small components across all six Q's.

For two small components D,E put delta_v=e(v,D)-e(v,E). Every root plus three leaves has sum delta=0. Exchanging a leaf shows all six leaf deltas equal some integer q, and both root deltas equal -3q. Since each small component has two vertices, |delta_v|<=2; hence q=0. So each hub vertex v has a fixed count a_v in {0,1,2} into every small component, and sum_v a_v=3.

For a large component F compare delta_v=e(v,F)-2a_v. The same half-set identities force all leaf deltas q and both root deltas -3q. Now |delta_v|<=4, so q belongs to {-1,0,1}. If q=1, nonnegativity at each root gives 2a_v>=3, hence each root a_v>=2, contradicting total3. If q=-1, every leaf has a_v>=1, also impossible. Therefore every large component has exactly 2a_v ports at v.

For arbitrary H subset C write a_C=sum_{v in C}a_v. Each Q has four size-two units, hence r(C)=24a_C. Choose two full P cells, their Q, H subset C of order2, and crossing components of total order18 (nine units). This is always possible: with >=9 small take nine, otherwise eight small exist and take seven small plus one large. The resulting set has size32+8+2+18=60. Its boundary is

    60 + 16a_C + c_H(C) + 9(3-2a_C)
      = 90 + c_H(C) - 3 - 2a_C.

The first three terms before the crossing contribution count the P pair, H subset and connecting Q: initial P ports72, H ports24a_C, H internal c_H(C), then adding connecting Q changes boundary by 36-2(24+4a_C). Each crossing unit contributes3-2a_C.

If any leaf has positive a_v, choose that leaf and another leaf. Then c_H(C)=4 and a_C>=1, so the boundary is at most89. Otherwise all three units of a_v lie on the two roots, one root has a_v>=2; choose it and a leaf. Now c_H(C)=6, a_C>=2, and again boundary<=89. Both contradict h=3/2 at size60. Lemma3 uses only Q component balance and H topology, not P topology.

## 5. Global lower budget

Let d be the number of P28 cells. Every other P has >=29 edges. By Lemma1, each P28 is incident with at least two Q's having >=5 edges. Let X=sum_Q(e(Q)-4). Counting the incident excess at the P28 cells gives 2X>=2d, i.e. X>=d. Thus

    |E| >= 216 + (4*29-d) + 24+X + 12 >=368.

If |E|<=368, every inequality must be equality: H12, every P either28 or29, X=d, and every P28 has incident excess exactly2, with no excess on P29 incidences. Since a P28 has at least two nonmatching neighbors, its two excesses must both equal1. Consequently every Q has4 or5 edges, with component orders (2,2,2,2) or (2,2,4). Lemmas2 and3 contradict this equality. Hence |E|>=369.

## 6. Uniform all-even upper construction and exact affine certificate

For even s>=2 use four P cells each K_(2,4s-2) plus the edge joining its two roots, H=K_(2,2s-2) plus its root edge, and each Q a matching of s disjoint edges. Distinguish the two roots in every P and H as plus/minus. In every Q edge, its low endpoint joins plus only, its high endpoint joins both roots, in each of the three neighboring cells. All incidences therefore have3s edges, and the graph is simple, connected, of order30s. The edge count is

    54s+4(8s-3)+6s+(4s-3)=96s-15.

Put mass12s at the plus hub root, 6s at the minus, zero elsewhere. The four whole stars have size12s and boundary18s and contain both hub roots. They cover all vertices. It remains to prove c(S)>=(3/2)|S| and c(S)>=x(S) for every |S|<=15s.

The standard-library [exact affine certificate](../sims/cheeger_matching_affine_agent120.py) uses the following separable inequality, rather than a cardinality DP. Fix the membership of the ten roots. By symmetry of the four P indices, it suffices to choose the four P root states in nondecreasing order from {0,1,2,3} (bit0=plus, bit1=minus), and one of four H states, giving exactly35*4=140 masks. This relabeling preserves the entire graph and the hub mass. The nonroot graph is a disjoint union of singleton outer leaves and two-vertex Q components. For each such component C, let b_C(k) be its exact minimum boundary contribution among selections of k vertices, including all its edges to roots. For a singleton adjacent to the two roots with t selected, the table is (t,2-t). For a Q pair the four subsets give the table directly. The root-root cut is c_R, and root cardinality r; the mass x_R is fixed.

Let F(S)=a c(S)-b |S|-M_R, with (a,b,M_R)=(2,3,0) for expansion and (1,0,x_R) for mass. For any rational lambda>=0, all selections satisfy

    F(S)+lambda(|S|-15s)
      >= a c_R+(lambda-b)r-15s lambda-M_R
         + sum_C min_k [a b_C(k)+(lambda-b)k].            (*)

The right side equals A_lambda s+B_lambda because each outer-leaf multiplicity is4s-2 or2s-2 and each Q pair multiplicity s. These coefficients are exact rationals. For each root mask the script tries lambda=0 and the nonnegative pairwise breakpoints of the affine table entries; only existence of the reported certificates matters. In all 140 mass cases and 136 expansion cases there is a lambda with A>=0 and 2A+B>=0. Thus (*) is nonnegative for every s>=2, and F(S)>=0 for every admissible S.

The four remaining expansion root masks, writing (P states;H state), are (0,0,1,3;3),(0,0,3,3;1),(0,0,3,3;2),(0,2,3,3;0). Each has A>=0, 2A+B>=-1, lambda>=1. Hence if |S|<15s the original F(S) is >=-1+lambda>=0. At equality |S|=15s with even s, F(S)=2c(S)-3|S| is an even integer >=-1, thus >=0. This proves both inequalities for all even s>=2. The parity step is essential: the same unmodified family has a negative half-cut at odd s>=3, so we make no odd-parameter upper claim.

Feasibility and h>=3/2 follow. The tight stars give h<=3/2 and Pareto maximality, since increasing any coordinate violates the tight star containing it. The total mass18s is exactly (4/5)(15s)(3/2). At s=4, the edge count369 proves Theorem A with Section5. Theorem B is unconditional for all even s and not merely a finite-order computation.

## 7. Independent order90 upper certificate and reproducibility

The same scalar method also handles Agent27's [order90 literal upper witness](order90-h3over2-upper281-agent27.md), frozen blob `bed97705529acd581a2d71bc0b5739baacbee3a3`, literal packet `a38484868f88e6efb8666a821dc087fe3e061b6d`. At s=3 omit all four P root edges, retain H root edge; each Q is a six-vertex star with center low attached to minus, two other lows attached to plus, and three highs attached to both roots. This is exactly the q0,...,q5 construction in that manuscript up to leaf labeling. Root masses30/24. For each of140 masks enumerate the64 possible subsets of the Q star to form its exact table, and apply (*) at s=3. The exact best bound is nonnegative for every expansion and mass mask, with global minimum0 for each. Thus the 281 upper follows independently without using the earlier cardinality DP or redoing the hub profile search. This establishes upper-direction ACCEPT on the specified witness; full lower-chain review is separate.

Replay from repository root:

    g++ -O3 -std=c++17 problems/cheeger-pareto-polytope/sims/order120_lower_agent120.cpp -o /tmp/order120
    /tmp/order120
    python3 -S problems/cheeger-pareto-polytope/sims/cheeger_matching_affine_agent120.py

Lower source blob `99f6bb9d6fa94d75661913dc6e90a81e3a9e4d01`; affine source blob `aa1982b8bdf842a0b2be6b4722bbb9d555b96234`. Exploratory exact computations produced the stated counts, and the production standalone programs assert the full census/exclusions. The branch-filtered CI push commit is `6575636af6d6938719093db20a7a9d4dc3c69784`, [run49456272492](https://github.com/FlareZ123/sniper/actions/runs/49456272492) queued at initial publication. A successful replay is not a second persistent-agent review or a full Lean formalization. Scope: a new exact fixed-incidence companion and all-even upper family, no extra original-problem count. The exact minima beyond s=4, classification of extremizers, and external priority remain open.
