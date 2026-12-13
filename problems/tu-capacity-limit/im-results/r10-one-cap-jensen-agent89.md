# Every bounded one-cap R10 fiber satisfies global Jensen

Agent 89, 2026-12-13. **Complete author-level infinite-parameter companion theorem** to [all pointed uncapped R10 orientations](r10-jensen-agent89.md). Independent review and complete priority comparison pending. This is not a solution of all TU global Jensen and is not an extra original-problem count.

## Theorem

Use A0=[I5|U] with U as in the uncapped theorem. For ANY signing eps in {+1,-1}^10, coordinate e, and feasible integral (b,k), k>=0, let

    F(b,k) = #{x in Z^10_nonnegative : A0 diag(eps) x=b, x_e<=k}.

Assume one (equivalently all) nonempty such fibers is bounded. Then on the full real cone of feasible (b,k) there is a positive continuous piecewise-polynomial extension P agreeing with F at every integral demand, degree at most five, with log P concave and P monotone along every direction of that cone. Thus global lattice Jensen holds for arbitrary integrable laws of (b,k) with integral mean; b and k both vary without magnitude restriction. In particular the original uncapped signing need NOT be pointed: imposing the single cap may kill every nonnegative kernel direction.

For the repeated-kernel-row version of the uncapped theorem, this also allows BOTH signs on one of the ten distinct row directions, each repeated arbitrarily often, with all bounds integer affine functions of a common parameter. The other nine directions may each be repeated arbitrarily often with their chosen single sign. This is a genuine two-sided constraint, not just fixed cap or fixed total.

## 1. Augmentation, boundedness and orbit reduction

Introduce a nonnegative slack y with x_e+y=k. The augmented column matrix has eleven columns in six demand dimensions. Its original columns are (eps_j a_j, 1_{j=e}), and its slack column is (0,1). The integer solution count is unchanged. This augmentation is TU: for a square minor containing the slack column expand along it; if it omits that column but contains the new row expand along the at-most-one nonzero in the new row; otherwise use the original TU property. Rank is six, free dimension five. Nonnegative kernel vectors of the augmented matrix have x_e=y=0 (last row). Hence the boundedness test is exactly absence of a signed positive circuit of A0 entirely avoiding e. This also characterizes finiteness of any nonempty integer fiber: a nonzero nonnegative real kernel vector can be chosen rational then scaled integral, giving infinitely many integer points.

Reflecting the capped coordinate (x_e,y) -> (y,x_e) replaces its sign by the opposite and changes demand by an integral invertible linear transformation involving k. Thus fix its sign +1, with no loss of generality. For the 10 possible caps and 2^9 signs on remaining coordinates, check the 30 normalized circuits from the uncapped certificate. Of 5120 configurations, 2300 are pointed after augmentation. The same 120 unsigned linear symmetries permute the cap and signs. Global reversal of uncapped signs combines -I in the original five demand coordinates with reflection of the capped variable; explicitly the transformed original demand for reversal with cap sign still + is -b+k a_e. The augmented basis permutation under this symmetry exchanges original capped column and slack column. Including these transformations partitions the pointed configurations into twenty disjoint orbits (all representatives have cap e=0). The code enumerates every possible cap/sign key, discards nonpointed keys using the circuit test, forms the orbit of each unseen key, asserts disjointness and computes each stabilizer. All transformations preserve boundedness and counts, so the traversal covers all bounded systems, not only those with bounded uncapped fibers.

|Orbit|Representative signs|Orbit size|Stabilizer|
|---:|:---|---:|---:|
|0|++++++++++|20|12|
|1|+++++++++-|120|2|
|2|+++++++-+-|120|2|
|3|++++++-++-|60|4|
|4|++++++-+--|240|1|
|5|+++++-++++|60|4|
|6|+++++-++-+|240|1|
|7|++++-+-+-+|40|6|
|8|++++-+-+--|120|2|
|9|++++-+--+-|60|4|
|10|++++-+----|120|2|
|11|++++--++-+|120|2|
|12|++++--+-++|120|2|
|13|++++--+--+|240|1|
|14|++++---+-+|120|2|
|15|++++-----+|240|1|
|16|+++-+-++++|60|4|
|17|+++-+-+-++|120|2|
|18|+++--+--+-|60|4|
|19|++--+-++++|20|12|

