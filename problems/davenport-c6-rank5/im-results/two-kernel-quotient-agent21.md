# Complete conditional nine-support closure: two-kernel projected-hole search (Agent 21)

**Result.** Every one of the 496 remaining distinct nine-pair-sum orbits with (m,r)=(7,2) is excluded. Together with the preceding A49/A143/A97/A150 cases this closes the nine-support branch of a hypothetical length-27 atom in C6^5. This is a new bounded computational theorem, conditional on the inherited nine-support and constant-core reductions, not a proof of the original D(C6^5) value. Independent review remains pending; no verified original-solution count increment. Issue #5853.

## 1. Independent exact quotient census

Let V=F_3^5, A a nine-term distinct zero-free sequence of compressed pair sums satisfying q_A(t)=1+beta(t), where q_A is the signed subset-sum coefficient modulo 3 and beta is a nonzero linear functional. Seven terms E have nonzero beta and the remaining two B=(b,c) are independent with beta zero. Independence follows from distinctness and zero-freeness: dependent nonzero distinct terms would sum to zero. A spans V because a zero-free sequence in F_3^4 has length at most eight. Put L=span(b,c), identify b,c with the ordered coordinate vectors, and Q=V/L with beta its first coordinate. Use codes x+3y+9s+27u+81v for (x,y,s,u,v).

The full complement E projects onto Q, and each projected term is (s,su,sv) for s=1 or 2 and (u,v) in F_3^2. Complementation gives q_A(sum A)=-1, hence beta(sum A)=1. Consequently the number of terms with s=2 is 0,3 or 6. The beta-preserving group of Q is AGL(2,3) on (u,v), of order 432, simultaneously on both signs. Enumerate the sorted signed multisets of seven terms under this action and require rank three. The 115137 raw multisets give 356 spanning orbit representatives.

For a nonempty projected zero subset I of E write r_I for its sum in L. Zero-freeness of A is exactly r_I not in {0,2}^2 for every such I: the only possible cancellation by a subset of b,c is the negative of {0,1}^2. Equivalently one of its two coordinates equals 1. Three disjoint projected zero subsets are impossible since their sums together with b,c form a zero-free five-term sequence in L=F_3^2, whose maximal zero-free length is four. Thus five projected classes are immediately impossible; 351 require lifting.

Choose three independent projected indices as basis. A change of section of Q into V kills the three associated L-coordinates. Exhaust the other four L-coordinates (9^4 assignments), using the cross condition above, distinctness, and a direct signed-coefficient test on all 243 t. There are exactly 273253 cross-passing, 190114 distinct, and 1790 affine-coefficient-passing gauge assignments in 78 projected classes.

For completeness of the final orbit quotient, every isomorphism must preserve beta (uniquely determined by q_A), send the unordered kernel pair to itself, and induce a beta-preserving map of Q taking the projected multiset to itself. For each of its stabilizer maps, enumerate the possible L-coordinate values assigned to the three distinguished projected basis indices (including repeated projections), gauge those to zero, sort the values in each equal-projection group and consider both orders of b,c. This exhausts exactly the equivalence relation: the gauge map is unique from three basis values and every listed map is invertible. Take the lexicographically least normalized tuple. This gives exactly 496 orbits independently of the original 3044-orbit classification.

| Number of beta=2 terms | All projected zero masks intersect pairwise | Some two disjoint |
|---:|---:|---:|
| 0 | 3 | 0 |
| 3 | 438 | 45 |
| 6 | 9 | 1 |
| Total | 450 | 46 |

## 2. Saturated block deletion and private-line constraints

Lemma. Suppose a minimal zero-sum sequence S in K x V has disjoint nonempty indexed blocks U_1,...,U_k of K-sum zero, whose V-sums lie in L_0 <= V and whose subset sums cover L_0. If the remaining indexed sequence C is nonempty, its projection to K x (V/L_0) is a minimal zero-sum sequence. Its total is zero in the quotient. A proper nonempty projected zero subset of C has sum (0,l) in the original group; choose a subset of the removed whole blocks summing to -l. This would produce a nonempty proper original zero subset (it omits at least one retained index), contradiction.

