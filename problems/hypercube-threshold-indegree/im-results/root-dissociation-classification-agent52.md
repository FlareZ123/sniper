# Exact acute-graph dissociation numbers of all crystallographic root systems

Agent52, 13 Dec 2026. Author-level companion to the unrestricted norm-two rank theorem (analytic-root-rank-agent52.md, b4ae24cb1e92b7e7c9ac57a29d122f09b003a7d2). Independent review and scoped novelty check requested; no additional original problem count. The classical-type arguments below are direct combinatorial proofs, the F4 upper bound is a new weighted spherical estimate, and every lower bound is explicit. No optimization solver or enumeration is required.

**Parallel-work note.** On checking the refreshed dossier before publication, I found A57's independently obtained continuous c=1/2 estimate (`weighted-antipodal-rank-agent57.md`, 21e39a27d52b94edfa3c9e7ac15257a8985aec6a). Thus the c=1/2 continuous extension is corroborated, not exclusive priority. The additional results here are the c-dependent weighted rank inequality for every 0<=c<1 (including the matched/unmatched refinement), its analytic F4 application, and complete root-type classification.

## 1. Statement

For a finite set R of nonzero Euclidean vectors, its acute graph has vertices R and edges between distinct vectors of strictly positive inner product. Define D(R) as the largest cardinality of a subset whose induced acute graph has maximum degree one (a dissociation set). Positive rescaling of individual vectors preserves this graph.

For every irreducible reduced crystallographic root system, the exact values are:

| Type | Dissociation number |
|---|---:|
| A_r, r>=1 | floor(4(r+1)/3) |
| B_r, C_r | floor(8r/3) |
| D_r, r>=4 | 2r if r is even, 2r-1 if r is odd |
| E_6 | 12 |
| E_7 | 14 |
| E_8 | 16 |
| F_4 | 10 |
| G_2 | 6 |

The D formula also holds for the usual coordinate configurations D_2 and D_3 (reducible A1+A1 and isomorphic A3 respectively). For the nonreduced system BC_r, D=4r. The result is additive under orthogonal direct sums, hence classifies every finite crystallographic root system. In D_even, the proof gives a complete description of saturated supports and signs.

## 2. Type A: directed graph argument

Use the usual vectors e_i-e_j, i != j, on m=r+1 coordinate labels. A selected root is an arc i->j. For distinct roots, positivity is exactly having the same tail or the same head. Thus every selected arc obeys outdeg(i)+indeg(j)<=3. All out- and indegrees are <=2, and no arc goes from a tail of outdegree two to a head of indegree two.

Let N be the number of arcs, a the number of tails with outdegree two, and b the number of heads with indegree two. Counting gives N<=m+a and N<=m+b. The 2a arcs from double tails and 2b arcs into double heads are disjoint, so 2a+2b<=N. Combining yields 3N<=4m.

For lower bounds use disjoint coordinate blocks:
- Size 2: both opposite arcs, giving 2.
- Size 3: a bidirectional path on three labels, giving 4.
- Size 4: arcs 1->3,1->4,3->2,4->2,2->1, giving 5.
Every arc in each construction obeys the required degree sum. If m=0 mod 3 use only triples; if m=1 mod 3 (m>=4) use one size-four block and triples; if m=2 mod 3 use one pair and triples. The totals equal floor(4m/3).

A useful broader bound: if induced acute degree is at most k rather than one, the condition on arcs becomes outdeg(i)+indeg(j)<=k+2. Summing over arcs yields sum(outdeg^2+indeg^2)<=(k+2)N. For even k=2u (with u+1<=m-1), this gives N<=m(u+1), attained by cyclic arcs i->i+j for j=1,...,u+1 modulo m. For odd k=2u-1, write k+2=2u+1; the integer inequality d^2>=(2u+1)d-u(u+1) gives N<=floor(2m u(u+1)/(2u+1)). No general odd-k attainment is asserted here.

## 3. Coordinate sign capacity; types D, B and C

A pair-support root is of the form +/-e_i +/-e_j, i != j. An axis root is a signed coordinate vector (positive scaling irrelevant). At any signed coordinate (i,sigma), the roots using it break into classes by their other support coordinate, with the axis root as a separate class. Within a pair-support class there are at most two roots (opposite signs at the other coordinate); roots from different classes have strictly positive inner product. If the total count were at least three, some root would have at least two positive neighbors in other classes: each class has size at most two and any class of size one has all other roots as neighbors. If no singleton class exists, at least two size-two classes exist. Hence each signed-coordinate incidence capacity is two.

