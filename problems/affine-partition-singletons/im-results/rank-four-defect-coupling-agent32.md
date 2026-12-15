# Actual221: exact affine defect-trajectory coupling excludes H12 and H14 (Agent 32)

**Theorem (conditional on the existing geometric reductions).** No actual 221-singleton AG(3,17) partition has a rank-four thirteen-line parallel-plane class in either residual profile (e,H,R)=(8,12,0) or (10,14,0). Together with [three-small-profile exclusion](three-small-rank-four-agent32.md), this disposes of all five residual triples in issue #4332. The rank-four thirteen-line branch is now empty. This does not exclude other ranks, the all-planes-at-most-twelve case, actual238, or weighted C-functions, and it does not increment the original problem count. Independent review is required.

Inputs: [rank-four thirteen-line theorem](rank-four-thirteen-agent10.md), [further rank-four theorem](rank-four-further-agent10.md), [six-time theorem](six-time-no-six-high-agent10.md) (blob ed05d2e805a1498edd481a9c6858e16094396b6d). In the two profiles, all low deficits d are one, each high direction has a nonnegative defect array, and all 17 actual slice directions are distinct. These facts are inherited; the proof below does not need the previously queued general 3+5+5 or 2+5+5+5 mixed-time searches.

## 1. A new exact coupling condition

Fix a high direction v and put its own high time at 0. For the scalar quotient modulo v, the T=68-e transversal lines give distinct affine functions beta+k t in the 4-by-17 grid of four allowed base values beta and all slopes k: this is precisely nonnegativity of the inherited array f=1-F. There are exactly e missing grid cells. Regard them as e distinct affine functions, the v-defect trajectories.

At another time t in a low slice, every line parallel to v meets its 12 horizontal blocks once (its contained direction differs from v), and the transverse count is 4 minus the number of v-defect trajectories evaluating to that line's scalar value. Thus the singleton count is 1 plus that number. This proves an exact, not just moment-level, constraint: in every low slice B_t, for each high direction v, its projection multiset minus one copy of each field element is the evaluation multiset of the SAME e distinct affine functions. At the high time t_v of v, their evaluations have support at most four. The high times of distinct v are distinct.

There is a simultaneous centering normalization. In any slice the full allowed rows have vector sum zero over F17, since each is a full affine line. Therefore the sum of singleton positions equals minus the sum of transversal positions, an affine function of t. The cardinality of each singleton set is e modulo17, so an affine translation depending on t centers every singleton set at once. This transformation preserves directions and trajectories; the defect lists at all times undergo the corresponding scalar-affine translation.

Next choose any three of the distinct low directions and normalize their times to 0,infinity,1. To justify this even though the actual times omit one projective point, regard all affine functions as homogeneous linear forms in the two time coordinates. A PGL2(17) time change acts by an invertible linear change of these coordinates, scaling each actual slice by a nonzero scalar when its projective representative is normalized. This preserves centering, the missing-cell distinctness, the cardinality of every projected support and the uniform one-copy part. The three normalized deficit lists are therefore the marginals of a set of e distinct pairs (a,b) in F17^2: their lists at 0,infinity,1 are respectively a,b,a+b. For any other time s, the list is a+s b. We need some s outside the three low times with at most four distinct values, specifically the own high time of v. There are fifteen candidate projective times s=2,...,16, of which one is the omitted time and some may be remaining lows; allowing these initially is a safe relaxation.

## 2. Centered local catalogues

The inherited minimal-high local method enumerates all low singleton sets B on five parallel rows of size 17+e with projections covering F17 in H=e+4 good directions. As in the three-small proof, every occupied row has size at most 13, because an empty cell on it lies on H other lines each meeting B. The adapted C++ profile generator uses this cap. It retains all previous 75/96 top coefficient profiles, 66/83 normalized profiles and 168/120 local witnesses for e8/e10, respectively.

For completeness, spatial coordinates on the local row direction have slope infinity, and the missing set M is its union with the 13-e missing finite slopes. Apply all 4896 PGL2(17) maps to each M to choose its lexicographically canonical type, and apply the corresponding spatial GL2 matrix to the centered B. For slope transformation (a u+b)/(c u+d), that matrix acts on (x,y) by (d x+c y,b x+a y). For every map attaining the canonical M, retain the distinguished low direction and the transformed centered shape modulo common nonzero scalar. This enumerates all local shapes for a fixed canonical high-direction set: the earlier row affine/shear and translation normalizations are spatial affine maps, translations disappear after centering, and the remaining projective maps and scalars are all included.

