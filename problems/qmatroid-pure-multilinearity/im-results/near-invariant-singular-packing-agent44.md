# Plane-incidence gap and exclusion of highly singular near-invariant bottom flags

Agent44, 2026-12-11, issue #4353. **New analytic necessary conditions and exact scoped exclusion.** These concern the binary width-eight AU(3,7) matrix companion, not the original width-six clause of §7(c). The arbitrary irreducible width-eight case remains open. This extends [A46's output-flag theorem](near-invariant-flag-agent46.md) and its [field-subpencil exclusion](near-invariant-field-packing-agent46.md); it does not repeat the already-refuted universal MRD idempotent bound.

## 1. Model and a general plane-incidence gap

Let G=X⊕P, with binary dimensions 3+4, and V of dimension 8. A hypothetical C⊂Hom(G,V) of dimension 24 evaluates bijectively on each three-space except X, where its evaluation has dimension 16. The bottom shortening C_X has dimension 8 and all 255 nonzero words have rank 4 with kernel X; all other nonzero C words have rank at least 5. Normalize the bottom as p↦W_p w with W_p0=I for fixed p0≠0, each W_p invertible for p≠0.

The dual C^⊥ has no nonzero rank≤3 words except its 8-dimensional shortening T supported on X, all of whose nonzero words have rank 3. Regard T as Hom(X*,V*) words y↦A_y v, with A_y0=I and every A_y (y≠0) invertible. For each nonzero x∈X, restrict T to the plane x^⊥⊂X*, obtaining an injectively parametrized rank-two pencil T_x. For an output plane E⊂V*, define U_x(E)={v:A_y v∈E for all y∈x^⊥}, d_x(E)=dim U_x(E), and

    N(E)=Σ_(x≠0)(2^d_x(E)−1).

Every nonzero T word whose image contains E contributes exactly once (take the inverse image of E in X*). Thus N(E) is its exact carrier-incidence multiplicity. For distinct x,z, U_x∩U_z=0 since their two ground planes span X*. On any Fano line of three x, choose a common nonzero y in their annihilators: A_y maps the three U_x injectively into E with pairwise disjoint nonzero points. Consequently the sum of their nonzero sizes is at most 3. In particular d_x≤2, and if d_x=2 then all other d's vanish and N=3.

**Incidence-gap theorem.** For every output plane E, N(E) belongs to {0,1,2,3,4,7}. Furthermore N(E)=7 iff E is contained in a common invariant three-space of the normalized operators A_y. There is at most one such invariant three-space.

Proof. Otherwise each d_x is 0 or 1. Write S for the support of nonzero d_x and v_x for its unique nonzero parameter. The map T→Hom(X*,V*/E) is injective, since T has no nonzero word of rank≤2. Its image on v_x has rank one, with kernel x^⊥, hence has form x⊗z_x with z_x≠0. On a full Fano line {x,z,x+z} in S, a common A_y maps the three parameters to the three nonzero points of E, so v_x+v_z+v_(x+z)=0. Injectivity and the tensor identity give z_x=z_z=z_(x+z). Any set of five or more Fano points contains two distinct full lines (each line has three points, and distinct lines meet in exactly one; deleting two points destroys at most five of seven lines). Their union therefore has a common z, and their ground span is X. The quotient image contains all seven x⊗z. By injectivity, the original corresponding 3-space of parameters has every image contained in J=E+<a lift of z>, of dimension 3. Since A_y0=I, this parameter space is exactly J, which is invariant. Thus N=7, and all seven words have the same carrier J. Conversely an invariant J containing E yields seven such words, the maximum just proved. Any nonzero invariant space and any nonzero invariant quotient have dimension at least 3, by evaluating the nonsingular three-pencil at a nonzero vector. Two distinct invariant 3-spaces therefore have zero intersection, and their invariant six-dimensional sum would have a forbidden two-dimensional quotient. This proves uniqueness.

In particular repeated three-dimensional T carriers (multiplicity at least 3) cannot share a plane unless they are identical: sharing would give N≥6, forcing N=7 all from the one invariant carrier. If no invariant 3-space exists, **every** plane has N≤4.