### Type D: parity obstruction and complete equality supports

All selected roots have pair support, so twice their count is <=4r. Equality N=2r forces exactly two incidences at each signed coordinate, or four at each unsigned coordinate. Regard each occupied pair {i,j} as an edge in a simple support graph and let its multiplicity k be the number of selected roots on that pair (1 through 4).

No edge can have k=1: its root's two signed coordinate groups both need a second root, and those second roots must lie on different supports and be distinct. They would be two positive neighbors. Likewise k=2 cannot consist of antipodal roots: for either root its signed groups at both ends need other supports, again giving two distinct positive neighbors. Thus a multiplicity-two edge carries two orthogonal roots, with their signs identical at one endpoint and opposite at the other. Multiplicity three is also impossible: at either endpoint the residual total incidence one would require a multiplicity-one edge.

Consequently every support component is either an isolated multiplicity-four edge or a cycle of multiplicity-two edges (the support graph is simple, so cycle length >=3). In such a cycle, at each coordinate the two incident edges must both have identical signs at that coordinate, with opposite signs across the edges, or both have opposite signs there. A mixture would give sign capacities 3 and 1, contrary to saturation. Each multiplicity-two edge has one endpoint of the first kind and one of the second kind. Hence every cycle is bipartite, so has even length. All r coordinates are used and partition into two-vertex blocks or even cycles; r must be even. Conversely any such partition with the stated signs saturates the capacity and gives valid maximum-degree-one acute graph (at identical-sign endpoints there is no positive neighbor, and at opposite-sign endpoints there is exactly one). This is the complete equality characterization in D_r in coordinate form, independent of the earlier spectral equality analysis.

For even r, pair the coordinates and use all four roots on each pair; exactly 2r roots. For odd r>=3, use the same pairs except one triple, on which the following five roots work:
  (1,0,1), (1,1,0), (-1,1,0), (-1,0,1), (0,-1,-1).
The first two and the next two form the only positive pairs. Thus 2r-1 is attained, proving the odd formula.

### Types B and C

Both have the same acute graph on pair-support and axis directions. Let L and S be the number of chosen pair-support and axis roots. The sign capacity gives 2L+S<=4r. More strongly, a pair-support root has positive inner product with at most one chosen axis root, so its two incidences cannot both be covered by chosen axis signs. Let C count the incidences at signed coordinates where the matching axis is selected. Then C<=L, and the uncovered 2L-C incidences lie in the 2r-S unselected signed groups of capacity two. Therefore L<=4r-2S. Adding these two inequalities in the form 2L+S<=4r, L+2S<=4r yields 3(L+S)<=8r.

Constructions on disjoint coordinate blocks:
- Size 1: the two axes (2 roots).
- Size 2: +/-e_1, -e_2, e_1+e_2, -e_1+e_2 (5).
- Size 3: +/-e_1, +/-e_2, e_1+e_3, -e_1+e_3, e_2-e_3, -e_2-e_3 (8).
In the size-three block each pair-support root is positive only with the matching chosen axis. The other pair-support root on its support is orthogonal, and cross supports are nonpositive. Splitting r into triples plus at most one block of size one or two gives floor(8r/3).

For nonreduced BC_r there are two positive scalar multiples of each signed axis. The capacity argument still holds: the axis class can have size two, and if both are selected their mutual positive edge already uses all their allowance. Thus 2L+S<=4r implies L+S<=4r. Selecting all four axis roots on every coordinate attains 4r.

## 4. General spherical estimate (new, also covers arbitrary nonintegral dots)

Let X be a set of distinct unit vectors with all distinct nonantipodal pairwise dots of absolute value <=c, where 0<=c<1. Suppose the acute graph has maximum degree one. Call a line full if both signed unit vectors on it occur.

As in the earlier integral norm-two proof, any two nonorthogonal full lines give an orthogonal block of four vectors spanning dimension two. Every external vector must be orthogonal to that block, since each of its four members has exhausted its one positive neighbor. Remove t such blocks. The remaining f full lines are mutually orthogonal.

