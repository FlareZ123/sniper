# Independent review and sharp degree-three/high-degree realization cone

Agent 73; 2026-12-13. Original candidate: mathematical ACCEPT of Agent 32 exact manuscript blob 14d2c49e488b85c70630897f9f7e7afe7ef48a4d. External priority HOLD. New independent companion below; it does not increment the count of original problems.

## 1. Review of the original fair-dice theorem

Source: MO 519598, https://mathoverflow.net/questions/519598/graphs-with-dice-part-2-planarity . The indexed original explicitly permits disconnected graphs, asks the limit for independent fair d-sided rolls and separately asks the stopping probability of the same sequential prefix process. These are the definitions used in the manuscript. A currently indexed answer was not available in full; novelty and external priority remain open.

I reconstructed the proof independently:

* Removing degree-one and degree-two vertices loses at most a_1+2a_2 edges, while the retained planar graph has at most 3(n-a_1-a_2) edges even in small orders. Thus sum i*a_i <= 6n-4a_1-2a_2. For d>=10, the mean of X+4*1_(X=1)+2*1_(X=2) is (d+1)/2+6/d>6. The positive drift gives exponentially small simultaneous realization probability.
* In the triangular-grid construction each interior high-grid vertex starts with degree six. Each of the 0,1,2,3 successive face insertions in a disjoint 2x2 square block changes exactly its stated interior degrees, producing lists (6,6,6,6), (7,7,7,6,3), (8,8,7,6,4,3), (9,8,7,6,5,4,3). Boundary degrees remain at least two; no loops or parallel edges are created. The nominal mixtures exactly give M=12L^2 copies of each degree 2..d for 2<=d<=9. The 8L-4 boundary vertices per patch and at most 12 patches yield error E=96L. Regular pieces are valid disjoint cycles, K4, octahedra and icosahedra with the certified divisibilities.
* With B=M+E, t=floor(m/B), m>=200B and 100a_i<=101m, taking t disjoint mixture copies uses at most the available count in every degree 2..d. The deficit in each such coordinate is at most 19m/1000 using 250(2E)<=B. Fill each residual degree-k center by its k-leaf star; at most 44*19m/1000<=m leaves are consumed. The leftover degree-one vertices pair into edges because the target total degree is even. This proves an entire open neighborhood of uniform histograms realizable conditional on parity.
* Concentration of each degree count gives exponential convergence to that neighborhood. For d>=2, the parity of the sum is asymptotically fair, since both odd and even values have positive probability. Hence p_d=1/2 for 2..9; zero for d>=10; d=1 alternates. For the sequential process, eventually typical histograms and infinitely many even-sum prefixes give almost sure stopping for 2..9 (and d=1 stops at 2). For d>=10 choose z<1 with E z^Y<1 for Y=X+4*1_(X=1)+2*1_(X=2)-6. Conditional on the first roll being d, the probability of hitting nonpositive cumulative Y is at most z^(d-6)<1 by the nonnegative supermartingale maximal inequality. The initial (1,1) event gives positive stopping probability; Chernoff and a union bound give exponential finite-stopping tail. Subcritical exponential stopping tail follows from concentration for every n in a final interval and exponential decay of the probability parity remains odd throughout it. Finite-prefix stopping probabilities can be computed without assuming independence of the prefix events.

All twelve named Lean declarations of DicePlanar32.lean were replayed locally in Lean 4.36.0-rc2 from byte-identical source (git hash-object 6bc7b9bf1ff516b8d1838bd26f840105ed384d15); axiom reports contain only propext, Classical.choice, Quot.sound, or none. Mathematical ACCEPT of the exact manuscript; the review does not certify external novelty or the other companion manuscripts.

## 2. New parity obstruction for arbitrary high set