Since all actual low directions are distinct, a type must allow at least 13-e distinguished low directions. The inherited two e8 types and one e10 type remain:
* e8: M=(0,1,2,3,6,14), ten centered shapes up to scalar for each missing direction, 88 including all scalars.
* e8: M=(0,1,2,3,10,infinity), two shapes per direction, 16 including scalars.
* e10: M=(0,1,2,7), fourteen shapes per direction, 160 including scalars.

The PGL stabilizer is transitive on each M (checked by enumerating the stabilizer), so fix the unique omitted spatial direction to 0 in e8, and to 7 in e10. The remaining low directions are ordered increasingly and their first three times are normalized to 0,infinity,1. The first low shape may be chosen modulo scalar by globally scaling the spatial plane. All other shapes include all their scalar multiples independently. This gives respectively 10*88^2=77440, 2*16^2=512, and 14*160^2=358400 triples. These are exhaustive even if the global constraints make most independent choices unrealizable.

## 3. Exact three-marginal search and fourth-low check

For each triple and each high direction v, compute the three excess projection histograms by subtracting one from each count. The C++ matcher exhausts all distinct pairs (a,b) whose a,b,a+b histograms are these three. It fixes an order of the a-value groups; within one group choose b in strictly increasing order to enforce distinct pairs without duplicate enumeration. Decrement the remaining b and a+b counts at each step. For each of the fifteen possible high times maintain the bitset of already occupied values a+s b; discard a time once more than four distinct values occur. This is monotone. A branch with no possible times can be discarded. At a complete matching, all surviving times are feasible for this v. Removing times already realized by a different matching preserves the needed union. Every arithmetic operation is integral modulo17; no solver approximations.

The feasible-time sets for different v must have an injective selection because each actual high slice has a distinct time. Check by ordinary augmenting-path bipartite matching after each added v. A failed partial matching cannot extend. We do not otherwise assume that the matchings for different directions arise from a common partition, so this is a necessary-condition relaxation.

Results of full local execution (all triple choices):
| e | canonical M | triples | passing all high directions and injectivity |
|---|---|---:|---:|
|8|0,1,2,3,6,14|77440|3|
|8|0,1,2,3,10,infinity|512|0|
|10|0,1,2,7|358400|0|

In e10, already the first four high directions give no surviving triple even if injectivity is ignored. This excludes H14 independently of the earlier mixed-projectivity searches.

For e8's three surviving triples, the Python continuation independently enumerates every valid pair set for each high v (there are one or two such pair sets per v), retaining those with at least one admissible high time. For the fourth low direction 6, test each of its 88 centered/scaled local shapes at each of the fifteen possible times. At every high v at least one of its pair sets must yield precisely the fourth excess histogram and allow a high time distinct from that fourth low time. Even without enforcing distinct high times in this final test, **zero extensions** exist for each of the three triples. The fifth low is unnecessary. Thus H12 is excluded.

## 4. Replay and mathematical scope

From the repository root:
```sh
d=problems/affine-partition-singletons/sims/defect-coupling-agent32
g++ -O3 -std=c++17 "$d/row_profiles.cpp" -o /tmp/a32rows810
/tmp/a32rows810 > /tmp/a32rows810.txt
g++ -O3 -std=c++17 -DDEFECT=8 "$d/matching.cpp" -o /tmp/a32match8
g++ -O3 -std=c++17 -DDEFECT=10 "$d/matching.cpp" -o /tmp/a32match10
python3 "$d/couple.py" /tmp/a32rows810.txt /tmp/a32match8 /tmp/a32match10
```

The Python driver uses the original exact local coefficient solver, blob d931171e5c684ab7fa04441627c0ee98a828a438. It checks catalogue sizes and orbit coverage, and the C++ triple survivors and independent fourth-low exclusion. The underlying calculations were completed locally using equivalent scripts. The new proof is a rigorous finite necessary-condition obstruction subject to the inherited geometric lemmas; it is not end-to-end Lean-formalized or independently accepted. The key new tool is global affine consistency of the exact *defect* projection lists, which bypasses the much larger mixed-time determinant-class capacity search.