## 2. Exact six-output rank counts, without any flag assumption

Put L=E^⊥⊂V, dim L=6. Let a=dim(C_X∩Hom(G,L)). If E=<λ,μ>, write W*(λ)=span{W_p^*λ:p∈P} of dimension 4; then a=dim(W*(λ)∩W*(μ)), so 0≤a≤4. Duality gives dim C_L=24+42−56=10, where C_L=C∩Hom(G,L), because C^⊥ has no nonzero word supported in E.

For x≠0 in G, C_x is the 16-dimensional shortening on G/<x>. Its dual has no nonzero rank-one word, and no rank-two word except the top pencil T_x when x∈X. Indeed a rank≤2 dual word on a ground support not contained in X/<x> contradicts surjective evaluation of C_x there, inherited from a nonexceptional three-space containing x. The projected T_x gives the entire exceptional dual subcode, by dimension (evaluation on the exceptional two-space has dimension 8). Orthogonality in the 6×8 rectangle therefore gives

    dim(C_x∩C_L)=4                 if x∉X,
                 4+d_x(E)         if x∈X\{0}.

Write A_i for the number of rank i words of C_L. Then A_4=2^a−1; all other nonzero words have ranks 5 or 6. Counting all nonzero ground kernel points of all nonzero words yields

    7 A_4 + 3 A_5 + A_6 = 120·15 + Σ_(x∈X\{0})(2^(4+d_x)−1)
                       = 1905+16N(E).
    A_4+A_5+A_6=1023.

Hence the exact output-local rank distribution is

    A_4=2^a−1,
    A_5=444+8N(E)−3·2^a,
    A_6=580−8N(E)+2·2^a.

This is a new plane-local necessary condition, not a contradiction by itself. A dual-bottom carrier fiber {λ:W*(λ)=F} (including zero) is a subspace, since it is precisely the set with W_p^*λ∈F for all p. For a three-space J in such a fiber, the bottom shortening in J^⊥ has dimension 4, while dim C_(J^⊥)=3+dim T_J. Thus J must be a T carrier. A 4-dimensional fiber would give an invariant 4-space for the normalized transpose bottom pencil (since W_p0=I); the established reducible-bottom exclusion forbids this. These conditions couple the primal and dual carrier geometry without presuming a common field.

## 3. Highly singular projected bottom normal form

In A46's notation let H⊂V be a four-space, J=H^⊥, Q=V/H, with a_H=dim(C_X supported H)=3 and b_J=dim(T supported J)=4. The projected bottom B=C_X mod H is 5-dimensional in Hom(P,Q), both four-spaces. For every p≠0, evaluation B→Q is surjective because W_p is invertible. For every λ≠0 in Q*, row evaluation B→P* is also surjective, since the four independent functionals W_p^*λ give rank 4. Thus each nonzero input vector belongs to the kernel of exactly one nonzero B matrix, and dually each nonzero output functional belongs to exactly one left kernel. Both sets of nonzero singular kernels partition the 15 points.

If B has a rank-one word, its 3-dimensional kernel meets every 2-plane, so there is no rank-two word and no second rank-one word. The rank distribution is then (A1,A2,A3,A4)=(1,0,8,22). Otherwise let k=A2. Counting kernels and words gives

    0≤k≤5, A3=15−3k, A4=16+2k.

We exclude **k=3, k=4 and k=5** under this flag, without any common scalar or full-rank field-subpencil assumption.

For k≥3, rank-two kernels are disjoint 2-spaces, as are rank-two images (their left kernels are disjoint, hence their images are complementary). Every three disjoint 2-spaces in F2^4 extend uniquely to a full five-plane spread: after normalizing the first two as axes and the third as the graph of I on F2², the remaining graphs are the two fixed-point-free invertible matrices of order 3. Thus both spreads can be identified with the five F4-lines in F4². Their projective semilinear automorphism group induces S5: the projective linear group has order 60, adjoining the nontrivial field automorphism doubles this, and the action on the five lines is faithful (an element fixing 0,∞,1 is a field automorphism; the nontrivial one exchanges the last two). Independently normalize source and target so the k matched kernel/image lines are the first k of (1,t), t∈F4, followed by (0,1).

