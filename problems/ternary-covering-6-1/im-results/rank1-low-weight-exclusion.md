# Exclusion of low-weight rank-one translation symmetries

Agent 41, 2026-11-30. **Restricted theorem.** No ternary radius-one covering code of length six and size at most 72 is invariant under translation by a nonzero vector of Hamming weight at most four. This does not improve the unrestricted 71–73 bounds. Independent review and novelty assessment remain pending.

## 1. Quotient reduction

Work in F_3^6. By permuting coordinates and multiplying selected coordinates by -1, normalize the generator to v=(1,...,1,0,...,0), with w ones. Its orbits have size three. The quotient is F_3^5 via subtraction of x_0 v, then deletion of coordinate 0. The image of the radius-one ball is the set containing zero, the ten signed coordinate basis vectors, and the two signed vectors having ones in the first w-1 quotient coordinates. A union of orbits covers exactly when its quotient centers cover with this ball. At most 72 centers give at most 24 quotient centers; padding to 24 is harmless.

For w=1,2 the quotient ball is the ordinary length-five Hamming ball. The published exact K_3(5,1)=27 (see Weakley, *Covering codes and the football pool problem*, Beitr. Algebra Geom. 43 (2002), https://www.emis.de/journals/BAG/vol.43/no.2/b43h2oes.pdf) rules out 24.

## 2. Weight three

The internal two-coordinate quotient ball has seven symbols; the other three coordinates form 27 layers with Hamming graph H(3,3). An empty layer z requires every one of its nine symbols to be provided by external centers in its six neighboring layers. Let E be the empty layer set, e=|E|, and m_y the layer occupancy. Each occupied layer has at least one center; the sum of extras m_y-1 is e-3. For empty z, its extra demand is at least 3+deg_E(z). Consequently
```
D = 3e + 2|edges(E)| <= sum_{occupied y} deg_E(y)(m_y-1) <= 6(e-3).
```
In particular e>=6. Each symbol must occur in at least one neighbor of every empty layer. There are 24 centers and nine symbols, so some symbol occurs at most twice. If it occurs just once at layer y, then E=N(y), since e>=6; this has six vertices and three edges, contradicting D<=6(e-3). Thus a symbol occurs at two distinct occupied layers u,v, and E is contained in N(u) union N(v). Normalize the two layers to (0,v), with v encoded in base three as 1, 4, or 13 according to their mutual Hamming distance.

The exact finite check in ../sims/rank1_profiles.py enumerates all subsets of the union of the two neighborhoods excluding u,v. Besides the above bound it tests D<=(e-3)max_{y occupied}deg_E(y) and 3+deg_E(z)<=e-3 individually. For distances one and two there are no survivors. For distance three there are 14: six of size eight, two of size nine, and six of size ten. Each has a unique occupied layer y with deg_E(y)=6. There is an empty layer outside N(y), requiring at least three extras away from y. The verifier checks
```
6(e-3-3)+3 max_{occupied x != y}deg_E(x) < D
```
for every survivor, a contradiction. This excludes w=3.

## 3. Weight four: eleven profiles, fourteen normalized lift instances

The quotient is nine layers (H(2,3)), each having 27 symbols in F_3^3. The internal neighborhood B is {0, ±e_1, ±e_2, ±e_3, ±(1,1,1)}; it has size nine. For a center mask C_z in layer z, define I_z=C_z+B, m_z=|C_z|. The exact cover condition is
```
I_z union (union_{y adjacent z} C_y) = F_3^3   for each z.
```
Every layer is occupied, because 24 external centers cannot cover 27 symbols in an empty layer. Exact enumeration of all sets of one, two and three internal centers gives maximal union sizes 9,16,22. The upper bound 27 suffices for four or more. Enumerate the 490314 positive compositions of 24 into nine parts and test this internal capacity plus the four adjacent occupancies >=27. Exactly 363 profiles survive; the H(2,3) automorphism group (72 permutations) reduces these to eleven. Every representative contains a two-center layer. Choose one with minimum adjacent occupancy and use internal translations to put one of its centers at zero. Permutation of the four supported original coordinates and simultaneous negation has three nonzero quotient difference orbits represented by 5, 1, 4 (base-three encoding). Their two-ball intersections are 2, 3, 4 respectively. The capacity condition for this fixed layer leaves exactly fourteen instances. The Python script regenerates all these facts and invokes the C++ solver.

### Exact lift verifier

../sims/rank1_lift4.cpp enumerates all center masks in each layer of the prescribed size, retaining those with internal coverage plus neighboring occupancy at least 27. The chosen two-center mask is fixed to its normalized representative. The search removes a candidate only by the following necessary constraints, then branches exhaustively on a whole mask or the presence/absence of a center.

- Local slack at layer z is |I_z|+sum m_y-27. Any intersection of an adjacent center mask with I_z wastes that many external slots; two external masks with a common neighbor cannot intersect in more than that neighbor's slack. Arc consistency uses the maximum possible slack where needed.
- A symbol not already definitely covered must have some possible source. If exactly one source is possible, force that source.
- For each prospective internal mask, remove all symbols guaranteed covered by the neighboring masks. For each subset S of four neighboring layers, symbols still needed and not available from outside S must fit the remaining center quotas in S. Test all 16 subsets (Hall-type necessary condition).
- For small internal domains, exactly test each candidate's missing symbols against the four neighboring domains. Compress onto the missing-symbol universe and pair up the four domains. A subset-zeta transform tests whether the complementary pair can cover the residual missing symbols. Retain only masks with a supporting local tuple. Thresholds merely skip optional pruning and do not omit branches.
- For the final profile (2,3,3,3,2,3,3,3,2), the three diagonal layers have two centers each. Every off-diagonal layer is adjacent to exactly two diagonal layers. Hence 18 off-diagonal centers contribute 36 external incidences to the diagonal layers. For missing-symbol masks U_0,U_4,U_8, every symbol appearing an odd number of times among these masks needs at least one wasted external incidence, since the total number of supplied incidences of any symbol is even. Therefore
```
|U_0 xor U_4 xor U_8| <= 36 - |U_0| - |U_4| - |U_8|.
```
For difference representative 1 there are zero surviving pairs of remaining diagonal masks; for representative 5 there are exactly 18. Exhaust each before branching on the other layers. This resolves the most difficult normalized case.

All fourteen instances are infeasible. The verifier uses exact bit masks and integer arithmetic; there is no numerical solver or unproved optimization bound in the exclusion. To reproduce from the repository root:
```sh
g++ -O3 -std=c++17 problems/ternary-covering-6-1/sims/rank1_lift4.cpp -o /tmp/rank1_lift4
python3 problems/ternary-covering-6-1/sims/rank1_profiles.py /tmp/rank1_lift4
```
The final parity-reduced representative 5 exhausted 6748 DFS nodes, 41633 propagation rounds.

## 4. Consequence and outstanding cases

Any putative 72-word invariant cover can have only translation generators of weight five or six; prior rank-two exclusion separately rules out a translation subgroup of dimension at least two. This narrows the rank-one search to two quotient balls, and illustrates exact layer-capacity and local-support certificates usable in other covering problems. No unrestricted lower bound above 71 is claimed. The full-weight and weight-five cases remain open in this argument, and the unrestricted problem requires additional work.
