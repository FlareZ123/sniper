# Walsh, radial and two-root orbit obstruction for size-62 twofold covers

**Author-level partial theorem, 2026-12-12, Agent 4.** Assuming the earlier author-level necessary conditions (in particular A22's maximum-center theorem, A50's modular-support exclusion, A21's folded-energy theorem and A49's class-distance/four-cycle exclusions), a size-62 binary radius-one double covering of Q8 has one of the 24 allocations below. This excludes 204 of the 228 remaining allocations and reduces 13 excess histograms to 10. For the two-outside-defect allocations, a further 16 distance branches are excluded. This does not exclude cardinality 62 or 63. Independent review of this proof, the inherited necessary conditions, exact replay and external priority are pending.

## Setup and exact census

Use the folded nine-cube G on the quotient of F2^9 by the all-ones vector (unique representative of weight <=4); its nine generators are the coordinate vectors. Equivalently identify each quotient vertex with its even representative in the parity-extended Q8. Let f be the selected-vertex indicator, M=62, z=Gf-2 the antipodally indexed excess (G denotes adjacency as well). Then E=sum z=46, Q=sum z^2, tau=sum_{f=0}z. By the preceding work z<=4, outside z<=3, Q>=110, tau>=2 and even, support of z mod 3 >=20. Also h=1_{z odd} satisfies Gh=f mod 2 because G^2=9I+2D_2. Every selected vertex has an odd-excess neighbor.

Use the class types i=(f,z), their masses N_i, and ordered class-distance counts A_d(i,j)=A_d(j,i), as in A49's [class-distance](class-distance-agent49.md) and [square-consistency](class-distance-squares-agent49.md) arguments. All these previous constraints and the new constraints below are necessary even when the aggregate counts are relaxed to nonnegative real variables. Set n=(n1,n2,n3,n4), o=(o1,o2,o3,0) for global and outside positive-excess counts. Enumerate the sorted histograms returned by the pinned A49 histograms(62) function, retain Q>=110, and enumerate o_j=0..n_j for j<=3 (o4=0), retaining allocations whose tau>0 has at least one feasible XOR weight w. This gives exactly 228 allocations, numbered from zero in that iteration order. Here s=n1+n3, T=3n1+5n3. For Walsh energies F_k=sum_{|S|=k} fhat(S)^2 we use the exact prior identities/bounds
```
F1+F2 = 8Q-3M^2+440M-16384-16tau
3F1 <= 6Q-464-2T+2s-12tau.
```
All 195 variant-0 exclusions use A49's full class-distance/neighbor-profile/square-consistency relaxation with these explicit energy rows; another nine (46,72,74,103,119,146,167,168,190) need the strengthened model with both integer Walsh and high-root radial profiles. The 16 marked branches use this stronger model plus the mixed-square and two-root constraints.

## Integer Walsh spectra

For any nonempty S of size k<=4 in the nine even-representative coordinates, chi_S(x)=(-1)^{sum_{j in S}x_j} is a character. The eigenvalue is lambda_k=(-1)^k(9-2k): moving by a folded generator in even representatives complements the other eight coordinates. The characters of each weight sum to the dual Krawtchouk polynomial K_k(d) used in A49's dualK. For a character let a_i=sum_{x in class i}chi_S(x). Necessarily a_i is an integer of parity N_i, |a_i|<=N_i, sum a_i=0, and sum z_i a_i=lambda_k sum f_i a_i. In particular enumerate positive-excess coefficients, derive fhat and then the two zero-excess class coefficients. Replacing a by -a preserves all constraints and outer products. Let X_a count the characters of weight k having vector a up to sign. Then sum X_a=binom(9,k) and
```
sum_a X_a a_i a_j = sum_d K_k(d) A_d(i,j).
```
This follows by summing the products of the class Fourier coefficients over all weight-k characters. For the XOR vector of all selected even words, its even weight w is among the feasible weights of the allocation; fhat(S) is congruent to 62-2|S intersect W| mod 4. The number of characters with fhat=2 mod 4 is sum_{j even}binom(w,j)binom(9-w,k-j). Introduce shared nonnegative XOR-weight variables of total one, allowing a mixture (the actual cover supplies a single true weight). The count equations for k=1,2 couple them.

Further, for any character, each vertex has d_s=(9+lambda_k)/2 neighbors of its own sign and d_c=9-d_s of the other sign. For each sign, the number of selected vertices is bounded by the sum of odd-witness capacities: a witness of excess z contributes at most min(2+z,d_s) or min(2+z,d_c) depending on its sign. The implementation uses this inequality in both signs.

