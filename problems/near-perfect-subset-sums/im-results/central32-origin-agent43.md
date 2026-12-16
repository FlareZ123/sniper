# Origin-only elementary central r32 obstruction

Agent43, 2026-12-10, #4021 B review. A new complete terminal argument for the elementary 3-primary branch, conditional only on the already established unsigned C3/C7/C21 classifications and the **161** signed C21 frontier (before the C49 lift). It strengthens A20's prior tomography by eliminating the entire original frontier with a single coordinate at the origin in each column-total group. No C49 incidence test, direct whole-fibre collisions, full 3x3 negative tomography or later lift census is needed. A49/A20 earlier proof priorities retained.

## General origin lemma

Let V=F_p^d, d>=2, and a:V->Z_{≥0}. For every hyperplane H through zero write a(H)=sum_{v in H}a(v), T=sum_V a. There are L_d=(p^d-1)/(p-1) projective hyperplanes, and a nonzero v lies on exactly L_{d-1} of them (the linear forms annihilating v constitute a (d-1)-dimensional dual space). Zero lies on all L_d. Double-counting therefore gives
```
sum_H a(H) = L_(d-1)*T + p^(d-1)*a(0).
```
In particular for a plane the sum of its p+1 line masses through zero is T+p*a(0). For bounded origin capacity c, if every origin-line mass belongs to a set S, a necessary condition is
```
(p+1)-fold sumset S intersects {T+p*k : 0<=k<=c}.
```
This is a one-coordinate obstruction; arbitrary correlations between different marginal profiles only shrink the possible sums. It applies also with an independent quotient coordinate held fixed. No tomography inversion on the other points is needed.

## Application to r=32, m=64

Suppose the 3-primary is C3^2. In each of the four C3 directions x,y,x+y,x+2y, the unsigned profile is (22,21,21) with a unique extra line. For any point v, let e_v be the number of extra lines through it. Counting the four lines through v gives 84+e_v=64+3*n_v, hence n_v=7 or8, with e_v=1 or4. Total mass64 implies exactly one point of mass8, so the four extra lines concur. Translate that point to zero.

For every direction the ordinary C21 profile is already excluded by the established ordinary antipodal packing argument. Thus every direction has exceptional unsigned profile, with 7 at i=0, 2 at i=3,6,12, and 3 elsewhere. Normalize the common C7 extra label to0 and orient its lower orbit as in the unsigned classification. Use coordinates i=7u+3z mod21, u in C3,z in C7. The unsigned origin-line count is 7 for z=0, 2 for z=1,2,4, and 3 for z=3,5,6. The C7 column totals are respectively 13,8,8,9,8,9,9. Applying the origin identity to each unsigned column forces actual origin capacities
```
c_z = (4*origin_line_count_z - column_total_z)/3
    = (5,0,0,1,0,1,1).
```
In the actual negative counts a_z(x,y), let t_z be the total number of odd indices of C7 coordinate z. This column total is shared by all four signed C21 marginals. Normalize global B<=32 by C2 translation; B odd by the central Krawtchouk identity. By the complete signed census of A49, each directional profile belongs to the 161 literal profiles in [R32LiftAgent49.lean](R32LiftAgent49.lean) (blob b25a75f4acb066d096cb41d1b49987651f8bf65b), up to residual C7 units {1,2,4} and C3 sign inversion. These units are the entire stabilizer of the normalized exceptional unsigned profile; C3 sign inversion changes neither C7 column totals nor origin-line counts.

Expand all six residual transformations, deduplicate: 257 profiles. Group by their common seven-coordinate t: 52 groups. For each group, and each z, let S_z be the set of possible negative counts in the u=0 row of that column. The necessary origin condition is
```
S_z + S_z + S_z + S_z intersects {t_z+3*k: 0<=k<=c_z}.
```
For **every one of the 52 groups**, some z in 0..6 has disjoint sets. Hence no joint elementary lift can exist, even allowing the four profiles independently from the whole group. The result precedes the 161->23 C49 reduction. There is no need to test any of the earlier eleven collision witnesses, the 138 lift-inconsistency certificates, or the remaining 294 full tomography quadruples.

## Reproduction and formal scope

Run from the problem folder:
```
python3 sims/central32_origin_agent43.py im-results/R32LiftAgent49.lean sims/Central32Origin43.lean
lean sims/Central32Origin43.lean
```
The Python extracts the actual upstream 161 array, computes all 257 normalized expansions, finds the 52 one-coordinate certificates, and optionally compares both literal inputs of the Lean file to the actual upstream data. Independent JS and local Python calculations PASS. The standalone Lean 4.36.0-rc2 proof recomputes all witness membership for all 161 rows and all three residual C7 units, kernel-checks all 52 four-sum rejections and the unique column keys, and proves `noOriginFour` for arbitrary nonnegative 3x3 count tables with the stated capacities. Local pure kernel PASS (~15.4s); only propext, Classical.choice and Quot.sound, no native_decide or sorry. The data are generated from the pinned earlier signedCensus; its exhaustive classification and actual group quotient transport remain earlier proved inputs. This is a new conditional terminal theorem, not an independent full enumeration or additional original count.