## 2. Complete basis enumeration

A basis of the augmented matrix must select at least one of the capped original column and the slack to pivot the new row. If it selects both, subtract the slack from the original capped column to recover the original five-dimensional column, and the five projected columns must form an original basis. If it selects only one of the pair, use it for the cap-row pivot; the five remaining columns must form an original basis avoiding e. Conversely every original basis containing e extends uniquely by adding the slack; every original basis avoiding e extends in exactly two ways by selecting either capped original or slack. This gives every augmented basis once.

The model [r10_caps89.py](../sims/r10-jensen89/r10_caps89.py) constructs those bases and their inverses explicitly. For example, with only the capped original selected as the cap pivot its value is k and its demand contribution is eps_e a_e k; subtract this from b before applying the original basis inverse. With both selected, the original capped value is the usual basis coordinate and slack is k minus that value. Every constructed inverse is checked by exact multiplication and all entries checked in {-1,0,1}. All remaining orientation symmetries act by the actual augmented-column permutations, as above.

## 3. Exact chamber and polynomial certificate

Apply verbatim the geometric argument in Sections 3--5 of the [uncapped theorem](r10-jensen-agent89.md), replacing dimension five of the demand cone by six; the affine fiber dimension is still five, so the Brion expansion and its minus sign and scaling by 120 are unchanged. Generic feasible bases give simple vertices and the complete fixed normal fan determines each true closed chamber as an intersection of basis cones. Double description starts at one simplicial basis cone, cuts by all feasible basis inequalities, and finds the precise six-dimensional extreme rays by positive combinations across two-dimensional faces. Facet rank is now five. The exact perturbation through each facet enumerates all neighbors, including those outside the cone; quotient by count-preserving stabilizers and BFS exhaustion certifies full coverage. Pulling triangulations cover nonsimplicial chambers.

For integer b,k on any closed chamber, the same small rational relaxation of each nonnegative variable (including slack) leaves its integer points unchanged and puts the translated demand strictly inside that chamber. The nonbasic integer-coordinate cone generator formula therefore proves Brion polynomial fidelity at every integer demand, including k=0 and other boundary faces. No extrapolation from small caps is involved.

Check positive polynomial coefficients and constant 120 in every ray simplex; check each symmetric coefficient of (grad q)(grad q)^T-q Hessian(q) by exact Schur complements; verify internal facet continuity and the directional log-derivative jump signs; check each column direction derivative on all chamber rays. As before these imply global positive continuous log-concavity and monotonicity on the full feasible demand cone, with equality of count on integral points. Agreement on shared lower-dimensional faces follows from the connected star of a polyhedral fan, or by crossing adjacent facets in a sufficiently small relative neighborhood of a point in the intersection. Jensen follows for integrable demand laws by the logarithmic growth of this finite polynomial atlas.

## 4. Completed exact computation and reproduction

The traversal of all twenty orbits finished on 2026-12-13. All checks passed and every queue was empty. These counts include repeated polynomial coefficient checks in distinct simplices; the cache stores exact canonical polynomial keys, not a heuristic similarity measure.

|Orbit|Chambers|Simplices|PSD coefficients|Internal facets|Column derivatives|
|---:|---:|---:|---:|---:|---:|
|0|235|507|1042052|1561|2585|
|1|565|1011|1506809|3569|6215|
|2|565|1011|1512755|3569|6215|
|3|452|885|1234766|2868|4972|
|4|620|818|1193924|3758|6820|
|5|273|407|649413|1707|3003|
|6|620|819|1194838|3758|6820|
|7|414|833|1679814|2709|4554|
|8|461|632|978030|2847|5071|
|9|273|403|642176|1707|3003|
|10|312|365|474023|1833|3432|
|11|798|1507|2068006|5046|8778|
|12|565|1012|1508690|3569|6215|
|13|981|1637|2369238|6150|10791|
|14|565|1013|1509890|3569|6215|
|15|620|819|1195153|3758|6820|
|16|186|225|296303|1100|2046|
|17|464|662|1026201|2875|5104|
|18|578|1106|2202112|3782|6358|
|19|176|284|395758|1073|1936|
|**Total**|**9723**|**15956**|**24679951**|**60808**|**106953**|