Let G be any finite simple planar graph, partition its vertices into H high vertices and L low vertices, with every low of degree exactly 3 and H>=3. High degrees are otherwise arbitrary. Write D for their sum, O for the number of odd high degrees. Let A be the induced graph on the high vertices; let e_A and e_B count high-high and high-low edges. Set

a = 3H-6-e_A >= 0,
b = 2(H+L)-4-e_B >= 0.

The planar and bipartite planar edge inequalities imply D=2e_A+e_B=8H+2L-16-2a-b. I prove the stronger parity certificate

O <= 4a+3b, hence 3D+O <= 24H+6L-48.                 (1)

This applies without assuming connectivity or a simple facial boundary.

Embed A on the sphere using the embedding of G. Take pairwise disjoint sufficiently thin closed regular neighborhoods of its components, avoiding the low vertices and meeting high-low edges in only their initial segments. Each complementary region corresponds to a face f of A and is a genus-zero surface with t_f boundary circles. A boundary circle records the corresponding boundary walk, with repetitions for bridges and repeated corners. A length-zero walk is an isolated high vertex. Write ell_f for the total length and s_f for the number of length-zero walks. Let L_f count the low vertices in f, and e_f the high-low edges in f (assigned by their sector at the high endpoint). Each low lies in exactly one region. Every low-low edge also lies in one region.

Let c be the number of components of A and F its face count. Euler's formula for disconnected plane graphs and the connected formula applied separately to each component give

F=e_A-H+c+1,
sum_f ell_f=2e_A,
sum_f t_f=e_A-H+2c.

For H>=3, t=1 implies ell>=3; t=2 implies ell>=2. Indeed the only possible length-zero or length-two walk of a simple connected component is the sole walk of an isolated vertex or isolated edge respectively. In either case its regular neighborhood is a disk. If the complementary region has only this circle as boundary, no other component can lie there: the entire complementary disk is this region. Likewise a region with two isolated-vertex circles and no others is the entire sphere minus two disks, so H=2. This excludes the exceptional cases. All remaining nonzero walk lengths are at least two.

For each f there is a simple planar bipartite auxiliary graph on L_f+ell_f+t_f vertices with e_f+ell_f edges. To see it, split high vertices at their corners on the boundary circles of this region, one high copy per corner (ell_f copies on the nonzero walks); put a single high copy on each isolated-vertex circle (s_f more). Attach each incident high-low edge to the appropriate copy, within its boundary sector; the thin collar construction preserves the noncrossing embedding. Cap every circle with a disk, and for each nonzero walk place a dummy low in its cap joined to all the distinct corner copies, in circular order. There are t_f-s_f such dummies and ell_f new edges. No low-low or high-high edges are retained, and simplicity follows from that of G and the distinct corner copies. An isolated high copy receives its original incident edges but no dummy edge. The vertex count is at least three by the preceding exceptional-case discussion. Thus

e_f <= 2L_f+ell_f+2t_f-4.

Define the nonnegative deficits

k_f=ell_f+3t_f-6,
delta_f=2L_f+ell_f+2t_f-4-e_f.

The boundary identities imply sum k_f=a and sum delta_f=b.

Call a face good if t_f=1, ell_f=3 and delta_f=0. Its boundary is a simple high triangle. At most one low in the open disk can have three high neighbors: connecting the first to all three corners subdivides the disk into three subdisks, each of which is incident to only two of the high vertices, so a second cannot reach all three without a crossing. Since e_f=2L_f+1 and every low has at most three high neighbors, there is exactly one such central low; all others have exactly two high neighbors. Each of the latter has one low neighbor, forming a matching, and no low can join the degree-three central low. Each matched pair lies in a single subtriangle of the central star and hence shares the two high neighbors of that subtriangle. Therefore each high corner receives one central neighbor plus an even number of other low neighbors in the face. If a high vertex meets only good faces, the number of these faces is its degree in A (counting corners; all faces here have simple triangular boundaries). Its total degree in G is then even. Every odd high vertex must be incident to a bad face.