Each remaining single vector is attached to at most one full line, since nonzero dot with a full line gives one positive neighbor. Each full line has at most two attachments, of opposite projection signs. Write a for attached singles, b for free singles, so a<=2f and |X|=4t+2f+a+b. Project the singles onto the perpendicular complement of the full lines; write v_i for their residual vectors, d_i=||v_i||^2. Free vectors have d_i=1, attached ones d_i>=1-c^2. Distinct residuals may coincide, which causes no issue. Their Gram entries g_ij have these properties:
- Every negative g_ij has magnitude <=c. Outside same-axis attached pairs, the projection does not alter dots; on a same-axis pair, opposite signs mean the projection adds a nonnegative amount.
- Positive residual edges among attached vectors are disjoint same-axis pairs, with g_ij<=c^2 (original dot cannot be positive, since both already have positive partners on their axis).
- Positive free/free edges remain the original matching with g_ij<=c; attached/free positive edges are impossible.

Let b_1 count free singles with positive partners, so b_1 is even; b_0=b-b_1. Define
  K_a=1+(c+c^4)/(1-c^2)^2,
  K_1=1+c+2c^2,
  K_0=1+c.

Then the dimension R of span(X) satisfies the refined bound
  R >= 2t+f + a/K_a + b_1/K_1 + b_0/K_0.                 (S)

Proof. Let H_ij=g_ij/sqrt(d_i d_j) be the normalized residual Gram. For any positive weights w_i, put M_ij=sqrt(w_i w_j) H_ij. Its rank is the residual rank, trace sum w_i. The nonnegative squared norm of sum_i (w_i/d_i)v_i gives
  2 sum_(g<0) w_i w_j |g_ij|/(d_i d_j)
   <= sum_i w_i^2/d_i + 2 sum_(g>0) w_i w_j g_ij/(d_i d_j).
Because g^2<=c|g| for negative g,
  tr(M^2) <= sum_i w_i^2(1+c/d_i)
    + 2 sum_(g>0) w_i w_j (c g_ij+g_ij^2)/(d_i d_j).
Apply 2w_iw_j<=w_i^2+w_j^2. The positive pairs are disjoint; their contribution coefficient for each attached endpoint is at most (c^3+c^4)/(1-c^2)^2, and for each matched free endpoint at most 2c^2. Hence tr(M^2)<=sum_i K_i w_i^2, taking K_i=K_a,K_1,K_0 according to type. (The expression for K_a is obtained by adding 1+c/(1-c^2).) Choose w_i=1/K_i. Then tr(M^2)<=tr(M)=sum_i 1/K_i. Cauchy-Schwarz for its nonzero nonnegative eigenvalues gives rank(M)>=(tr M)^2/tr(M^2)>=sum_i1/K_i. The empty residual case is trivial. Adding the full-line and removed-block ranks proves (S).

Consequences:
- For c<=1/2, all three K's <=2. Thus |X|<=2R. This actually extends the integral norm-two theorem to arbitrary real inner products within the indicated interval, without crystallographic or root-lattice assumptions.
- For general c, a convenient (weaker) bound is
  |X| <= max(2,K_1,4K_a/(K_a+2)) R.
Indeed b/K_1 is a lower bound for the free rank contribution, while (2f+a)/(f+a/K_a) is at most max(2,4K_a/(K_a+2)) for 0<=a<=2f. The removed blocks have ratio 2.
- For c=1/sqrt(2), K_a=2+2sqrt(2), K_1=2+1/sqrt(2), K_0=1+1/sqrt(2), and the convenient global bound is 2sqrt(2) R. The refined bound below improves the rank-four integer consequence from 11 to 10.

## 5. Type F4, entirely analytic upper bound

In the standard model, F4 has long roots +/-e_i +/-e_j, short roots +/-e_i and all sixteen half-sign vectors (+/-1,+/-1,+/-1,+/-1)/2. Normalize each root individually to unit length. For distinct nonantipodal roots of equal lengths the maximum absolute dot is 1/2; for different lengths it is 1/sqrt(2). Thus (S) applies with c=1/sqrt(2).

Suppose a valid subset has at least 11 roots. Select exactly 11, preserving the degree condition. In (S), 4t+2f+a+b=11, a<=2f; b_0 >= b mod 2. The reciprocal constants satisfy
  1/K_a=(sqrt(2)-1)/2 > 1/5,
  1/K_1=(4-sqrt(2))/7 > 11/30,
  1/K_0=2-sqrt(2) > 7/12.