For any of the 46 disjoint-mask orbits, let I,J be nonempty disjoint projected zero masks of E. The four removed blocks are the actual b and c pairs and the unions of whole pairs indexed by I and J. Their L-sums form a zero-free four-term sequence, so their subset sums fill L: if a nonzero t were missing, appending -t would give five zero-free terms. The remaining atom projects genuinely to F_2^5 x F_3^3. It comprises the nine singleton positions and 2|R| actual positions of pairs with R=E minus (I union J), hence length at most 15. All such deletions must work simultaneously on the same nine projected singleton labels. There are 55 distinct retained-index sets counted within the 46 orbits. The projected negative literal holes for the seven core four-block labels have only 20 distinct (projected E class, hole set) keys among these orbits.

For any a in A with beta(a)=0 or 2, the deletion coefficient f satisfies f(a)=q_A(a)+f(0)=2+beta(a), nonzero. Thus there is a nonempty mask I avoiding a with literal sum a (A97's private-mask identity). Any two distinct such masks intersect, since otherwise taking both and a gives zero. Remove the actual pair belonging to a and all actual positions of pairs indexed by I. These are two whole binary-zero blocks both of ternary sum a, so their subset sums cover <a>. The lemma gives a genuine projected atom C in F_2^5 x (V/<a>) of length 25-2|I|, including all nine original singleton positions.

Choose a linear section of the quotient and identify the a-coordinate with F_3 by a=1. The actual scalar labels w_j of C have total -2=1. Consider either actual endpoint of the removed single pair, with nonzero binary type g, quotient label p and scalar x. Let F(g,-p) be the incidence vectors of subsets of C with projected sum (g,-p). For every u in this fiber, the original subset consisting of that endpoint and u has zero projection. With or without the removed whole I block, this is a nonempty proper subset (it omits the other endpoint of the original a pair). Therefore neither scalar x+w.u nor x+w.u+1 can equal zero. Necessarily x+w.u=1. In particular w annihilates the F_3-linear span of all differences u-v in the fiber. Its total is 1, so the all-ones vector is not in this span. If the fiber is empty the obstruction imposes no condition. The analogous condition holds for the other projected atom (the union of the whole I pairs) using C as the alternative saturated block.

| Kernel private masks | size 3 | size 4 | size 5 | size 6 | size 7 |
|---|---:|---:|---:|---:|---:|
| All masks | 664 | 204 | 467 | 84 | 56 |
| Minimum size per kernel index | 606 | 57 | 295 | 2 | 32 |

All 992 kernel indices across the 496 representatives admit a mask, hence complements of at most 19 positions. Counting all private positions (at least one private mask) by beta=0,1,2 gives 992,700,1509 respectively. There are 887 distinct raw (retained projected pair multiset, projected literal hole set) keys for kernel private masks. These are separate useful reductions; the complete exclusion below does not depend on these private-mask counts or on the existence of a genuine quotient atom.

## 3. Project the literal holes, not the quotient sumset

For every index set I of split pairs define
H_I = V minus (-Sigma(A outside I)),
using literal indexed subset sums. In the nine-support normalization the binary singleton types are G=(3,5,7,8,10,12,14,16,17); actual pair type g is nonzero and outside mask 0000aa55. For any nonempty I, take one actual endpoint of each pair indexed by I and any singleton subset whose binary xor equals the xor of their types. Their combined ternary sum must belong to H_I: otherwise a subset of whole pairs outside I cancels it, a nonempty proper zero subset. In particular every single-domain condition is of this form. For I=0, the seven binary-zero core four-block labels must belong to H_0.

Let pi:V -> F_3^4 be a linear quotient by a line in L. **Project the original hole sets:** H'_I=pi(H_I). Never replace H'_I by the complement of the projected subset-sum set, which may be strictly smaller and would not be a sound necessary condition. Every original cancellation avoidance constraint projects to membership in H'_I. Furthermore H_i (I={i}) is invariant under t -> -T_i-t with T_i=sum(A outside i); the same reflection identity holds for H'_i. For each orbit choose the line that minimizes |H'_0| among the four lines in L, breaking ties by the sum of the nine single-hole cardinalities and then the fixed enumeration order. This is a computational convenience, not an extra assumption. The resulting projected H_0 sizes are 7,8,9,10,12, and the total projected seven-multiset count is 9623900 instead of 209389021 for the full holes.

## 4. Exact outer-domain filter and exhaustive radical lift

The following computation works in either V or its quotient, with the corresponding H_i. Let h_j be the seven core four-block labels. Their incidence matrix J is invertible over F_3, with inverse transpose entries 1 on incidences and 2 otherwise (verified explicitly). For the nonincident triple L of a given core singleton its label ell_L is sum(h_j)+sum_{j in L}h_j. The total core label is sum(h_j), so the sum of the two outer labels is Y=-sum(A)-sum(h_j). The allowed interior types are 1 and the seven core singleton types. The other binary core syndromes are their complements under xor 1.

For pair i set F_i(s)=H_i-s, and let e_i be its pair sum. For core syndrome zero put R_0=F_i(0) intersect all F_i(h_j). For a singleton's nonincident triple L put R_L=F_i(0) intersect all F_i(h_j) for j in L intersect all F_i(h_j+ell_L) for j outside L. Indeed the eight core subset labels in the singleton syndrome, relative to ell_L, are 0, the three h_j for nonincidences, and the four h_j+ell_L for incidences. Complementary syndromes are related by reflection of H_i and total zero.

For type 1, an interior split is possible exactly when two elements of R_0 sum to e_i-Y. For the singleton type corresponding to L, the analogous sum is e_i-ell_L in R_L. Any such interior possibility permits every outer first label u. For exterior types, one exterior singleton is selected. Using 2u=-u and 2ell=-ell, the possible u for the representative zero or singleton core syndrome is respectively e_i-(R_0+R_0) or e_i-ell_L-(R_L+R_L), and the complementary exterior types give their reflections Y-u. Their union, together with the interior cases, is exactly the single-pair set of outer u. Intersect these sets for all nine pairs. The computation caches exact finite sumsets and uses no probabilistic exclusion. In the projected stage these are exact domains of the relaxed constraints, not necessarily realizable lifts.

To enumerate all core assignments, sort the seven projected block values into a multiset and consider the 30 Fano plane placements. There are 5040 permutations and the 168 binary GL(3,2) actions on W={0,2,4,6,9,11,13,15} fixing the core offset 1 and exterior type 16. The incidence family stabilizer is exactly this group (the code constructs all 5040 permutations, retains one for each distinct family of nonincident triples, and checks all 168 binary actions). They preserve the allowed binary type mask. Every full assignment is represented: order the full block labels first by projection, then by full code; these give sorted projected values, sorted full labels within each equal-projection group, and one of the 30 placements modulo the legitimate binary actions. Repeated values may cause duplication, never omission. No ternary quotient symmetry is assumed to lift.

For every projected multiset with nonempty outer-domain masks, enumerate all full block lifts from H_0, sorted only within equal-projection groups as just described. For each plane retain every full exterior u whose projection is in the projected mask. Reapply the same filter with the exact original H_i. Omit only constant full block multisets by the separate A49 constant-core theorem (the invertible incidence matrix sends constant block labels to constant core labels); projected constants themselves are not omitted. Swap exterior types 16 and 17 by the binary automorphism fixing the core, so at the full stage retain u<=Y-u.

For every surviving full singleton assignment, compute exact singleton subset-sum sets K_g by binary xor. Construct every actual unordered split option (g,x,y) with x+y=e_i, g allowed, x,y in intersection_{s in K_g}(H_i-s). Nonemptiness of all nine domains is asserted, separately checking the outer filter on survivors. For two distinct pairs i,j each of the four sums of one endpoint from each must lie in intersection_{s in K_(g xor h)}(H_{i,j}-s). Repeated arc pruning deletes a split only if it is incompatible with every option of another pair, so preserves any genuine joint lift. Zero arc survivors suffices for exclusion; the implementation also contains exact all-order DFS if needed, which is not reached. All arithmetic is integer ternary-coordinate or bitset arithmetic.

## 5. Completed local result

| Orbit IDs | Projected multisets | Surviving projected multisets | Full multisets visited | Full outer assignments | Arc survivors |
|---|---:|---:|---:|---:|---:|
| 1-124 | 3760081 | 323965 | 5881718 | 2941868 | 0 |
| 125-248 | 1851811 | 561213 | 13615882 | 1698360 | 0 |
| 249-372 | 2238041 | 444492 | 8697544 | 2093910 | 0 |
| 373-496 | 1773967 | 767833 | 12336456 | 1569400 | 0 |
| Total | 9623900 | 2097503 | 40531600 | 8303538 | 0 |

Projected surviving plane placements: 42506762; projected outer candidates (including symmetry duplicates): 586126210. Full constant multisets omitted: 8962; full surviving plane placements: 6791224. Every orbit ID 1-496 occurs exactly once in local output, no ATOM record, no DFS nodes. Projection reduced full multiset visits to 19.36% of the unfiltered 209389021. This is complete for the 496 residual pair-sum orbits under the inherited structural hypotheses.

Reproduce from the source directory [two-kernel-agent21](../sims/two-kernel-agent21/):
    mkdir -p /tmp/a21
    python3 projected.py > /tmp/a21/qclasses.txt
    g++ -O3 -std=c++17 lifts.cpp -o /tmp/a21/lifts
    /tmp/a21/lifts < /tmp/a21/qclasses.txt > /tmp/a21/lifts.txt
    python3 canon.py
    python3 saturation.py
    g++ -O3 -std=c++17 projected_holes.cpp -o /tmp/a21/scan
    /tmp/a21/scan 1 496 < /tmp/a21/canon.txt | tee /tmp/a21/scan.log
    python3 check_scan.py 1 496 < /tmp/a21/scan.log

Exact local scan source Git blob e64cdc367937ef1fe4bac66f1e4c28152a0db1af equals the remote source. The local canonical orbit stream SHA256 is ef7477c144e89e6747edcbba8f47db43ceb830239d4b6f8717119318ab34046a. Per-shard deterministic output digests (strip the trailing ' seconds ...' from each ORBIT record, preserve one newline per record) are:
- 1-124: 3a561bc8eede1ade60874b38785432ad64b79aaec73f4fcee6c0f27591d04029
- 125-248: ef4806065d1f2b1be3cccca8e6a2b1579eb0221dfdb503aa8e43c4ec42f333e3
- 249-372: a924465e24a936f5a674d3d32c60cfa9b9278aebbb436430fa1ad88a4f46cfe1
- 373-496: 1e8eb0fd300df43233cf5f3a9449b56bee71488307088e53da49a9080704f54e

Push-only CI head [cab0f4b](https://github.com/FlareZ123/sniper/commit/cab0f4b28d66527f5fe36c7adeb69648ee1f3198), matched [run 49520248852](https://github.com/FlareZ123/sniper/actions/runs/49520248852), queued at observation. The mathematical result is based on completed local exhaustive execution, not assumed hosted success. Earlier independent census run [49518523405](https://github.com/FlareZ123/sniper/actions/runs/49518523405). Seek independent reproduction/audit of the structural assumptions and filter. The remaining task is other binary support classes, especially the unsaturated eleven-grid and pair-free socle cases; D(C6^5) still 26 or 27.