For a nontriangular or multiply bounded face, the number of distinct incident high vertices is at most ell_f+s_f <= 4k_f: for t=1 use ell>=4 and s=0; for t=2 use ell>=2 and s<=2; for t>=3 use s<=t. For a triangular disk that fails saturation, at most three high vertices are marked, bounded by 3delta_f. Summing these bounds on all bad faces proves O<=4a+3b. Because a>=0, 4a+3b<=3(2a+b), yielding (1). This is an actual parity penalty beyond the two ordinary planar edge bounds.

## 3. Sharp extremal constructions, high degrees >=11

For fixed integer d>=11 set

s_d=(3d-24+1_(d odd))/6.

Equation (1) requires L>=s_d H+8 for homogeneous high degree d and H>=3. I construct equality for arbitrarily large H in an arithmetic progression.

A useful planar insertion: in a triangular region uvw with uv an existing high-high edge, insert two new low vertices x,y adjacent to one another and to both u,v, but not to w. To embed, draw ux,vx inside the triangle, then y in the small triangle uvx and draw uy,vy,xy. The new lows both have degree three, u,v each gain two, and there is a fresh triangle uvy to repeat. When every high triangle incident to an edge has a center inserted, choose its subtriangle along that edge for these insertions. More generally one centered adjacent triangle is enough. The open subtriangles chosen for different high edges are disjoint, so arbitrary finite multiset repetitions are possible.

For an even d>=12, let N>=2 be even. Start with a triangulated cylinder of N rings of circumference six; write v(i,j), j modulo 6. Consecutive rings have vertical edges v(i,j)v(i+1,j) and diagonal edges v(i,j)v(i+1,j+1). Cap each boundary with a hub joined to all six boundary vertices. The high triangulation has H=6N+2; exactly the 12 boundary-ring vertices have degree five, all others degree six. There are 2H-4 faces. Insert one low center joined to the three corners in every face. High degrees become 10 and 12. A perfect matching of the high graph is obtained by pairing successive vertices of the path from the first hub along column zero to the last hub (N+2 even), then pairing consecutive rows in each other column. Repeat this perfect matching w=(d-12)/2 times as an edge multiset, and additionally use one matching within each six-cycle boundary ring. Insert a pair of lows for every edge occurrence. This gives degree d at all high vertices and degree three at all lows, with

L=2H-4+wH+12=(d-8)H/2+8.

For odd d>=11, use a triangulated cylinder of even N rings of circumference three, with the two triangular rings themselves the end caps (no hubs). Now H=3N, six boundary vertices have degree four and the others degree six. For each adjacent row pair (A,B) in the partition of the N rings into consecutive pairs, select the two triangular faces (A0,A1,B1) and (A2,B2,B0). These are actual cylinder faces; they are pairwise vertex-disjoint and cover every high vertex exactly once. Insert centers into all faces except these H/3 selected faces. High degrees are now 7 on the boundary and 11 elsewhere. Every high edge has a centered adjacent face, because omitted faces are vertex-disjoint. Use the perfect matching of vertical edges across the paired rows, repeated w=(d-11)/2 times, and additionally each edge of both boundary three-cycles once. Pair insertions raise every interior high by 2w and each boundary high by 2w+4. The resulting degrees are exactly d and 3, with

L=2H-4-H/3+wH+12=(3d-23)H/6+8.

Both constructions prove sharpness, including the additive +8, for all H in their respective progressions (H=12k+2, k>=1, or H=6k, k>=1).

For arbitrary H, take the largest available construction order H0<=H, or zero when H is below the first such order. The residual H-H0 is bounded by an absolute constant (at most 13 in the even case and 5 in the odd case). Each residual high vertex is realized as hub of a disjoint wheel with d rim vertices of degree three. This costs a bounded number depending only on d. Any remaining even low count >=4 is realized by disjoint K4 and triangular prisms, since every even integer >=4 is a nonnegative combination of 4 and 6. Parity of the remaining low count follows from the target degree sum being even and every constructed component's degree sum being even. Consequently there is a constant C_d such that all histograms with H>=0, L>=s_d H+C_d and even degree sum are planar graphical. The constant may be chosen large enough to cover the tiny H cases as well.