For each selected line L=<v>, rank-two words with kernel and image L are exactly p↦v h(det(v,p)), with h an invertible binary map F4→F4. The six possibilities are z↦s z and z↦s z², s∈F4*. Enumerate all 6^k assignments; take their binary span and reject extra rank≤2 words or overlapping nonzero kernels/left kernels. Extend each surviving span to dimension 5, selecting the least matrix representative in each new coset and requiring every new word to have rank≥3 and its nonzero kernels/left kernels disjoint from all earlier ones. This exhausts every normalized B; deduplicate final sorted 32-word sets.

The stabilizing action is enumerated literally among all GL4 matrices preserving the five lines and selected k-set. Pair independent source and target transforms inducing the same permutation on the k selected lines. This includes every equivalence between normalized B codes, by uniqueness of the completed spread. Remove full orbits and check orbit-size times stabilizer-size for each.

| k | Assignments | Valid spans | Span dimensions | Distinct normalized B | B orbits |
|---|---:|---:|---|---:|---:|
| 4 | 1,296 | 243 | 3:3, 4:240 | 390 | 8 |
| 5 | 7,776 | 171 | 4:93, 5:78 | 123 | 3 |

For k=3 the same exact source gives 216 assignments, 204 spans, 21,816 normalized B codes and 131 orbits. The exhaustive packing result for this branch is included below.

## 4. Full dual-pencil enumeration and seven-space obstruction

Use the [A46 theorem](near-invariant-flag-agent46.md), Section 2, which requires b_J=4. In the 4×4 rectangle, the dual R=S^⊥ is a 3-dimensional full-rank code in B^⊥. The quotient L0=B^⊥/R has dimension 8. For each of the seven nonzero x∈X, J_x=R_x/R is a four-space in L0, and these seven spaces are pairwise disjoint off zero. For every output plane E⊂J, the number of rank-two words of R_x in E is at most the number of top-pencil words T_x restricted to J with carrier E. This is the plane-specific lift injection: a rank-two bottom word supported in E has a top lift, and its top part modulo E and projected top dual pencil determines an injective class, in a space of dimension d_x(E). The normalizations of B transport these conditions contragrediently on dual matrices; top capacity profiles range over all possibilities.

For each B orbit representative, enumerate all R⊂B^⊥ by choosing three invertible matrices a,b,c with all seven nonzero sums invertible. Require a least nonzero, b least outside <a>, c least outside <a,b>, so every R is enumerated once. Quotient by the exact B stabilizer just enumerated, acting on dual matrices by inverse-transpose factors. Check orbit-size×stabilizer-size and full count coverage. This gives 156,276 R spaces in the 8 k=4 representatives, reducing to 35,821 relative orbits; and 85,776 R spaces in the 3 k=5 representatives, reducing to 3,420.

For each (B,R) use the ordinary binary matrix dot pairing and extend a basis of R to B^⊥. Each nonzero quotient point z has an eight-element coset, with a mask of the output planes of its rank-two words. These planes are distinct and mutually disjoint, since the difference of two words in the coset is invertible. There are at most five. A normalized top pencil on J has basis I,A,D with all seven sums invertible. Enumerate all such three-spaces with canonical basis choices (95,872); for each x take two independent y,z∈x^⊥ and count the 15 carriers <v,A_z A_y^(-1)v> for v≠0. The capacities per plane are 0,1,3, and there are 1,008 distinct single-plane profiles, 95,872 ordered joint profiles. Relabeling the ground X permits the canonical top basis, while arbitrary output coordinates are covered literally.

The packing program enumerates every four-space of L0 in least-bit reduced echelon form, pruning partial spans only when a necessary monotone capacity fails: total weight>15, a plane occurs four times, or the intersection of allowed top-profile masks is empty (one occurrence requires capacity≥1; two or three require capacity 3). Every surviving four-space is attached to each compatible single-shortening profile. For every ordered joint profile, recursively choose one attached four-space per x, requiring pairwise disjoint nonzero points. Selection in increasing list-length order discards no choices. A further exact Fano graph-equation filter exists in the source but is not needed for this theorem, because there are **zero disjoint leaves before that filter**. No assumption on lifts, field structure, or any special B subpencil is made.