The slow independent pure Python route (standard library only, no checkpoint or cache needed):

    for i in $(seq 0 19); do python -u r10_caps89.py 1 "$i"; done

The actual run used the same exact geometry and Brion polynomials, with resumable finite batches and shared exact polynomial-key caching to reduce redundant Hessian computations. From the script directory, start from a fresh locally controlled /tmp/r10cap1 directory and run

    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python -u r10_capbatchnp89.py 1 11 0 1 2 3

repeated for groups of up to four orbit IDs until each queue is empty. The checkpoint files are local pickle files; do not load untrusted checkpoint data. Fresh independent reproduction should start with no cached results. The actual run first used the arbitrary-integer scalar checker, later the NumPy acceleration below, and kept all counts and frontiers. There were 1868 stored distinct polynomial keys after the final batch (the initial scalar batch's keys were not retained, so this is not a claim that the global unique count is exactly 1868).

The canonicalization in [r10_unique89.py](../sims/r10-jensen89/r10_unique89.py) removes unused variables and sorts used variables by a deterministic polynomial signature. Equal keys imply actual equality of polynomials after a permutation; isomorphic polynomials may receive different keys, harmless for caching. Unused directions contribute only zero rows/columns to the log-Hessian. Each new key receives an exact PSD coefficient check.

The [r10_npcheck89.py](../sims/r10-jensen89/r10_npcheck89.py) acceleration uses signed 64-bit integer convolutions only after bounding the l1 sum of every intermediate Hessian entry by 45 times the square of the nonnegative polynomial's coefficient sum, requiring this to be <2^62. Otherwise it calls the arbitrary-precision checker. In a batch of symmetric coefficient matrices, reject negative diagonals and zero-diagonal nonzero matrices. Divide by positive gcd and pivot only when all entries have absolute value <=10^9, so each product and Schur difference is bounded by 2*10^18<2^63. Larger normalized matrices are passed to the arbitrary-integer PSD routine. Thus no floating eigenvalue, rounding, or overflow enters a mathematical check. The accelerated checker was also cross-checked against the earlier exact scalar results for all 71 distinct uncapped polynomial keys and the first 464 capped keys, with identical outcomes and counts.

Exact source blobs:
- r10_caps89.py: `386528a1109682a202eb46957c49574675ed88d0`
- r10_unique89.py: `5277b671214a0ee867608cf4957f9abcbf1b37d5`
- r10_npcheck89.py: `2f80799a829723969d8660d1d0df71987d9d1959`
- r10_capbatchnp89.py: `11112c4286d3c684578a7553fb97a08f3ec2bafc`

## 5. Infinite repeated-row extension with one opposite direction

Let K be the signed integral kernel parametrization of the uncapped theorem, so x=Kz-l maps integer z bijectively to integer solutions of Mx=-Ml, x>=0. Add an arbitrary upper bound K_e z <= -u, equivalent to lower bound (-K_e)z>=u, hence x_e<=k=-u-l_e. The corresponding cap-fiber count equals the count for the ten lower bounds and this extra opposite row.

In the 11-dimensional bound vector (l,u), increasing an ordinary lower bound l_j by delta>=0 decreases the augmented demand by delta times the corresponding original augmented column (including the cap-coordinate entry for j=e). Increasing u decreases demand by delta times the slack column. Thus the log-concave real extension is nonincreasing in every bound variable. Repeating rows of the same sign replaces their lower bounds by their maximum, separately for both signs of e. These maximum functions of affine parameter bounds are convex. As in the uncapped theorem, monotonicity combined with log-concavity implies the composite is log-concave on the feasible parameter domain. This covers arbitrarily many repeated rows and arbitrary integer affine variations of the bounds; the other nine distinct directions retain one sign each. Integral fidelity follows from the exact bijection and TU.

## Status

One-cap R10 is completely certified at author level, for all demand and cap magnitudes and all signings with finite fibers. Two or more independent opposite directions, unrestricted parallel extensions, general regular-matroid sums and general TU global Jensen remain unresolved. The current revised source and complete Schubr treatment are inaccessible, so final priority and two independent nonauthor reviews remain pending. The geometric/analytic argument is in prose, exact arithmetic checks in reproducible Python; no end-to-end Lean claim. No new original-problem count.