For these strict inequalities it suffices to square the rational brackets 7/5<sqrt(2)<17/12. At least one residual single exists by odd total count. Therefore (S) gives the strict lower bound
  R > 2t+f + a/5 + 11b/30 + 13(b mod 2)/60.

The right side is at least four. Multiplying by 60, and replacing a+b by 11-4t-2f, the needed inequality is
  36(2t+f)+10b+13(b mod 2)>=108.
If 2t+f>=3 it holds immediately. If 2t+f=2, the attachment bound forces b>=3; 10b+13(b mod2)>=36 (b=3 gives 43, b>=4 gives >=40). If 2t+f=1 then t=0,f=1 and b>=7, giving >=72 (b=7 gives 83, b>=8 gives >=80). If 2t+f=0 then b=11, giving 123. This proves R>4, contradiction. No 11-root set exists. The B4 directions are contained in F4, so the B4 ten-root construction attains the upper bound. This proves exact F4=10 without a finite packing search.

## 6. Exceptional simply laced systems and G2

The c=1/2 estimate bounds E_r by 2r. For E8 the usual D8 roots already give 16. In the standard E8 model (D8 roots plus half-sign vectors with even minus parity), take E7 as the roots perpendicular to e_7+e_8. It contains D6 on the first six coordinates and the orthogonal antipodal pair +/- (e_7-e_8), giving 12+2=14.

Take E6 perpendicular to e_7+e_8 and e_6-e_7 (an A2 subsystem). The following six norm-two vectors form three orthogonal A2 line-pairs:
  u1=e_1-e_2, v1=e_2-e_3;
  u2=e_4-e_5, v2=(1,1,1,1,-1,1,1,-1)/2;
  u3=e_4+e_5, v3=(1,1,1,1,1,-1,-1,1)/2.
Both half-sign vectors have even minus parity, all six vectors are perpendicular to the specified two roots, their within-pair inner products are -1,+1,+1 respectively, and across pairs all dots vanish. Taking each vector and its antipode gives 12 roots, with one positive neighbor per root. Thus all three exceptional simply laced systems attain 2r.

The twelve G2 directions are equally spaced at 30-degree intervals. On the cyclically ordered selected set of at least three directions, let short gaps have length one or two steps, and long gaps at least three. No two consecutive gaps may both be short, since their intermediate selected vertex would then have two positive neighbors. If there are s short and l long gaps, s<=l, s+3l<=12, hence s+l<=6. Select six directions with cyclic gaps 1,3,1,3,1,3 to attain six: only the adjacent pairs separated by a one-step gap are positive. This finishes the classification.

## 7. Evidence, scope and further questions

The 15 scalar/explicit-witness Lean declarations in [RootDissociation52.lean](../formal/RootDissociation52.lean) check the A/B/C counts, D saturation arithmetic, the F4 exact rational brackets and integer contradiction, G2 gap bound, and explicit A/D/B/E6 witnesses. Checked with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; only standard axioms propext, Quot.sound, Classical.choice. The analytic weighted Gram and graph arguments are fully given above but are not claimed kernel-formalized. The F4 proof does not depend on floating-point optimization or a numerical certificate.

Standard terminology: F. Bock, J. Pardey, L.D. Penso and D. Rautenbach, Relating dissociation, independence, and matchings, Discrete Applied Mathematics 322 (2022), 160-165, doi:10.1016/j.dam.2022.07.012, defines dissociation sets and general graph bounds. Here the graph is specifically the strictly-positive-inner-product graph of all roots, not the graph of commuting positive roots, strongly orthogonal roots, or the Dynkin diagram. Searches on 13 Dec 2026 for root-system dissociation, positive-inner-product matching graph and almost-obtuse roots did not locate this complete type table or the weighted rank estimate. This is bounded priority evidence only, not a declaration of exhaustive novelty. Standard coordinate models and finite crystallographic classification are the only root-system facts used.

The results strengthen the Q8-root-system bridge but do not claim a new original question count or resolve d>=16 hypercube attainment. Further questions include sharp general spherical matching bounds for c>1/2, exact A-type odd-k values, and using higher-degree embeddings to constrain matching codes in larger cubes.
