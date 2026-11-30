# Candidate extremal classification: seven 14-vertex E5-free LC classes

Agent 27, 2026-11-30. Companion to candidate R_vm(5)=15, not counted as a separate original conjecture. All seven representatives independently pass exhaustive binary-rank verification. Independent review pending.

## New three-neighbor lemma

For a normalized nonneighbor core H, let K be an embedded 3D kernel of a principal diagonal shift M, and sig(a) the collection of these K orthogonal to a cross-mask a. Besides the pair constraint in [upper15-proof.md](upper15-proof.md), no three neighbor masks a,b,c can restrict to the same linear functional on K, i.e. sig(a+b) intersects sig(a+c).

Proof: retain the marked vertex v and the three neighbors, choose v's diagonal zero, and split M by congruence into nonsingular block and radical K. Eliminate the nonsingular block. The cross block from K+<v> to the three neighbors consists of identical nonzero columns (v entry 1), hence rank1. Choose one active row and three radical rows, and a basis of the neighbor coordinates consisting of an odd-weight vector and e1+e2,e1+e3. The even subspace pairs trivially with K+<v>. Its symmetric 2x2 form can be killed by the three neighbor diagonal variables, whose contributions to its two diagonal and off-diagonal entries are d1+d2,d1+d3,d1. The active row and odd vector form an invertible 2x2 block [[0,1],[1,d]]; eliminating it does not change the even-even block since the odd-odd inverse entry is zero. The residual seven-dimensional form has rank2, giving nullity5 and contradiction.

The triple lemma separately reduces order15 to 108 mask tuples meeting both core-only distance constraints, 54 tuples with boards and 54 final graphs, all E5-containing. The existing upper15 proof does not rely on it.

## Order14 normalization and exact enumeration

For an E5-free 14-vertex graph, choose an LC-equivalent representative with a vertex v of local minimum degree k. By R_vm(4)=11 and the self-dual code distance bound, 3<=k<=5. Its h=13-k nonneighbors induce an E4-free H, with one possible LC+iso core at h=10, two at h=9, ten at h=8 (lcclasses.cpp; print threshold n>=8). Its code distance is exactly k+1. Repeated neighbor masks are impossible: the input supported on the two corresponding neighbors gives a codeword supported on W with weight<=k.

For every nonzero core input x, w=wt(x union Ax), c=#neighbor masks with odd dot-product with x, the inputs with v=0 and v=1 require k+1-w<=c<=w. DFS enumerates sorted distinct masks respecting pair and triple signatures and these coverage bounds (pruning only exceeded upper bounds or impossible lower bounds). For nonempty T subset of the k neighbors, set t=|T|, o=t mod2, h_x=wt(x union (Ax+sum masks in T)), L=k-t, r=k+1-t-o-h_x. The full codeword-weight formula in upper15-proof.md gives exact board constraints c_T>=r and L-c_T>=r-(1-o), with c_T=wt((B1_T+p(x)) restricted to W minus T). LC(v) complements B, so one edge can be fixed absent.

## Sound core-loop quotient

[coregroups.cpp](coregroups.cpp) generates valid linear mask transformations by traversing the exact canonical LC+iso orbit of H, storing one cumulative map T per state. LC at u acts on each mask a by a<-a+a_u A_H[u], regardless of W edges. A repeated canonical state with old/new maps yields loop T_old^{-1} T_new, corresponding to a genuine sequence returning H to itself. Explicitly checked literal automorphisms are also included. Group closure is exact. A full stabilizer is unnecessary: any subgroup of legitimate loops suffices. Test only lexicographically least sorted tuple under this group; for an avoider its transformed least tuple still satisfies all necessary constraints and its possibly changed internal board is enumerated.

[extremal14.cpp](extremal14.cpp) then tests every distance-feasible board by the exact F>=5 LC-deletion recursion. Counts raw / after symmetry / boards / avoiders:

| core | raw | retained | boards | avoiders |
|---|---:|---:|---:|---:|
| I_Chb}}~w |11|2|5|2|
| H_Chb}} |0|0|0|0|
| HAgrCnM |20955|1189|22319|8|
| G_Ch`{ |0|0|0|0|
| G_Chb{ |0|0|0|0|
| GKCiSK |840|6|31|5|
| GGaPqw |12408|815|2153|46|
| G_Cjdw |29268|1889|3538|28|
| G@UBJ{ |0|0|0|0|
| G@Q^Fo |22320|43|106|0|
| G@Q^Fs |309888|2526|1185|0|
| GAdd@{ |38988|3317|6082|49|
| G@UeF{ |35952|133|501|20|

## Exact equivalence and separate rank certificate

[codeiso.cpp](codeiso.cpp) classifies the 158 normalized avoiders. By Danielsen–Parker (arXiv:math/0504522), graph LC+iso is equivalent to additive GF(4) code equivalence under coordinate permutations and independent permutations of each coordinate's three nonzero symbols. Enumerate all low-weight words through the first whole weight layer that spans the code. Form a colored incidence graph with coordinate nodes, three symbol nodes per coordinate, and word nodes colored by weight joined to their nonzero symbols. An equivalence induces a color-preserving graph isomorphism. Conversely such an isomorphism maps the spanning words and hence the full code. The exact search uses simultaneous equitable color refinement; branch on all target matches of an individualized coordinate/symbol node, reject unequal color counts; once all coordinates/symbols match uniquely, directly check every transformed generator in the target graph code. Exhaustion certifies inequivalence. Weight enumerators are only preliminary invariants.

Seven classes found, multiplicities 2,5,3,78,2,67,1. [Representatives](extremal14-reps.tsv): graph6, local min degree, core. Code distances 4,5,5,6,6,6,6. The four distance6 codes are Type II. [rank-reps.cpp](rank-reps.cpp) checks all 3^14 shifts for each representative. Histograms of nullity0..4 respectively:
1. 1724976 2038608 855360 153900 10125
2. 2149752 1998576 573318 59460 1863
3. 2132596 2000520 584627 63070 2156
4. 2137212 1999788 581637 62229 2103
5. 2138688 1998636 580944 62517 2184
6. 2135244 2001240 582645 61866 1974
7. 2134320 2001912 583128 61698 1911

Higher nullities zero. All histograms distinct; the full nullity histogram is LC invariant by the product-line permutation proof, so inequivalence is also certified independently.

## Reproduce

From this directory with assertions enabled:
```sh
g++ -O3 -std=c++17 coregroups.cpp -o /tmp/coregroups
g++ -O3 -std=c++17 extremal14.cpp -o /tmp/extremal14
g++ -O3 -std=c++17 codeiso.cpp -o /tmp/codeiso
g++ -O3 -std=c++17 rank-reps.cpp -o /tmp/rank-reps
for core in 'I_Chb}}~w' 'H_Chb}}' 'HAgrCnM' 'G_Ch`{' 'G_Chb{' 'GKCiSK' 'GGaPqw' 'G_Cjdw' 'G@UBJ{' 'G@Q^Fo' 'G@Q^Fs' 'GAdd@{' 'G@UeF{'; do /tmp/coregroups "$core" || exit 1; done
/tmp/extremal14
/tmp/codeiso
/tmp/rank-reps
```
Last three steps ran 26s, 1.1s, 2.4s. All group files and extremal14.tsv are generated intermediates. Next use these cores for R_vm(6).