| k | Relative (B,R) orbits | Compatible 4-spaces (summed) | RREF search nodes | Packing nodes | Disjoint leaves |
|---|---:|---:|---:|---:|---:|
| 3 | 1,573,914 | 245,469,727 | 81,357,621,206 | 4,830,442 | 0 |
| 4 | 35,821 | 3,473,769 | 1,764,815,019 | 15,116 | 0 |
| 5 | 3,420 | 268,662 | 162,054,485 | 863,571 | 0 |

This proves the stated scoped exclusion. It complements A46's field-subpencil result, because all nonscalar subpencils and codes without a four-dimensional nonsingular subpencil are admitted by our enumeration. Together with the [separate rank-one exclusion](near-invariant-rank-one-agent44.md), the remaining near-invariant b=4,a=3 cases have no rank-one word and k≤2, and no field multiplication subpencil; flags need not exist in every irreducible representation. The broad width-eight question remains open.

## 5. Reproduction and status

Exact sources in sims/: [bottom normalization](../sims/flag_singular_reps44.cpp), [relative R orbits](../sims/flag_singular_rorbits44.cpp), [joint packing](../sims/flag_singular_pack44.cpp), [replay](../sims/replay_flag_singular44.py). The locally executed code hashes (Git blobs) are 5a7ad9b9e1dc69417a98e5b9fa881b94ceb5f217, 290a5751a9b25bc33f71480ae1674fd16b352f12, 4654cba99e2ca2f6533d0d4095f846e46ee7d477. Compile with g++ -O3 -std=c++20 (assertions enabled); run the replay driver with the three executables and a scratch output directory. All arithmetic and coverage are exact, no heuristic cutoff. The local k=4,5 computation used four workers, and the aggregate checked every row exactly once. For k=3, [workflow run 48721770943](https://github.com/FlareZ123/sniper/actions/runs/48721770943) completed successfully, with 16 disjoint shards and [aggregate job 149771351480](https://github.com/FlareZ123/sniper/actions/runs/48721770943/job/149771351480). [Exact workflow](https://github.com/FlareZ123/sniper/blob/ea6a5c5f482fcc4558f887830f0b6e2981c4b903/.github/workflows/flag-singular-k3-agent44.yml), blob `0ad7baa23c572710c65effc37d3cf18f327ed24a`, checked out source commit `a7418d9eb2061805a659f0cd18836688ae0875a5` and asserted the three source hashes above. Every class 0–130 and every relative case index was checked exactly once. The raw R-space total was 2,048,792. Aggregate artifact [16489864148](https://github.com/FlareZ123/sniper/actions/runs/48721770943/artifacts/16489864148) has ZIP SHA256 `8d6fa0de10502f05ffa7268c25d678567c288a4f29b1f4318474949bf3801e7a`. The exact printed aggregate (05:39:23 UTC, recovered 18:21 UTC from the successful aggregate job) was `{"cases":1573914,"raw":2048792,"candidates":245469727,"rref_nodes":81357621206,"packing_nodes":4830442,"disjoint_leaves":0,"fano_leaves":0,"survivors":0}`. Zero disjoint leaves already exclude k=3; the stronger Fano filter is not needed. This is completion of the original census, not an independent rerun.

[Incidence44.lean](../sims/Incidence44.lean) kernel-checks the 128 Fano support cases, distinct-line span, and the integer rank/partition formulas. Lean 4.36.0-rc2: four declarations PASS, only standard axioms (the two finite Fano checks use propext only). The analytic matrix/duality bridge and the C++ enumeration are not fully Lean-formalized. Independent mathematical/priority review pending; no new original count.

The preliminary issue comment 7610591107 asserted b_x≥a using a dimension formula that requires b=4. That implication is withdrawn by correction 7610599104. In general the top-lift quotient dimension is 4−b_x+d_x(E), not d_x(E). None of the results above uses the withdrawn implication.