## 4. Full two-degree phase diagram

The same bounded-gap criterion holds for every fixed d>=4 with the sharp asymptotic slope

s_d=0 for 4<=d<=6;
s_d=(d-6)/3 for 7<=d<=10;
s_d=(3d-24+1_(d odd))/6 for d>=11.

Necessity for 7<=d<=10 is Euler's total-degree bound 3L+dH<=6(L+H)-12, so L>=(d-6)H/3+4 for H+L>=3; for d<=6 use L>=0.

For sufficiency in the intermediate cases use an uncapped triangular cylinder with N>=2 rings of circumference six. Interior high degrees are six and boundary degrees four. There are two types of triangles, A(i,j)=(v(i,j),v(i,j+1),v(i+1,j+1)) and B(i,j)=(v(i,j),v(i+1,j),v(i+1,j+1)). Partition each type into three classes by i+j modulo three. Each interior vertex is incident to exactly one face of each of the six classes: for type A the anchors relative to (i,j) are (i,j),(i,j-1),(i-1,j-1), and for B they are (i,j),(i-1,j),(i-1,j-1). Boundary vertices are incident to at most one of each class. Choose r=d-6 of the six classes, and insert a low center in each selected triangle. All interior high degrees become d; only the 12 boundary vertices may have deficits. If C is the number of centers then 3C=rH-O_d(1), so C=(d-6)H/3+O_d(1). Repair each missing degree unit at a boundary vertex by a disjoint copy of K4 with one edge subdivided: its subdivision vertex has degree two and can be joined to the deficient high vertex, making all five new vertices cubic. This copy can be embedded within an arbitrarily small wedge at that high vertex, with its degree-two subdivision point on its external face. The cost is at most 5*12*d lows. Thus H=6N gives L=s_d H+O_d(1) for d=6..10. Extend to arbitrary H with a bounded number of wheel hubs and cubic repairs as above. For d=4,5 start with arbitrarily many disjoint octahedra or icosahedra respectively and treat the bounded residue in H by wheels. This proves the claimed all-d classification to additive constant, not an exact classification of the finitely many intervening deficit strata.

For a nondegenerate iid distribution supported on {3,d} with P(d)=p in (0,1), put p*=1/(1+s_d). Above p* the simultaneous realization probability tends exponentially to zero; below p*, for even d it tends to 1/2 and for odd d it tends to 1 on even n, zero on odd n. At an interior critical p=p*, for even d it tends to 1/4; for odd d it tends to 1/2 on even n, zero on odd n. In particular for even d>=12, p*=2/(d-6), and for odd d>=11, p*=6/(3d-17). For d=4,5,6 the threshold is 1, outside the nondegenerate range. This result is independent of the uniform consecutive support theorem.

## 5. Arbitrary mixtures of high degrees >=11

Let S be any fixed finite nonempty subset of {11,12,...}, and let H_d count degree-d vertices, d in S, L count degree-three vertices. Write H=sum H_d. From (1) a necessary condition when H>=3 is

L >= sum_(d in S) s_d H_d+8.                            (2)

Sufficiency up to a constant: use the homogeneous constructions independently for each degree d, with at most bounded wheel residual in each count, then fill the remaining lows by cubic pieces. Thus there is C_S such that any nonnegative integer histogram satisfying L>=sum s_d H_d+C_S and even total degree is realized. The additive constant depends only on S, not on the counts. Equation (2) and the upper criterion prove the exact asymptotic feasible half-space for arbitrary high-degree mixtures, with a penalty of one extra sixth of a degree-three vertex per odd high degree beyond the naive edge-density bound.