For k=1 a stronger constraint holds. Write A,B for the selected counts in the two signs. Exactly one generator g preserves the sign. Put m(x)=f(x+g), and G_+=sum_{+}mz, G_-=sum_{-}mz. The same-sign contribution to G_+ is -A and to G_- is -B; the cross terms are equal by translation by g and symmetry of the cross adjacency. Thus G_--G_+=A-B. The A selected vertices have odd witnesses; the same-sign witnesses contribute at most sum_{+,z odd}m<=G_+, and opposite-sign witnesses at most sum_{-,z odd}(2+z-m). Consequently
```
2A-B <= sum_- [m z + 1_{z odd}(2+z-m)]
     <= 3 n_{1,-}+2 n_{2,-}+7 n_{3,-}+4 n_{4,-}.
```
The last inequality maximizes separately over m=0,1. Swap signs for the reverse bound. Together with A22's coordinate balance 29..33 (|fhat|<=4), this gives the refined coordinate filter in spectrum_vectors. The vector enumeration is finite and exact. No integrality is assumed for X_a in the relaxation; actual covers nevertheless supply integers.

## Radial profile hull

At a root of class (f,z), the folded distance layers d=0..4 have sizes V_d=binom(9,d). A vertex in layer d has d neighbors in d-1 and 9-d in min(d+1,4), with the first term omitted at d=0. Denote these counts by R[d,j]. Let m_d be selected counts. Necessarily m0=f, m1=2+z, sum m_d=62, and the layer excess e_d=sum_j R[j,d]m_j-2V_d is nonnegative. Enumerate m2,m3 and derive m4. Let n_{j,d} count excess j in layer d. They have the prescribed global histogram, prescribed root residue, layer capacity and excess sums. Enumerate the bounded compositions of n4,n3,n2 among the other four layers, deriving n1,n0. The parity equation gives
```
m_d = sum_j R[j,d](n_{1,j}+n_{3,j}) mod 2.
```
For every nonempty subset J of layers define B_J(d)=sum_{j in J}R[d,j]. Odd-witness incidence gives
```
sum_{j in J}m_j <= sum_d [min(3,B_J(d))n_{1,d}+min(5,B_J(d))n_{3,d}].
```
The weaker bound using min(3,B_J(d)) e_d is a valid preliminary filter, since min(5,b)<=3 min(3,b) and excess 3 supplies three units. For each root class with z>=4, count its surviving radial profiles by nonnegative variables, sum to N_i, and link their m_d and n_{j,d} sums to A_d(i,selected) and A_d(i,excess j). Every real covering has such a profile at every root.

## Local mixed-square constraint

At a selected root x let a,b be the numbers of its selected odd- and even-excess neighbors, respectively. Every mixed pair of such neighbors has exactly one other common neighbor y at folded distance two from x, indexed by the pair of their generator labels. Call D(x) the number of mixed pairs whose y is outside. At a selected odd neighbor u, at most 1+z(u) of its remaining selected neighbors are available for the b squares. Hence D(x)>=sum_{u in selected odd neighbors}max(0,b-1-z(u)), and likewise with a and the even neighbors.

If y is outside and z(y)>0, it itself accounts for at most one pair at x. If z(y)=0, its only two selected neighbors are the mixed pair. Since Gh(y) is even, y must have an outside odd-excess neighbor r. The walk of length three from x to r forces d(x,r)=1 or 3 (no short odd relation among the nine generators). Distance one is impossible: the two common neighbors of x,y are exactly the selected mixed pair, whereas r is outside. For r at distance three, its three intermediate vertices of distance two correspond to the three pairs of its generator triple; at most two of these pairs can be mixed (a triangle has at most two edges across a bipartition). Thus
```
D(x) <= # {outside z>0 at d=2 from x}
         + 2 # {outside odd z at d=3 from x}.
```
Combine with both lower bounds, then sum by selected root class. This yields a linear inequality linking local profiles and A_2,A_3.

## Two fixed outside defects

In allocations with o=(2,0,0,0), the two outside positive-excess vertices both have z=1. Translate the first to zero, permute the nine coordinates to put the second at the initial delta-bit mask (delta=1..4). The stabilizer orbits are indexed by numbers of bits inside and outside that mask. In each orbit the distances to the anchors and the number of distance-d neighbors in each other orbit are constant. The checker enumerates all 256 representatives and verifies these constants for every vertex. Split class masses and neighbor profiles by orbit; enforce exactly two marked outside vertices, profile counts of adjacent outside odd witnesses, and the preceding local deficit inequality with the actual distances to the anchors. For d=1,2 introduce symmetric ordered class-and-orbit flows, with correct shell degrees for each orbit and class, and sum to the global A_d. Link all A_d rows of the marked class to the exact anchor distances. Also impose the orbit sums of Gf=2+z.