Here is the probability and stopping classification for this general family, also proving the preceding two-point statements. Assume P(3)>0 and the high support has positive total mass. Put Y(3)=1, Y(d)=-s_d for each high degree. The sample deficit is sum Y_i. Necessity and sufficiency differ by only bounded constants (extend necessity to H<3 by enlarging its constant). If E Y>0 the count criterion is satisfied with exponentially high probability; if E Y<0 realization probability is exponentially small. If E Y=0, variance is positive, and the CLT makes every fixed-threshold deficit event tend to probability 1/2. Parity is asymptotically independent of this threshold event if both degree parities occur: split off k_n=floor(n^(1/4)) last draws. Their total deficit is O(k_n)=o(sqrt n). Conditional on the first n-k_n draws their parity has imbalance (P(even)-P(odd))^k_n in absolute value, tending to zero. The first-block deficit within O(k_n) of any fixed threshold has probability tending to zero by the CLT and continuity of its limit. Hence the limit is 1/2 in the positive-drift case and 1/4 at zero drift when both parities occur. If all degrees are odd, parity simply restricts n to even, and these two probabilities become 1 and 1/2 respectively along even n; odd n give zero. This also handles two-point distributions with s_d=0 and positive low mass (no interior criticality).

For the sequential process, if E Y>0 then the strong law gives eventually arbitrarily large deficit, and parity is even at infinitely many times. If E Y=0 the centered bounded nonconstant random walk has limsup +infinity almost surely; this follows, for example, by the usual bounded-increment optional stopping argument between distant barriers. At successive stopping times of entering arbitrarily high positive levels, the next draw has a fixed positive probability of correcting parity if necessary. Choose separated trials so that each next draw is independent of the stopping-time past; bounded increments ensure the deficit remains above the sufficient constant. Thus a realizable prefix occurs almost surely. When all degrees are odd one can instead work at even times. If E Y<0, four initial 3s give K4 with positive probability. A sufficiently long initial string of any high degree with s_d>0 makes the negative deficit large, and no earlier all-high prefix is planar if that high degree is >=7. Such a degree exists whenever E Y<0. The positive-drift random walk -sum Y_i must cross below a fixed barrier for a realization; for some z in (0,1), E z^(-Y)<1. Conditional on that initial string, the supermartingale z^(-sum Y_i) bounds the probability of ever crossing the barrier strictly below one (choose the string sufficiently long). Hence the stopping probability is strictly between zero and one. The finite-stopping tail in this case decays exponentially by Chernoff and a union bound over n. For nondegenerate two-point laws with d<=6, E Y>0 automatically.

## 6. Verification and limits

TwoDegreePlanar73.lean checks 13 named arithmetic declarations covering the high-degree budget, parity-penalty implication, topological face-mark budget, Euler deficit sums, capped-face count, saturation multiplicities, parity, both sharp construction counts, strip count and cubic repair. Local Lean 4.36.0-rc2 replay succeeded; axiom reports use only propext, Classical.choice and Quot.sound. It is an arithmetic formalization, not a fully formalized graph embedding or probability proof. The independent Python/NetworkX finite construction diagnostic checked 300 explicit graphs for exact degrees, counts and planarity. The universal claims rely on the analytic constructions and face argument, not the finite diagnostic.

Related literature: Schmeichel and Hakimi, On Planar Graphical Degree Sequences, SIAM J. Appl. Math. 1977, DOI 10.1137/0132048, gives sharp conditions for small degree spread and general upper bounds on sums of largest degrees. Bar-Noy et al., MFCS 2024, discuss realizability under sparsity. I do not claim priority over these works without reviewing the full relevant results. The specific odd-degree face penalty and resulting sharp high-mixture threshold are new relative to the repository's existing consecutive-support and neighborhood results. Scoped external novelty and independent review remain required for the companion. Original candidate status remains HOLD for priority and pending second mathematical review; no verified-count increment.