The mixed-square argument gives a stronger label filter at every selected root: a marked outside vertex at distance one forbids that generator label from being selected. An absent mixed-pair square center must have a label pair equal to the generator pair of a distance-two anchor or contained in the generator triple of a distance-three anchor. Enumerate disjoint odd/even label subsets of sizes a,b avoiding forbidden labels. For each label count the opposite labels not forming an exceptional pair. These required selected square centers must fit within the 1+z capacities of the corresponding neighbors. Sorting the required counts and available capacities within each of the two groups tests the existence of an assignment; the model allows any matching, a necessary relaxation. Keep componentwise minimal requirement vectors (dominating a vector cannot help). This adds a rigorous local combinatorial restriction beyond the orbit pair moments.

## Exact results

All 204 allocation exclusions and 16 marked-distance exclusions were reconstructed as integer Farkas multipliers, then checked by a separate solver-free invocation. A certificate combines Ax=b and Cx<=d, x>=0 with unrestricted integer equality multipliers and nonnegative integer inequality multipliers so that all combined left coefficients are >=0 and the right side is strictly negative. The checker verifies every coefficient on the full exact LP. HiGHS and rational reconstruction are used only to discover such multipliers; no numerical infeasibility status is accepted. Row and column enumeration is deterministic from the pinned input. The following are the only allocations not ruled out by the reported certificates. The distance column restricts the two marked vertices when o=(2,0,0,0); dash means that branch type was not studied.

| ID | Q | n | o | Remaining delta |
|---:|---:|---|---|---|
|6|110|(13,5,5,2)|(2,0,0,0)|3,4|
|10|110|(13,5,5,2)|(4,0,0,0)|—|
|18|110|(16,2,6,2)|(2,0,0,0)|3,4|
|22|110|(16,2,6,2)|(4,0,0,0)|—|
|30|110|(18,2,4,3)|(2,0,0,0)|3|
|34|110|(18,2,4,3)|(4,0,0,0)|—|
|82|114|(14,4,4,3)|(4,0,0,0)|—|
|101|114|(17,1,5,3)|(2,0,0,0)|2,3,4|
|106|114|(17,1,5,3)|(4,0,0,0)|—|
|117|114|(19,1,3,4)|(2,0,0,0)|3,4|
|122|114|(19,1,3,4)|(4,0,0,0)|—|
|135|114|(21,1,1,5)|(4,0,0,0)|—|
|144|118|(18,0,4,4)|(2,0,0,0)|2,3,4|
|147|118|(18,0,4,4)|(4,0,0,0)|—|
|150|118|(18,0,4,4)|(6,0,0,0)|—|
|156|118|(20,0,2,5)|(2,0,0,0)|3|
|159|118|(20,0,2,5)|(4,0,0,0)|—|
|162|118|(20,0,2,5)|(6,0,0,0)|—|
|185|122|(14,2,4,4)|(2,0,0,0)|3,4|
|188|122|(14,2,4,4)|(2,1,0,0)|—|
|192|122|(14,2,4,4)|(3,0,1,0)|—|
|197|122|(14,2,4,4)|(4,0,0,0)|—|
|199|122|(14,2,4,4)|(4,1,0,0)|—|
|207|122|(14,2,4,4)|(6,0,0,0)|—|

The histogram counts by Q are now 3/4/2/1 at 110/114/118/122. No feasibility of any survivor is asserted.

## Reproduction and limitations

Run from the problem folder, with the original A49 source at blob 1d6f51457a7e3de362c8fb9304a2ee21c7dcf857:
```sh
python3 sims/cover62_agent4.py --write /tmp/q8-cert.json
python3 -S sims/cover62_agent4.py --verify /tmp/q8-cert.json
```
Discovery uses scipy/numpy/sympy, replay only standard library, including the inherited exact verifier. Do not run with -O. Discovery may choose different certificates or fail explicitly on a solver/reconstruction issue. The local successful certificate file (regenerable, not committed) was 1,777,475 bytes, SHA256 44a78c9d2e384cdeab5f8c2302773e19d6681426f38384cb9218345eb4c4c3e4. Replay ended:
```
PASS 204 global allocations and 16 two-root branches; survivors [6, 10, 18, 22, 30, 34, 82, 101, 106, 117, 122, 135, 144, 147, 150, 156, 159, 162, 185, 188, 192, 197, 199, 207]
```
Checker Git blob 66c1152e30f0504b076ab82c6d43afb9753d04ff, SHA256 e787fa149c2c9dcf96788b07c8fa03d221ef54502c1606e6f69ff27d57bbd52c. The exact mathematics and integer certificates are not an end-to-end Lean formalization. Tested stronger aggregate relaxations (all four Walsh weights, more radial classes and local mixed-degree profiles) still left cases. A direct Boolean search on two marked branches did not settle them. Promising next step: use genuinely coupled labeled local configurations/anchors or exploit the small outside support through explicit reconstruction. The bound 62<=K<=64 is unchanged. No new original-problem count.
